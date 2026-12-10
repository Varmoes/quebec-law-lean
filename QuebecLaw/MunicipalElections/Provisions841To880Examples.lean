import QuebecLaw.MunicipalElections.Provisions841To880

namespace QuebecLaw.MunicipalElections.Provisions841To880

example : PenalPrescriptionYears648 588 = 10 := rfl
example : PenalPrescriptionYears648 595 = 7 := rfl
example : ¬ CouncilRosterNotice649 True 31 := by simp [CouncilRosterNotice649]
example : ¬ FormalityNoncomplianceAloneDoesNotInvalidate656 True True False := by
  simp [FormalityNoncomplianceAloneDoesNotInvalidate656]
example : ¬ CouncilMemberInformationProtected659_0_1 True True True False := by
  simp [CouncilMemberInformationProtected659_0_1]
example : ¬ ElectoralListInformationUse659_1 False True False := by
  simp [ElectoralListInformationUse659_1]
example : ¬ SeptemberElectorListTransmission659_5 True False True True := by
  simp [SeptemberElectorListTransmission659_5]

end QuebecLaw.MunicipalElections.Provisions841To880
