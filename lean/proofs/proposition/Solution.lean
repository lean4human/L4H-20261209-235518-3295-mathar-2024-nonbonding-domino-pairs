-- trureturing-ref: b253d330cf4d798996da941c53ba792e34f46e40
import Target
import D5.S3.StatisticalMechanics.HardCore.NonBondingDominoPairs

open D5.S3.StatisticalMechanics.HardCore in
theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, MatharNonBondingDominoPairs.D2,
    MatharNonBondingDominoPairs.IsDomino, MatharNonBondingDominoPairs.NonBonding,
    NonBondingDominoPairs.claim, NonBondingDominoPairs.D2, NonBondingDominoPairs.IsDomino,
    NonBondingDominoPairs.NonBonding] using NonBondingDominoPairs.result
