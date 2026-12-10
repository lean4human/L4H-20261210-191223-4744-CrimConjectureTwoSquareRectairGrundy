import Mathlib

-- CRIM evaluator adapted from TrureTuring, Apache-2.0.
-- D5/S0/Certificates/Games/CrimGrundyRefutation.lean at 1161e97e2525bf5f234321685d4420c8c52f30a4, lines 46–158.

/-- Row lengths. -/
private abbrev crimSquarePosition := List ℕ

/-- Remove any positive row, preserving the order of all remaining rows. -/
private def crimSquareRowMoves (p : crimSquarePosition) : List crimSquarePosition :=
  List.rec [] (fun n tail rest => (if n = 0 then [] else [tail]) ++ rest.map (n :: ·)) p

/-- Number of cells in column j, with columns numbered from zero. -/
private def crimSquareHeight (p : crimSquarePosition) : ℕ → ℕ :=
  List.rec (fun _ => 0) (fun n _ rest j => (if j < n then 1 else 0) + rest j) p

/-- Conjugation lists the positive column heights in increasing column order. -/
private def crimSquareConjugate (p : crimSquarePosition) : crimSquarePosition :=
  ((List.range p.sum).map (crimSquareHeight p)).filter (· != 0)

/-- Row deletion and column deletion by conjugating before and after a row deletion. -/
private def crimSquareMoves (p : crimSquarePosition) : List crimSquarePosition :=
  crimSquareRowMoves p ++ (crimSquareRowMoves (crimSquareConjugate p)).map crimSquareConjugate

private def crimSquareRowDecreases (p q : crimSquarePosition) (h : q ∈ crimSquareRowMoves p) : q.sum < p.sum := by
  induction p generalizing q with
  | nil => simp [crimSquareRowMoves] at h
  | cons n p ih =>
    simp only [crimSquareRowMoves, List.mem_append, List.mem_map] at h
    rcases h with h | ⟨s, hs, rfl⟩
    · split_ifs at h with hn
      · simp at h
      · simp only [List.mem_singleton] at h
        subst q
        simp only [List.sum_cons]
        omega
    · simpa using Nat.add_lt_add_left (ih s hs) n

private def crimSquareSumIndicator (w n : ℕ) (h : n ≤ w) :
    ((List.range w).map (fun j => if j < n then 1 else 0)).sum = n := by
  induction w with
  | zero =>
    have : n = 0 := by omega
    subst n
    simp
  | succ w ih =>
    rw [List.range_succ, List.map_append, List.sum_append]
    simp only [List.map_singleton, List.sum_singleton]
    by_cases hn : n ≤ w
    · rw [ih hn, if_neg (by omega)]
      omega
    · have : n = w + 1 := by omega
      subst n
      have he : ((List.range w).map (fun j => if j < w + 1 then 1 else 0)) =
          (List.range w).map (fun _ => 1) := by
        apply List.map_congr_left
        intro j hj
        simp only [List.mem_range] at hj
        simp [show j < w + 1 by omega]
      rw [he]
      simp

private def crimSquareSumHeights (p : crimSquarePosition) (w : ℕ) (h : ∀ n ∈ p, n ≤ w) :
    ((List.range w).map (crimSquareHeight p)).sum = p.sum := by
  induction p with
  | nil => simp [crimSquareHeight]
  | cons n p ih =>
    change ((List.range w).map (fun j => (if j < n then 1 else 0) + crimSquareHeight p j)).sum =
      n + p.sum
    rw [List.sum_map_add, crimSquareSumIndicator w n (h n (by simp)),
      ih (fun x hx => h x (by simp [hx]))]

private def crimSquareSumNonzero (p : crimSquarePosition) : (p.filter (· != 0)).sum = p.sum := by
  induction p with
  | nil => rfl
  | cons n p ih =>
    by_cases hn : n = 0 <;> simp [hn, ih]

private def crimSquareConjugateSum (p : crimSquarePosition) : (crimSquareConjugate p).sum = p.sum := by
  rw [crimSquareConjugate, crimSquareSumNonzero]
  exact crimSquareSumHeights p p.sum (fun n hn => List.single_le_sum (fun x _ => Nat.zero_le x) n hn)

private def crimSquareMoveDecreases (p q : crimSquarePosition) (h : q ∈ crimSquareMoves p) : q.sum < p.sum := by
  simp only [crimSquareMoves, List.mem_append, List.mem_map] at h
  rcases h with h | ⟨s, hs, rfl⟩
  · exact crimSquareRowDecreases p q h
  · simpa [crimSquareConjugateSum] using crimSquareRowDecreases (crimSquareConjugate p) s hs

private def crimSquareMissingNonempty (s : Finset ℕ) :
    (Finset.range (s.card + 1) \ s).Nonempty := by
  apply Finset.sdiff_nonempty.mpr
  intro h
  have := Finset.card_le_card h
  simp only [Finset.card_range] at this
  omega

/-- Least natural number absent from a finite set, using Mathlib finite minima. -/
private def crimSquareMex (s : Finset ℕ) : ℕ :=
  (Finset.range (s.card + 1) \ s).min' (crimSquareMissingNonempty s)

/-- Sprague–Grundy evaluation by well-founded recursion on the total cell count. -/
private def crimSquareGrundy : crimSquarePosition → ℕ :=
  (measure List.sum).wf.fix fun p rec =>
    crimSquareMex ((crimSquareMoves p).attach.map
      (fun q => rec q.val (crimSquareMoveDecreases p q.val q.property))).toFinset

/-- The square rectair has r - k rows of length r followed by k descending lengths. -/
private def crimSquareRectair (r k : ℕ) : crimSquarePosition :=
  List.replicate (r - k) r ++ (List.range k).map (fun i => r - (i + 1))

/-- The formula in Conjecture 2 of arXiv:2606.16828v1, p. 18. -/
def wishpool_target_prop : Prop :=
  ∀ r k : ℕ, k < r →
    crimSquareGrundy (crimSquareRectair r k) =
      if r % 2 = 0 ∨ k < r - 1 then 0 else if r = 3 ∨ r = 5 then 1 else 2
