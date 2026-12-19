(** Spotty's palette and its settings. *)

val make :
  hidden:bool -> mono_clock:_ Eio.Time.Mono.t -> Computer.t -> unit -> unit
(** Makes the palette, which waits for a summons if [hidden] and is shown if
    not, and follows what the computer has for it to offer.

    @raise Invalid_argument outside {!Guitype.App.run}. *)
