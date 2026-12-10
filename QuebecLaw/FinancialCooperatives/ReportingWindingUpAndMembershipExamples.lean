import QuebecLaw.FinancialCooperatives.ReportingWindingUpAndMembership

namespace QuebecLaw.FinancialCooperatives.ReportingWindingUpAndMembership

example : WindingUpResolutionEligible True 20 15 := by
  simp [WindingUpResolutionEligible]

example : ¬ WindingUpResolutionEligible True 20 14 := by
  simp [WindingUpResolutionEligible]

example : ¬ PropertyProceedingsSuspended True True True := by
  simp [PropertyProceedingsSuspended]

example : ¬ FederationMembershipRequired True False True := by
  simp [FederationMembershipRequired]

end QuebecLaw.FinancialCooperatives.ReportingWindingUpAndMembership
