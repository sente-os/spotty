(** What Spotty offers for a query, and in which order. *)

val find :
  ?limit:int ->
  ?words:('a -> string list) ->
  query:string ->
  name:('a -> string) ->
  'a list ->
  'a list
(** [find ~query ~name items] is the items whose [name] holds [query], in any
    case: first those whose name starts with it, then those with a word that
    does (after a space, or a capital after a small letter, as "Saver" in
    "ScreenSaver"), then those that hold it elsewhere; each group by name. At
    most [limit], nine by default, as many as a palette gives keys to. A query
    of spaces alone finds nothing. Last, those whose name does not hold it but
    one of whose [words], none unless given, begins with it, or has a word that
    does: "display" finds Screen, as GNOME's keywords do. *)

val address_words : string -> string list
(** What a web address is known by, as [words]: its site, without the [www.],
    and each part that a dot, a slash or the like begins. *)

val once : key:('a -> string) -> 'a list -> 'a list
(** The items, each [key] the first time alone. *)
