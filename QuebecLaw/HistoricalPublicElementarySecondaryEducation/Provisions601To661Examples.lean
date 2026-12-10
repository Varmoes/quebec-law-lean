import QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions601To661

namespace QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions601To661

private def verified : HistoricalContext := ⟨True⟩

example : historicalNurserySchool verified 10 180 True True :=
  ⟨trivial, trivial, trivial, by decide, by decide⟩

example : ¬ historicalNurserySchool verified 9 180 True True :=
  fun h => (by decide : ¬ 9 ≥ 10) h.2.2.2.1

example : ¬ dayCareContributionNotice verified 16 True True True :=
  fun h => (by decide : ¬ 16 ≤ 15) (h.2 ⟨trivial, trivial⟩).2

example : expiredPermitTemporaryPermit verified True False True True :=
  ⟨trivial, trivial, Or.inr trivial, trivial⟩

example : ¬ historicalEducationActReplacement verified True False True False :=
  fun h => h.2.2.2.1 trivial

example : northernEducationOptIn verified 5 8 (some 8) True True True :=
  ⟨trivial, trivial, trivial, trivial, by decide, by decide⟩

example : ¬ northernEducationOptIn verified 5 7 (some 8) True True True :=
  fun h => (by decide : ¬ 8 ≤ 7) h.2.2.2.2.2

example : ¬ historicalOverrideScope ⟨False⟩ 2 :=
  fun h => h.1

end QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions601To661
