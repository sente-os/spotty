module R = Guitype.Reactive
module Drawing = Guitype.Drawing
module Canvas = Guitype.Canvas
module Panel = Guitype.Search_panel

type t = { text : string; muted : bool }

(* A little larger than the plain font, as it is read whole rather than glanced
   at as a name is. *)
let size em = Float.round (em *. 1.15)

let line em =
  let ({ ascent; descent; _ } : Drawing.font_height) =
    Drawing.font_height ~size:(size em) ()
  in
  Float.ceil (ascent +. descent)

let above em = Panel.picture_left em

(* The text in lines no wider than [width]: each of its paragraphs on lines
   of their own, broken between words. *)
let wrap ~size ~width text =
  let fits line = Drawing.text_width ~size line <= width in
  let paragraph text =
    let words =
      List.filter
        (fun word -> not (String.equal word ""))
        (String.split_on_char ' ' text)
    in
    let lines, last =
      List.fold_left
        (fun (lines, line) word ->
          match line with
          | "" -> (lines, word)
          | line ->
              let longer = line ^ " " ^ word in
              if fits longer then (lines, longer) else (line :: lines, word))
        ([], "") words
    in
    List.rev (last :: lines)
  in
  List.concat_map paragraph (String.split_on_char '\n' (String.trim text))

let lines ~em ~width text =
  let room = width -. Panel.text_left em -. Panel.text_right em in
  wrap ~size:(size em) ~width:(Float.max (em *. 4.) room) text

let height ({ em; width; _ } : Drawing.size) text =
  let lines = Float.of_int (List.length (lines ~em ~width text)) in
  let picture = Panel.picture_size em in
  let text = ((picture -. line em) /. 2.) +. (line em *. lines) in
  Float.max picture text +. (2. *. above em)

let draw ~icon { text; muted } ({ em; width; _ } : Drawing.size) =
  let color : Drawing.color =
    if muted then Drawing.muted ~on:Document Document_text else Document_text
  in
  let left = Panel.picture_left em and top = above em in
  let picture = Panel.picture_size em in
  Drawing.icon icon
    { left; top; right = left +. picture; bottom = top +. picture }
  :: List.mapi
       (fun i text ->
         Drawing.text color ~size:(size em)
           {
             x = Panel.text_left em;
             y = top +. (picture /. 2.) +. (line em *. Float.of_int i);
           }
           text)
       (lines ~em ~width text)

let view ~icon ~answer ~on_answer () =
  let of_answer none some () =
    Option.fold (R.get answer) ~none:(fun _ -> none) ~some
  in
  Guitype.Scroll.make ~fitted:(Const true)
    ~children:
      [
        Const
          (Canvas.make ~width:(Const 8.)
             ~height:
               (Derived
                  (of_answer 0. (fun { text; _ } size ->
                       height size text /. size.Drawing.em)))
             ~draw:(Derived (of_answer [] (draw ~icon)))
             ~on_key:(function
               | Enter -> on_answer ()
               | Up | Down | Left | Right | Page_up | Page_down | Home | End
               | Escape | Backspace | Delete | Char _ | Command _ ->
                   ())
             ());
      ]
    ()
