# Counting invariant subspaces in finite 2-groups

Ronak Patel, Avon Labs · v1.0.0 · 2026-12-13

[Read the preprint](finite-2groups-invariant-subspaces.pdf) · [Typst source](MANUSCRIPT.typ) · [Arithmetic certificate](CERTIFICATE.json)

**Theorem 1.** There exists a group of order $2^{74}$ in which every abelian normal subgroup has order at most $2^{21}$, yet an elementary abelian subgroup has rank 43. Since $43 > 2 \cdot 21$, this one group violates both the generator and order bounds in Pyber's questions.

## What the first moment certifies

The proof counts entire subspaces that are invariant under a swap and on which the commutator vanishes. Let $Z$ count such subspaces of dimension $d$ in the random construction of Sections 2 and 3. A tuple passes exactly when $\mu = \mathbb{E}[Z] < 1$. Some choice of coefficients then has $Z=0$. A moment of at least one leaves existence undecided.

For integers $m \ge 1$, $h \ge 0$ and $1 \le d \le n$, put $w=2m+h$. The budget $K=w+d-1$ bounds the base-two logarithm of the order of every abelian normal subgroup. The construction guarantees an elementary abelian subgroup of rank $R=n+w$ in a group of order $2^P$, where $P=2n+w+1$.

**Theorem 2.** No tuple passes for $K \le 5$. For each $K \ge 6$, set $M=\lfloor(K+4)/4\rfloor$ and take $\eta=1$ for $K \in \{7,13,15,21\}$ and $\eta=0$ otherwise. The largest rank certified by this test is

$$
R_{\max}=2M+\left\lfloor\frac{(M+1)(K-2M)+1}{2}\right\rfloor-\eta
=\frac{K^2}{16}+\frac{3K}{4}+O(1).
$$

Among passing tuples with $R>2K$, the minimum $P$ is 74, attained only at $(n,m,h,d)=(30,6,1,9)$. These optima apply only to the specified strict first-moment criterion. The proof gives no global minimum over finite groups and selects no explicit coefficient array.

## Earlier work

[Muliarchyk](https://kourovkanotebookorg.wordpress.com/wp-content/uploads/2026/09/kourovka_20_75-20_76_solution.pdf) answered both Kourovka Notebook problems 20.75 and 20.76 negatively. His swap construction and first-moment argument give $(P,K,R)=(145,42,85)$. [Patel's earlier paper](https://doi.org/10.5281/zenodo.24609056) gives $(141,40,81)$ and a family with $R=K^2/32+K/2-1$ along $K=32C+16$.

Here the count keeps track of the intersections with both axes and the involution on a quotient. It also accounts for extra symmetric coordinates. Priority for these quantitative refinements remains provisional. [The literature comparison](PRIOR_ART.md) records the search limits. The raw search responses mentioned there are excluded from this distribution.

## Replay the finite calculations

From the repository root, run the following commands with Python 3 and the standard library. The checks run offline and were tested with Python 3.14.8.

```sh
sha256sum -c SHA256SUMS.txt
python3 -I -S -O -B replay.py > observed.txt
cmp REPLAY.txt observed.txt
```

A successful replay ends in `PASS` and matches [REPLAY.txt](REPLAY.txt) byte for byte. Each verifier must reject all 25 changes to the certificate.

- [verify.py](verify.py) counts projection flags and quotient involutions, then sums with a common power-of-two denominator.
- [crosscheck.py](crosscheck.py) counts diagonal flags and lift maps, computes equation ranks by binary elimination and adds exact fractions.
- [negative_controls.py](negative_controls.py) changes one field at a time and checks rejection by both verifiers.
- [replay.py](replay.py) audits the four scripts and runs the checks in isolated, optimized Python.

The certificate records the 15 terms at the minimum, 76 witnesses for budgets 6 through 81, and 220 exclusions at the four exceptional budgets. The scripts check finite arithmetic and eight representative cases for the tail. Section 5 proves the bound for all $K \ge 82$. The manuscript supplies the group-theoretic and infinite-range arguments.

## Rebuild the paper

Use Typst 0.14.2 (b33de9de), Linux x86-64 musl, with its bundled fonts.

```sh
typst compile --ignore-system-fonts --creation-timestamp 1797120000 MANUSCRIPT.typ rebuilt.pdf
cmp finite-2groups-invariant-subspaces.pdf rebuilt.pdf
```

## Citation and licensing

Ronak Patel (Avon Labs). *Counting invariant subspaces in finite 2-groups*. [Version 1.0.0](https://github.com/ronak14p/finite-2groups-invariant-subspaces-proof/tree/v1.0.0), 2026-12-13. See [CITATION.cff](CITATION.cff).

The original manuscript, documentation and data are licensed under CC BY 4.0. The Python source files are MIT licensed. See [LICENSE](LICENSE) for attribution and terms.
