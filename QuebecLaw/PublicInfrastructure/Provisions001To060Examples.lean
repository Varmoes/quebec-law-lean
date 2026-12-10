import QuebecLaw.PublicInfrastructure.Provisions001To060

namespace QuebecLaw.PublicInfrastructure.Provisions001To060

example : fundedAppointedBodyClass True 50 100 := by simp [fundedAppointedBodyClass]
example : ¬ fundedAppointedBodyClass True 49 100 := by simp [fundedAppointedBodyClass]
example : ¬ majorProjectPlanInclusionGate true False True True := by
  simp [majorProjectPlanInclusionGate]
example : majorProjectPlanInclusionGate false False True True := by
  simp [majorProjectPlanInclusionGate]
example : ¬ ordinaryProjectControlBySociete True True True False False := by
  simp [ordinaryProjectControlBySociete]
example : ¬ ordinaryProjectControlBySociete True True False True False := by
  simp [ordinaryProjectControlBySociete]
example : landReserveTransferConsideration 30 10 5 45 := by simp [landReserveTransferConsideration]
example : ¬ societeSubsidiaryControlCriteria 5000 False False := by
  simp [societeSubsidiaryControlCriteria]
example : ¬ highOutstandingDebtAuthorizationTrigger True 120 100 := by
  simp [highOutstandingDebtAuthorizationTrigger]
example : bindingDirectiveTablingDeadline True 15 := by simp [bindingDirectiveTablingDeadline]

end QuebecLaw.PublicInfrastructure.Provisions001To060
