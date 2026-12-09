import QuebecLaw.ProfessionalCode.TribunalAppealsAndDisciplinaryNotices

namespace QuebecLaw.ProfessionalCode.TribunalAppealsAndDisciplinaryNotices

example : factumFilingCompliant .disciplinary 10 70 True 3 True := by
  simp [factumFilingCompliant, withinDays, factumPeriod]
example : ¬factumFilingCompliant .listedAdministrativeDecision 10 41 True 3 True := by
  simp [factumFilingCompliant, withinDays, factumPeriod]
example : ¬clericalCorrectionAvailable True True True False := by
  simp [clericalCorrectionAvailable]
example : decisionRevisionAvailable True False False True True True := by
  simp [decisionRevisionAvailable]
example : ¬administrativeAppealDecisionEnforceable True True False := by
  simp [administrativeAppealDecisionEnforceable]
example : administrativeAppealDecisionEnforceable False False True := by
  simp [administrativeAppealDecisionEnforceable]

end QuebecLaw.ProfessionalCode.TribunalAppealsAndDisciplinaryNotices
