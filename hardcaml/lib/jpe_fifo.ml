open Base
open Hardcaml
open Signal

module Make (Config : sig
    val width : int
    val depth : int
  end) =
struct
  let addr_w = Int.ceil_log2 Config.depth

  module I = struct
    type 'a t =
      { clk : 'a
      ; rst_n : 'a
      ; clear : 'a
      ; push : 'a
      ; din : 'a [@bits Config.width]
      ; pop : 'a
      }
    [@@deriving sexp_of, hardcaml]
  end

  module O = struct
    type 'a t =
      { dout : 'a [@bits Config.width]
      ; empty : 'a
      ; full : 'a
      }
    [@@deriving sexp_of, hardcaml]
  end

  let create _scope (i : _ I.t) =
    let spec = Jpe_crc.reg_spec_active_low ~clock:i.clk ~rst_n:i.rst_n () in

    let mem = Array.init Config.depth ~f:(fun _ -> Always.Variable.reg ~width:Config.width spec) in
    let wr_ptr = Always.Variable.reg ~width:addr_w spec in
    let rd_ptr = Always.Variable.reg ~width:addr_w spec in
    let count = Always.Variable.reg ~width:(addr_w + 1) spec in

    let empty = count.value ==:. 0 in
    let full = count.value ==:. Config.depth in
    let dout = mux rd_ptr.value (Array.to_list (Array.map mem ~f:(fun r -> r.value))) in

    let do_pop = i.pop &: ~:empty in
    let do_push = i.push &: (~:full |: do_pop) in

    let write_mem_cases =
      List.init Config.depth ~f:(fun idx ->
        of_int ~width:addr_w idx, [ Always.(mem.(idx) <-- i.din) ])
    in

    Always.(
      compile
        [ if_ i.clear
            [ wr_ptr <--. 0
            ; rd_ptr <--. 0
            ; count <--. 0
            ]
            [ when_ do_push
                [ switch wr_ptr.value write_mem_cases
                ; wr_ptr <-- (wr_ptr.value +:. 1)
                ]
            ; when_ do_pop
                [ rd_ptr <-- (rd_ptr.value +:. 1) ]
            ; switch (do_push @: do_pop)
                [ of_string "2'b10", [ count <-- (count.value +:. 1) ]
                ; of_string "2'b01", [ count <-- (count.value -:. 1) ]
                ]
            ]
        ]);

    { O.dout; empty; full }
  ;;

  let hierarchical ~instance scope =
    let module Scoped = Hierarchy.In_scope (I) (O) in
    Scoped.hierarchical ~scope ~name:"jpe_fifo" ~instance create
  ;;
end
