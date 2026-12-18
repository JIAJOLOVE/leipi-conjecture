# 雷劈数在非整数基底下的扩展

> **数学顶刊（GitHub 分刊，doge）** · 非正式预印本 / 未经同行评审

> **请先读：[关于这份短文](ABOUT_THIS_NOTE.md)**
>
> 这是一份由 **DeepSeek AI 生成**的数学短文：JIAJOLOVE 提出题目与方向，
> DeepSeek AI 负责推导、文献整理和文字草稿。它不是同行评审论文，
> 没有 Lean 形式化证明；“数学顶刊”只是玩笑。

短文：[`paper.md`](paper.md)

## 本文内容

把「雷劈数」（卡布列克数 / Kaprekar number）的平方切分定义推广到
实数 β>1 的 β 展开，并给出两个可严格证明的结果：

1. **正例**：对每个整数 \(m\ge2\)，取 \(\beta=2^{1/m}\)，则
   \[
   N_n=2^n-1\qquad(n\ge2)
   \]
   都是 β-雷劈数。因此这些非整数基底上有无穷多个 β-雷劈数。
2. **障碍**：若 β 是超越数，则不存在非平凡的 β-雷劈数（在有限 β 展开、
   数字集 \(D_\beta=\{0,\dots,\lceil\beta\rceil-1\}\) 的定义下）。

一般代数无理数 β 的情形仍开放。

## 为什么不是重复管训贵 2025

管训贵《关于雷劈数的研究》（安徽大学学报（自然科学版）2025）在
**十进制整数基底**下证明非平凡雷劈数有无穷多个，并给出部分 m 的全部解。
本文研究的是**实数 β 进制 / β 展开**，并给出正例与超越数障碍；
从检索到的摘要看，该文没有讨论非整数基底。

## 文献检索边界

检索记录见 [`literature-search.md`](literature-search.md)。访问过知网、万方、
OpenAlex、Semantic Scholar、Crossref、arXiv（部分网络受限），没有找到直接研究
“非整数基底下的 Kaprekar number（平方切分型）”的论文。

这**不是**对所有语言的穷尽检索；而且本文构造很初等，不宣称首创。

## 复现

```bash
python verification.py
```

Lean 形式化：

- **完整版（Mathlib v4.15.0，无 `sorry`）**：
  [`formalization/Full.lean`](formalization/Full.lean)；
  包含一般 β-Kaprekar 定义、正例无穷族与超越数障碍。
- 轻量算术核心版（Lean 4.15 核心库）：
  [`formalization/Leipi.lean`](formalization/Leipi.lean)。
- 说明：[`formalization/README.md`](formalization/README.md)。

## 引用

见 [`CITATION.cff`](CITATION.cff)。

## 许可

文稿 CC BY 4.0；代码 MIT。
