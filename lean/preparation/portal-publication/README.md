# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sprague–Grundy values of square rectairs in CRIM (Conjecture 2)

## Original statement

    Let $r$ and $k$ be integers with $0 \le k < r$. Conjecture 2 asserts the following formula for the Sprague–Grundy value of the square rectair $R^k_{r,r}$.
    
    1. $G(R^k_{r,r})=0$ if $r$ is even or $k<r-1$.
    2. $G(R^k_{r,r})=1$ if $r\in\{3,5\}$, $r$ is odd, and $k=r-1$.
    3. $G(R^k_{r,r})=2$ in every other case.

## Source or original work

    Ina Bašić, Eric Gottlieb and Matjaž Krnc, CRIM: A Natural Game on Integer Partitions, arXiv:2606.16828v1 (15 June 2026). DOI 10.48550/arXiv.2606.16828. §5, Conjecture 2, printed and PDF p. 18.

## Definitions and assumptions

    The partition $R^k_{r,r}=[r^{\,r-k},r-1,\ldots,r-k]$ has $r-k$ copies of the part $r$, followed by the $k$ parts $r-1$ through $r-k$ in descending order. The tail is empty for $k=0$. In CRIM (Column-Row Impartial Merge), a move deletes any row or column from the partition’s Young diagram and closes the gap. Column deletion is row deletion on the conjugate partition followed by conjugation again. Under normal play, $G$ of the empty partition is $0$. At every other position $G$ is the least nonnegative integer absent from the set of values of its legal followers.
