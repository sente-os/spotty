type closeness = Name_start | Word_start | Inside | Keyword

let rank = function
  | Name_start -> 0
  | Word_start -> 1
  | Inside -> 2
  | Keyword -> 3

let is_lower c =
  Char.equal (Char.lowercase_ascii c) c
  && not (Char.equal (Char.uppercase_ascii c) c)

let is_upper c =
  Char.equal (Char.uppercase_ascii c) c
  && not (Char.equal (Char.lowercase_ascii c) c)

(* Where a word starts in a name as a person reads it: its first letter,
   after a space, or a capital after a small letter. *)
let starts_word name i =
  i = 0
  || Char.equal name.[i - 1] ' '
  || (is_upper name.[i] && is_lower name.[i - 1])

let closeness ~query name =
  let lower = String.lowercase_ascii name in
  let length = String.length query in
  let holds_at i = String.equal (String.sub lower i length) query in
  (* The nearest place it is held: a later one may start a word. *)
  let rec nearest i found =
    if i + length > String.length name then found
    else if not (holds_at i) then nearest (i + 1) found
    else if i = 0 then Some Name_start
    else if starts_word name i then Some Word_start
    else nearest (i + 1) (Some Inside)
  in
  nearest 0 None

(* A word an item is known by begins with the query, or one of its words
   does. *)
let known_by ~query words =
  List.exists
    (fun word ->
      match closeness ~query word with
      | Some (Name_start | Word_start) -> true
      | Some (Inside | Keyword) | None -> false)
    words

let find ?(limit = 9) ?(words = fun _ -> []) ~query ~name items =
  let query = String.lowercase_ascii (String.trim query) in
  if String.equal query "" then []
  else
    List.filter_map
      (fun item ->
        match closeness ~query (name item) with
        | Some c -> Some (rank c, item)
        | None ->
            if known_by ~query (words item) then Some (rank Keyword, item)
            else None)
      items
    |> List.stable_sort (fun (a, x) (b, y) ->
        match Int.compare a b with
        | 0 -> String.compare (name x) (name y)
        | n -> n)
    |> List.filteri (fun i _ -> i < limit)
    |> List.map snd

let address_words address =
  let rest =
    match String.split_on_char '/' address with
    | _scheme :: "" :: rest -> String.concat "/" rest
    | _ -> address
  in
  let site =
    match String.split_on_char '/' rest with site :: _ -> site | [] -> rest
  in
  let www = "www." in
  let site =
    if String.starts_with ~prefix:www site then
      let cut = String.length www in
      String.sub site cut (String.length site - cut)
    else site
  in
  let is_part = function
    | 'a' .. 'z' | 'A' .. 'Z' | '0' .. '9' | '\128' .. '\255' -> true
    | _ -> false
  in
  site
  :: List.filter
       (fun word -> not (String.equal word ""))
       (String.split_on_char ' '
          (String.map (fun c -> if is_part c then c else ' ') rest))

module Keys = Set.Make (String)

let once ~key items =
  let _, kept =
    List.fold_left
      (fun (seen, kept) item ->
        let key = key item in
        if Keys.mem key seen then (seen, kept)
        else (Keys.add key seen, item :: kept))
      (Keys.empty, []) items
  in
  List.rev kept
