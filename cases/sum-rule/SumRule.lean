/-
  The X117 sum rule, core content, in plain Lean 4 (NO Mathlib).

  Earlier proofs went through calculus (d<H>/dbeta = -Var H) and then through Chebyshev's
  sum inequality.  Both are unnecessary.  The whole content is a PIVOT at the zero of e:

      since  sum e = 0,   sum (e * f e)  =  sum (e * (f e - f 0)),

  and every term of the right-hand sum is non-negative, because e_i and f(e_i) - f(0)
  compare to zero the same way when f is monotone.  No analysis, no double sum, no
  exponential: f need only be monotone.
-/

variable (f : Int → Int)

def S : List Int → Int
  | []     => 0
  | a :: t => a + S t

/-- the f-weighted sum, sum_i u_i * f (u_i) -/
def W : List Int → Int
  | []     => 0
  | a :: t => a * f a + W t

/-- the same sum pivoted at f 0 -/
def W0 : List Int → Int
  | []     => 0
  | a :: t => a * (f a - f 0) + W0 t

/-- product of two non-positives is non-negative -/
theorem mul_nonneg_of_nonpos (a b : Int) (ha : a ≤ 0) (hb : b ≤ 0) : 0 ≤ a * b := by
  have h : 0 ≤ (-a) * (-b) := Int.mul_nonneg (by omega) (by omega)
  simpa [Int.neg_mul_neg] using h

/-- EACH TERM is non-negative: this is where monotonicity is used, and the only place. -/
theorem term_nonneg (hf : ∀ x y : Int, x ≤ y → f x ≤ f y) (a : Int) :
    0 ≤ a * (f a - f 0) := by
  rcases Int.le_total 0 a with h | h
  · exact Int.mul_nonneg h (by have := hf 0 a h; omega)
  · exact mul_nonneg_of_nonpos a _ h (by have := hf a 0 h; omega)

theorem W0_nonneg (hf : ∀ x y : Int, x ≤ y → f x ≤ f y) :
    ∀ L : List Int, 0 ≤ W0 f L
  | []     => by simp [W0]
  | a :: t => by
      have h1 := term_nonneg f hf a
      have h2 := W0_nonneg hf t
      simp only [W0]; omega

/-- the pivot identity -/
theorem W_eq : ∀ L : List Int, W f L = W0 f L + f 0 * S L
  | []     => by simp [W, W0, S]
  | a :: t => by
      have ih := W_eq t
      simp only [W, W0, S, Int.mul_sub, Int.mul_add]
      have hc : f 0 * a = a * f 0 := Int.mul_comm _ _
      omega

/-- THE SUM RULE.  If the states' e-values (e_s = -H(s)) sum to zero and f is monotone, the
    f-weighted sum is non-negative.  The Gibbs case is f = fun e => exp (beta * e). -/
theorem sum_rule (hf : ∀ x y : Int, x ≤ y → f x ≤ f y)
    (L : List Int) (hu : S L = 0) : 0 ≤ W f L := by
  have h := W_eq f L
  have h0 := W0_nonneg f hf L
  rw [hu] at h
  omega

#print axioms sum_rule

/-
  NOTE ON NOTATION.  The list entries here are the per-state values e_s = -H(s), the
  NEGATIVE energies of the fast sector's configurations.  They are written `a` for a single
  entry and `L` for the list.  An earlier draft of this file called the list `u`, which
  collides with `F_u` -- the name of row 4 of the F17 ladder in the constraint-geometry
  register.  There is no relation whatever between the two, and since this programme has a
  documented history of retained symbols propagating drift between chats, the name has been
  removed rather than disambiguated in prose.
-/
