# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mathar’s Conjecture 1 on counting pairs of non-bonding dominoes

## Original statement

    A domino occupies two cells of a rectangular board at Manhattan distance $1$. Two dominoes are non-bonding if every cell of either domino is at Manhattan distance at least $2$ from every cell of the other. Let $D(r,c,2)$ be the number of unordered pairs of non-bonding dominoes on a board with $r$ rows and $c$ columns.
    
    Does the following identity hold for all natural numbers $r,c$ with $r\ge 3$ and $c\ge 3$?
    
    $$
    \begin{aligned}
    D(r,c,2)={}&2c^2r^2-2(cr^2+c^2r)+\frac{r^2+c^2}{2}\\
               &-22cr+\frac{59}{2}(c+r)-30.
    \end{aligned}
    $$

## Source or original work

    Richard J. Mathar, “Bivariate Generating Functions Enumerating Non-Bonding Dominoes on Rectangular Boards,” arXiv:2404.18806v1 (2024). Section 3, p. 11, Conjecture 1, equation (21). Section 1, Definition 1 on p. 1 defines the count.

## Definitions and assumptions

    On the fixed board, distinct sets of dominoes count as distinct placements, even when a rotation or reflection relates them. Sharing a corner is allowed. The identity is evaluated over the rationals, with the count and the board dimensions viewed as rational numbers.
