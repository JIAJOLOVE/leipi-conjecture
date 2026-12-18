# 关于这份短文：请先读这一段

**这是一份由 DeepSeek AI 生成的数学短文，不是同行评审论文。**

- 题目与方向由 **JIAJOLOVE** 提出：把雷劈数（Kaprekar number）的平方切分定义推广到非整数基底。
- 数学推导、反例、文献整理和文字草稿由 **DeepSeek AI** 生成；
  人类作者负责选题、方向设定、审阅性修改和发布决定。
- 本文只证明了两个有限命题：
  1. 对每个整数 \(m\ge2\)，\(\beta=2^{1/m}\) 时 \(N_n=2^n-1\) 构成无穷多个 β-雷劈数；
  2. 对超越数 β，在文中的有限 β 展开和数字集定义下，不存在非平凡解。
- **没有证明**“任意实数 β 都有无穷多个 β-雷劈数”；一般代数无理数 β 仍是开放问题。
- Lean 形式化：**完整版**在 Mathlib v4.15.0 上通过
  [`formalization/Full.lean`](formalization/Full.lean) 编译，含一般 β-Kaprekar
  定义、正例无穷族和超越数障碍，无 `sorry`；
  轻量算术核心版本在 [`formalization/Leipi.lean`](formalization/Leipi.lean)。
  `verification.py` 只是额外的数值复核。
- 文献检索不是穷尽的：访问了知网、万方、OpenAlex、Semantic Scholar 等，
  没有找到直接重叠的论文，但这不等于“绝对首创”。
- 标题里的“数学顶刊（GitHub 分刊，doge）”是一个玩笑；
  本文没有投稿、没有被任何期刊接收。
- 如果发现证明错误、遗漏文献或可推广之处，请直接开 GitHub Issue。

## About this note (English)

This is an **AI-generated mathematical note**, not a peer-reviewed paper.
The question and direction were proposed by JIAJOLOVE; the proofs, counterexample,
literature notes, and text were drafted by **DeepSeek AI**. The human author
chose the problem and the final framing. The result is limited to the two
statements above; the general algebraic-irrational case remains open.
There is a full Mathlib v4.15.0 formalization of both main theorems in
`formalization/Full.lean` (no `sorry`), plus a Mathlib-free arithmetic core.
The word "top math journal" in the title is a joke.

## How to read

1. 先读 [`paper.md`](paper.md) 的定义、定理 1、定理 2。
2. 想复现，运行 `python verification.py`。
3. 想判断是否与已有文献重叠，读 [`literature-search.md`](literature-search.md)。
4. 任何转载或引用请保留本 AI 生成声明与仓库链接。

**生成工具**：DeepSeek AI（DeepSeek Harness agent）  
**人类作者**：JIAJOLOVE  
**日期**：2026-12-18  
**版本**：0.1.3
