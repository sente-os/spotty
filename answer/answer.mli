(** Boffin's answer to what was typed, in place of what was found. *)

type t = {
  text : string;
  muted : bool;  (** while it says what is happening, not the answer *)
}

val view :
  icon:Guitype.Icon.source ->
  answer:t option Guitype.Reactive.accessor ->
  on_answer:(unit -> unit) ->
  unit ->
  Guitype.View.t
(** The whole answer, wrapped, beside the icon of who answers, as an item of a
    {!Guitype.Search_panel} is laid out, for its [Body]. [on_answer] is called
    on Enter. *)
