import QuebecLaw.PublicEducation.Provisions051To100

namespace QuebecLaw.PublicEducation.Provisions051To100

example : ¬ issuanceBarredByConviction True True True True :=
  fun h => h.2.2.2 trivial

example : mustDeferApplicantExamination True False True True :=
  ⟨trivial, Or.inr trivial, trivial⟩

example : priorObservationPeriodMeetsMinimum True True False 10 0 :=
  ⟨trivial, trivial, Or.inr ⟨fun h => h, by decide⟩⟩

example : ¬ priorObservationPeriodMeetsMinimum True True True 30 29 :=
  fun h => h.2.2.elim (fun ordinary => (by decide : ¬ 30 ≤ 29) ordinary.2)
    (fun shorter => shorter.1 trivial)

example : ¬ smallSchoolCompositionVariationPermitted True True 60 4 4 :=
  fun h => (by decide : ¬ 60 < 60) h.2.1

example : parentSubstituteCountCompliant True 2 4 :=
  ⟨trivial, by decide, by decide⟩

example : governingBoardQuorum True 6 10 2 4 :=
  ⟨trivial, by decide, by decide⟩

example : ¬ governingBoardQuorum True 6 10 1 4 :=
  fun h => (by decide : ¬ 4 ≤ 2 * 1) h.2.2

example : boardTakesOfficeDate 20260915 20260930 = 20260915 := rfl

end QuebecLaw.PublicEducation.Provisions051To100
