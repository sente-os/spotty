(* Spotty as a person meets it once installed: Alt+Space, from anywhere, a name
   half typed, and Enter. *)

let program = "/boot/system/apps/Spotty"
let signature = "application/x-vnd.sente-spotty"

let until ~mono_clock ~seconds what is_so =
  let rec look () =
    if not (is_so ()) then (
      Eio.Time.Mono.sleep_span mono_clock Mtime.Span.(200 * ms);
      look ())
  in
  match
    Eio.Time.Timeout.run
      (Eio.Time.Timeout.v mono_clock Mtime.Span.(seconds * s))
      (fun () -> Ok (look ()))
  with
  | Ok () -> ()
  | Error `Timeout -> Alcotest.failf "not so in %d seconds: %s" seconds what

let quit hey running =
  (match Hey.ask hey signature "quit" with
  | Ok _ -> ()
  | Error e -> Alcotest.failf "asked to quit: %s" (Hey.error_to_string e));
  Eio.Process.await_exn running

(* Run so that it says on stderr what each of its controls shows: guitype's
   GUI_TRACE. *)
let start ~sw ~process_mgr ~said arguments =
  Eio.Process.spawn ~sw process_mgr
    ~env:(Array.append [| "GUI_TRACE=1" |] (Unix.environment ()))
    ~stderr:(Eio.Flow.buffer_sink said)
    (program :: arguments)

(* On the machine's own keyboard: sente-os/packages' vm/run.sh presses what a
   line that begins so names, in QEMU's words. *)
let press keys = Printf.printf "press %s\n%!" (String.concat " " keys)

let has_said said words =
  let all = Buffer.contents said in
  let last = String.length all - String.length words in
  let rec from i =
    i <= last
    && (String.equal (String.sub all i (String.length words)) words
       || from (i + 1))
  in
  from 0

let starts_a_program ~hey ~process_mgr ~mono_clock () =
  Eio.Switch.run @@ fun sw ->
  let until = until ~mono_clock ~seconds:30 and said = Buffer.create 4096 in
  let spotty = start ~sw ~process_mgr ~said [ "--hidden" ] in
  until "its item is in Deskbar" (fun () ->
      match
        Hey.ask hey "Deskbar" "get Frame of View Spotty of Window Deskbar"
      with
      | Ok (Some (Rect _)) -> true
      | Ok _ | Error _ -> false);
  press [ "alt-spc" ];
  (* Its only window, which has no title to find it by. *)
  until "Alt+Space shows it" (fun () ->
      match Hey.ask hey signature "get Hidden of Window 0" with
      | Ok (Some (Bool hidden)) -> not hidden
      | Ok _ | Error _ -> false);
  press [ "s"; "t"; "y"; "l"; "e"; "d" ];
  until "it finds StyledEdit" (fun () ->
      has_said said "StyledEdit /boot/system/apps");
  press [ "ret" ];
  let editor = "application/x-vnd.Haiku-StyledEdit" in
  until "Enter starts it" (fun () ->
      Result.is_ok (Hey.ask hey editor "get Name"));
  (match Hey.ask hey editor "quit" with
  | Ok _ -> ()
  | Error e ->
      Alcotest.failf "StyledEdit, asked to quit: %s" (Hey.error_to_string e));
  quit hey spotty

let () =
  Eio_main.run @@ fun env ->
  let process_mgr = Eio.Stdenv.process_mgr env
  and mono_clock = Eio.Stdenv.mono_clock env in
  let hey = Hey.create ~process_mgr ~mono_clock in
  Alcotest.run "Spotty, installed"
    [
      ( "Alt+Space",
        [
          Alcotest.test_case "starts a program" `Quick
            (starts_a_program ~hey ~process_mgr ~mono_clock);
        ] );
    ]
