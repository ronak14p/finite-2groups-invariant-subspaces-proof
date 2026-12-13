# Prior-art screen

Screen date 2026-12-13. This bounded search supports a comparison with named sources. It cannot establish precedence.

## Primary sources read

- [Halasi, Podoski, Pyber and Szabó](https://arxiv.org/abs/2305.02037), Questions 3.9 and 3.11, state the generator and order problems. The corresponding [Kourovka Notebook](https://kourovkanotebookorg.wordpress.com/wp-content/uploads/2026/11/21tkt.pdf) entries 20.75 and 20.76 credit Muliarchyk.
- [Muliarchyk's joint solution](https://kourovkanotebookorg.wordpress.com/wp-content/uploads/2026/09/kourovka_20_75-20_76_solution.pdf), Sections 4–6, supplies the swap construction, the normality reduction and an existence proof at order 2^145. Its fixed-space argument excludes a common isotropic nine-space in dimension 59 for thirteen alternating forms. The [separate generator paper](https://kourovkanotebookorg.wordpress.com/wp-content/uploads/2026/09/kourovka_20.75_solution.pdf) uses quadratic forms and squares of lifts for a different bound.
- [Patel's earlier manuscript](https://doi.org/10.5281/zenodo.24609056), Theorem 3.1 and the proof of Theorem 3.3, gives the triple (141,40,81) and exponent K²/32 + K/2 − 1 along K = 32C + 16. The 40 is the normal bound exponent. The 80 is twice that exponent.

## Search record

SEARCH.json records twelve public requests, including three follow-ups. Each object contains the source, complete GET URL, decoded query parameters, date, and either the HTTP status with raw UTF-8 response text or a timeout error. Five requests succeeded. Five returned 429 and two timed out. The search results were reviewed by title and checked against the primary sources above.

- OpenAlex found Patel, the Notebook and OpenFrontiers for the paired terms Kourovka and 20.76. Other requests were rate limited.
- Crossref returned the Halasi et al. article on retry. Its other ranked results for Muliarchyk and common isotropic spaces included tangential works. None of the returned titles independently identified the specific quantitative refinement.
- The arXiv identifier query located the Halasi et al. paper. Keyword searches timed out or were rate limited. The identifier lookup supplies no evidence of absence.
- Additional public web searches combined Muliarchyk, Pyber, 20.75, 20.76, counterexample, quadratic, rank, smaller and abelian normal subgroups. The [solution repository](https://kourovkanotebookorg.wordpress.com/repository/) and the [author's project page](https://maidenhead.solutions/) led back to the joint solution. These web searches supplement the three API records.

## Scope of comparison

The group multiplication, swapping action and first-moment strategy have precedents in the joint solution. The proposed refinement counts the entire invariant subspace, including its intersection with each axis and its induced involution on a quotient. Extra single symmetric coordinates have a different constraint rank. Combining the diagonal and maximal-rank graph terms is essential to the upper bound. This screen did not locate the exact rank formula, four exceptional budgets or order-74 exponent result elsewhere. Different terminology, unindexed work and recent releases remain substantial gaps. No priority claim is made.
