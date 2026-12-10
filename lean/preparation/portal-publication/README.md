# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Three- and four-liminal burning of the 4-, 5-, and 6-cubes

## Original statement

    Let $Q_n$ be the graph on the subsets of $\{1,\ldots,n\}$, with two vertices adjacent when their symmetric difference has size one. Write $b_k(Q_n)$ for the least number of rounds within which the Arsonist can guarantee that every vertex burns, against every legal play by the Saboteur, under the persistent eligibility rules below.
    
    Determine $b_k(Q_n)$ for each $n\in\{4,5,6\}$ and $k\in\{3,4\}$. Prove that
    $$
    b_k(Q_4)=4,\qquad b_k(Q_5)=5,\qquad b_k(Q_6)=5
    \quad\text{for every }k\in\{3,4\}.
    $$

## Source or original work

    Anthony Bonato, Trent G. Marbach, John Marcoux, and Teddy Mishura, Between Burning and Cooling: Liminal Burning on Graphs, arXiv:2505.10727v1 (15 May 2025). §6, p. 26, poses the general hypercube problem. The round rules are in §1, p. 2, and the proof of Theorem 10, p. 8, uses persistent eligibility.

## Definitions and assumptions

    Initially every vertex is unrevealed and unburned. At the start of each round, fire spreads one edge from each previously burned vertex, and all burned vertices stay burned. If this burns the whole graph, play finishes in that round. Otherwise the Saboteur reveals exactly $k$ vertices that are still unburned and have never been revealed, or all such vertices if fewer than $k$ remain. The Arsonist then ignites one unburned vertex among all vertices revealed so far, including those revealed in earlier rounds.
