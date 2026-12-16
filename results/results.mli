(** A palette's query, and under it what it found, gone through by the keys
    while the query has them. *)

type 'a item = {
  icon : Guitype.Icon.source;
  name : string;
  detail : string;
  group : string;
  value : 'a;
}

type answer = {
  icon : Guitype.Icon.source;  (** who answers *)
  text : string;
  muted : bool;  (** while it says what is happening, not the answer *)
  note : string;  (** under the panel, where the keys are said *)
  action : string;  (** what Enter does with it, said beside the note *)
}
(** A text shown in place of the items, as an answer to the query, laid out as a
    row is. *)

val make :
  icon:Guitype.Icon.source Guitype.Reactive.accessor ->
  hint:string Guitype.Reactive.fixed ->
  query:string Guitype.Reactive.accessor ->
  on_query:(string -> unit) ->
  items:'a item list Guitype.Reactive.accessor ->
  selected:('a -> bool) Guitype.Reactive.accessor ->
  on_select:('a -> unit) ->
  on_open:('a -> unit) ->
  ?on_reveal:('a -> unit) ->
  ?empty:string Guitype.Reactive.accessor ->
  ?answer:answer option Guitype.Reactive.accessor ->
  ?on_answer:(unit -> unit) ->
  unit ->
  Guitype.View.t
