import Mathlib

/-- The letter at a zero-based index is the parity of its binary digits. -/
def ThueMorseOddRecurrence.letter : Nat → Bool :=
  Nat.binaryRec false fun bit _ parity => bit != parity

/-- The contiguous factor of the specified length at a natural start. -/
def ThueMorseOddRecurrence.factor (length start : Nat) : List Bool :=
  (List.range length).map (fun i => ThueMorseOddRecurrence.letter (start + i))

/-- Replace each maximal run of equal letters by one letter. -/
def ThueMorseOddRecurrence.reduce (word : List Bool) : List Bool :=
  word.destutter (fun a b => a ≠ b)

/-- The counts of zero and one in the reduced factor, in that order. -/
def ThueMorseOddRecurrence.reducedParikh (length start : Nat) : Nat × Nat :=
  let reduced := ThueMorseOddRecurrence.reduce (ThueMorseOddRecurrence.factor length start)
  (reduced.count false, reduced.count true)

/-- Each coordinate is at most the factor length. The start ranges over all naturals. -/
noncomputable def ThueMorseOddRecurrence.parikhClasses (length : Nat) : Finset (Nat × Nat) := by
  classical
  exact ((Finset.range (length + 1)).product (Finset.range (length + 1))).filter
    fun counts => ∃ start, ThueMorseOddRecurrence.reducedParikh length start = counts

noncomputable def ThueMorseOddRecurrence.complexity (length : Nat) : Nat :=
  (ThueMorseOddRecurrence.parikhClasses length).card

/-- Campbell, Currie and Rampersad, arXiv:2509.16034v1, p. 15, opening equality of §3. -/
def wishpool_target_prop : Prop :=
  ∀ n : Nat,
    ThueMorseOddRecurrence.complexity (2 * n + 1) = ThueMorseOddRecurrence.complexity (n + 1)
