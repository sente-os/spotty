(* What Spotty offers for a query, and in which order: the order a
   person expects from Alfred, where what starts with the query comes
   first. *)

let found ?limit query names = Search.find ?limit ~query ~name:Fun.id names
let check = Alcotest.(check (list string))

let nothing_for_no_query () =
  check "empty" [] (found "" [ "Screen" ]);
  check "spaces" [] (found "  " [ "Screen" ])

let nothing_matches () = check "none" [] (found "zzz" [ "Screen"; "Tracker" ])

let any_case () =
  check "upper" [ "Screen" ] (found "SCR" [ "Screen"; "Tracker" ])

let start_before_word_before_inside () =
  check "order"
    [ "Saver"; "ScreenSaver"; "Disaver" ]
    (found "saver" [ "Disaver"; "ScreenSaver"; "Saver" ])

let word_after_space () =
  check "space" [ "Media Player" ] (found "pla" [ "Media Player" ])

let ties_by_name () =
  check "by name"
    [ "Screen"; "ScreenReader"; "Screenshot" ]
    (found "screen" [ "Screenshot"; "Screen"; "ScreenReader" ])

let at_most_limit () =
  let twelve = List.init 12 (fun i -> Printf.sprintf "a%02d" (i + 1)) in
  check "nine"
    (List.filteri (fun i _ -> i < 9) twelve)
    (found "a" (List.rev twelve));
  check "two" [ "a1"; "a2" ] (found ~limit:2 "a" [ "a2"; "a1"; "a3" ])

let query_longer_than_name () = check "longer" [] (found "screens" [ "Screen" ])

let words = function
  | "Screen" -> [ "display"; "monitor resolution" ]
  | "Backgrounds" -> [ "wallpaper" ]
  | _ -> []

let by_words query names = Search.find ~words ~query ~name:Fun.id names

let known_by_a_word () =
  check "word" [ "Screen" ] (by_words "disp" [ "Backgrounds"; "Screen" ]);
  check "a word in it" [ "Screen" ] (by_words "resol" [ "Screen" ]);
  check "not inside one" [] (by_words "play" [ "Screen" ])

let names_before_words () =
  check "order" [ "Monitor"; "Screen" ]
    (by_words "monitor" [ "Screen"; "Monitor" ])

let addresses () =
  check "its words"
    [ "haiku-os.org"; "www"; "haiku"; "os"; "org"; "guides"; "q"; "a" ]
    (Search.address_words "https://www.haiku-os.org/guides?q=a");
  check "of none" [ "" ] (Search.address_words "")

let once () =
  check "the first of each" [ "a1"; "b1" ]
    (Search.once ~key:(fun name -> String.sub name 0 1) [ "a1"; "b1"; "a2" ])

let () =
  Alcotest.run "search"
    [
      ( "find",
        [
          Alcotest.test_case "nothing for no query" `Quick nothing_for_no_query;
          Alcotest.test_case "nothing that does not hold it" `Quick
            nothing_matches;
          Alcotest.test_case "whatever the case" `Quick any_case;
          Alcotest.test_case "a start, then a word, then inside" `Quick
            start_before_word_before_inside;
          Alcotest.test_case "a word after a space" `Quick word_after_space;
          Alcotest.test_case "ties by name" `Quick ties_by_name;
          Alcotest.test_case "at most the limit" `Quick at_most_limit;
          Alcotest.test_case "a query longer than a name" `Quick
            query_longer_than_name;
          Alcotest.test_case "known by a word" `Quick known_by_a_word;
          Alcotest.test_case "names before words" `Quick names_before_words;
          Alcotest.test_case "an address's words" `Quick addresses;
          Alcotest.test_case "each once" `Quick once;
        ] );
    ]
