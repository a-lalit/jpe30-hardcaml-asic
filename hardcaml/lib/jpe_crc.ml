open Base
open Hardcaml
open Signal

let reg_spec_active_low ~clock ~rst_n ?reset_to () =
  let base = Reg_spec.create ~clock ~reset:rst_n () in
  let s = Reg_spec.override base ~reset_edge:Falling in
  match reset_to with
  | None -> s
  | Some v -> Reg_spec.override s ~reset_to:v
;;

let hex_const ~width hex =
  of_constant (Constant.of_hex_string ~signedness:Unsigned ~width hex)
;;

module I = struct
  type 'a t =
    { clk : 'a
    ; rst_n : 'a
    ; crc_init : 'a
    ; crc_step : 'a
    ; stuff_step : 'a
    ; bit_in : 'a
    ; stuff_en : 'a
    ; stuff_clr : 'a
    ; crc_width : 'a [@bits 2]
    ; crc_width_ext : 'a [@bits 6]
    ; crc_msb_first : 'a
    ; stuff_mode_ext : 'a [@bits 2]
    ; stuff_len : 'a [@bits 3]
    ; poly : 'a [@bits 32]
    ; seed : 'a [@bits 32]
    }
  [@@deriving sexp_of, hardcaml]
end

module O = struct
  type 'a t =
    { crc_val : 'a [@bits 32]
    ; stuff_hit : 'a
    ; stuff_bit : 'a
    }
  [@@deriving sexp_of, hardcaml]
end

let create _scope (i : _ I.t) =
  let spec_crc =
    reg_spec_active_low ~clock:i.clk ~rst_n:i.rst_n ~reset_to:(ones 32) ()
  in
  let spec_zero = reg_spec_active_low ~clock:i.clk ~rst_n:i.rst_n () in

  let crc_val = Always.Variable.reg ~width:32 spec_crc in
  let run_len = Always.Variable.reg ~width:3 spec_zero in
  let last_bit = Always.Variable.reg ~width:1 spec_zero in

  (* Polarity-agnostic run-length stuffer:
     eff_mode: 0 = off, 1 = onesOnly (USB/HDLC), 2 = bothPolarities (CAN) *)
  let eff_mode =
    mux2
      (i.stuff_mode_ext ==:. 0)
      (mux2 i.stuff_en (of_int ~width:2 1) (of_int ~width:2 0))
      i.stuff_mode_ext
  in
  let eff_limit =
    mux2
      (i.stuff_mode_ext ==:. 0)
      (of_int ~width:3 6)
      (mux2 (i.stuff_len ==:. 0) (of_int ~width:3 5) i.stuff_len)
  in
  let stuff_hit = (eff_mode <>:. 0) &: (run_len.value ==: eff_limit) in
  let stuff_bit = mux2 (eff_mode ==:. 2) (~:(last_bit.value)) gnd in

  (* Universal 1..32-bit width selector (0 = legacy 2-bit crc_width) *)
  let legacy_w =
    mux i.crc_width
      [ of_int ~width:6 32
      ; of_int ~width:6 16
      ; of_int ~width:6 5
      ; of_int ~width:6 32
      ]
  in
  let eff_w_raw = mux2 (i.crc_width_ext ==:. 0) legacy_w i.crc_width_ext in
  let eff_w = mux2 (eff_w_raw >:. 32) (of_int ~width:6 32) eff_w_raw in
  let w_idx = select (eff_w -:. 1) 4 0 in

  (* 32-entry mask lookup: mask(k) = (1 << (k+1)) - 1 *)
  let mask_entries =
    List.init 32 ~f:(fun k ->
      if k = 31 then hex_const ~width:32 "FFFFFFFF"
      else
        let v = Int64.(shift_left 1L (Int.(k + 1)) - 1L) in
        of_constant (Constant.of_int64 ~width:32 v))
  in
  let crc_mask = mux w_idx mask_entries in

  let masked_crc = crc_val.value &: crc_mask in
  let masked_poly = i.poly &: crc_mask in

  (* Reflected LSB-first CRC step (USB CRC-5/16, Ethernet CRC-32) *)
  let fb_lsb = lsb masked_crc ^: i.bit_in in
  let shifted_lsb = gnd @: select masked_crc 31 1 in
  let next_crc_lsb =
    mux2 fb_lsb ((shifted_lsb ^: masked_poly) &: crc_mask) shifted_lsb
  in

  (* Non-reflected MSB-first CRC step (CAN CRC-15, SD CRC-7, SMBus CRC-8) *)
  let msb_bit = mux w_idx (bits_lsb masked_crc) in
  let fb_msb = msb_bit ^: i.bit_in in
  let shifted_msb = (select masked_crc 30 0 @: gnd) &: crc_mask in
  let next_crc_msb =
    mux2 fb_msb ((shifted_msb ^: masked_poly) &: crc_mask) shifted_msb
  in

  let next_crc = mux2 i.crc_msb_first next_crc_msb next_crc_lsb in

  Always.(
    compile
      [ if_ i.crc_init
          [ crc_val <-- (i.seed &: crc_mask) ]
          [ when_ (i.crc_step &: ~:stuff_hit) [ crc_val <-- next_crc ] ]
      ; if_ (i.stuff_clr |: i.crc_init)
          [ run_len <--. 0
          ; last_bit <--. 0
          ]
          [ when_ i.stuff_step
              [ if_ stuff_hit
                  [ if_ (eff_mode ==:. 2)
                      [ (* CAN: stuffed opposite-polarity bit starts a new run of length 1 *)
                        run_len <--. 1
                      ; last_bit <-- ~:(last_bit.value)
                      ]
                      [ run_len <--. 0
                      ; last_bit <--. 0
                      ]
                  ]
                  [ if_ (eff_mode ==:. 2)
                      [ if_ (run_len.value ==:. 0)
                          [ run_len <--. 1
                          ; last_bit <-- i.bit_in
                          ]
                          [ if_ (i.bit_in ==: last_bit.value)
                              [ run_len <-- (run_len.value +:. 1) ]
                              [ run_len <--. 1
                              ; last_bit <-- i.bit_in
                              ]
                          ]
                      ]
                      [ (* Legacy / onesOnly mode *)
                        if_ i.bit_in
                          [ run_len <-- (run_len.value +:. 1)
                          ; last_bit <--. 1
                          ]
                          [ run_len <--. 0
                          ; last_bit <--. 0
                          ]
                      ]
                  ]
              ]
          ]
      ]);

  { O.crc_val = crc_val.value; stuff_hit; stuff_bit }
;;

let hierarchical scope =
  let module Scoped = Hierarchy.In_scope (I) (O) in
  Scoped.hierarchical ~scope ~name:"jpe_crc" create
;;
