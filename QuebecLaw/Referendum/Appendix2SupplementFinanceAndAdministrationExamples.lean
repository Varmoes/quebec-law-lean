import QuebecLaw.Referendum.Appendix2SupplementFinanceAndAdministration

namespace QuebecLaw.Referendum.Appendix2SupplementFinanceAndAdministration

example : ¬ intervenorExpenseRequiresInvoice True 5999 := by
  simp [intervenorExpenseRequiresInvoice]

example : intervenorExpenseRequiresInvoice True 6000 := by
  simp [intervenorExpenseRequiresInvoice]

example : initialReferendumPublicityProhibited False True True 7 := by
  simp [initialReferendumPublicityProhibited]

example : ¬ initialReferendumPublicityProhibited False True True 8 := by
  simp [initialReferendumPublicityProhibited]

example : ¬ additionalClaimFundingRequired True True True := by
  simp [additionalClaimFundingRequired]

example : ¬ individualIntervenorAmendedDeclarations true True True False True True True True := by
  simp [individualIntervenorAmendedDeclarations]

example : individualIntervenorAmendedDeclarations false True True False True True True True := by
  simp [individualIntervenorAmendedDeclarations]

example : ¬ adaptedRuleApplies True True False False := by
  simp [adaptedRuleApplies, Appendix2Positions177To265.adaptedRuleApplies]

end QuebecLaw.Referendum.Appendix2SupplementFinanceAndAdministration
