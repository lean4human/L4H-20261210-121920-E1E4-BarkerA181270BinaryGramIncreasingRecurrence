import Mathlib

/- OEIS A181270. Counting definitions follow BarkerBinaryGramIncreasingRecurrence.lean
   in TrureTuring revision 1161e97e2525bf5f234321685d4420c8c52f30a4. -/

private abbrev Column := Bool × Bool
private abbrev Triple := Bool × Bool × Bool

private def rowsIncreasing {n : Nat} (m : Fin n → Column) : Prop :=
  List.Lex (· < ·) (List.ofFn fun i => (m i).1) (List.ofFn fun i => (m i).2)

private instance {n : Nat} (m : Fin n → Column) : Decidable (rowsIncreasing m) :=
  inferInstanceAs (Decidable (List.Lex (· < ·) _ _))

/-- The binary dot product, using conjunction for multiplication and XOR for addition in F₂. -/
private def dot {n : Nat} (x y : Fin n → Bool) : Bool :=
  (List.ofFn fun i => x i && y i).foldr Bool.xor false

/-- The independent entries of the symmetric binary Gram matrix in order (p, q, r). -/
private def gram {n : Nat} (m : Fin n → Column) : Triple :=
  let x := fun i => (m i).1
  let y := fun i => (m i).2
  (dot x x, dot x y, dot y y)

private def gramIncreasing (t : Triple) : Prop :=
  List.Lex (· < ·) [t.1, t.2.1] [t.2.1, t.2.2]

private instance (t : Triple) : Decidable (gramIncreasing t) :=
  inferInstanceAs (Decidable (List.Lex (· < ·) _ _))

/-- The number of binary 2-by-n matrices with strictly increasing input and Gram rows. -/
private def a181270 (n : Nat) : Nat :=
  (Finset.univ.filter fun m : Fin n → Bool × Bool =>
    rowsIncreasing m ∧ gramIncreasing (gram m)).card

def wishpool_target_prop : Prop :=
  ∀ n : Nat, 5 ≤ n →
    a181270 n + 16 * a181270 (n - 3) =
      4 * a181270 (n - 1) + 4 * a181270 (n - 2)
