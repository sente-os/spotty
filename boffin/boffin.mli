(** Boffin, asked by the Boffin Kit's messages, as its README writes them.
    Nothing of the Boffin Kit is linked: Spotty offers to ask only where it is
    installed and ready, as Games offers an emulator only where one is. *)

type programs = {
  installed : string -> bool;  (** {!Guitype.Program.installed}. *)
  send :
    string ->
    name:string ->
    Guitype.Message.t ->
    (unit, Guitype.Program.delivery) result;
      (** {!Guitype.Program.send}. *)
  activate : string -> bool;  (** {!Guitype.Program.activate}. *)
}
(** The computer's programs, Boffin's among them, each named by its id. *)

val installed : programs -> bool
(** Whether the Boffin Kit's service is on this computer. *)

type t

val connect : programs -> t
(** Hears the service's answers until its owner is disposed, beside the
    program's own messages.

    @raise Invalid_argument outside {!Guitype.App.run}. *)

val ready : t -> bool
(** Whether the service has a model to answer with: [false] if it cannot be
    reached. It waits for the answer, so it is called in a fiber. *)

val ask :
  t ->
  instructions:string ->
  string ->
  on_text:(string -> unit) ->
  (unit, string) result
(** [ask t ~instructions question ~on_text] asks the question, the model told
    [instructions] first, and calls [on_text] with each part of the answer as it
    is written: [Error] says why there is none, in a sentence. It waits, so it
    is called in a fiber; cancelling the fiber stops the answer. *)

val carry_on : programs -> question:string -> answer:string -> unit
(** Opens the question and its answer in Boffin's window, as a new chat to carry
    on, starting it if it is not running, and brings it to the front. It waits,
    so it is called in a fiber. *)
