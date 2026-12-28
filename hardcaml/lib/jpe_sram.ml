open Base
open Hardcaml
open Signal

module type S = sig
  val create
    :  instance:string
    -> clk:Signal.t
    -> wen:Signal.t
    -> ren:Signal.t
    -> addr:Signal.t
    -> din:Signal.t
    -> Signal.t
end

(* Hard IHP SG13CMOS5L 512x16 SRAM macro blackbox for ASIC synthesis & PnR *)
module Ihp_hard_macro : S = struct
  let create ~instance ~clk ~wen ~ren ~addr ~din =
    let inst =
      Instantiation.create
        ~name:"RM_IHPSG13_1P_512x16_c2_bm_bist"
        ~instance
        ~inputs:
          [ "A_CLK", clk
          ; "A_MEN", wen |: ren
          ; "A_WEN", wen
          ; "A_REN", ren
          ; "A_ADDR", addr
          ; "A_DIN", din
          ; "A_DLY", vdd
          ; "A_BM", ones 16
          ; "A_BIST_CLK", gnd
          ; "A_BIST_EN", gnd
          ; "A_BIST_MEN", gnd
          ; "A_BIST_WEN", gnd
          ; "A_BIST_REN", gnd
          ; "A_BIST_ADDR", zero 9
          ; "A_BIST_DIN", zero 16
          ; "A_BIST_BM", zero 16
          ]
        ~outputs:[ "A_DOUT", 16 ]
        ()
    in
    Map.find_exn inst "A_DOUT"
  ;;
end

(* Behavioral 512x16 synchronous RAM for native OCaml Hardcaml Cyclesim simulation *)
module Behavioral_sim : S = struct
  let create ~instance:_ ~clk ~wen ~ren ~addr ~din =
    ram_rbw
      512
      ~write_port:
        { write_clock = clk
        ; write_address = addr
        ; write_enable = wen
        ; write_data = din
        }
      ~read_port:
        { read_clock = clk
        ; read_address = addr
        ; read_enable = ren
        }
  ;;
end
