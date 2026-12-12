# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Weak Lefschetz Property for Uniform Powers of General Linear Forms

## Original statement

    Let \(K\) be any field of characteristic zero, \(n\) a nonnegative integer, and \(d\) a positive integer. In the standard graded polynomial ring \(R=K[x_0,\ldots,x_{2n}]\), choose \(2n+2\) general linear forms \(L_0,\ldots,L_{2n+1}\). Set
    \[
     I=(L_0^d,\ldots,L_{2n+1}^d),\qquad A=R/I.
    \]
    Then the conjecture asserts both of the following.
    
    1. If \(n\ge 4\), the graded Artinian algebra \(A\) fails to have the weak Lefschetz property if and only if \(d>1\).
    2. If \(n=3\) and \(d=3\), \(A\) fails to have the weak Lefschetz property.
    
    The second assertion is part of the historical conjecture. Miró-Roig and Tran record its proof in their introduction.

## Source or original work

    Migliore, Miró-Roig and Nagel, On the weak Lefschetz property for powers of linear forms, Conjecture Six dot Six. Miró-Roig and Tran reproduce it as Conjecture One dot One in Section One on page two of their article.

## Definitions and assumptions

    For each choice of field and integer parameters, “general” means that the assertion holds for every tuple in some nonempty Zariski-open subset of the affine space of coefficient tuples. The forms can be taken to span \(R_1\), so \(A\) is Artinian. Write \(A_j\) for its homogeneous component of degree \(j\).
    
    The weak Lefschetz property means there exists \(\ell\in A_1\) such that for every \(j\ge 0\) the multiplication map
    \[
     \mu_{\ell,j}\colon A_j\longrightarrow A_{j+1},\qquad a\longmapsto \ell a
    \]
    is injective or surjective. The source expresses failure by the existence of a degree \(j\ge 0\) at which \(\mu_{\ell,j}\) is neither injective nor surjective for every \(\ell\in A_1\).

## Source attribution

Authors: Juan C. Migliore, Rosa M. Miró-Roig, Uwe Nagel

Location: Conjecture Six dot Six of Migliore, Miró-Roig and Nagel, reproduced as Conjecture One dot One in Section One, page two, of Miró-Roig and Tran.

Migliore, Miró-Roig and Nagel proposed the conjecture. Miró-Roig and Tran recorded previously established cases and proved further ranges. The introduction credits the work of Di Gennaro, Ilardi and Vallès and the subsequent proof by Ilardi and Vallès for the seven-variable cubic case. It also credits Miró-Roig for the quadratic case and Nagel and Trok for a range of sufficiently many variables and sufficiently high powers.

Previous manuscript commit: `15ee1e49cb5a974fc6476b21bb8dcaf7eea32c56`

## 中文题面

设 \(K\) 为任意特征零域，\(n\) 为非负整数，\(d\) 为正整数。在标准分次多项式环 \(R=K[x_0,\ldots,x_{2n}]\) 中，取 \(2n+2\) 个一般线性型 \(L_0,\ldots,L_{2n+1}\)，并令
\[
 I=(L_0^d,\ldots,L_{2n+1}^d),\qquad A=R/I.
\]
原猜想包含以下两条断言。

1. 若 \(n\ge 4\)，则分次阿廷代数 \(A\) 不具有弱 Lefschetz 性质，当且仅当 \(d>1\)。
2. 若 \(n=3\) 且 \(d=3\)，则 \(A\) 不具有弱 Lefschetz 性质。

第二条是历史猜想的一部分。Miró-Roig 与 Tran 在引言中记载了这一情形的证明。
