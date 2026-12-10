import QuebecLaw.TeachersPension.Provisions135To199

namespace QuebecLaw.TeachersPension.Provisions135To199

private def verified : Applicability := ⟨True⟩

example : deferredPensionEligibility verified True True False False 10 :=
  ⟨trivial, trivial, trivial, by decide, id, id⟩

example : ¬ deferredPensionEligibility verified True True True False 12 :=
  fun h => h.2.2.2.2.1 trivial

example : successorContributionShortfall verified True True 60 100 40 :=
  ⟨trivial, trivial, trivial, by decide, by decide⟩

example : ¬ spousalWaiverOrRevocationValid verified True True False True :=
  fun h => h.2.2.2.1

example : doubledIndexRate .beforeJuly1982 401 false = 802 := by decide

example : doubledIndexRate .july1982Through1999 401 false = 202 := by decide

example : doubledIndexRate .fromJanuary2000 401 false = 401 := by decide

example : doubledIndexRate .fromJanuary2000 800 false = 1000 := by decide

example : firstIndexingProration verified True 180 360 200 100 :=
  ⟨trivial, trivial, by decide, by decide, by decide⟩

example : ¬ formerDeFactoSpousePartitionAllowed verified True True True False True True 51 100 :=
  fun h => (by decide : ¬ 2 * 51 ≤ 100) h.2.2.2.2.2.2

example : ¬ datedPensionRegulationAuthority verified True True .agreementSuspension 19900630 :=
  fun h => (by decide : ¬ markedRegulationHeadDate .agreementSuspension ≤ 19900630) h.2.2.2

example : datedPensionRegulationAuthority verified True True .agreementSuspension 19900701 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : ¬ section28RightsOverrideFromDate ⟨False⟩ true 19950101 := fun h => h.1

end QuebecLaw.TeachersPension.Provisions135To199
