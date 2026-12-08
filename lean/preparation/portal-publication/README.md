# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kok’s Conjecture 2.2 on the maximum degree of finite linear Jaco graphs

## Original statement

    Let $J_n(x)$ be the finite linear Jaco graph of order $n$ with defining function $f(x)=x$, viewed as a simple undirected graph. Write $a(n)$ for OEIS A319433 at its actual index $n$.
    
    Does the singleton satisfy $\Delta(J_1(x))=a(1)=0$, and does $\Delta(J_n(x))=\left\lfloor\frac{2(n+2)}{1+\sqrt{5}}\right\rfloor-1$ hold for every $n\ge 2$? Does $\Delta(J_n(x))=a(n)$ hold for every $n\ge 1$, so that $\mathcal{F}=(J_n(x))_{n\ge 1}$ realizes the positive-index terms of A319433 with the graph parameter $p(G)=\Delta(G)$? In particular, for every $m\ge 1$, the graphs $J_1(x),\ldots,J_m(x)$ must realize $a(1),\ldots,a(m)$ in order.

## Source or original work

    Johan Kok, Integer sequences with conjectured relation with certain graph parameters of the family of linear Jaco graphs, arXiv:2507.16500v1, 22 July 2025. DOI 10.48550/arXiv.2507.16500. §2.2, Conjecture 2.2 on printed p. 4 and the immediately following $p$-graphical clause on p. 5. The graph and sequence conventions are given below.

## Definitions and assumptions

    The vertices of $J_n(x)$ are $v_1,\ldots,v_n$. For $i\ge 1$ define $d_i=|\{\,k:1\le k<i,\ i\le r_k\,\}|$ and $r_i=2i-d_i$ recursively. For $1\le i<j\le n$ place the undirected edge $v_iv_j$ exactly when $j\le r_i$. Here $d_i$ counts earlier neighbors. The degree used in $\Delta(G)$ counts all neighbors. These rules give $J_1(x)=P_1$, $J_2(x)=P_2$, and $J_3(x)=P_3$ and encode the consecutive-edge construction in §2.
    
    A319433 has offset zero and begins $a(0),a(1),a(2),a(3)=0,0,1,2$. To obtain $a(n)$, write the canonical Zeckendorf expansion of $n$ with Fibonacci weights $F_2=1,F_3=2,F_4=3,\ldots$ and no consecutive occupied positions. Delete the position of weight $F_2$, even when its bit is zero. Move each surviving occupied index $j\ge 3$ to $j-1$ and decode in the same weights. The zero input has deletion value zero. The graph family starts at index $1$, so its first term is $a(1)$.
    
    In §1, $p$-graphical means that the indexed terms are the values of one graph parameter on the corresponding graphs. Here each $J_n(x)$ contributes the single number $\Delta(J_n(x))$. An ordinary graphical degree sequence lists the degrees of all vertices of one graph.
