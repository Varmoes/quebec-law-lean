import QuebecLaw.MunicipalMontrealTransit.Provisions001To046

namespace QuebecLaw.MunicipalMontrealTransit.Provisions001To046

example : intermunicipalBoardEstablishment 20160101 True True True True := by
  simp [intermunicipalBoardEstablishment, historicalApplicability]

example : ¬ intermunicipalBoardEstablishment 20170601 True True True True := by
  simp [intermunicipalBoardEstablishment, historicalApplicability]

example : ¬ serviceSupplierGate 20160101 False True True := by
  simp [serviceSupplierGate, historicalApplicability]

example : agencyMayDisallowChangedExternalLink 20160101 True True True 30 := by
  simp [agencyMayDisallowChangedExternalLink, historicalApplicability]

example : ¬ agencyMayDisallowChangedExternalLink 20160101 True True True 31 := by
  simp [agencyMayDisallowChangedExternalLink, historicalApplicability]

example : ¬ fareOrScheduleEffectiveGate 20160101 True True 16 14 := by
  simp [fareOrScheduleEffectiveGate, historicalApplicability]

example : newBoardExecutiveCommitteeGate 20160101 True True True 11 := by
  simp [newBoardExecutiveCommitteeGate, historicalApplicability]

example : ¬ newBoardExecutiveCommitteeGate 20160101 True True True 10 := by
  simp [newBoardExecutiveCommitteeGate, historicalApplicability]

example : ¬ automaticRenewalGate 20160101 True True True False := by
  simp [automaticRenewalGate, historicalApplicability]

example : ¬ temporaryExtensionAtTerm 20160101 True True True 61 := by
  simp [temporaryExtensionAtTerm, historicalApplicability]

end QuebecLaw.MunicipalMontrealTransit.Provisions001To046
