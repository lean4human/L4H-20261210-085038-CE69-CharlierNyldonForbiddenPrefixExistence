# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    A binary forbidden prefix for Nyldon words outside Proposition 9

## Original statement

    Does there exist a forbidden prefix $p\in A^*$ that does not belong to $F$?

## Source or original work

    Émilie Charlier, Manon Philibert, and Manon Stipulanti, Nyldon words, arXiv:1804.09735v2 (30 January 2019). DOI 10.48550/arXiv.1804.09735. §3, “Prefixes of Nyldon words”, Open Problem 11, second sentence, printed and PDF p. 6.

## Definitions and assumptions

    Let $A=\{0,1\}$ with $0<1$, and order finite words lexicographically, with a proper prefix preceding the word that extends it. Write $A^*$ for all finite words, including the empty word $\varepsilon$. A Nyldon word is a nonempty word that cannot be factored as a lexicographically nondecreasing sequence of strictly shorter Nyldon words. In particular, each letter is Nyldon. A Nyldon factorization is a factorization into a lexicographically nondecreasing sequence of Nyldon words.
    
    A word $p\in A^*$ is a forbidden prefix if $pu$ is not Nyldon for every $u\in A^*$, including $u=\varepsilon$. The family $F$ of Proposition 9 consists of words $p$ admitting a decomposition $p=p_1p_2p_3$ with $p_i\in A^*$, such that $p_1$ is Nyldon, $p_1\le_{\mathrm{lex}}p_2$, and for every $u\in A^*$ and every Nyldon factorization $(n_1,\ldots,n_k)$ of $p_2p_3u$ with $k\ge 1$, one has $|n_1|\ge |p_2|$.
