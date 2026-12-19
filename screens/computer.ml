(** The computer Spotty runs on: all it reads of it and does to it, so that its
    palette can be tested with another. *)

module Haiku = Guitype_haiku

type files = {
  home : string;  (** The person's home folder. *)
  find :
    volumes:string list ->
    ?limit:int ->
    string option Guitype.Reactive.accessor ->
    string list Guitype.Reactive.accessor;
      (** {!Guitype_haiku.Query.live}: the files that match a predicate,
          followed as they come, go and change. *)
  attribute : name:string -> string -> Haiku.Attribute.value option;
  type_of : string -> string option;
  is_background : string -> bool;
      (** Whether the program at the path runs in the background. *)
  exists : string -> bool;
  is_folder : string -> bool;
}
(** Its files, each named by its path. *)

type settings = {
  read : unit -> (Haiku.Message.t, Haiku.error) result;
  write : Haiku.Message.t -> (unit, Haiku.error) result;
}
(** What Spotty keeps between runs. *)

type deskbar = {
  add : unit -> (unit, Haiku.error) result;
      (** Puts Spotty's item in the tray, unless it is there. *)
  remove : unit -> (unit, Haiku.error) result;
}
(** The Deskbar's tray. *)

type asked = {
  on_summons : (unit -> unit) -> unit;  (** {!Guitype.App.on_reopen}. *)
  on_settings : (unit -> unit) -> unit;  (** {!Guitype.App.on_settings}. *)
  on_quit : (unit -> unit) -> unit;  (** {!Guitype.App.on_quit}. *)
  quit : unit -> unit;  (** {!Guitype.App.quit}. *)
}
(** What the system asks of Spotty as a whole: each is given what to do then. *)

type t = {
  program : string;  (** Spotty's own file, whose icon it wears. *)
  files : files;
  settings : settings;
  deskbar : deskbar;
  programs : Boffin.programs;
  start : string -> (unit, Guitype.Program.error) result;
      (** Opens a program or a file, as Tracker does. *)
  reveal : string -> (unit, Guitype.Files.error) result;
      (** Shows a file in Tracker, selected. *)
  asked : asked;
}
