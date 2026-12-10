# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Classification of complete normalized transfer-time sets in connected mixed graphs (Song’s Question 1)

## Original statement

    Which finite sets $\Lambda\subseteq\mathbb{R}/\mathbb{Z}$ containing zero occur as the complete normalized transfer-time sets at nonstationary periodic vertices of connected mixed graphs?
    
    Theorem 1.1 gives the classification. Such a set occurs if and only if
    $$\cos\bigl(2\pi(x-y)\bigr)\in\mathbb{Q}\qquad\text{for all }x,y\in\Lambda,$$
    where the cosine is evaluated using real representatives of $x$ and $y$.

## Source or original work

    Xingkun Song, Perfect state transfer on mixed graphs: complete classes and transfer times, arXiv:2610.08333v1 (6 October 2026), DOI 10.48550/arXiv.2610.08333. §1, Question 1. Theorem 1.1 (i)–(iv) answers it, with proof in §5.3. See §2 and Lemma 2.2 for the normalization.

## Definitions and assumptions

    The graph with vertex set $V$ is finite, simple and unweighted, with connectivity taken in its underlying undirected graph. Its Hermitian adjacency matrix $H$ has zero diagonal. An undirected edge $ab$ gives $H_{a,b}=H_{b,a}=1$, an arc from $a$ to $b$ gives $H_{a,b}=\mathrm{i}$ and $H_{b,a}=-\mathrm{i}$, and a missing connection gives zero entries.
    
    The walk is $U_H(t)=\exp(-\mathrm{i}tH)$. Perfect state transfer from $a$ to $b$ at a real time $t$ means $U_H(t)\mathbf{e}_a=\gamma\mathbf{e}_b$ for a complex phase $\gamma$ with $|\gamma|=1$, or equivalently $|U_H(t)_{b,a}|=1$. The complete class consists of all destinations $b$ to which $a$ has perfect state transfer at some real time, including $a$.
    
    A nonstationary source $a$ has at least two eigenvalues whose eigenspace projections of $\mathbf{e}_a$ are nonzero. At a periodic source, let $T$ be the least positive time for transfer from $a$ to itself, allowing any unit phase. The complete normalized transfer-time set is
    $$\bigl\{t/T+\mathbb{Z}\mid t\in\mathbb{R},\ \exists b\in V,\ |U_H(t)_{b,a}|=1\bigr\}.$$
    This includes singleton classes at nonstationary periodic sources.
