import QuebecLaw.MunicipalCommission.Provisions001To050

namespace QuebecLaw.MunicipalCommission.Provisions001To050

example : memberAppointmentTermGate 7 True False := by simp [memberAppointmentTermGate]
example : ¬ memberAppointmentTermGate 7 True True := by simp [memberAppointmentTermGate]
example : ¬ memberAppointmentTermGate 6 False False := by simp [memberAppointmentTermGate]
example : referredPanelQuorum 3 2 := by simp [referredPanelQuorum]
example : ¬ ordinaryInvestigationGate True True True := by simp [ordinaryInvestigationGate]
example : municipalExpenseOrderGate False False False True 100000 := by
  simp [municipalExpenseOrderGate]
example : ¬ publicInquiryPowersGate True True True True := by simp [publicInquiryPowersGate]
example : mediationTimeGate 31 True := by simp [mediationTimeGate]
example : ¬ mediationTimeGate 31 False := by simp [mediationTimeGate]
example : ¬ sameMemberHearingBar True True True True := by simp [sameMemberHearingBar]
example : ¬ arbitrationCCPDirectRange 624 := by simp [arbitrationCCPDirectRange]
example : supralocalEquipmentGate True 2 False False True := by simp [supralocalEquipmentGate]

end QuebecLaw.MunicipalCommission.Provisions001To050
