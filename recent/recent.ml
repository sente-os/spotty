let most = 20

let add path recent =
  path :: List.filter (fun p -> not (String.equal p path)) recent
  |> List.filteri (fun i _ -> i < most)
