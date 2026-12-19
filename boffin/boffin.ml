module Message = Guitype.Message
module Program = Guitype.Program

(* The service's signature and its messages' codes, from the Boffin Kit's
   README. *)
let signature = "application/x-vnd.sente-boffin-server"
let ask_code = "BKas"
let stop_code = "BKst"
let readiness_code = "BKrq"
let text_code = "BKtx"
let done_code = "BKdn"
let failed_code = "BKfl"
let ready_code = "BKrd"

type programs = {
  installed : string -> bool;
  send : string -> name:string -> Message.t -> (unit, Program.delivery) result;
  activate : string -> bool;
}

let installed programs = programs.installed signature

(* What a request waits for: an answer's parts, and how it ends. *)
type waiting = {
  on_text : string -> unit;
  finish : (bool, string) result Eio.Promise.u;
}

type t = {
  programs : programs;
  waiting : (string, waiting) Hashtbl.t;
  mutable last : int;
}

let field name fields = Message.find name fields

let hear t ~what fields =
  match field "id" fields with
  | String id :: _ -> (
      match Hashtbl.find_opt t.waiting id with
      | None -> ()
      | Some waiting -> (
          let finish result =
            ignore (Eio.Promise.try_resolve waiting.finish result : bool)
          in
          if String.equal what text_code then
            match field "text" fields with
            | String text :: _ -> waiting.on_text text
            | _ -> ()
          else if String.equal what done_code then finish (Ok true)
          else if String.equal what ready_code then
            match field "ready" fields with
            | Bool ready :: _ -> finish (Ok ready)
            | _ -> finish (Ok false)
          else if String.equal what failed_code then
            match field "why" fields with
            | String why :: _ -> finish (Error why)
            | _ -> finish (Error "Boffin did not say why.")))
  | _ -> ()

let connect programs =
  let t = { programs; waiting = Hashtbl.create 4; last = 0 } in
  Program.on_message ~from:signature (fun _sender ~name fields ->
      hear t ~what:name fields);
  t

(* Sends a request and waits for its end; cancelled, it asks the service to
   stop. *)
let request t ~what fields ~on_text =
  t.last <- t.last + 1;
  let id = Int.to_string t.last in
  let finished, finish = Eio.Promise.create () in
  Hashtbl.replace t.waiting id { on_text; finish };
  Fun.protect
    ~finally:(fun () -> Hashtbl.remove t.waiting id)
    (fun () ->
      match
        t.programs.send signature ~name:what
          (("id", Message.String id) :: fields)
      with
      | Error e -> Error (Program.delivery_to_string e)
      | Ok () -> (
          try Eio.Promise.await finished
          with Eio.Cancel.Cancelled _ as cancelled ->
            Eio.Cancel.protect (fun () ->
                match
                  t.programs.send signature ~name:stop_code
                    [ ("id", String id) ]
                with
                | Ok () | Error (`Undelivered _) -> ());
            raise cancelled))

let ready t =
  match request t ~what:readiness_code [] ~on_text:ignore with
  | Ok ready -> ready
  | Error (_ : string) -> false

let said role text : string * Message.value =
  ("message", Message [ ("role", String role); ("text", String text) ])

(* Boffin's window, which carries on a conversation as a new chat. *)
let window = "application/x-vnd.sente-boffin"
let carry_on_code = "BKcn"

let carry_on programs ~question ~answer =
  match
    programs.send window ~name:carry_on_code
      (said "user" question
      :: (if String.equal answer "" then [] else [ said "assistant" answer ]))
  with
  | Ok () -> ignore (programs.activate window : bool)
  | Error (`Undelivered _) -> ()

let ask t ~instructions question ~on_text =
  Result.map
    (fun (_ : bool) -> ())
    (request t ~what:ask_code
       [ said "system" instructions; said "user" question ]
       ~on_text)
