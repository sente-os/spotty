(* The program: the palette, on this computer. *)

module App = Guitype.App
module Files = Guitype.Files
module Program = Guitype.Program
module Haiku = Guitype_haiku
module Computer = Spotty_screens.Computer

(* Deskbar starts the program by a link in its menu, which has no icon. *)
let program = Unix.realpath Sys.executable_name

let system_folder which =
  match Files.folder which with
  | Ok path -> path
  | Error e ->
      prerr_endline (Files.error_to_string e);
      exit 1

let files : Computer.files =
  {
    home = system_folder Home;
    find = Haiku.Query.live;
    attribute = Haiku.Attribute.read;
    type_of = Haiku.File_type.of_file;
    is_background = Haiku.App_file.is_background;
    exists = Sys.file_exists;
    is_folder =
      (fun path ->
        match Sys.is_directory path with
        | is -> is
        | exception Sys_error _ -> false);
  }

let settings : Computer.settings =
  let file =
    Filename.concat
      (Filename.concat (system_folder Settings) "Spotty")
      "settings"
  in
  {
    read = (fun () -> Haiku.Message.read file);
    write =
      (fun message ->
        (match Sys.mkdir (Filename.dirname file) 0o755 with
        | () -> ()
        | exception Sys_error _ -> ());
        Haiku.Message.write file message);
  }

(* Its item in Deskbar's tray, an add-on its package installs. *)
let deskbar : Computer.deskbar =
  {
    add =
      (fun () ->
        Haiku.Deskbar.add ~name:"Spotty" "/boot/system/data/Spotty/Deskbar item");
    remove = (fun () -> Haiku.Deskbar.remove "Spotty");
  }

let computer : Computer.t =
  {
    program;
    files;
    settings;
    deskbar;
    programs =
      {
        installed = Program.installed;
        send = Program.send;
        activate = Program.activate;
      };
    start = (fun path -> Program.start path);
    reveal = Files.reveal;
    asked =
      {
        on_summons = App.on_reopen;
        on_settings = App.on_settings;
        on_quit = App.on_quit;
        quit = App.quit;
      };
  }

let () =
  Guitype.Log.setup ();
  (* Started at login with --hidden, it waits for a summons; started by
     one, it shows. *)
  let hidden = Array.exists (String.equal "--hidden") Sys.argv in
  Eio_main.run @@ fun env ->
  App.main ~id:"application/x-vnd.sente-spotty"
    ~about:
      {
        name = "Spotty";
        version = Version.number;
        description =
          "Finds programs, games and files as you type, from Alt+Space \
           anywhere.";
        maker = "Sente";
        since = 2026;
      }
    (Spotty_screens.Launcher.make ~hidden
       ~mono_clock:(Eio.Stdenv.mono_clock env)
       computer)
