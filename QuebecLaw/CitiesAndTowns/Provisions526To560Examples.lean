import QuebecLaw.CitiesAndTowns.Provisions526To560

namespace QuebecLaw.CitiesAndTowns.Provisions526To560

example : ¬ interimSuspensionOrderEffective True True True True True False := by
  simp [interimSuspensionOrderEffective]

example : ¬ interimOrderContinues True True False := by simp [interimOrderContinues]

example : ¬ postCancellationRestrictionAvailable True True True 13 := by
  simp [postCancellationRestrictionAvailable]

example : permitViolationFineCompliant False True True 600 := by
  simp [permitViolationFineCompliant, fineWithinPermitRange]

example : ¬ permitViolationFineCompliant True False False 599 := by
  simp [permitViolationFineCompliant, fineWithinPermitRange]

example : ¬ municipalFacsimileSignatureEffective True True True True True True := by
  simp [municipalFacsimileSignatureEffective]

example : ¬ bylawAvoidsStatedNullityGrounds True True True True 1 := by
  simp [bylawAvoidsStatedNullityGrounds]

example : ¬ bylawPublicDisclosureCompliant True True True False := by
  simp [bylawPublicDisclosureCompliant]

example : ¬ bylawPublicationApprovalGate True True False := by
  simp [bylawPublicationApprovalGate]

example : ¬ preApprovalAmendmentByResolutionAllowed True True True True False := by
  simp [preApprovalAmendmentByResolutionAllowed]

example : ¬ bylawRemainsInForce True False True := by simp [bylawRemainsInForce]

example : ordinaryMunicipalFineCap true true = 4000 := rfl

end QuebecLaw.CitiesAndTowns.Provisions526To560
