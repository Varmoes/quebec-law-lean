import QuebecLaw.CreditAssessment.OrdersRegistryAndAdministrativePenalties

namespace QuebecLaw.CreditAssessment.OrdersRegistryAndAdministrativePenalties

example : ¬ ordinaryOrderMayIssue True True True True True 15 := by
  simp [ordinaryOrderMayIssue]

example : ¬ provisionalOrderQualifies True True True 16 := by
  simp [provisionalOrderQualifies]

example : ¬ registryChangeDeclarationRequired True True := by
  simp [registryChangeDeclarationRequired]

example : regulationAdoptionTimingComplies True True 30 := by
  simp [regulationAdoptionTimingComplies]

example : orderNoncompliancePenaltyMatches false True 10000 := by
  simp [orderNoncompliancePenaltyMatches]

end QuebecLaw.CreditAssessment.OrdersRegistryAndAdministrativePenalties
