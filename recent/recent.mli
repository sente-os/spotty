(** What was opened lately, newest first. *)

val add : string -> string list -> string list
(** [add path recent] is [recent] with [path] first, named once, the oldest
    dropped past twenty: more than a palette shows, as some may be gone. *)
