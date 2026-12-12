# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Optimal constant-power error-correcting cooling codes for even cooling parameters

## Original statement

    Construct optimal binary $(n,t,w,w-2)$ constant-power error-correcting cooling codes throughout the parameter range below. Give a rule that produces the information classes and their number $M$ at each admissible input. Prove the resulting code is feasible and every code with the same parameters has at most $M$ information classes.
    
    The authors specify the parameter range through Definition 2.1 and the first task in Section 5. They prescribe no construction method, length subfamily, or complexity bound.
    
    A solution should supply an executable procedure or an explicit mathematical construction and a proof of its optimality. The accompanying Lean proposition expresses feasibility and optimality over the full domain. An existence proof alone leaves the construction to be supplied.
    
    Theorem 3.4 gives an upper bound throughout this range. For $(n,t,w,e)=(58,2,6,4)$, the exact optimum is $57$, and the bound in Theorem 3.4 evaluates to $58$. The $57$ information classes can be formed by taking all six-element subsets of each line of $\mathrm{PG}(2,7)$ and leaving one of the $58$ coordinates unused.

## Source or original work

    Shuangqing Liu, Qianfei Zhang, Shikang Yu, Menglong Zhang and Lijun Ji, Optimal bounds for constant-power error-correcting cooling codes, arXiv preprint 2611.34386, first version, 25 November 2026. Section Five, Concluding remarks, page seventeen, first construction task.

## Definitions and assumptions

    Let $n,t,w$ be positive integers with $n\ge t+w$ and with $t$ even and $0<t<w-3$. The correction radius is $e=w-2$.
    
    Represent each binary word by its support in $[n]=\{1,\ldots,n\}$. A code of size $M$ has $M$ pairwise disjoint information classes of supports. Each support has exactly $w$ elements. For each $t$-element subset of the full coordinate set, every information class must contain a support disjoint from that subset. Across distinct classes, the Hamming distance between supports $A,B$ is $2w-2|A\cap B|$. The distance requirement $2w-2|A\cap B|\ge 2(w-2)+1$ is equivalent to $|A\cap B|\le 1$. The maximum possible number of information classes is denoted by $C'(n,t,w,w-2)$.
