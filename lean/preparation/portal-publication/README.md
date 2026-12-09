# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Boundedness of the vertex position ratio in connected graphs (Thankachy et al., Problem 2.4)

## Original statement

    Is the ratio $\mathrm{vp}(G)/\mathrm{vp}^{-}(G)$ bounded above by a single constant over all finite, nonempty, connected simple graphs $G$?
    
    Equivalently, does there exist $C\in\mathbb{R}$ such that for every such $G$, $\mathrm{vp}(G)\le C\,\mathrm{vp}^{-}(G)$?

## Source or original work

    Maya G. S. Thankachy, Elias John Thomas, Ullas Chandran S. V., James Tuite, Gabriele Di Stefano, Grahame Erskine. "On the Vertex Position Number of Graphs." Discussiones Mathematicae Graph Theory 44 (2024), 1169–1188. DOI 10.7151/dmgt.2491. Source version arXiv:2209.00359v2 (19 September 2022). §2, Problem 2.4, printed and PDF p. 5, immediately after Lemma 2.3.

## Definitions and assumptions

    Let $G$ be a finite, nonempty, connected, undirected simple graph. For a vertex $x\in V(G)$, a subset $S\subseteq V(G)$ is an $x$-position set if, for every $y\in S$, every shortest path from $x$ to $y$ meets $S$ only at $y$. Let $p_x(G)$ be the maximum cardinality of an $x$-position set. Define $\mathrm{vp}(G)=\max_{x\in V(G)}p_x(G)$ and $\mathrm{vp}^{-}(G)=\min_{x\in V(G)}p_x(G)$. The singleton $\{x\}$ is an $x$-position set, so $\mathrm{vp}^{-}(G)\ge 1$.
