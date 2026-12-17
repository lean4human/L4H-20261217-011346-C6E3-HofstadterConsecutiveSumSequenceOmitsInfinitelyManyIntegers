# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Infinitely many positive integers omitted by the Hofstadter consecutive-sum sequence

## Original statement

    The Hofstadter consecutive-sum sequence omits infinitely many positive integers. In other words, the set $\{m\in\mathbb{Z}_{>0}\mid \forall n\ge 1,\ a_n\ne m\}$ is infinite.

## Source or original work

    Quanyu Tang, The Hofstadter Consecutive-Sum Sequence, arXiv:2603.09939v3, 2026, Conjecture 3 and Theorem 4. The conjecture is recorded in the Comments section of OEIS A005243.

## Definitions and assumptions

    Index the Hofstadter consecutive-sum sequence by the positive integers. Set $a_1=1$ and $a_2=2$. For each $k\ge 3$, append the least integer strictly greater than $a_{k-1}$ that equals a sum of at least two consecutive earlier terms.
    
    $$a_k=\min\left\{\sum_{\ell=i}^{j} a_\ell \;\middle|\; 1\le i<j<k,\ \sum_{\ell=i}^{j}a_\ell>a_{k-1}\right\}.$$
    
    The sum of the last two earlier terms makes the set of candidates nonempty. The sequence begins $1,2,3,5,6,8,10,11,\ldots$.
