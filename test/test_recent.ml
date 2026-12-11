let check = Alcotest.(check (list string))

let newest_first () =
  check "first" [ "a" ] (Recent.add "a" []);
  check "before" [ "b"; "a" ] (Recent.add "b" [ "a" ])

let named_once () =
  check "moved" [ "a"; "c"; "b" ] (Recent.add "a" [ "c"; "b"; "a" ])

let oldest_dropped () =
  let twenty = List.init 20 Int.to_string in
  check "twenty" ("new" :: List.init 19 Int.to_string) (Recent.add "new" twenty)

let () =
  Alcotest.run "recent"
    [
      ( "add",
        [
          Alcotest.test_case "the newest first" `Quick newest_first;
          Alcotest.test_case "each once" `Quick named_once;
          Alcotest.test_case "the oldest dropped" `Quick oldest_dropped;
        ] );
    ]
