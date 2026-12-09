# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Czapliński–Michałek–Seynnaeve Conjecture 2.14 on the Expected Dimension of Uniform Matrix Product States

## Original statement

    Let $D,d,N$ be positive integers. For an arbitrary tuple of $d$ complex $D\times D$ matrices $M=(M_0,\ldots,M_{d-1})$, define the tensor $T_N(M)\in(\mathbb C^d)^{\otimes N}$ by its coefficients in the standard tensor basis
    $$
    (T_N(M))_{i_1,\ldots,i_N}=\operatorname{tr}(M_{i_1}\cdots M_{i_N}),
    \qquad 0\le i_1,\ldots,i_N<d.
    $$
    Let $\mathrm{uMPS}(D,d,N)$ be the image of this map, and let $\operatorname{Cyc}^N(\mathbb C^d)$ be the linear subspace of tensors fixed by cyclic rotation of the $N$ factors.
    
    Does the Zariski closure of $\mathrm{uMPS}(D,d,N)$ have the expected dimension for every such triple?
    $$
    \dim \overline{\mathrm{uMPS}(D,d,N)}^{\,\mathrm{Zar}}
    =\min\!\left\{(d-1)D^2+1,\ \dim_{\mathbb C}\operatorname{Cyc}^N(\mathbb C^d)\right\}.
    $$

## Source or original work

    Adam Czapliński, Mateusz Michałek, and Tim Seynnaeve, “Uniform matrix product states from an algebraic geometer’s point of view,” arXiv:1904.07563v1 (2019). Journal publication in Advances in Applied Mathematics 142 (2023), 102417, DOI 10.1016/j.aam.2022.102417. §2, Conjecture 2.14, p. 7. Definition 2.1 and equation (1), p. 4, give the trace parametrization. Page 5 defines the cyclic space and image closure. Proposition 2.10 and Definition 2.12, p. 6, give the dimension bound and the expected-dimension equality.

## Definitions and assumptions

    The same tuple $M$ is used at every site. The dimension on the left is the Krull dimension of the affine coordinate ring of the Zariski closure.
