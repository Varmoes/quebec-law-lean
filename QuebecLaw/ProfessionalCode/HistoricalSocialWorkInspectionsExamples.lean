import QuebecLaw.ProfessionalCode.HistoricalSocialWorkInspections

namespace QuebecLaw.ProfessionalCode.HistoricalSocialWorkInspections

example : ¬ HistoricalScope True 20240601 := fun h => Nat.lt_irrefl _ h.2
example : generalInspectionNoticeComplies True True True True True 10 25 :=
  ⟨trivial, trivial, trivial, trivial, trivial, by decide⟩
example : specialInquiryNoticeComplies True True False False False 10 10 :=
  ⟨trivial, Or.inl trivial⟩
example : generalReportTimely True true 20 35 := ⟨trivial, by decide, by decide⟩
example : ¬ generalReportTimely True true 20 36 :=
  fun h => (by decide : ¬ 36 ≤ 20 + 15) h.2.2
example : ¬ closedHearingAllowed True False True := fun h => h.2.1
example : recordingCostSplit true true = some (0, 100) := rfl
example : ¬ memberMayHearAndRecommend True True := fun h => h.2 trivial
example : scheduleIIIFactsFieldsComply True True True True True True True :=
  ⟨trivial, trivial, trivial, trivial, trivial, trivial, trivial⟩

end QuebecLaw.ProfessionalCode.HistoricalSocialWorkInspections
