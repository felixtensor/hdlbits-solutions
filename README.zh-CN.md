# HDLBits 题解

*[English](./README.md) ｜ 中文*

一份整理清晰、便于查阅的 [HDLBits](https://hdlbits.01xz.net/) Verilog / SystemVerilog 题解合集——**共 182 道题**，每题一个文件，目录结构与 HDLBits 官方题目树保持一致，让你几秒钟就能定位到任意一题的参考代码。

> 这些代码原本挤在一篇超长的博客文章里，现在被拆分成一个个可以单独浏览的源文件。配套的文章——《Verilog 入门：一份 HDLBits 学习指南》——发布在我的博客上，里面是给初学者的建议和刷题技巧。

## ⚠️ 免责声明

**这些题解仅供参考。** 它们不保证在面积、时序或代码风格上是最优的——其中不少是我还在学习阶段时写下的，有些甚至是错了好几次之后才做对的。请在自己动手尝试之后，用它们来对照思路，而不是拿来抄近路。**Verilog 是靠写出来的，不是靠看出来的。**

## 目录结构

文件夹层级沿用 HDLBits 左侧导航栏的分类：

| 文件夹 | 对应 HDLBits 分区 |
| --- | --- |
| `1-getting-started/` | Getting Started |
| `2-verilog-language/` | Verilog Language（基础、向量、模块、过程语句、进阶特性） |
| `3-circuits/combinational/` | Circuits → Combinational Logic |
| `3-circuits/sequential/` | Circuits → Sequential Logic |
| `3-circuits/building-larger-circuits/` | Circuits → Building Larger Circuits |
| `4-verification-reading-sims/` | Verification: Reading Simulations |
| `5-verification-writing-testbenches/` | Verification: Writing Testbenches |
| `6-additional/` | Additional Questions（CS450） |

## 文件命名

每个文件都以该题的 **HDLBits 代号**命名——也就是题目 URL 里的那段 slug。例如：

- `2-verilog-language/basics/Wire4.v` → <https://hdlbits.01xz.net/wiki/Wire4>
- `3-circuits/combinational/basic-gates/Exams_m2014_q4h.v` → <https://hdlbits.01xz.net/wiki/Exams/m2014_q4h>

（代号中的 `/` 在文件名里被替换为 `_`；每个文件头部的注释里都有精确的 wiki 链接。）

每个文件开头都有一段注释，链接回对应题目，并保留我当时解题时记下的要点：

```verilog
// HDLBits: Rotate100  —  https://hdlbits.01xz.net/wiki/Rotate100
// Note: use ^ena to detect that exactly one of the two enable bits is set.
module top_module( ... );
    ...
endmodule
```

## 许可协议

基于 [MIT License](./LICENSE) 发布。欢迎但不强制署名。
