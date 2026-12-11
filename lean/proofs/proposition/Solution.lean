-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Words.Complexity.ThueMorseReducedAbelianOdd

theorem wishpool_solution : wishpool_target_prop := by
  have hvector (length start : Nat) :
      ThueMorseOddRecurrence.reducedParikh length start =
        D5.S1.Words.Complexity.reducedParikh length start :=
    (D5.S1.Words.Complexity.reducedParikh_eq_parikh_runCompress length start).symm
  have hclasses (length : Nat) :
      ThueMorseOddRecurrence.parikhClasses length =
        D5.S1.Words.Complexity.reducedAbelianClasses length := by
    classical
    ext counts
    simp only [ThueMorseOddRecurrence.parikhClasses, D5.S1.Words.Complexity.reducedAbelianClasses,
      Finset.mem_filter, hvector] <;> rfl
  unfold wishpool_target_prop
  intro n
  simpa only [ThueMorseOddRecurrence.complexity, hclasses, D5.S1.Words.Complexity.R] using
    D5.S1.Words.Complexity.reducedAbelianComplexity_odd n
