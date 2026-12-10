import QuebecLaw.HighwaySafety.ProceedingsAndResponsibilities

namespace QuebecLaw.HighwaySafety.ProceedingsAndResponsibilities

example : ¬ mechanicCompetencyCertificateRequired True False True := by
  unfold mechanicCompetencyCertificateRequired
  decide

example : ¬ personMayAffixProgramSticker False := id

example : ¬ freshCertificationApplicationAllowed True True False := by
  unfold freshCertificationApplicationAllowed
  decide

example : ¬ mechanicConformityProofAllowed True True False True := by
  unfold mechanicConformityProofAllowed
  decide

example : ¬ inspectorIdentificationRequirementMet True True False := by
  unfold inspectorIdentificationRequirementMet
  decide

example : section545Fine 3 = (300, 600) := rfl
example : section545_1Fine false true .major = none := rfl
example : section545_1Fine true true .minor = some (60, 100) := rfl
example : section546_0_1Fine true .higher = (700, 2100) := rfl
example : section546_0_1Fine false .higher = (300, 600) := rfl
example : section546_0_4Fine false = none := rfl

example : ¬ societeMustProhibitOperation True False := by
  unfold societeMustProhibitOperation
  decide

example : insurerMustNotifyVehicleCondition True True False True := by
  unfold insurerMustNotifyVehicleCondition
  decide

example : ¬ insurerMustNotifyVehicleCondition True False True True := by
  unfold insurerMustNotifyVehicleCondition
  decide

end QuebecLaw.HighwaySafety.ProceedingsAndResponsibilities
