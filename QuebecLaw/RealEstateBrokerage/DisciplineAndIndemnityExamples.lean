import QuebecLaw.RealEstateBrokerage.DisciplineAndIndemnity

namespace QuebecLaw.RealEstateBrokerage.DisciplineAndIndemnity

example : ¬ mayRequestSyndicReview 31 True True := by simp [mayRequestSyndicReview]
example : investigationFeeReimbursementRequired .recommendCompletingInvestigation True := by
  simp [investigationFeeReimbursementRequired]
example : disciplineFineBounds true = (5000, 125000) := by decide
example : enforcementTrigger .licenceRevocation false true true = .servedOnRespondent := by decide
example : enforcementTrigger .publicationDecision false true false = .finalCourtDecisionServed := by
  decide
example : decisionServiceComplies 0 True False := by simp [decisionServiceComplies]
example : automaticSuspensionForUnpaidRemittance True False := by
  simp [automaticSuspensionForUnpaidRemittance]
example : ¬ subrogatedClaimWithinCap 101 100 := by simp [subrogatedClaimWithinCap]
example : ministerOrderEffectiveDate 20261210 (some 20261220) = 20261220 := by decide

end QuebecLaw.RealEstateBrokerage.DisciplineAndIndemnity
