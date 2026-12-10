import QuebecLaw.CreditAssessment.ComplaintRegulationHandling

namespace QuebecLaw.CreditAssessment.ComplaintRegulationHandling

example : policyEnablingAct .designatedCreditAssessmentAgent = "A-8.2" := rfl
example : chapterTwoApplies .designatedCreditAssessmentAgent = false := rfl
example : chapterTwoApplies .registeredSecuritiesDealerOrAdviser = true := rfl
example : isComplaint .arithmeticOrClericalCorrection False False True := trivial
example : ¬ isComplaint .privacyAccessOrRectification True True True := id
example : finalResponseTimely 90 True True := ⟨trivial, Or.inr ⟨trivial, Nat.le_refl _⟩⟩
example : ¬ finalResponseTimely 61 True False := by
  intro h
  rcases h.2 with ordinary | extended
  · exact (by decide : ¬ 61 ≤ 60) ordinary
  · exact extended.1
example : agreementTimely 40 (some 45) True := Or.inl ⟨trivial, by decide⟩
example : ¬ furtherExchangesRequired True False := And.right
example : multiEntityNoticeCompliant True True True False False :=
  fun _ => ⟨trivial, trivial, id⟩
example : fileRetentionPeriodMatches 5 5 := rfl

end QuebecLaw.CreditAssessment.ComplaintRegulationHandling
