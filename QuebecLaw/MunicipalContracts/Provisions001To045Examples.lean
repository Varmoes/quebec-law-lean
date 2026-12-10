import QuebecLaw.MunicipalContracts.Provisions001To045

namespace QuebecLaw.MunicipalContracts.Provisions001To045

example : ¬ expressMunicipalBody True True False := by simp [expressMunicipalBody]
example : nonprofitMunicipalFinancingQualifies True True 100000000 50000000 := by
  simp [nonprofitMunicipalFinancingQualifies]
example : ¬ nonprofitMunicipalFinancingQualifies True True 100000000 49999999 := by
  simp [nonprofitMunicipalFinancingQualifies]
example : contractExpenditureCents 37 10 5 = 52 := rfl
example : ¬ procurementEvaluationCompliant True False False 2500000 := by
  simp [procurementEvaluationCompliant]
example : procurementEvaluationCompliant True True False 2500000 := by
  simp [procurementEvaluationCompliant]
example : ¬ qualificationCapAllowed True True 2 := by simp [qualificationCapAllowed]
example : usesOpenProcedure .designCompetition = true := rfl
example : usesOpenProcedure .writtenInvitation = false := rfl
example : ¬ writtenInvitationRequiredByDefault 10000000 10000000 := by
  simp [writtenInvitationRequiredByDefault]
example : openProcedureRequiredByDefault 10000000 10000000 := by
  simp [openProcedureRequiredByDefault]
example : ¬ expressionResponseCompliant True True True 6 := by
  simp [expressionResponseCompliant]
example : ¬ openQualificationRequirementMayApply True 1 := by
  simp [openQualificationRequirementMayApply]
example : overallEvaluationDocsCompliant True False True True := by
  simp [overallEvaluationDocsCompliant]
example : ¬ deferredPriceDocumentsCompliant True True 31 := by
  simp [deferredPriceDocumentsCompliant]

end QuebecLaw.MunicipalContracts.Provisions001To045
