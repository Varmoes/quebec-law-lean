import QuebecLaw.TrustCompanies.ScopeAndAuthorization

namespace QuebecLaw.TrustCompanies.ScopeAndAuthorization

example : ¬ CorporateControlHeld False False 50 100 := by
  simp [CorporateControlHeld]

example : SignificantInterestThreshold 10 100 := by
  simp [SignificantInterestThreshold]

example : ¬ TrustAuthorizationApplicantClassEligible True False 4_999_999 := by
  simp [TrustAuthorizationApplicantClassEligible]

example : AdverseDecisionProcedureSatisfied True False False False 0 := by
  simp [AdverseDecisionProcedureSatisfied]

end QuebecLaw.TrustCompanies.ScopeAndAuthorization
