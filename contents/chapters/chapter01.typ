#import "@preview/theorion:0.6.0": *
#import cosmos.fancy: *
#import "../../utils/symbols.typ": *
= 概率空间

== 可数集

#note-block[
    参见笔者#link(
        "https://github.com/zdWang04/Real-Analysis-Note",
    )[实分析笔记]第八章
]

== 事件的代数

#definition[代数/域][
    $Omega$是样本空间，$field subset.eq powerset(Omega)$称作代数或域，当且仅当满足
    + $Omega in field$
    + $A, B in field => A union B in field$
    + $A in field => A^c in field$
]

#definition[$sigma$-代数/域][
    $field subset.eq powerset(Omega)$称作是$sigma$-代数或$sigma$-域，当且仅当满足
    + $Omega in field$
    + $(A_i)_(i=0)^oo subset.eq field => Union_(i=1)^oo A_i in field$
    + $A in field => A^c field$

    - $field$中的元素($Omega$的子集)称作事件，其中的元素也被称为$field$-可测的

    - 如果$scr(G) subset.eq field$且$scr(G)$是$sigma$-代数，那么称$scr(G)$为$field$的子$sigma$-代数
]

#tip-block[
    $sigma$-代数实际上是代数 + 对至多可数并封闭；$sigma$-代数总是代数，因为对至多可数并封闭蕴含对有限并封闭；如果样本空间$Omega$是有限集合，那么$powerset(Omega)$都可以是代数和$sigma$-代数
]

#proposition[任意集合的幂集总是一个$sigma$-代数][
    $X$是任意集合，那么$powerset(X)$是一个$sigma$-代数
]
#proof[
    + 易有$X subset.eq powerset(X)$
    + 如果$A in powerset(X)$，那么$A^c = X without A$也是$X$的子集，所以$A^c in powerset(X)$
    + 任意多的$A_i in powerset(X)$，总有$Union_i A_i in powerset(X)$

    综上$powerset(X)$是$sigma$-代数
]

#proposition[
    $Omega$是样本空间，$field$是$Omega$上的$sigma$-代数，任意$A, B in field$，有$A without B in field$
]
#proof[
    考虑集合$K := Omega without (A without B)$，于是有
    $
        K = Omega without A union B = A^c union B
    $由于$A in field$，那么$A^c in field$，由于$B in field$，那么$A^c union B in field$，所以$K in field$，那么$A without B = K^c in field$
]




#definition[集合运算的上下极限][
    $(E_i)_(i=1)^oo$是无穷集合序列，每一个元素$E_i subset.eq Omega$，那么定义
    + 集合序列的下极限
        $
            liminf_(i->oo) E_i := Union_(j=1)^oo Inter_(k>=j) E_k
        $
    + 集合序列的上极限
        $
            limsup_(i->oo) E_i :=Inter_(j=1)^oo Union_(k>=j) E_k
        $

    - 当$liminf_(i->oo) E_i = limsup_(i->oo) E_i$时，称该集合序列收敛，值为
        $
            lim_(i->oo)E_i = liminf_(i->oo) E_i = limsup_(i->oo) E_i
        $

]

#proposition[集合运算上下极限的性质][
    $(E_i)_(i=1)^oo$是无穷集合序列，每一个元素$E_i subset.eq Omega$
    + $x in liminf_(i->oo)E_i => exists N in ZZ^+, forall n >= N, x in E_n$
    + $x in limsup_(i->oo)E_i=> forall N in ZZ^+, exists n >= N, x in E_n$
    + $liminf_(i->oo) E_i subset.eq limsup_(i->oo) E_i$

]
#proof[
    + 如果$x in liminf_(i->oo)E_i$，那么存在$N >= 1$，使得$x in Inter_(k>=N)E_k$，这说明$forall k>=N, x in E_k$
    + 如果$x in limsup_(i->oo)E_i$，那么任意$N >= 1$，都有$x in Union_(k>=N)E_k$，所以存在$n >= N$，使得$x in E_n$
    + 任选$x in liminf_(i->oo) E_i$，那么
        $
            exists N_0 >= 1, forall n >= N_0, x in E_n
        $任取$N >= 1$，取$n = max(N, N_0)$，那么$n >= N and n >= N_0$，由前可知$x in E_n$，这说明
        $
            forall N >= 1, exists n >= N, x in E_n
        $所以$x in limsup_(i->oo)E_i$，所以$liminf_(i->oo)E_i subset.eq limsup_(i->oo)E_i$
]

== 测度函数

#definition[测度][
    $field$是样本空间$Omega$上的$sigma$-代数，集合函数$m:field -> [0, oo]$称为测度，当且仅当满足
    + $m(emptyset) = 0$
    + $(A_i)_(i=1)^oo subset.eq field$是一列两两不相交的事件，有
        $
            m(Unionp_(i=1)^oo A_i) = sum_(i=1)^oo m(A_i)
        $
    + 三元组$(Omega, field, m)$被称作测度空间

    - 如果$m(Omega) in RR$，则称$m$是有限的
    - 如果$m(Omega) = 1$，则称$m$为概率测度
]

#example[测度空间][
    有限集合$Omega$上的计数测度
]
#proof[
    易知$powerset(Omega)$是一个$sigma$-代数，可以定义测度函数为$m(A) = \#(A)$，那么$(Omega, powerset(Omega), m)$是一个测度空间
]


#definition[概率空间][
    概率空间是测度空间三元组$(Omega, field, m)$，其中$Omega$是样本空间，$field$是$Omega$上的$sigma$-代数，$m$是概率测度
]

#example[
    $Omega = NN$上的离散概率空间
]
#proof[
    易知$field = powerset(NN)$是一个$sigma$-域，如果令$(p_i)_(i in NN)$是非负实数且$sum_(i in NN)p_i = 1$，令$P(E) = sum_(i in E)p_i, E in field$，那么$(NN, powerset(NN), P)$是一个概率空间
]

#definition[集合的递增][
    $(A_i)_(i=1)^oo$是无穷集合序列，称其为
    + 递增的$<=> forall i,j in ZZ^+, i<=j, A_i subset.eq A_j$，如果$Union_(i=1)^oo A_i = A$，记作$A_k increase A$
    + 递减的$<=> forall i,j in ZZ^+, i<=j, A_i supset.eq A_j$，如果$Inter_(i=1)^oo A_i = A$，记作$A_k decrease A$

]

#proposition[测度函数的性质][
    $(Omega, field, mu)$是一个测度空间

    + (单调性) $A, B in field and A subset.eq B => mu(A) <= mu(B)$
    + (也有限次可加性) $A, B in field => mu(A union B) <= mu(A) + mu(B)$
    + (下半连续性) $(A_i)_(i=1)^oo subset.eq field$是递增的，那么
        $
            lim_(k->oo)mu(A_k) = mu(Union_(i=1)^oo A_i)
        $
    + (上半连续性) $(A_i)_(i=1)^oo subset.eq field$是递减的，且$mu(A_i) in RR$，那么
        $
            lim_(k->oo)mu(A_k) = mu(Inter_(i=1)^oo A_i)
        $
]
#proof[
    + 由于$A subset.eq B$，那么$B = A union.plus (B without A)$，$A, B without A in field$，那么就有
        $
            mu(B) = mu(A) + mu(B without A) => mu(B) >= mu(A)
        $
    + 由于$A union B = A union.plus (B without A)$，$A, B without A in field$那么
        $
            mu(A union B) = mu(A) + mu(B without A)
        $由于$B without A subset.eq B$，那么$mu(B without A) <= mu(B)$，所以有
        $
            mu(A union B) <= mu(A) + mu(B)
        $
    + 令$B_1 = A_1$，对任意$j > 1$，定义$B_j = A_j without A_(j-1)$，易知$(B_j)_(j=1)^oo$互不相交，且有
        $
            Union_(i=1)^oo A_i = Unionp_(i=1)^oo B_i
        $那么
        $
            lim_(k->oo) mu(A_k) & = lim_(k->oo) mu(Unionp_(i=1)^k B_i) \
                                & = lim_(k->oo) sum_(i=1)^k mu(B_i) = sum_(i=1)^oo mu(B_i) \
                                & = mu(Unionp_(i=1)^oo B_i) = mu(Union_(i=1)^oo A_i)
        $
    + $(A_i)_(i=1)^oo$是递减序列，令$A = Inter_(i=1)^oo A_i$，对任意$n in ZZ^+$，定义
        $
            B_n = A_n^c = Omega without A_n
        $所以$(B_i)_(i=1)^oo$是递增序列，那么有
        $
            lim_(k->oo)mu(B_k) = mu(Union_(i=1)^oo B_i)
        $由于
        $
            Union_(i=1)^oo B_i = Omega without Inter_(i=1)^oo A_i = Omega without A
        $那么
        $
            mu(Union_(i=1)^oo B_i) = mu(Omega) - mu(A)
        $由于任意$k in ZZ^+$都有
        $
            mu(B_k) = mu(Omega) - mu(A_k)
        $所以有
        $
            lim_(k->oo) mu(B_k) = mu(Omega) - lim_(k->oo)mu(A_k)
        $代入有
        $
            mu(Omega) - lim_(k->oo)mu(A_k) = mu(Omega) - mu(A)
        $所以
        $
            lim_(k->oo)mu(A_k) =mu(Inter_(i=1)^oo A_i)
        $
]

== 博雷尔集(Borel Sets)





#pagebreak()
