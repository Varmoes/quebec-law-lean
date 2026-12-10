import QuebecLaw.RealEstateBrokerage.ContractsAndOrganization

namespace QuebecLaw.RealEstateBrokerage.ContractsAndOrganization

example : PostExpiryRemunerationExceptionApplies True True True True 180 := by
  simp [PostExpiryRemunerationExceptionApplies]

example : ¬ PostExpiryRemunerationExceptionApplies True True True True 181 := by
  simp [PostExpiryRemunerationExceptionApplies]

example : ¬ OverlappingContractMustBeTerminated True True True True := by
  simp [OverlappingContractMustBeTerminated]

example : ¬ LicenceInterventionNoticeSatisfied True True True 14 := by
  simp [LicenceInterventionNoticeSatisfied]

end QuebecLaw.RealEstateBrokerage.ContractsAndOrganization
