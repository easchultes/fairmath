## 1. The informal claim

Let \(\Omega\) be a finite set of states, \(K\) a linearly ordered field, \(u:\Omega\to K\), and \(f:K\to K\). Assume that \(\sum_{s\in\Omega}u(s)=0\), that two states have different \(u\)-values, and that \(x<y\) implies \(f(x)<f(y)\). The conclusion is the **strict, unnormalised inequality**
\[
\sum_{s\in\Omega}u(s)f(u(s))>0.
\]

The italic sentence leaves the numerical type implicit. The examples support real-valued data, and the final paragraph explicitly proposes an ordered field as the formalisation target. I adopt that generality. Taking \(f\) on all of \(K\) is a convenient convention. The entry’s pairing argument needs it only on the attained \(u\)-values. The \(2^N\) configurations and \(u=-H\) motivate the generalisation. Neither is a hypothesis of the italic sentence. X121_line550

- **Strictly increasing** is the supported reading of “strictly monotone.” The entry explicitly says “strictly increasing” in both the proof and the Boltzmann discussion. Every paired product \((u_s-u_t)(f(u_s)-f(u_t))\) is nonnegative, and a pair with different values makes one product positive. 
- **Either strictly increasing or strictly decreasing** makes the claim false as written. In the decreasing case the strict sign reverses. For \(u=(-1,1)\) and \(f(x)=-x\), the sum is \(-2\).
- **Weakly nondecreasing**, as the shorter wording “monotone weighting” might suggest, gives a nonnegative sum. It is strictly positive exactly when \(f\) takes at least two distinct values on the attained \(u\)-values. A constant weight gives zero. Weakly nonincreasing weights give the reversed weak inequality.

The italic claim requires neither positive weights nor a positive sum of weights. The division mentioned elsewhere in the entry needs the additional condition \(\sum_s f(u(s))>0\). X121_line550

## 2. The formal statement

For every total function \(f:\mathbb Z\to\mathbb Z\) satisfying \(x\le y\Rightarrow f(x)\le f(y)\) for all integers \(x,y\), and every finite list \(L=[a_1,\ldots,a_n]\) of integers, `sum_rule` states
\[
S(L)=0\quad\Longrightarrow\quad 0\le W(f,L).
\]
Here \(S(L)=\sum_i a_i\) and \(W(f,L)=\sum_i a_i f(a_i)\), both in `Int`. Both return zero on the empty list. Each occurrence contributes once, including repeated values. The proof also uses \(W0(f,L)=\sum_i a_i(f(a_i)-f(0))\).  

## 3. Differences

| Element | Informal | Formal | Relation | Comment |
|---|---|---|---|---|
| Domain — states | Arbitrary finite set \(\Omega\) | Positions in a finite list | equivalent | Enumerate each state exactly once. Conversely, the positions of any list form a finite state space. |
| Representation — state data | Function \(u\) on labelled states | List of its values | equivalent | The sums are independent of enumeration order. Distinct states with equal values must retain separate occurrences. |
| Domain — state values | Elements of \(K\) | Integers | restricted | Comparison uses the order-preserving embedding \(\mathbb Z\hookrightarrow K\). `Int` itself is an ordered ring. |
| Domain — weights | \(f:K\to K\) | `f : Int → Int` | restricted | Even at integer inputs, a real-valued weight can have noninteger outputs. |
| Hypothesis — extent of \(f\) | Total on \(K\) in the adopted reading | Total on all integers | equivalent | As to totality. Under the attained-values reading, Lean additionally asks for an extension. A finite nondecreasing integer table extends by steps. |
| Hypothesis — centring | \(\sum_s u(s)=0\) | `S L = 0` | equivalent | The same unweighted sum vanishes. |
| Hypothesis — variation | Two states have different values | No variation requirement | dropped | Lean includes the empty list, `[0]`, and longer all-zero lists. |
| Hypothesis — order of weights | Strictly increasing | Weakly nondecreasing | weakened | Lean admits plateaus and constant functions. |
| Conclusion — quantity | \(\sum_s u(s)f(u(s))\) | `W f L` | equivalent | Both compute the unnormalised weighted sum. |
| Conclusion — sign | Strictly positive | Nonnegative | weakened | The formal conclusion permits equality, even for a nonconstant list. |

## 4. Logical relation

**(a) Yes, with an extra argument.** Empty and constant zero-sum lists have \(W=0\). For a nonconstant integer list, write \(W=W(f,L)\), \(Q=\sum_i a_i^2\), and \(M=Q+1\). On the distinct entries put \(g(a)=Mf(a)+a\). These values increase strictly with \(a\), even across a plateau of \(f\). They extend to a strictly increasing real function by linear interpolation and positive-slope continuation at both ends. Applying the informal claim gives
\[
0<\sum_i a_i g(a_i)=MW+Q.
\]
If the integer \(W\) were negative, then \(W\le-1\), giving \(MW+Q\le-M+Q=-1\). Thus \(W\ge0\).

**(b) Yes as a mathematical implication, also with an extra argument.** A direct Lean invocation supplies only integer nonnegativity. The following finite reduction recovers both the ordered-field domain and strictness.

For two lists of common length \(n\ge2\), define
\[
C(x,y)=n\sum_i x_i y_i-\Bigl(\sum_i x_i\Bigr)\Bigl(\sum_i y_i\Bigr).
\]

1. For any two nondecreasing **integer** lists \(x,y\), `sum_rule` gives \(C(x,y)\ge0\). Set \(a_i=nx_i-\sum_j x_j\), so \(\sum_i a_i=0\). Within each block of equal \(a_i\), average the \(y_i\), then multiply all block averages by a common positive denominator \(D\). The resulting values are nondecreasing integers, so they extend to a nondecreasing \(g:\mathbb Z\to\mathbb Z\). Since \(a_i\) is constant within each block, `sum_rule` gives \(0\le\sum_i a_i g(a_i)=D\,C(x,y)\).
2. Now sort the **field** values \(u_i\) and put \(v_i=f(u_i)\). Each sorted list is a constant plus the sum of its successive gaps times the integer step lists \(h^k_i=\mathbf1_{\{i>k\}}\), for \(1\le k<n\). By bilinearity, and because \(C\) vanishes on a constant in either argument,
   \[
   C(u,v)=\sum_{j,k}(u_{j+1}-u_j)(v_{k+1}-v_k)\,C(h^j,h^k).
   \]
   Every coefficient \(C(h^j,h^k)\) is nonnegative by the integer result. Nonconstancy gives a strict jump at some \(k\). At that same \(k\), \(v\) also jumps strictly, and the diagonal coefficient is \(C(h^k,h^k)=k(n-k)>0\). Therefore \(C(u,v)>0\). Since \(\sum_i u_i=0\), this is \(n\sum_i u_i f(u_i)>0\), as required.

## 5. Verdict

| Basis | Verdict | Reason |
|---|---|---|
| Component by component | **incomparable** | Lean restricts the numerical domain, admits more cases through weaker hypotheses, and guarantees a weaker sign. |
| By logical implication | **equivalent** | Each statement yields the other by the explicit reductions in step 4. The reduction from integers to a strict field inequality is additional mathematics outside the checked artefact. |

## 6. The artefact

The theorem’s docstring accurately describes its nonnegative conclusion. Its next sentence, “The Gibbs case is `f = fun e => exp (beta * e)`,” overstates what can be instantiated. For general real \(\beta\), the exponential has real outputs even on integer inputs. Its strict increase also requires \(\beta>0\). The header’s “core content” and “whole content” are defensible descriptions of the pivot argument, but would overstate the checked result if read as certifying X121’s strict ordered-field statement. The name `sum_rule` alone adds no assertion.  

**Global monotonicity is stronger than the proof needs.** For a given list, the term argument needs only \(a(f(a)-f(0))\ge0\) for each entry \(a\). It compares \(f(a)\) with \(f(0)\) alone. The pivot identity \(W=W0+f(0)S(L)\) also shows that \(f(0)S(L)\ge0\) suffices in place of \(S(L)=0\) for the weak conclusion.  SumRule

## 7. Use

It would be unwarranted to cite `sum_rule` alone as a checked proof that every monotone selection rule produces a **strictly negative normalised mean energy** for \(H=-u\). With \(u=(-1,1)\) and \(f\equiv1\), every Lean hypothesis holds and the denominator is positive, yet the mean energy is zero. There is a separate issue even under strict increase. With the same states and \(f(x)=x\), the numerator \(W\) is \(2\) and the denominator \(\sum_i f(u_i)\) is zero.

## 8. Confidence

| Step | Confidence | What would change the assessment |
|---|---|---|
| 1 | High on the increasing direction. The exact numerical type is less explicit. | An explicit type for \(u,f\) would settle real-only versus ordered-field scope. Explicit inclusion of decreasing functions would make the stated positive sign false. |
| 3 | Very high under one occurrence per state. | Unequal state masses or deduplication of equal values would change the correspondence with lists. |
| 4 | High in both directions as mathematical deductions. | A requirement of direct instantiation would exclude both reductions. The converse also depends on the increasing reading. |
| 5 | High with componentwise coverage and mathematical implication assessed separately. | Requiring every auxiliary deduction to appear in the checked file would change what could be credited as formally verified. |

**Model and date:** OpenAI Codex, based on GPT-6. A more specific version identifier is unavailable to me. 6 December 2026.