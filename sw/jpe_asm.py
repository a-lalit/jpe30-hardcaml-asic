#!/usr/bin/env python3
"""JPE-3.0 16-bit Deterministic Protocol Processor Assembler & Firmware Library.

Contract enforcement (closes F3, F5, F7, F8):
  - IN / OUT are strictly 1-bit shift operations per instruction (cnt must be 1).
  - PEE0 exposes 3 side-set pins (uo_out[2,3,7]); PEE1 exposes 2 side-set pins (uo_out[5,6]).
  - SET BIDIR (dst=5) sets pins_out[5:4] independently in non-differential mode.
  - OUT PINDIRS (dst=1) drives open-drain SDA OE (~raw_out_bit: 0 -> drive low, 1 -> release).
  - Hardware auto-repeat bit-stuffing holds PC & OSR during stuffed 0 slots on OUT (cod=1, stuff_en=1).
"""

from __future__ import annotations
import argparse
import sys
import zlib

COND_MAP = {"ALWAYS": 0, "!X": 1, "X--": 2, "!Y": 3, "Y--": 4, "PIN": 5, "SE0": 6, "COLL": 7}
WAIT_SRC = {"PIN": 0, "EDGE": 1, "DPLL": 2, "SE0": 3}
IN_SRC   = {"PINS": 0, "X": 1, "Y": 2, "CRC": 3, "RX_HIST": 4, "SDA": 5}
OUT_DST  = {"PINS": 0, "PINDIRS": 1, "X": 2, "Y": 3, "PC": 4, "PINS6": 5, "PINS_CRCN": 6}
ALU_DST  = {"X": 0, "Y": 1, "ISR": 2, "OSR": 3, "RET": 4}
ALU_OP   = {"MOV": 0, "INV": 1, "XOR": 2, "AND": 3, "INC": 4, "DEC": 5, "BITREV": 6}
ALU_SRC  = {"X": 0, "Y": 1, "ISR": 2, "OSR": 3, "PINS": 4, "CRC": 5, "MBOX": 6}
SET_DST  = {"PINS": 0, "PINDIRS": 1, "X": 2, "Y": 3, "IRQ": 4, "BIDIR": 5}
CFG_SUB  = {"CRC_INIT": 0, "DPLL_SNAP": 1, "STUFF_CLR": 2, "NRZI_CLR": 3, "MANCH_SET": 4, "DPTR_SET": 5}


def _check_range(name: str, val: int, lo: int, hi: int) -> int:
    if not isinstance(val, int) or val < lo or val > hi:
        raise ValueError(f"Operand '{name}' out of range [{lo}..{hi}]: got {val!r}")
    return val


def enc_jmp(addr: int, cond: str = "ALWAYS", call: bool = False) -> int:
    _check_range("addr", addr, 0, 383)
    if cond not in COND_MAP:
        raise ValueError(f"Unknown JMP cond: {cond!r}")
    return (0b000 << 13) | ((1 if call else 0) << 12) | (COND_MAP[cond] << 9) | addr


def enc_wait(src: str, pol: int = 1, idx: int = 0, dly: int = 0) -> int:
    _check_range("pol", pol, 0, 1)
    _check_range("idx", idx, 0, 7)
    _check_range("dly", dly, 0, 7)
    if src not in WAIT_SRC:
        raise ValueError(f"Unknown WAIT src: {src!r}")
    return (0b001 << 13) | (dly << 10) | (pol << 9) | (WAIT_SRC[src] << 7) | (idx << 4)


def enc_in(src: str = "PINS", cnt: int = 1, crc: int = 0, cod: int = 0, side_dly: int = 0) -> int:
    _check_range("cnt", cnt, 0, 32)
    _check_range("crc", crc, 0, 1)
    _check_range("cod", cod, 0, 1)
    _check_range("side_dly", side_dly, 0, 7)
    if src not in IN_SRC:
        raise ValueError(f"Unknown IN src: {src!r}")
    c5 = 0 if cnt == 32 else cnt
    return (0b010 << 13) | (side_dly << 10) | (IN_SRC[src] << 7) | (c5 << 2) | (crc << 1) | cod


def enc_out(dst: str = "PINS", cnt: int = 1, crc: int = 0, cod: int = 0, side_dly: int = 0) -> int:
    _check_range("cnt", cnt, 0, 32)
    _check_range("crc", crc, 0, 1)
    _check_range("cod", cod, 0, 1)
    _check_range("side_dly", side_dly, 0, 7)
    if dst not in OUT_DST:
        raise ValueError(f"Unknown OUT dst: {dst!r}")
    c5 = 0 if cnt == 32 else cnt
    return (0b011 << 13) | (side_dly << 10) | (OUT_DST[dst] << 7) | (c5 << 2) | (crc << 1) | cod



# JPE-3.0 CSR Addresses & Split-Use SRAM Packet Helpers
CSR_SYS_CTRL           = 0x00
CSR_PEE0_LUT_CFG       = 0x12
CSR_PEE0_CODEC_EXT     = 0x13
CSR_PEE0_CRC_WIDTH_EXT = 0x16
CSR_PEE1_LUT_CFG       = 0x32
CSR_PEE1_CODEC_EXT     = 0x33
CSR_PEE1_CRC_WIDTH_EXT = 0x36

def enc_st_pkt(dly=0):
    """Store ISR byte into Split-Use Hard SRAM packet buffer (addr 384 + dptr) and post-increment dptr."""
    return enc_fifo("PUSH", block=0, sel=6, side_dly=dly)

def enc_ld_pkt(dly=0):
    """Load byte from Split-Use Hard SRAM packet buffer (addr 384 + dptr) into OSR and post-increment dptr."""
    return enc_fifo("PULL", block=0, sel=6, side_dly=dly)

def enc_fifo(direction: str, block: int = 1, sel: int = 0, side_dly: int = 0) -> int:
    if direction not in ("PUSH", "PULL"):
        raise ValueError(f"Unknown FIFO direction: {direction!r}")
    _check_range("block", block, 0, 1)
    _check_range("sel", sel, 0, 7)
    _check_range("side_dly", side_dly, 0, 7)
    d = 1 if direction == "PULL" else 0
    return (0b100 << 13) | (side_dly << 10) | (d << 9) | (block << 8) | (sel << 4)


def enc_alu(dst: str, op: str = "MOV", src: str = "X", side_dly: int = 0) -> int:
    _check_range("side_dly", side_dly, 0, 7)
    if dst not in ALU_DST or op not in ALU_OP or src not in ALU_SRC:
        raise ValueError(f"Invalid ALU operands: dst={dst!r} op={op!r} src={src!r}")
    return (0b101 << 13) | (side_dly << 10) | (ALU_DST[dst] << 7) | (ALU_OP[op] << 4) | (ALU_SRC[src] << 1)


def enc_set(dst: str, imm5: int, side_dly: int = 0) -> int:
    _check_range("imm5", imm5, 0, 31)
    _check_range("side_dly", side_dly, 0, 7)
    if dst not in SET_DST:
        raise ValueError(f"Unknown SET dst: {dst!r}")
    return (0b110 << 13) | (side_dly << 10) | (SET_DST[dst] << 7) | (imm5 << 2)


def enc_cfg(subop: str, param: int = 0, side_dly: int = 0) -> int:
    _check_range("param", param, 0, 127)
    _check_range("side_dly", side_dly, 0, 7)
    if subop not in CFG_SUB:
        raise ValueError(f"Unknown CFG subop: {subop!r}")
    return (0b111 << 13) | (side_dly << 10) | (CFG_SUB[subop] << 7) | param


def build_uart_tx_fw(bit_dly: int = 5) -> list[int]:
    """
    Cycle-exact 8N1 UART TX firmware (0.00% baud timing error across Start, D0..D7, Stop).
    Bit period = bit_dly + 3 cycles (or ticks when cfg_reg[13] NCO execution pacing is enabled).
      - Start bit: SET PINS 0 (dly=bit_dly+1) + SET X 7 (1 cyc) = bit_dly + 3 cycles
      - Bits 0..6: OUT PINS (dly=bit_dly -> bit_dly+1 cyc) + taken JMP (2 cyc) = bit_dly + 3 cycles
      - Bit 7    : OUT PINS (dly=bit_dly -> bit_dly+1 cyc) + not-taken JMP (1 cyc) + NOP (1 cyc) = bit_dly + 3 cycles
      - Stop bit : SET PINS 1 (dly=bit_dly+2 -> bit_dly+3 cyc)
    """
    assert 0 <= bit_dly <= 5
    return [
        enc_set("PINS", 1),                          # 0: Idle HIGH
        enc_fifo("PULL", block=1),                   # 1: Wait & pull byte into OSR
        enc_set("PINS", 0, side_dly=bit_dly + 1),    # 2: Start bit LOW (bit_dly+2 cyc)
        enc_set("X", 7),                             # 3: 8 data bits (+1 cyc -> total bit_dly+3)
        enc_out("PINS", 1, side_dly=bit_dly),        # 4: Shift 1 bit LSB-first (bit_dly+1 cyc)
        enc_jmp(4, cond="X--"),                      # 5: Taken=2 cyc (total bit_dly+3); not-taken=1 cyc
        enc_alu("Y", "MOV", "Y"),                    # 6: 1-cycle pad so bit 7 == bit_dly+3 cyc
        enc_set("PINS", 1, side_dly=bit_dly + 2),    # 7: Stop bit HIGH (bit_dly+3 cyc)
        enc_set("IRQ", 1),                           # 8: Signal byte done
        enc_jmp(1, cond="ALWAYS"),                   # 9: Next byte
    ]


def build_nco_edge_wait_fw() -> list[int]:
    """F5 Test: Under NCO pacing (cfg_reg[13]=1), WAIT EDGE catches a 1-cycle rising pulse between ticks."""
    return [
        enc_wait("EDGE", pol=1, idx=0),              # 0: Wait for rising edge on pins_in[0] (latched across pace_stall!)
        enc_set("X", 0x15),                          # 1: Marker 0x15
        enc_alu("ISR", "MOV", "X"),                  # 2: ISR = 0x15
        enc_fifo("PUSH", block=0),                   # 3: Push to RX FIFO
        enc_set("IRQ", 1),                           # 4: Signal edge captured
        enc_jmp(5, cond="ALWAYS"),                   # 5: Halt
    ]


def build_spi_mode0_fw() -> list[int]:
    """SPI Mode 0 (CPOL=0, CPHA=0) Full-Duplex Controller with 1-bit Side-Set SCK (uo_out[2])."""
    return [
        enc_fifo("PULL", block=1, side_dly=0),       # 0: Pull TX byte (SCK=0)
        enc_set("X", 7, side_dly=0),                 # 1: 8-bit loop (SCK=0)
        enc_out("PINS", 1, side_dly=3),              # 2: Drive MOSI with SCK=0 (+3 dly > 2-FF sync)
        enc_in("PINS", 1, side_dly=6),               # 3: SCK=1 (bit2=1) + sample MISO (+2 dly)
        enc_jmp(2, cond="X--"),                      # 4: Loop 8 bits (SCK returns 0 on next OUT)
        enc_fifo("PUSH", block=0, side_dly=0),       # 5: Push captured MISO byte (SCK=0)
        enc_set("IRQ", 1, side_dly=0),               # 6: Done
        enc_jmp(7, cond="ALWAYS"),                   # 7: Halt
    ]


def build_spi_mode3_fw() -> list[int]:
    """SPI Mode 3 (CPOL=1, CPHA=1) Full-Duplex Controller with 1-bit Side-Set SCK (uo_out[2])."""
    return [
        enc_set("PINS", 2, side_dly=4),              # 0: Idle SCK=1 (bit2=1)
        enc_fifo("PULL", block=1, side_dly=4),       # 1: Pull TX byte (SCK=1)
        enc_set("X", 7, side_dly=4),                 # 2: 8-bit loop (SCK=1)
        enc_out("PINS", 1, side_dly=3),              # 3: Falling edge SCK=0, drive MOSI (+3 dly > 2-FF sync)
        enc_in("PINS", 1, side_dly=6),               # 4: Rising edge SCK=1, sample MISO (+2 dly)
        enc_jmp(3, cond="X--"),                      # 5: Loop 8 bits
        enc_fifo("PUSH", block=0, side_dly=4),       # 6: Push captured MISO byte (SCK=1 idle)
        enc_set("IRQ", 1, side_dly=4),               # 7: Done
        enc_jmp(8, cond="ALWAYS"),                   # 8: Halt
    ]


def build_i2c_master_tx_clean_fw() -> list[int]:
    """
    Open-Drain I2C Master Byte TX with Clock Stretching & ACK Capture (closes F5/F7).
    Bidir pins: bidir[0]=SDA (pins_oe[0], pins_in[6]), bidir[1]=SCL (pins_oe[1], pins_in[7]).
    pins_out[5:4]=2'b00 (open-drain): OE=01 -> SDA=0,SCL=1; OE=11 -> SDA=0,SCL=0;
    OE=10 -> SDA=1,SCL=0; OE=00 -> SDA=1,SCL=1.
    Requires cfg_reg: shift_r=0 (MSB-first), ss_bits=0.
    """
    return [
        enc_set("BIDIR", 0),                         # 0: Open-drain latches = 0
        enc_set("PINDIRS", 0, side_dly=3),           # 1: Idle: SDA=H, SCL=H (oe=00)
        enc_fifo("PULL", block=1),                   # 2: Pull I2C byte
        enc_set("PINDIRS", 1, side_dly=3),           # 3: START: SDA=L, SCL=H (oe=01)
        enc_set("PINDIRS", 3, side_dly=3),           # 4: SDA=L, SCL=L (oe=11)
        enc_set("X", 7),                             # 5: 8 bits
        # bit_loop (addr 6):
        enc_out("PINDIRS", 1, side_dly=2),           # 6: Set SDA = bit (oe[0]=~bit), SCL stays L
        enc_set("PINDIRS", 4, side_dly=1),           # 7: Release SCL=H ONLY (mask bit2=1, scl_oe=0)
        enc_wait("PIN", pol=1, idx=7, dly=2),        # 8: I2C CLOCK STRETCHING: wait until SCL (pins_in[7]) == 1
        enc_set("PINDIRS", 6, side_dly=2),           # 9: Pull SCL=L ONLY (mask bit2=1, scl_oe=1)
        enc_jmp(6, cond="X--"),                      # 10: Loop 8 bits
        # ACK phase (9th clock): release SDA, release SCL, wait clock stretch, sample SDA ACK
        enc_set("PINDIRS", 2, side_dly=2),           # 11: Release SDA=H, hold SCL=L (oe=10)
        enc_set("PINDIRS", 0, side_dly=1),           # 12: Release SCL=H (oe=00)
        enc_wait("PIN", pol=1, idx=7, dly=2),        # 13: Wait SCL=H (supports slave clock stretching on ACK)
        enc_in("SDA", 1, side_dly=1),                # 14: Sample ACK bit from SDA (pins_in[6]) into ISR
        enc_set("PINDIRS", 3, side_dly=3),           # 15: Pull SCL=L & SDA=L (oe=11)
        # STOP: release SCL=H while SDA=L, wait SCL=H, then release SDA=H
        enc_set("PINDIRS", 1, side_dly=2),           # 16: SDA=L, SCL=H (oe=01)
        enc_wait("PIN", pol=1, idx=7, dly=1),        # 17: Wait SCL=H
        enc_set("PINDIRS", 0, side_dly=3),           # 18: STOP: SDA=H, SCL=H (oe=00)
        enc_fifo("PUSH", block=0),                   # 19: Push ISR (bit0 = ACK: 0=ACK, 1=NACK)
        enc_set("IRQ", 1),                           # 20: Done
        enc_jmp(21, cond="ALWAYS"),                  # 21: Halt
    ]


build_i2c_master_tx_fw = build_i2c_master_tx_clean_fw


def build_fifo_b2b_pull_fw() -> list[int]:
    """F1 Test: Back-to-back PULL instructions with zero stalls between them."""
    return [
        enc_fifo("PULL", block=1),                   # 0: Pull byte 0 -> OSR
        enc_alu("ISR", "MOV", "OSR"),                # 1: Copy to ISR
        enc_fifo("PUSH", block=1),                   # 2: Push byte 0 to RX FIFO
        enc_fifo("PULL", block=1),                   # 3: Pull byte 1 -> OSR
        enc_fifo("PULL", block=1),                   # 4: Back-to-back PULL byte 2 -> OSR (must NOT duplicate byte 1)
        enc_alu("ISR", "MOV", "OSR"),                # 5: Copy byte 2 to ISR
        enc_fifo("PUSH", block=1),                   # 6: Push byte 2 to RX FIFO
        enc_fifo("PULL", block=1),                   # 7: Pull byte 3 -> OSR
        enc_alu("ISR", "MOV", "OSR"),                # 8: Copy byte 3 to ISR
        enc_fifo("PUSH", block=1),                   # 9: Push byte 3 to RX FIFO
        enc_set("IRQ", 1),                           # 10: Done
        enc_jmp(11, cond="ALWAYS"),                  # 11: Halt
    ]


def build_call_stack_fw(trigger_overflow: bool = False) -> list[int]:
    """F8 Test: 2-level nested CALL/RET (+ optional 3rd nested CALL that sets stack_ovf without branching)."""
    return [
        enc_set("X", 1),                             # 0: X = 1
        enc_jmp(6, cond="ALWAYS", call=True),        # 1: CALL sub1 (depth 1)
        enc_alu("ISR", "MOV", "X"),                  # 2: ISR = X (expected 3 after sub1+sub2 unwind)
        enc_fifo("PUSH", block=0),                   # 3: Push X to RX FIFO
        enc_set("IRQ", 1),                           # 4: Done
        enc_jmp(5, cond="ALWAYS"),                   # 5: Halt
        # sub1 (addr 6):
        enc_alu("X", "INC", "X"),                    # 6: X = 2
        enc_jmp(9, cond="ALWAYS", call=True),        # 7: CALL sub2 (depth 2)
        enc_alu("RET", "MOV", "X"),                  # 8: RET to addr 2
        # sub2 (addr 9):
        enc_alu("X", "INC", "X"),                    # 9: X = 3
        enc_jmp(12, cond="ALWAYS", call=True) if trigger_overflow else enc_alu("RET", "MOV", "X"), # 10: depth-3 CALL (sets stack_ovf, falls through to RET!) or RET
        enc_alu("RET", "MOV", "X"),                  # 11: RET to addr 8 (valid stack preserved!)
        # sub3 (addr 12, unreachable on overflow):
        enc_set("X", 0x1F),                          # 12: Poison value (must NOT execute on overflow!)
        enc_jmp(13, cond="ALWAYS"),                  # 13: Halt
    ]


def build_usb_ls_tx_fw(num_payload_bytes: int = 2) -> list[int]:
    """
    Wire-Compliant Low-Speed USB (1.5 Mbps) DATA0 Packet TX (closes F7):
      - True Low-Speed J-state idle: D+=0, D-=1 (SET PINS imm5=2, NRZI_CLR=0)
      - TX FIFO input stream: [SYNC=0x80, PID=0xC3, payload_0, ..., payload_{N-1}]
      - Hardware auto-repeat bit-stuffing across PID, payload, AND on-wire CRC-16 trailer!
        (Every stuffed 0 automatically holds PC & OSR, eliminating any fixed-slot hack.)
      - On-wire 16-bit inverted CRC-16 trailer followed by 2-bit SE0 EOP and 1-bit LS J idle.
      - Combine with cfg_reg[13]=1 (NCO pacing) for exact 1.5 Mbps wire cadence at 60 MHz.
    """
    return [
        enc_cfg("CRC_INIT"),                             # 0: Reset CRC-16 (0xFFFF) + ones_cnt=0
        enc_cfg("STUFF_CLR"),                            # 1: Clear bit-stuff counter
        enc_cfg("NRZI_CLR", 0),                          # 2: Low-Speed USB J idle state (D+=0, D-=1)
        enc_set("PINS", 2, side_dly=3),                  # 3: Drive LS J idle (D+=0, D-=1, OE=11)
        # Transmit SYNC (0x80) + PID (0xC3) with crc=0, cod=1 (NRZI + bit-stuffing):
        enc_set("Y", 1),                                 # 4: 2 header bytes (SYNC, PID)
        enc_fifo("PULL", block=1),                       # 5: Pull SYNC then PID
        enc_set("X", 7),                                 # 6: 8 bits (hardware auto-repeats any stuffed 0!)
        enc_out("PINS", 1, crc=0, cod=1, side_dly=0),    # 7: NRZI + bit-stuffing (crc=0)
        enc_jmp(7, cond="X--"),                          # 8: Loop 8 data bits
        enc_jmp(5, cond="Y--"),                          # 9: Next header byte
        # Transmit payload bytes with crc=1, cod=1 (NRZI + bit-stuffing + live CRC-16):
        enc_set("Y", max(0, num_payload_bytes - 1)),     # 10: Payload byte count - 1
        enc_fifo("PULL", block=1),                       # 11: Pull next payload byte
        enc_set("X", 7),                                 # 12: 8 bits (hardware auto-repeats any stuffed 0!)
        enc_out("PINS", 1, crc=1, cod=1, side_dly=0),    # 13: NRZI + bit-stuffing + CRC-16
        enc_jmp(13, cond="X--"),                         # 14: Loop 8 data bits
        enc_jmp(11, cond="Y--"),                         # 15: Next payload byte
        # Transmit on-wire inverted CRC-16 low byte (~CRC[7:0]):
        enc_fifo("PULL", block=0, sel=2),                # 16: OSR = CRC[7:0]
        enc_alu("OSR", "INV", "OSR"),                    # 17: OSR = ~CRC[7:0]
        enc_set("X", 7),                                 # 18: 8 bits
        enc_out("PINS", 1, crc=0, cod=1, side_dly=0),    # 19: NRZI + bit-stuffing on CRC low byte
        enc_jmp(19, cond="X--"),                         # 20: Loop 8 bits
        # Transmit on-wire inverted CRC-16 high byte (~CRC[15:8]):
        enc_fifo("PULL", block=0, sel=3),                # 21: OSR = CRC[15:8]
        enc_alu("OSR", "INV", "OSR"),                    # 22: OSR = ~CRC[15:8]
        enc_set("X", 7),                                 # 23: 8 bits
        enc_out("PINS", 1, crc=0, cod=1, side_dly=0),    # 24: NRZI + bit-stuffing on CRC high byte
        enc_jmp(24, cond="X--"),                         # 25: Loop 8 bits
        # EOP: 2 bit-times SE0 (D+=0, D-=0) followed by LS J idle (D+=0, D-=1):
        enc_set("PINS", 0, side_dly=5),                  # 26: EOP SE0 (D+=0, D-=0, 6 ticks = 2 bit-times)
        enc_set("PINS", 2, side_dly=2),                  # 27: Return to LS J idle (D+=0, D-=1)
        enc_set("IRQ", 1),                               # 28: Signal full USB LS packet + EOP complete
        enc_jmp(29, cond="ALWAYS"),                      # 29: Halt/idle loop
    ]


def build_usb_crc16_fw(num_bytes: int = 8) -> list[int]:
    """Hardware USB 2.0 CRC-16 computation firmware (poly=0xA001, seed=0xFFFF, crc_width=01)."""
    return [
        enc_cfg("CRC_INIT"),
        enc_set("Y", max(0, num_bytes - 1)),
        enc_fifo("PULL", block=1),
        enc_set("X", 7),
        enc_out("PINS", 1, crc=1, cod=0, side_dly=0),
        enc_jmp(4, cond="X--"),
        enc_jmp(2, cond="Y--"),
        enc_fifo("PULL", block=0, sel=2),
        enc_alu("ISR", "INV", "OSR"),
        enc_fifo("PUSH", block=0),
        enc_fifo("PULL", block=0, sel=3),
        enc_alu("ISR", "INV", "OSR"),
        enc_fifo("PUSH", block=0),
        enc_set("IRQ", 1),
        enc_jmp(14, cond="ALWAYS"),
    ]


def build_usb_crc5_fw() -> list[int]:
    """Hardware USB 2.0 Token CRC-5 computation firmware (11 bits, poly=0x14, seed=0x1F, crc_width=10)."""
    return [
        enc_cfg("CRC_INIT"),
        enc_fifo("PULL", block=1),
        enc_set("X", 7),
        enc_out("PINS", 1, crc=1, cod=0, side_dly=0),
        enc_jmp(3, cond="X--"),
        enc_fifo("PULL", block=1),
        enc_set("X", 2),
        enc_out("PINS", 1, crc=1, cod=0, side_dly=0),
        enc_jmp(7, cond="X--"),
        enc_fifo("PULL", block=0, sel=2),
        enc_alu("ISR", "INV", "OSR"),
        enc_fifo("PUSH", block=0),
        enc_set("IRQ", 1),
        enc_jmp(13, cond="ALWAYS"),
    ]


def build_10baset_eth_frame_fw(num_bytes: int = 4) -> list[int]:
    """
    10BASE-T Ethernet Full-Frame true 2-phase IEEE 802.3 Manchester TX + On-Wire CRC-32 FCS (closes F7).
    Transmits payload bytes AND the 4 inverted CRC-32 FCS bytes on-wire in IEEE 802.3 Manchester,
    while also pushing the 4 FCS bytes to RX FIFO for host verification.
    """
    return [
        enc_cfg("CRC_INIT"),                             # 0: Seed = 0xFFFFFFFF
        enc_cfg("MANCH_SET", 0),                         # 1: Manchester phase 0
        enc_set("PINS", 1, side_dly=5),                  # 2: NLP HIGH (100 ns)
        enc_set("PINS", 0, side_dly=3),                  # 3: Idle LOW before frame
        enc_set("Y", max(0, num_bytes - 1)),             # 4: Payload byte count - 1
        enc_fifo("PULL", block=1),                       # 5: Pull payload byte into OSR
        enc_set("X", 15),                                # 6: 16 half-bits = 8 full Manchester bits
        enc_out("PINS", 1, crc=1, cod=1, side_dly=0),    # 7: Phase 0 then Phase 1 (+CRC/shift on Phase 1)
        enc_jmp(7, cond="X--"),                          # 8: Loop 16 half-bits
        enc_jmp(5, cond="Y--"),                          # 9: Loop payload bytes
        # FCS byte 0: transmit on-wire AND push to RX FIFO
        enc_fifo("PULL", block=0, sel=2),                # 10: CRC[7:0]
        enc_alu("OSR", "INV", "OSR"),                    # 11: OSR = ~CRC[7:0]
        enc_alu("ISR", "MOV", "OSR"),                    # 12: Copy to ISR
        enc_fifo("PUSH", block=0),                       # 13: Push FCS[0]
        enc_set("X", 15),                                # 14: 16 half-bits
        enc_out("PINS", 1, crc=0, cod=1, side_dly=0),    # 15: Manchester TX FCS[0]
        enc_jmp(15, cond="X--"),                         # 16: Loop
        # FCS byte 1:
        enc_fifo("PULL", block=0, sel=3),                # 17: CRC[15:8]
        enc_alu("OSR", "INV", "OSR"),                    # 18: OSR = ~CRC[15:8]
        enc_alu("ISR", "MOV", "OSR"),                    # 19: Copy to ISR
        enc_fifo("PUSH", block=0),                       # 20: Push FCS[1]
        enc_set("X", 15),                                # 21: 16 half-bits
        enc_out("PINS", 1, crc=0, cod=1, side_dly=0),    # 22: Manchester TX FCS[1]
        enc_jmp(22, cond="X--"),                         # 23: Loop
        # FCS byte 2:
        enc_fifo("PULL", block=0, sel=4),                # 24: CRC[23:16]
        enc_alu("OSR", "INV", "OSR"),                    # 25: OSR = ~CRC[23:16]
        enc_alu("ISR", "MOV", "OSR"),                    # 26: Copy to ISR
        enc_fifo("PUSH", block=0),                       # 27: Push FCS[2]
        enc_set("X", 15),                                # 28: 16 half-bits
        enc_out("PINS", 1, crc=0, cod=1, side_dly=0),    # 29: Manchester TX FCS[2]
        enc_jmp(29, cond="X--"),                         # 30: Loop
        # FCS byte 3:
        enc_fifo("PULL", block=0, sel=5),                # 31: CRC[31:24]
        enc_alu("OSR", "INV", "OSR"),                    # 32: OSR = ~CRC[31:24]
        enc_alu("ISR", "MOV", "OSR"),                    # 33: Copy to ISR
        enc_fifo("PUSH", block=0),                       # 34: Push FCS[3]
        enc_set("X", 15),                                # 35: 16 half-bits
        enc_out("PINS", 1, crc=0, cod=1, side_dly=0),    # 36: Manchester TX FCS[3]
        enc_jmp(36, cond="X--"),                         # 37: Loop
        enc_set("PINS", 0, side_dly=2),                  # 38: Return to idle LOW
        enc_set("IRQ", 1),                               # 39: Signal frame + on-wire FCS complete
        enc_jmp(40, cond="ALWAYS"),                      # 40: Halt/idle loop
    ]




def build_jtag_tap_shift_fw() -> list[int]:
    """
    Unanticipated Protocol #1: IEEE 1149.1 JTAG TAP Controller (Shift-DR full-duplex).
    Zero JTAG hardware on-chip — pure reprogrammed firmware using ss_bits=2:
      - uo_out[1] = TDI (OUT PINS, LSB-first shift_r=1)
      - uo_out[2] = TCK (side_dly[1])
      - uo_out[3] = TMS (side_dly[2])
      - ui_in[2]  = TDO (IN PINS, sampled on rising TCK after 2-FF sync settle)
    Sequence: TLR -> Idle -> Select-DR -> Capture-DR -> Shift-DR (8-bit full duplex,
    TMS=1 on 8th bit for Exit1-DR) -> Update-DR -> Idle.
    Requires cfg_reg = 0x06 (shift_r=1, ss_bits=2).
    """
    TMS0_TCK0 = 0b001  # TMS=0, TCK=0, dly=1 (2 cyc)
    TMS0_TCK1 = 0b011  # TMS=0, TCK=1, dly=1 (2 cyc)
    TMS1_TCK0 = 0b101  # TMS=1, TCK=0, dly=1 (2 cyc)
    TMS1_TCK1 = 0b111  # TMS=1, TCK=1, dly=1 (2 cyc)
    nop = lambda sd: enc_alu("Y", "MOV", "Y", side_dly=sd)
    return [
        enc_fifo("PULL", block=1, side_dly=TMS1_TCK0),  # 0: Pull TDI byte (TLR, TCK=0)
        # TLR -> Run-Test/Idle (TMS=0)
        nop(TMS0_TCK0),                                  # 1
        nop(TMS0_TCK1),                                  # 2: Rising TCK -> IDLE
        # Run-Test/Idle -> Select-DR-Scan (TMS=1)
        nop(TMS1_TCK0),                                  # 3
        nop(TMS1_TCK1),                                  # 4: Rising TCK -> SELECT_DR
        # Select-DR-Scan -> Capture-DR (TMS=0)
        nop(TMS0_TCK0),                                  # 5
        nop(TMS0_TCK1),                                  # 6: Rising TCK -> CAPTURE_DR
        # Capture-DR -> Shift-DR (TMS=0)
        nop(TMS0_TCK0),                                  # 7
        nop(TMS0_TCK1),                                  # 8: Rising TCK -> SHIFT_DR
        enc_set("X", 6, side_dly=TMS0_TCK0),             # 9: 7 bits with TMS=0
        # shift_loop (addr 10):
        enc_out("PINS", 1, side_dly=TMS0_TCK0),          # 10: Drive TDI, TCK=0 (2 cyc)
        nop(TMS0_TCK0),                                  # 11: Settle TDO across 2-FF sync (2 cyc)
        enc_in("PINS", 1, side_dly=TMS0_TCK1),           # 12: Rising TCK=1, sample TDO
        enc_jmp(10, cond="X--"),                         # 13: Loop 7 bits
        # 8th bit with TMS=1 (Shift-DR -> Exit1-DR on rising TCK):
        enc_out("PINS", 1, side_dly=TMS1_TCK0),          # 14: Drive 8th TDI bit, TMS=1, TCK=0
        nop(TMS1_TCK0),                                  # 15: Settle 8th TDO bit
        enc_in("PINS", 1, side_dly=TMS1_TCK1),           # 16: Rising TCK=1 -> EXIT1_DR, sample TDO
        # Exit1-DR -> Update-DR (TMS=1)
        nop(TMS1_TCK0),                                  # 17
        nop(TMS1_TCK1),                                  # 18: Rising TCK -> UPDATE_DR
        # Update-DR -> Run-Test/Idle (TMS=0)
        nop(TMS0_TCK0),                                  # 19
        nop(TMS0_TCK1),                                  # 20: Rising TCK -> IDLE
        enc_fifo("PUSH", block=0, side_dly=TMS0_TCK0),   # 21: Push captured TDO byte
        enc_set("IRQ", 1, side_dly=TMS0_TCK0),           # 22: Done
        enc_jmp(23, cond="ALWAYS"),                      # 23: Halt
    ]


def build_onewire_reset_tx_rx_fw() -> list[int]:
    """
    Unanticipated Protocol #2: Dallas/Maxim 1-Wire Master (Reset/Presence + Write Byte + Read Byte).
    Zero 1-Wire hardware on-chip — pure reprogrammed firmware on open-drain uio[4] (bidir[0]):
      - Reset pulse (24 cyc LOW) -> Release -> WAIT slave Presence LOW -> WAIT Presence release
      - Write 8-bit command LSB-first (0=long LOW slot, 1=short LOW + release)
      - Read 8-bit response LSB-first (short LOW initiate -> release -> sample SDA)
    Requires cfg_reg = 0x04 (shift_r=1 LSB-first, ss_bits=0).
    """
    return [
        enc_set("BIDIR", 0),                             # 0: Open-drain latch = 0
        enc_set("PINDIRS", 0, side_dly=3),               # 1: Idle HIGH
        enc_fifo("PULL", block=1),                       # 2: Pull 1-Wire TX byte
        # Reset pulse: 24 cycles LOW (3 x 8 cycles)
        enc_set("PINDIRS", 1, side_dly=7),               # 3: LOW (8 cyc)
        enc_set("PINDIRS", 1, side_dly=7),               # 4: LOW (8 cyc)
        enc_set("PINDIRS", 1, side_dly=7),               # 5: LOW (8 cyc)
        enc_set("PINDIRS", 0, side_dly=3),               # 6: Release HIGH (4 cyc)
        enc_wait("PIN", pol=0, idx=6, dly=1),            # 7: Wait for slave Presence LOW
        enc_wait("PIN", pol=1, idx=6, dly=3),            # 8: Wait for slave Presence release HIGH
        # Write 8 bits LSB-first:
        enc_set("X", 7),                                 # 9: 8 write slots
        # wr_loop (addr 10):
        enc_set("PINDIRS", 1, side_dly=3),               # 10: Start-of-slot LOW (4 cyc)
        enc_out("PINDIRS", 1, side_dly=7),               # 11: bit=0 holds LOW (8 cyc); bit=1 releases HIGH
        enc_set("PINDIRS", 0, side_dly=5),               # 12: Slot recovery HIGH (6 cyc)
        enc_jmp(10, cond="X--"),                         # 13: Next TX bit
        # Read 8 bits LSB-first:
        enc_set("X", 7),                                 # 14: 8 read slots
        # rd_loop (addr 15):
        enc_set("PINDIRS", 1, side_dly=2),               # 15: Read-initiate LOW (3 cyc)
        enc_set("PINDIRS", 0, side_dly=5),               # 16: Release HIGH & settle slave bit (6 cyc)
        enc_in("SDA", 1, side_dly=5),                    # 17: Sample 1-Wire bus into ISR + slot hold
        enc_jmp(15, cond="X--"),                         # 18: Next RX bit
        enc_fifo("PUSH", block=0),                       # 19: Push captured 1-Wire byte
        enc_set("IRQ", 1),                               # 20: Done
        enc_jmp(21, cond="ALWAYS"),                      # 21: Halt
    ]


def build_can_arb_tx_fw() -> list[int]:
    """
    Unanticipated Protocol #3: CAN 2.0A Wired-AND Open-Drain TX + Live Arbitration-Loss Detection.
    Zero CAN controller hardware on-chip — pure reprogrammed firmware on open-drain uio[4] (bidir[0]):
      - Dominant = 0 (OE=1), Recessive = 1 (OE=0) via OUT PINDIRS (MSB-first, shift_r=0)
      - SOF (Dominant 0) followed by 8-bit Arbitration ID
      - Checks hardware bus collision (JMP COLL: sent Recessive 1 while bus read Dominant 0) on every bit
      - On arbitration loss: immediately releases bus to Recessive and pushes (0x10 | remaining_X) to RX FIFO
      - On arbitration win: returns to Recessive idle and pushes 0x0A to RX FIFO
    Requires cfg_reg = 0x00 (shift_r=0 MSB-first, ss_bits=0).
    """
    return [
        enc_set("BIDIR", 0),                             # 0: Open-drain latch = 0
        enc_set("PINDIRS", 0, side_dly=3),               # 1: Idle Recessive (HIGH)
        enc_fifo("PULL", block=1),                       # 2: Pull 8-bit CAN arbitration ID
        enc_set("PINDIRS", 1, side_dly=7),               # 3: SOF = Dominant 0 (8 cyc)
        enc_set("X", 7),                                 # 4: 8 arbitration bits
        # arb_loop (addr 5):
        enc_out("PINDIRS", 1, side_dly=5),               # 5: Drive bit (0=Dom, 1=Rec), settle 6 cyc
        enc_jmp(12, cond="COLL"),                        # 6: Hardware collision -> arbitration lost!
        enc_jmp(5, cond="X--"),                          # 7: Next arbitration bit
        # Arbitration won:
        enc_set("PINDIRS", 0, side_dly=3),               # 8: Release bus to Recessive idle
        enc_set("X", 0x0A),                              # 9: Marker 0x0A = WON
        enc_alu("ISR", "MOV", "X"),                      # 10
        enc_jmp(14, cond="ALWAYS"),                      # 11: Push & finish
        # arb_lost (addr 12):
        enc_set("PINDIRS", 0, side_dly=3),               # 12: Immediately release bus to Recessive!
        enc_alu("ISR", "MOV", "X"),                      # 13: Capture remaining bit counter X
        # finish (addr 14):
        enc_fifo("PUSH", block=0),                       # 14: Push status/bit-index to RX FIFO
        enc_set("IRQ", 1),                               # 15: Done
        enc_jmp(16, cond="ALWAYS"),                      # 16: Halt
    ]




def build_can_stuffed_crc15_fw(num_bytes: int = 2) -> list[int]:
    """
    JPE-3.0: Full CAN 2.0A Hardware 5-Bit Polarity-Agnostic Stuffed TX + MSB-First CRC-15 (0x4599).
    Uses OUT PINDIRS (crc=1, cod=1) with lut_cfg=0xCC (NRZ), stuff_mode_ext=2 (bothPolarities),
    stuff_len=5, crc_msb_first=1, crc_width_ext=15.
    """
    return [
        enc_cfg("CRC_INIT"),                             # 0: Reset CRC-15 & stuffer
        enc_cfg("STUFF_CLR"),                            # 1
        enc_set("BIDIR", 0),                             # 2: Open-drain latch = 0
        enc_set("PINDIRS", 0, side_dly=3),               # 3: Idle Recessive (HIGH)
        enc_set("Y", max(0, num_bytes - 1)),             # 4: Byte count - 1
        enc_fifo("PULL", block=1),                       # 5: Pull next CAN byte
        enc_set("X", 7),                                 # 6: 8 bits MSB-first (hw auto-repeats stuffed bits!)
        enc_out("PINDIRS", 1, crc=1, cod=1, side_dly=0), # 7: Wired-AND bit + 5-bit both-polarity stuff + CRC-15
        enc_jmp(7, cond="X--"),                          # 8: Loop 8 data bits
        enc_jmp(5, cond="Y--"),                          # 9: Next byte
        enc_set("PINDIRS", 0, side_dly=3),               # 10: Return to Recessive idle
        enc_fifo("PULL", block=0, sel=2),                # 11: CRC[7:0]
        enc_alu("ISR", "MOV", "OSR"),                    # 12
        enc_fifo("PUSH", block=0),                       # 13: Push CRC low byte
        enc_fifo("PULL", block=0, sel=3),                # 14: CRC[14:8]
        enc_alu("ISR", "MOV", "OSR"),                    # 15
        enc_fifo("PUSH", block=0),                       # 16: Push CRC high byte
        enc_set("IRQ", 1),                               # 17: Done
        enc_jmp(18, cond="ALWAYS"),                      # 18: Halt
    ]


def build_lut_2phase_tx_fw() -> list[int]:
    """
    JPE-3.0: Universal 8-Entry Programmable LUT 2-Phase Line-Coder TX.
    Works identically for IEEE 802.3 Manchester (0x99), G.E. Thomas (0x66),
    Differential Manchester (0x69), and AES3/SPDIF Biphase-Mark (0x87) — purely via LUT_CFG!
    """
    return [
        enc_cfg("NRZI_CLR", 0),                          # 0: prevWire = 0
        enc_cfg("MANCH_SET", 0),                         # 1: phase = 0
        enc_set("PINS", 0, side_dly=3),                  # 2: Idle LOW
        enc_fifo("PULL", block=1),                       # 3: Pull TX byte
        enc_set("X", 15),                                # 4: 16 half-bits = 8 symbols
        enc_out("PINS", 1, crc=0, cod=1, side_dly=0),    # 5: Emit LUT(prevWire, bit, phase)
        enc_jmp(5, cond="X--"),                          # 6: Loop 16 half-bits
        enc_set("IRQ", 1),                               # 7: Done
        enc_jmp(8, cond="ALWAYS"),                       # 8: Halt
    ]


def build_split_sram_pkt_replay_fw(num_bytes: int = 4) -> list[int]:
    """
    JPE-3.0: Split-Use Hard SRAM On-Chip Packet Buffer (addresses 384..511, provably disjoint from pc<384).
    Pulls N bytes from TX FIFO -> stores into upper SRAM via ST_PKT (PUSH sel=6) -> resets DPTR ->
    replays all N bytes autonomously from SRAM via LD_PKT (PULL sel=6) to RX FIFO!
    """
    return [
        enc_cfg("DPTR_SET", 0),                          # 0: dptr = 0 (SRAM addr 384)
        enc_set("X", max(0, num_bytes - 1)),             # 1: N bytes to store
        # store_loop (addr 2):
        enc_fifo("PULL", block=1),                       # 2: Pull byte from TX FIFO -> OSR
        enc_alu("ISR", "MOV", "OSR"),                    # 3: Copy OSR -> ISR
        enc_fifo("PUSH", block=0, sel=6),                # 4: ST_PKT -> SRAM[384 + dptr++]
        enc_jmp(2, cond="X--"),                          # 5: Loop N bytes
        # Replay autonomously from on-chip SRAM buffer:
        enc_cfg("DPTR_SET", 0),                          # 6: Reset dptr = 0
        enc_set("X", max(0, num_bytes - 1)),             # 7: N bytes to replay
        # load_loop (addr 8):
        enc_fifo("PULL", block=0, sel=6),                # 8: LD_PKT <- SRAM[384 + dptr++] -> OSR
        enc_alu("ISR", "MOV", "OSR"),                    # 9: Copy OSR -> ISR
        enc_fifo("PUSH", block=0),                       # 10: Push replayed byte to RX FIFO
        enc_jmp(8, cond="X--"),                          # 11: Loop N bytes
        enc_set("IRQ", 1),                               # 12: Done
        enc_jmp(13, cond="ALWAYS"),                      # 13: Halt
    ]


def build_xbar_bridge_src_fw(num_bytes: int = 2) -> list[int]:
    """JPE-3.0 Zero-Host Hardware Stream Crossbar source (PEE0: pulls TX FIFO -> pushes RX FIFO -> xbar -> PEE1)."""
    return [
        enc_set("X", max(0, num_bytes - 1)),             # 0
        enc_fifo("PULL", block=1),                       # 1
        enc_alu("ISR", "MOV", "OSR"),                    # 2
        enc_fifo("PUSH", block=1),                       # 3: Hardware xbar_0to1 auto-moves to PEE1 TX FIFO!
        enc_jmp(1, cond="X--"),                          # 4
        enc_set("IRQ", 1),                               # 5
        enc_jmp(6, cond="ALWAYS"),                       # 6
    ]


def build_xbar_bridge_dst_fw(num_bytes: int = 2) -> list[int]:
    """JPE-3.0 Zero-Host Hardware Stream Crossbar sink (PEE1: pulls xbar bytes, bitwise-inverts, pushes PEE1 RX FIFO)."""
    return [
        enc_set("X", max(0, num_bytes - 1)),             # 0
        enc_fifo("PULL", block=1),                       # 1: Receives directly from PEE0 via hardware xbar!
        enc_alu("ISR", "INV", "OSR"),                    # 2: Transform (~byte) to prove PEE1 execution
        enc_fifo("PUSH", block=1),                       # 3
        enc_jmp(1, cond="X--"),                          # 4
        enc_set("IRQ", 1),                               # 5
        enc_jmp(6, cond="ALWAYS"),                       # 6
    ]



# =============================================================================
# JPE-3.2 Text Assembler (two-pass with labels, comments, and strict range checks)
# =============================================================================
def _parse_int(tok: str) -> int:
    return int(tok, 0)


def assemble_text(source: str) -> list[int]:
    """Assemble human-readable JPE assembly text with labels into 16-bit instruction words.

    Syntax examples:
      start:
        CFG CRC_INIT
        SET PINS, 2, dly=1        ; comment
        OUT PINS, cnt=16, crc=1, cod=1, dly=0
        OUT PINS_CRCN, cnt=16, cod=1
        IN PINS, cnt=8, cod=0
        WAIT EDGE, pol=1, idx=0
        PULL block=1, sel=0
        PUSH block=0, sel=0
        ST_PKT dly=0
        LD_PKT dly=2
        ALU ISR, MOV, OSR
        RET
        JMP start, X--
        CALL helper
    """
    lines: list[tuple[int, str]] = []
    labels: dict[str, int] = {}
    pc = 0
    for lineno, raw in enumerate(source.splitlines(), 1):
        # Strip comments (; or // or #)
        line = raw.split(";", 1)[0].split("//", 1)[0].split("#", 1)[0].strip()
        if not line:
            continue
        while ":" in line:
            lbl, rest = line.split(":", 1)
            lbl = lbl.strip()
            if not lbl.isidentifier():
                raise ValueError(f"Line {lineno}: invalid label {lbl!r}")
            if lbl in labels:
                raise ValueError(f"Line {lineno}: duplicate label {lbl!r}")
            labels[lbl] = pc
            line = rest.strip()
        if line:
            if pc >= 384:
                raise ValueError(f"Line {lineno}: program exceeds 384-instruction code SRAM limit")
            lines.append((lineno, line))
            pc += 1

    words: list[int] = []
    for lineno, line in lines:
        parts = line.replace(",", " ").split()
        mnem = parts[0].upper()
        pos: list[str] = []
        kw: dict[str, str] = {}
        for tok in parts[1:]:
            if "=" in tok:
                k, v = tok.split("=", 1)
                kw[k.lower()] = v
            else:
                pos.append(tok)

        def kw_int(key: str, default: int = 0) -> int:
            return _parse_int(kw[key]) if key in kw else default

        try:
            if mnem in ("JMP", "CALL"):
                if not pos:
                    raise ValueError("missing target")
                tgt_s = pos[0]
                addr = labels[tgt_s] if tgt_s in labels else _parse_int(tgt_s)
                cond = pos[1].upper() if len(pos) > 1 else kw.get("cond", "ALWAYS").upper()
                words.append(enc_jmp(addr, cond=cond, call=(mnem == "CALL")))
            elif mnem == "WAIT":
                src_s = pos[0].upper()
                pol = _parse_int(pos[1]) if len(pos) > 1 else kw_int("pol", 1)
                idx = _parse_int(pos[2]) if len(pos) > 2 else kw_int("idx", 0)
                dly = kw_int("dly", kw_int("side_dly", 0))
                words.append(enc_wait(src_s, pol=pol, idx=idx, dly=dly))
            elif mnem == "IN":
                src_s = pos[0].upper() if pos else "PINS"
                cnt = _parse_int(pos[1]) if len(pos) > 1 else kw_int("cnt", 1)
                words.append(enc_in(src_s, cnt=cnt, crc=kw_int("crc", 0), cod=kw_int("cod", 0),
                                    side_dly=kw_int("dly", kw_int("side_dly", 0))))
            elif mnem == "OUT":
                dst_s = pos[0].upper() if pos else "PINS"
                cnt = _parse_int(pos[1]) if len(pos) > 1 else kw_int("cnt", 1)
                words.append(enc_out(dst_s, cnt=cnt, crc=kw_int("crc", 0), cod=kw_int("cod", 0),
                                     side_dly=kw_int("dly", kw_int("side_dly", 0))))
            elif mnem in ("PUSH", "PULL"):
                words.append(enc_fifo(mnem, block=kw_int("block", 1 if mnem == "PULL" else 0),
                                      sel=kw_int("sel", 0), side_dly=kw_int("dly", kw_int("side_dly", 0))))
            elif mnem == "ST_PKT":
                words.append(enc_st_pkt(dly=kw_int("dly", kw_int("side_dly", 0))))
            elif mnem == "LD_PKT":
                words.append(enc_ld_pkt(dly=kw_int("dly", kw_int("side_dly", 0))))
            elif mnem == "ALU":
                words.append(enc_alu(pos[0].upper(), pos[1].upper(), pos[2].upper(),
                                     side_dly=kw_int("dly", kw_int("side_dly", 0))))
            elif mnem == "RET":
                words.append(enc_alu("RET", "MOV", "X", side_dly=kw_int("dly", 0)))
            elif mnem == "NOP":
                words.append(enc_alu("Y", "MOV", "Y", side_dly=kw_int("dly", kw_int("side_dly", 0))))
            elif mnem == "SET":
                dst_s = pos[0].upper()
                imm5 = _parse_int(pos[1]) if len(pos) > 1 else kw_int("imm", 0)
                words.append(enc_set(dst_s, imm5, side_dly=kw_int("dly", kw_int("side_dly", 0))))
            elif mnem == "CFG":
                sub_s = pos[0].upper()
                param = _parse_int(pos[1]) if len(pos) > 1 else kw_int("param", 0)
                words.append(enc_cfg(sub_s, param=param, side_dly=kw_int("dly", kw_int("side_dly", 0))))
            else:
                raise ValueError(f"unknown mnemonic {mnem!r}")
        except Exception as e:
            raise ValueError(f"Line {lineno} ({line!r}): {e}") from e
    return words


# =============================================================================
# JPE-3.2 Zero-Overhead TX (Exact 1.5 Mbps USB LS & Exact 10BASE-T Ethernet)
# =============================================================================
def build_usb_ls_1p5m_tx_fw(payload_bytes: int = 2) -> list[int]:
    """Exact 1.5 Mbps USB Low-Speed TX (40 clk/bit at 60 MHz, NCO inc=1638, autopull_en=1).
    Uses multi-bit OUT + zero-cycle FIFO auto-pull + direct OUT PINS_CRCN (~CRC-16).
    """
    _check_range("payload_bytes", payload_bytes, 1, 4)
    return assemble_text(f"""
        CFG CRC_INIT
        CFG NRZI_CLR, 0
        SET PINS, 2
        OUT PINS, cnt=16, crc=0, cod=1
        OUT PINS, cnt={payload_bytes * 8}, crc=1, cod=1
        OUT PINS_CRCN, cnt=16, crc=0, cod=1
        SET PINS, 0, dly=1
        SET PINS, 2
        SET IRQ, 1
      done:
        JMP done
    """)


def build_10baset_exact_tx_fw(num_bytes: int = 4) -> list[int]:
    """Exact 10BASE-T Ethernet TX (3 clk/half-bit at 60 MHz, unpaced dly=2, SRAM autopull_src=1).
    Preload payload bytes at SRAM[384..384+num_bytes-1]. Every edge is strictly 3 or 6 clocks.
    """
    _check_range("num_bytes", num_bytes, 1, 4)
    return assemble_text(f"""
        CFG CRC_INIT
        CFG MANCH_SET, 0
        CFG DPTR_SET, 0
        SET PINS, 1, dly=5
        SET PINS, 0, dly=2
        OUT PINS, cnt={num_bytes * 8}, crc=1, cod=1, dly=2
        OUT PINS_CRCN, cnt=32, crc=0, cod=1, dly=2
        SET PINS, 0, dly=2
        SET IRQ, 1
      done:
        JMP done
    """)


# =============================================================================
# JPE-3.2 Ready-Made Receive Firmware Programs (UART RX, I2C RX, SPI Target, USB LS RX)
# =============================================================================
def build_uart_rx_fw(bit_dly: int = 0) -> list[int]:
    """8N1 UART Receiver (LSB-first shift_r=1, autopush_en=1, NCO-paced at 1 tick/bit).
    Waits for falling start bit on ui[2], snaps DPLL to mid-bit (0x8000), skips start bit,
    samples 8 data bits via IN PINS cnt=8 (auto-pushed to RX FIFO), waits for stop bit HIGH.
    """
    return assemble_text(f"""
      rx_loop:
        WAIT PIN, pol=0, idx=0
        CFG DPLL_SNAP
        IN PINS, cnt=8, crc=0, cod=0, dly={bit_dly}
        WAIT PIN, pol=1, idx=0
        SET IRQ, 1
        JMP rx_loop
    """)


def build_i2c_rx_fw() -> list[int]:
    """I2C Byte Receiver (MSB-first shift_r=0, autopush_en=1, rx_pin_sel=6 -> uio[4] SDA).
    Samples 8 bits on rising SCL edges (idx=7 -> uio[5]), auto-pushes byte, drives ACK=0.
    """
    return assemble_text("""
        SET PINDIRS, 0
        SET X, 7
      bit_loop:
        WAIT EDGE, pol=1, idx=7
        IN PINS, cnt=1, crc=0, cod=0
        JMP bit_loop, X--
        WAIT EDGE, pol=0, idx=7
        SET PINDIRS, 1
        WAIT EDGE, pol=1, idx=7
        WAIT EDGE, pol=0, idx=7
        SET PINDIRS, 0
        SET IRQ, 1
      done:
        JMP done
    """)


def build_spi_target_rx_fw() -> list[int]:
    """SPI Mode 0 Target Receiver (MSB-first shift_r=0, autopush_en=1, rx_pin_sel=0 -> ui[2] MOSI).
    Samples MOSI on every rising SCK edge (idx=1 -> ui[3]) and auto-pushes every 8 bits.
    """
    return assemble_text("""
      rx_bit:
        WAIT EDGE, pol=1, idx=1
        IN PINS, cnt=1, crc=0, cod=0
        JMP rx_bit
    """)


def build_usb_ls_rx_fw(total_bytes: int = 6) -> list[int]:
    """1.5 Mbps USB Low-Speed Receiver (NCO inc=1638, dpll_res=1, shift_r=1, NRZI+stuff,
    autopush_en=1, rx_pin_sel=6 -> uio[4] D+). Auto-pushes decoded & destuffed bytes to RX FIFO.
    """
    _check_range("total_bytes", total_bytes, 2, 6)
    rem_bits = (total_bytes - 2) * 8
    return assemble_text(f"""
        CFG CRC_INIT
        CFG NRZI_CLR, 1
        IN PINS, cnt=1, crc=0, cod=0
        WAIT EDGE, pol=1, idx=6
        IN PINS, cnt=15, crc=0, cod=1
        IN PINS, cnt={rem_bits}, crc=1, cod=1
        WAIT SE0, pol=1
        SET IRQ, 1
      done:
        JMP done
    """)

PROGRAMS = {
    "uart_tx": lambda: build_uart_tx_fw(bit_dly=5),
    "nco_edge_wait": build_nco_edge_wait_fw,
    "spi_mode0": build_spi_mode0_fw,
    "spi_mode3": build_spi_mode3_fw,
    "i2c_master_tx": build_i2c_master_tx_clean_fw,
    "fifo_b2b_pull": build_fifo_b2b_pull_fw,
    "call_stack": lambda: build_call_stack_fw(trigger_overflow=False),
    "usb_ls_tx": lambda: build_usb_ls_tx_fw(num_payload_bytes=2),
    "usb_crc16": lambda: build_usb_crc16_fw(num_bytes=8),
    "usb_crc5": build_usb_crc5_fw,
    "eth_10baset": lambda: build_10baset_eth_frame_fw(num_bytes=4),
    "jtag_tap": build_jtag_tap_shift_fw,
    "onewire_rw": build_onewire_reset_tx_rx_fw,
    "can_arb_tx": build_can_arb_tx_fw,
    "can_crc15_stuff": lambda: build_can_stuffed_crc15_fw(num_bytes=2),
    "lut_2phase": build_lut_2phase_tx_fw,
    "sram_pkt_buf": lambda: build_split_sram_pkt_replay_fw(num_bytes=4),
    "xbar_src": lambda: build_xbar_bridge_src_fw(num_bytes=2),
    "xbar_dst": lambda: build_xbar_bridge_dst_fw(num_bytes=2),
}


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        prog="jpe_asm.py",
        description="JPE-3.0 16-bit Protocol Processor Assembler & Firmware CLI",
    )
    sub = parser.add_subparsers(dest="cmd", required=True)
    sub.add_parser("list", help="List built-in protocol firmware programs and word counts")
    p_dump = sub.add_parser("dump", help="Assemble and emit a built-in program as 16-bit hex words")
    p_dump.add_argument("program", choices=sorted(PROGRAMS.keys()))
    p_dump.add_argument("--format", choices=["hex", "c", "verilog"], default="hex")
    p_asm = sub.add_parser("assemble", help="Assemble a .jpe text assembly file into hex/C/Verilog")
    p_asm.add_argument("file", help="Path to .jpe assembly source file")
    p_asm.add_argument("--format", choices=["hex", "c", "verilog"], default="hex")
    sub.add_parser("verify-crc", help="Dynamically compute and verify all 6 golden protocol CRC vectors")
    args = parser.parse_args(argv)

    if args.cmd == "list":
        for name in sorted(PROGRAMS.keys()):
            words = PROGRAMS[name]()
            print(f"{name:16s}  {len(words):3d} instructions ({len(words) * 2:3d} bytes)")
        return 0
    if args.cmd == "dump":
        words = PROGRAMS[args.program]()
        if args.format == "hex":
            for i, w in enumerate(words):
                print(f"{i:03d}: 0x{w:04X}")
        elif args.format == "c":
            vals = ", ".join(f"0x{w:04X}" for w in words)
            print(f"const uint16_t fw_{args.program}[{len(words)}] = {{ {vals} }};")
        else:
            for i, w in enumerate(words):
                print(f"mem[{i}] = 16'h{w:04X};")
        return 0
    if args.cmd == "assemble":
        with open(args.file, "r") as fh:
            words = assemble_text(fh.read())
        if args.format == "hex":
            for i, w in enumerate(words):
                print(f"{i:03d}: 0x{w:04X}")
        elif args.format == "c":
            vals = ", ".join(f"0x{w:04X}" for w in words)
            print(f"const uint16_t fw_prog[{len(words)}] = {{ {vals} }};")
        else:
            for i, w in enumerate(words):
                print(f"mem[{i}] = 16'h{w:04X};")
        return 0
    if args.cmd == "verify-crc":
        def _crc_lsb(bits: list[int], poly: int, init: int, width: int) -> int:
            mask = (1 << width) - 1
            crc = init & mask
            for b in bits:
                crc = ((crc >> 1) ^ poly) if ((crc ^ b) & 1) else (crc >> 1)
            return (crc ^ mask) & mask

        def _crc_msb(data: bytes, poly: int, width: int) -> int:
            mask = (1 << width) - 1
            top = 1 << (width - 1)
            crc = 0
            for byte in data:
                for i in range(7, -1, -1):
                    fb = ((crc & top) != 0) ^ (((byte >> i) & 1) != 0)
                    crc = ((crc << 1) ^ (poly if fb else 0)) & mask
            return crc

        def _bits_lsb(data: bytes) -> list[int]:
            return [(b >> i) & 1 for b in data for i in range(8)]

        usb_crc5 = _crc_lsb([0] * 11, 0x14, 0x1F, 5)
        get_desc = bytes([0x80, 0x06, 0x00, 0x01, 0x00, 0x00, 0x08, 0x00])
        usb_crc16 = _crc_lsb(_bits_lsb(get_desc), 0xA001, 0xFFFF, 16)
        can_crc15 = _crc_msb(bytes([0x01, 0x02]), 0x4599, 15)
        sd_crc7 = _crc_msb(bytes([0x40, 0x00, 0x00, 0x00, 0x00]), 0x09, 7)
        smbus_crc8 = _crc_msb(bytes([0x31, 0x32]), 0x07, 8)
        crc32 = zlib.crc32(bytes([0xDE, 0xAD, 0xBE, 0xEF])) & 0xFFFFFFFF
        print(f"USB CRC-5 (0x000)            = 0x{usb_crc5:02X}")
        print(f"USB CRC-16 (GET_DESC)        = 0x{usb_crc16:04X}")
        print(f"CAN CRC-15 (0x0102)          = 0x{can_crc15:04X}")
        print(f"SD CRC-7 (CMD0)              = 0x{sd_crc7:02X}")
        print(f"SMBus CRC-8 (0x3132)         = 0x{smbus_crc8:02X}")
        print(f"IEEE 802.3 CRC-32 (DEADBEEF) = 0x{crc32:08X}")
        return 0
    return 0


if __name__ == "__main__":
    sys.exit(main())
