import QuebecLaw.FinancialCooperatives.EstablishmentNameAndOrganisation

namespace QuebecLaw.FinancialCooperatives.EstablishmentNameAndOrganisation

example : ¬ CreditUnionDomesticNameComplies True True False := by
  simp [CreditUnionDomesticNameComplies]

example : RenameDecisionMayBeContested False True True 30 := by
  simp [RenameDecisionMayBeContested]

example : ¬ RenameDecisionMayBeContested True False True 31 := by
  simp [RenameDecisionMayBeContested]

example : ¬ SameDistrictMoveNoticesTimely True True True True 10 11 := by
  simp [SameDistrictMoveNoticesTimely]

example : QualifyingSharesComply none 1 := by
  rfl

end QuebecLaw.FinancialCooperatives.EstablishmentNameAndOrganisation
