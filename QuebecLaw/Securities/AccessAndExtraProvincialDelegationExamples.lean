import QuebecLaw.Securities.AccessAndExtraProvincialDelegation

namespace QuebecLaw.Securities.AccessAndExtraProvincialDelegation

example : ¬ requiredFilingAccessible True True False := by
  simp [requiredFilingAccessible]

example : ¬ alternativePoliceDisclosureAuthorized True False True := by
  simp [alternativePoliceDisclosureAuthorized]

example : powerExcludedFromDelegation False False True False False := by
  simp [powerExcludedFromDelegation]

example : ¬ subdelegationQualifies True True True False := by
  simp [subdelegationQualifies]

example : ¬ appealOfTribunalExtraProvincialDecisionAvailable True True := by
  simp [appealOfTribunalExtraProvincialDecisionAvailable]

example : mayIncorporateByOrderForPrimaryJurisdiction True True True True := by
  simp [mayIncorporateByOrderForPrimaryJurisdiction]

end QuebecLaw.Securities.AccessAndExtraProvincialDelegation
