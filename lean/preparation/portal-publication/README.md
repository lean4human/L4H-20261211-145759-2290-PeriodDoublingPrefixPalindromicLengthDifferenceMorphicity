# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Is the period-doubling prefix palindromic length difference morphic?

## Original statement

    Let $u$ be the period-doubling word, the infinite fixed point beginning with $a$ of the substitution $a\mapsto ab$, $b\mapsto aa$. For $n\ge 0$, let $P(n)$ be the minimum number of nonempty palindromes whose concatenation is the length-$n$ prefix of $u$, with $P(0)=0$. Define the integer difference $d(n)=P(n+1)-P(n)$, which takes values in $\{-1,0,1\}$.
    
    Is $d$ morphic? In coding form, do there exist a finite alphabet $A$, a seed letter $s\in A$, a morphism $\sigma\colon A^*\to A^*$, and a letter-to-letter coding $c\colon A\to\{-1,0,1\}$ such that $\sigma(s)$ begins with $s$, the lengths $|\sigma^j(s)|$ tend to infinity as $j\to\infty$, and
    $$
    c\bigl((\sigma^\omega(s))[n]\bigr)=d(n)\qquad\text{for every }n\ge 0?
    $$
    Here $\sigma^\omega(s)$ is the limit of the nested iterates of $s$.

## Source or original work

    Anna E. Frid, Enzo Laborde, and Jarkko Peltomäki. On prefix palindromic length of automatic words. Theoretical Computer Science 891 (2021), 13–23. DOI 10.1016/j.tcs.2021.08.016. Printed page thirteen of the second arXiv version, section five, subsection one, the paragraph immediately after Conjecture Seventeen.

## Definitions and assumptions

    Word positions are indexed from zero. The morphism respects concatenation. Its letter images may have unequal lengths, and erasing images are allowed provided the iterates of the seed grow without bound.
