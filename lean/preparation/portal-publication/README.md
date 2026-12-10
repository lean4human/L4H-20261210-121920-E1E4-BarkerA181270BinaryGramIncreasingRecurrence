# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barker’s recurrence conjecture for OEIS A181270

## Original statement

    For each positive integer $n$, let $a(n)$ count the $2\times n$ binary matrices $M$ whose rows are in strictly increasing lexicographic order and whose modulo-two Gram matrix $MM^{\mathsf T}\bmod 2$ also has rows in strictly increasing lexicographic order. Does the following recurrence hold for every integer $n>4$?
    
    $$a(n)=4a(n-1)+4a(n-2)-16a(n-3).$$

## Source or original work

    Colin Barker, The On-Line Encyclopedia of Integer Sequences, A181270, FORMULA, March 27, 2018. R. H. Hardin contributed the sequence definition on October 10, 2010 (TrureTuring bibliographic key hardin2010a181270).

## Definitions and assumptions

    Compare rows from the first column onward, with $0<1$. Compute each entry of $MM^{\mathsf T}$ in $\mathbb{F}_2$, then view it as $0$ or $1$ for comparison. The sequence starts at $n=1$. The recurrence is an equality over the integers.
