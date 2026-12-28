open Base
open Hardcaml
open Jpe30_lib

module Top_asic = Tt_um_jpe30.Make (Jpe_sram.Ihp_hard_macro)
module Circuit_top = Circuit.With_interface (Tt_um_jpe30.I) (Tt_um_jpe30.O)

let () =
  let out_path =
    match Sys.get_argv () with
    | [| _; p |] -> p
    | _ -> "../src/tt_um_jpe30_hardcaml.v"
  in
  let scope = Scope.create ~flatten_design:false () in
  let circuit =
    Circuit_top.create_exn
      ~config:Circuit.Config.default
      ~name:"tt_um_jpe30"
      (Top_asic.create scope)
  in
  let buf = Buffer.create 65536 in
  Buffer.add_string buf "/* verilator lint_off DECLFILENAME */\n/* verilator lint_off UNUSEDSIGNAL */\n/* verilator lint_off COMBDLY */\n";
  Rtl.output
    ~output_mode:(To_buffer buf)
    ~database:(Scope.circuit_database scope)
    Verilog
    circuit;
  Stdio.Out_channel.write_all out_path ~data:(Buffer.contents buf);
  Stdio.printf "Generated Hardcaml JPE-3.0 Verilog RTL -> %s\n" out_path
;;
