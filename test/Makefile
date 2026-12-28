# Makefile for JPE-3.0 (tt_um_jpe30 — Hardcaml RTL)
# Compatible with TinyTapeout/tt-gds-action@ttihp27a (both RTL `make` and `GATES=yes` GL test)

SIM ?= icarus
FST ?= -fst
TOPLEVEL_LANG ?= verilog
SRC_DIR = $(PWD)/../src
PROJECT_SOURCES = tt_um_jpe30_hardcaml.v sram_bb.v

# Behavioural model of the IHP 512x16 SRAM macro (RTL and gate-level simulation).
# -DSIM skips the blackbox declaration in src/sram_bb.v.
SRAM_MODEL = $(PWD)/sram_model/RM_IHPSG13_1P_512x16_c2_bm_bist.v \
             $(PWD)/sram_model/RM_IHPSG13_1P_core_behavioral_bm_bist.v
VERILOG_SOURCES += $(SRAM_MODEL)
COMPILE_ARGS += -g2012 -DFUNCTIONAL -DSIM

ifneq ($(GATES),yes)

# RTL simulation:
SIM_BUILD = sim_build/rtl
VERILOG_SOURCES += $(addprefix $(SRC_DIR)/,$(PROJECT_SOURCES))

else

# Gate-level simulation (used by TinyTapeout/tt-gds-action/gl_test@ttihp27a):
SIM_BUILD = sim_build/gl
COMPILE_ARGS += -DGL_TEST
PDK ?= ihp-sg13cmos5l
PDK_CELL_PREFIX = $(patsubst ihp-%,%,$(PDK))
PDK_LIBS_REF = $(PDK_ROOT)/$(PDK)/libs.ref
VERILOG_SOURCES += $(PDK_LIBS_REF)/$(PDK_CELL_PREFIX)_io/verilog/$(PDK_CELL_PREFIX)_io.v
VERILOG_SOURCES += $(wildcard $(PDK_LIBS_REF)/$(PDK_CELL_PREFIX)_stdcell/verilog/$(PDK_CELL_PREFIX)_udp.v)
VERILOG_SOURCES += $(PDK_LIBS_REF)/$(PDK_CELL_PREFIX)_stdcell/verilog/$(PDK_CELL_PREFIX)_stdcell.v
VERILOG_SOURCES += $(PWD)/gate_level_netlist.v

endif

COMPILE_ARGS += -I$(SRC_DIR)
VERILOG_SOURCES += $(PWD)/tb.v
TOPLEVEL = tb
COCOTB_TEST_MODULES = test

include $(shell cocotb-config --makefiles)/Makefile.sim
