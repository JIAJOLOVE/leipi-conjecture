# 雷劈数在非整数基底 \(2^{1/m}\) 下的无穷族与超越数障碍

**作者**：JIAJOLOVE  
**日期**：2026-12-18  
**状态**：非正式预印本（未经同行评审）

> **生成声明**：本文的数学推导、文献整理与文字草稿由 **DeepSeek AI** 生成；
> JIAJOLOVE 提出题目、方向和发布决定。本文只覆盖文中两个有限命题，
> 没有证明任意非整数 β 的普遍扩展，也没有 Lean 形式化证明。
> 详情见 [`ABOUT_THIS_NOTE.md`](ABOUT_THIS_NOTE.md)。

**Lean 形式化状态**：完整版在 Mathlib v4.15.0 上通过
[`formalization/Full.lean`](formalization/Full.lean) 编译（无 `sorry`）：
一般 `IsBetaKaprekar` 定义、正例无穷族、超越数障碍已形式化。
另保留无 Mathlib 的算术核心证明 [`formalization/Leipi.lean`](formalization/Leipi.lean)。

## 摘要

经典的雷劈数（Kaprekar number）依赖整数进制的整数次幂位权。本文把它推广到实数
\(\beta>1\) 的有限 \(\beta\) 展开，给出一个非整数基底下的显式无穷族：对每个整数
\(m\ge2\)，令 \(\beta=2^{1/m}\)，则 \(N_n=2^n-1\)（\(n\ge2\)）都是
\(\beta\)-雷劈数。我们还证明：若 \(\beta\) 是超越数，则不存在非平凡的
\(\beta\)-雷劈数。一般代数无理数基底的情形仍未解决。

## 1. 背景与文献边界

十进制雷劈数由 D. R. Kaprekar 提出。若正整数 \(N\) 的平方可以切成两部分，
两部分之和等于 \(N\)，就称 \(N\) 为（某个进制的）Kaprekar number。
例如 \(45^2=2025\)，\(20+25=45\)。

管训贵（2025）在十进制整数基底下研究了该问题，证明了非平凡雷劈数有无穷多个，
并给出了 \(2\le m\le10\) 以及 \(m=19,23,317,1031\) 时的全部非平凡雷劈数。
因此“整数十进制下有无穷多个”不是本文的新结果。

相邻但不同的方向包括：minus-Kaprekar numbers（用差代替和）、
Kaprekar 的 6174 迭代及 Zeckendorf 表示下的 Kaprekar 常数等。
这些工作的对象是迭代常数或带差号的变体，不是本文的 \(\beta\)-展开平方切分数。
截至本文访问的数据库（知网、万方、OpenAlex、Semantic Scholar 等），
我们没有检索到直接研究“非整数基底下的 Kaprekar number”的论文；
检索并非穷尽，且本文构造初等，因此不主张首创。

## 2. 定义

设实数 \(\beta>1\)，取有限数字集

\[
D_\beta=\{0,1,\ldots,\lceil\beta\rceil-1\}.
\]

如果整数 \(N\) 的平方有一个有限 \(\beta\) 展开，并且能在某个位置 \(m\ge1\)
切成

\[
N^2=A\beta^m+B,
\]

其中 \(A\) 是高位块的值、\(B\) 是 \(m\) 位低位块的值，且

\[
A+B=N,
\]

则称 \(N\) 是一个 **\(\beta\)-雷劈数**。

这里“块的值”按 \(\beta\) 的位权解释。当 \(\beta\notin\mathbb Z\) 时，
\(A,B\) 不一定是整数；\(\beta^m\) 也不一定是整数。因此整数基底中的
“除以 \(10^m\)”不能直接照搬。

## 3. 非整数基底下的无穷族

### 定理 1

对任意整数 \(m\ge2\)，令 \(\beta=2^{1/m}\)。则对任意整数 \(n\ge2\)，

\[
N_n=2^n-1
\]

是 \(\beta\)-雷劈数。因此对每个这样的 \(\beta\)，\(\beta\)-雷劈数都有无穷多个。

### 证明

由 \(\beta^m=2\)，有

\[
\begin{aligned}
N_n^2&=(2^n-1)^2\\
&=2^{2n}-2^{n+1}+1\\
&=\sum_{i=1}^{n-1}2^{n+i}+1\\
&=\sum_{i=1}^{n-1}\beta^{m(n+i)}+1.
\end{aligned}
\]

右边只有 0/1 数字，属于 \(D_\beta\)（因为 \(\beta\in(1,2]\) 时
\(D_\beta=\{0,1\}\)）。

从右往左在第 \(mn\) 位切开：

\[
A=\sum_{i=1}^{n-1}\beta^{mi}
 =\sum_{i=1}^{n-1}2^i
 =2^n-2,\qquad B=1.
\]

所以

\[
A+B=(2^n-2)+1=2^n-1=N_n.
\]

故 \(N_n\) 是 \(\beta\)-雷劈数；\(n\) 任意，故有无穷多个。∎

### 例（\(\beta=\sqrt2\), \(m=2\)）

\[
\begin{aligned}
n=2:&\quad N=3,\quad N^2=9=2(\sqrt2)^2+1;\\
n=3:&\quad N=7,\quad N^2=49=6(\sqrt2)^6+1;\\
n=4:&\quad N=15,\quad N^2=225=14(\sqrt2)^8+1.
\end{aligned}
\]

其中高位的 6 和 14 在 β 展开中分别由偶数位上的 0/1 数字组成，例如
\(6=\beta^4+\beta^2\)，而不是超出数字集的单个 digit。

## 4. 超越数基底下的障碍

### 定理 2

设 \(\beta>1\) 是超越数。在上述有限展开和数字集 \(D_\beta\) 的定义下，
不存在非平凡的 \(\beta\)-雷劈数。

### 证明

假设正整数 \(N\) 的平方有有限 β 展开：

\[
N^2=\sum_{i=-L}^{M} d_i\beta^i,\qquad d_i\in D_\beta.
\]

两边乘以 \(\beta^L\) 并移项，得到整系数多项式方程

\[
N^2\beta^L-\sum_{i=-L}^{M}d_i\beta^{i+L}=0.
\]

由于 β 是超越数，该多项式必须恒为零多项式。若 \(L>0\)，最高次项不能抵消；
故 \(L=0\)，展开不含负幂。随后所有正次数项系数必须为 0，于是

\[
N^2=d_0,\qquad d_0\in D_\beta.
\]

若 \(m\ge1\) 切分这个常数展开，只能得到 \(A=0,B=N^2\) 或
\(B=0,A=N^2\)，因此 \(A+B=N^2\ne N\)（\(N\ge2\)）。
只有 \(N=1\) 的平凡情形可能成立。∎

所以并不是所有非整数 β 都具有无穷多个 β-雷劈数。

## 5. 结论与开放问题

| 基底 β | β-雷劈数的无穷性 |
|---|---|
| 整数 \(b\ge2\) | 有（\(N=b^n-1\)，经典结论） |
| \(\beta=2^{1/m}\), \(m\ge2\) | 有（定理 1） |
| 超越数 β | 无非平凡解（定理 2） |
| 一般代数无理数 β | 未解决 |

开放问题：

1. 哪些代数无理数 β 有无限多个 β-雷劈数？是否所有 Pisot 数都有某个无穷族？
2. 如果允许更多数字（redundant digit set）或允许非整数数字，结论如何变化？
3. 正则（greedy）β 展开下的定义与本文的“存在某个有限展开”是否等价？
4. 除 β=2^{1/m} 外，还有哪些显式非整数基底？

## 参考文献

1. 管训贵. 关于雷劈数的研究. 安徽大学学报（自然科学版）, 2025, 49(2): 1–6. [CNKI](https://kns.cnki.net/kcms2/article/abstract?v=XoC28iAbEmTBy89VZY2SjyC07jhuuLOcHYFovHrOoifYdDr26SC-zy1oGGxnww5otywfAq4Nmkzio6YX-dWAufUcdAUQAmPKqbdm39CMdJLg7YXBFNSjLGuv_nLz9LQ1VCmnrK-qY6UxeuPpJC-h56zukE8o-2GJ6ermyeI-r6M=&uniplatform=NZKPT)
2. Wikipedia: Kaprekar number. https://en.wikipedia.org/wiki/Kaprekar_number
3. Yamagami, A.; Ketkar, V. M. On a variant of Kaprekar numbers – minus-Kaprekar numbers. JP J. Algebra Number Theory Appl. (2020/2022). https://doi.org/10.17654/nt047020135
4. A New Classification of the Kaprekar Numbers. (2024). https://doi.org/10.1080/00150517.2024.12459544
5. On the Kaprekar's Constant in the Zeckendorf's Representation. (2025). https://www-math.st.tokushima-u.ac.jp/journal/2025/2025-1.pdf
6. Patil, K. M. Kaprekar Numbers and Its Analog Equations. International Journal of Mathematical Archive 7(6), 2016. http://www.ijma.info/index.php/ijma/article/download/4295/2579/5655
