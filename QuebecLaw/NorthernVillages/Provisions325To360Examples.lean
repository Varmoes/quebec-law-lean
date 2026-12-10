import QuebecLaw.NorthernVillages.Provisions325To360

namespace QuebecLaw.NorthernVillages.Provisions325To360

example : ¬ postResignationPensionNoticeTimely True True False := fun h => h.2.2

example : ¬ ministerFixedPensionEntitlement True True := fun h => h.2 trivial

example : draftContractSubmissionRequired 5001 True := .inl (by decide)

example : ¬ draftContractSubmissionRequired 5000 True :=
  fun h => h.elim (fun lt => (by decide : ¬ 5000 < 5000) lt) (fun h => h trivial)

example : ¬ delegatedCouncilFunctionAllowed True False 11 10 :=
  fun h => (by decide : ¬ 11 ≤ 10) h.2.2

example : viceChairExercisesChairPowers False True := .inr trivial

example : executiveQuorum 3 := by
  unfold executiveQuorum
  decide

example : ¬ remoteMemberDeemedPresent True True False := fun h => h.2.2

example : councilFunctionRemuneration2026 3 = 120930 := rfl

example : expenseIndemnity 100 80 = 80 := rfl

example : cpiIndexedAmount 105 100 110 = some 116 := rfl

example : cpiIndexedAmount 105 100 99 = none := rfl

example : amountWhenIncreaseImpossible 105 = 105 := rfl

example : transitionAllowanceAuthorized True True 24 := ⟨trivial, trivial, by decide⟩

example : ¬ officerVacancyFilledTimely True True 31 :=
  fun h => (by decide : ¬ 31 ≤ 30) h.2.2

example : ¬ officerMayAuthorizeDelegatedExpenditure True True True False := fun h => h.2.2.2

end QuebecLaw.NorthernVillages.Provisions325To360
