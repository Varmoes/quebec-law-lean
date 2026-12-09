import QuebecLaw.ProfessionalCode.DentalTechnologistEquivalence

namespace QuebecLaw.ProfessionalCode.DentalTechnologistEquivalence

example : diplomaHoursMeetThresholds ⟨2115, 120, 105, 700, 700, 150⟩ :=
  ⟨by decide, by decide, by decide, by decide, by decide, by decide⟩
example : ¬ outdatedDiplomaRouteApplies True False := fun h => h.2
example : acceptedDocumentLanguage False True False False := Or.inr (Or.inl trivial)
example : ¬ committeeMemberEligible True := fun h => h trivial
example : firstDecisionAndWrittenNoticeTimely 10 100 115 :=
  ⟨⟨by decide, by decide⟩, ⟨by decide, by decide⟩⟩
example : ¬ priorRegulationApplies 20230921 := Nat.lt_irrefl 20230921

end QuebecLaw.ProfessionalCode.DentalTechnologistEquivalence
