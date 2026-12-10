import QuebecLaw.DepositProtection.DepositAuthorizationApplications

namespace QuebecLaw.DepositProtection.DepositAuthorizationApplications

example : ¬ authorizationRequired True True := by simp [authorizationRequired]

example : satisfiesClassAndCapitalConditions .outsideQuebecCooperativeUnderAgreement 5000000 := by
  simp [satisfiesClassAndCapitalConditions, LegalPersonClass.eligibleClass,
    LegalPersonClass.capitalFloorApplies]

example : ¬ satisfiesClassAndCapitalConditions .outsideQuebecCooperativeUnderAgreement 4999999 := by
  simp [satisfiesClassAndCapitalConditions, LegalPersonClass.eligibleClass,
    LegalPersonClass.capitalFloorApplies]

example : ¬ quebecSavingsCompany .authorizedTrustCompany True := by simp [quebecSavingsCompany]

example : ¬ shortFormInformationCompliant .titleThreeCorporationNotAuthorizedAsTrustCompany
    True True True True := by simp [shortFormInformationCompliant, LegalPersonClass.withinShortFormCategories]

end QuebecLaw.DepositProtection.DepositAuthorizationApplications
