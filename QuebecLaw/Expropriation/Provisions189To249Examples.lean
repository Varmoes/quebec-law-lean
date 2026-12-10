import QuebecLaw.Expropriation.Provisions189To249
import QuebecLaw.HistoricalExpropriation.Provisions001To073

namespace QuebecLaw.Expropriation.Provisions189To249

example : expropriationCommencedAndInProgressAtCutoff True 20231228 True := by
  simp [expropriationCommencedAndInProgressAtCutoff]

example : ¬ expropriationCommencedAndInProgressAtCutoff True 20231229 True := by
  simp [expropriationCommencedAndInProgressAtCutoff]

example : ¬ expropriationCommencedAndInProgressAtCutoff False 20231227 True := by
  simp [expropriationCommencedAndInProgressAtCutoff]

example : ¬ expropriationCommencedAndInProgressAtCutoff True 20231227 False := by
  simp [expropriationCommencedAndInProgressAtCutoff]

example : otherPendingProceedingContinuesUnderCutoffLaw True True := by
  simp [otherPendingProceedingContinuesUnderCutoffLaw]

example : ownershipTransferWithinSections140And141TemporalScope 20231229 := by
  simp [ownershipTransferWithinSections140And141TemporalScope]

example : formerLawGovernsPrecommencementReserveMatter True 20231228 True := by
  simp [formerLawGovernsPrecommencementReserveMatter]

example : ¬ formerLawGovernsPrecommencementReserveMatter True 20231228 False := by
  simp [formerLawGovernsPrecommencementReserveMatter]

example : transitionalRegulationTimingGate 20251128 20251201 20251201 none (some 20231229) := by
  simp [transitionalRegulationTimingGate]

example : ¬ transitionalRegulationTimingGate 20251129 20251201 20251201 none none := by
  simp [transitionalRegulationTimingGate]

example : ¬ transitionalRegulationTimingGate 20251128 20251201 20251201 none (some 20231228) := by
  simp [transitionalRegulationTimingGate]

open QuebecLaw.HistoricalExpropriation.Provisions001To073

example :
    (HistoricalContext.mk True False
      (expropriationCommencedAndInProgressAtCutoff True 20231228 True)).applies := by
  simp [HistoricalContext.applies, expropriationCommencedAndInProgressAtCutoff]

example :
    ¬ (HistoricalContext.mk True False
      (expropriationCommencedAndInProgressAtCutoff True 20231229 True)).applies := by
  simp [HistoricalContext.applies, expropriationCommencedAndInProgressAtCutoff]

end QuebecLaw.Expropriation.Provisions189To249
