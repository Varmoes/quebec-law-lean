import QuebecLaw.PublicAdministration.Provisions047To092

namespace QuebecLaw.PublicAdministration.Provisions047To092

example : ¬ appropriationPeriodAllowed 4 := by simp [appropriationPeriodAllowed]
example : netVotedActualCeiling 100 25 = 125 := by rfl
example : ¬ specialWarrantAvailable 19 True True True := by simp [specialWarrantAvailable]
example : specialWarrantAvailable 20 True True True := by simp [specialWarrantAvailable]
example : ¬ balanceLapses True True := by simp [balanceLapses]
example : ¬ authorizedGrantUseReportRequired True True := by simp [authorizedGrantUseReportRequired]
example : treasuryBoardQuorum 3 := by simp [treasuryBoardQuorum]
example : ¬ serviceDesignationValid True True True := by simp [serviceDesignationValid]
example : ¬ managementDirectiveBinding True True False True := by simp [managementDirectiveBinding]
example : ¬ procurementDirectiveDutySatisfied True True True False := by
  simp [procurementDirectiveDutySatisfied]

end QuebecLaw.PublicAdministration.Provisions047To092
