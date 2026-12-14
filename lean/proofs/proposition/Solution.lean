import Target
import Erdos1101.Main

/-
The prime sequence and the gap argument use the proof of the Erdos1101 Lean Authors.
Source: https://github.com/hhmm-umr/erdos-1101-part2/blob/cc6a6826c675424a3ab8912d3ec8eb3bec2aed67/Erdos1101/Main.lean
License for the reused material: Apache-2.0.
-/

theorem wishpool_solution : wishpool_target_prop := by
  dsimp only [wishpool_target_prop]
  obtain ⟨U, hU⟩ := Erdos1101.exists_good_config
  refine ⟨Erdos1101.seqOf U, ⟨fun i => (Erdos1101.seqOf_prime U i).two_le, ?_⟩,
    Erdos1101.log_seqOf_isLittleO U⟩
  change Erdos1101.IsGood (Erdos1101.seqOf U)
  exact Erdos1101.isGood_of_avoiding U hU
