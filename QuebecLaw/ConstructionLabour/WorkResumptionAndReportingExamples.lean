import QuebecLaw.ConstructionLabour.WorkResumptionAndReporting

namespace QuebecLaw.ConstructionLabour.WorkResumptionAndReporting

example : mayAuthorizeResumption True ⟨True, False, False, True, True, False, True⟩ :=
  ⟨trivial, trivial, False.elim, trivial, fun _ => Or.inr trivial⟩
example : mayRequestReview True True True 10 := ⟨trivial, trivial, trivial, by decide⟩
example : ¬ mayRequestReview True True True 11 :=
  fun review => (by decide : ¬ 11 ≤ 10) review.2.2.2
example : ¬ mayFileTrueCopy .unreviewedSection7_4 True True True True :=
  fun filing => filing.2.2.2 trivial
example : compliantTabling false 40 15 := by unfold compliantTabling; decide
example : remunerationValue ⟨20, 1, 2, 3, 4, 5⟩ = 35 := rfl
example : disclosePartPeriodOfficer True 5 := ⟨trivial, by decide, by decide⟩
example : budgetAutomaticallyOperativeJanuary1 False := id
example : ¬ compliantParliamentaryHearing True True 5 :=
  fun hearing => (by decide : ¬ 5 ≤ 4) hearing.2.2

end QuebecLaw.ConstructionLabour.WorkResumptionAndReporting
