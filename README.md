# HDLBits Solutions

*English ｜ [中文](./README.zh-CN.md)*

A tidy, browsable collection of my [HDLBits](https://hdlbits.01xz.net/) solutions in Verilog / SystemVerilog — **182 problems**, one file each, organized to mirror the HDLBits problem tree so you can find any solution in seconds.

> These solutions previously lived inside a single giant blog post. They now live here as real, individually navigable source files. Read the companion write-up — *Getting Started with Verilog: an HDLBits Study Guide* — on my blog for beginner advice and problem-solving tips.

## ⚠️ Disclaimer

**These solutions are for reference only.** They are not guaranteed to be optimal in area, timing, or style — several were written while I was still learning, sometimes after a handful of failed attempts. Use them to check your thinking *after* you've tried a problem yourself, not as a shortcut around it. You learn Verilog by writing Verilog.

## How it's organized

The folder tree follows HDLBits' own left-hand navigation:

| Folder | HDLBits section |
| --- | --- |
| `1-getting-started/` | Getting Started |
| `2-verilog-language/` | Verilog Language (basics, vectors, modules, procedures, more features) |
| `3-circuits/combinational/` | Circuits → Combinational Logic |
| `3-circuits/sequential/` | Circuits → Sequential Logic |
| `3-circuits/building-larger-circuits/` | Circuits → Building Larger Circuits |
| `4-verification-reading-sims/` | Verification: Reading Simulations |
| `5-verification-writing-testbenches/` | Verification: Writing Testbenches |
| `6-additional/` | Additional Questions (CS450) |

## File naming

Each file is named after the problem's **HDLBits codename** — the same slug that appears in the problem's URL. For example:

- `2-verilog-language/basics/Wire4.v` → <https://hdlbits.01xz.net/wiki/Wire4>
- `3-circuits/combinational/basic-gates/Exams_m2014_q4h.v` → <https://hdlbits.01xz.net/wiki/Exams/m2014_q4h>

(`/` in a codename is flattened to `_` in the file name; the exact wiki URL is in each file's header comment.)

Every file starts with a header comment linking back to the problem and preserving any notes I made while solving it:

```verilog
// HDLBits: Rotate100  —  https://hdlbits.01xz.net/wiki/Rotate100
// Note: use ^ena to detect that exactly one of the two enable bits is set.
module top_module( ... );
    ...
endmodule
```

## License

Released under the [MIT License](./LICENSE). Attribution is appreciated but not required.
