import QuebecLaw.ProfessionalCode.GovernmentRegulationAndRadiology

namespace QuebecLaw.ProfessionalCode.GovernmentRegulationAndRadiology

example : ¬ governmentSubstitutionAvailable True False := by
  unfold governmentSubstitutionAvailable
  decide

example : ¬ riskSharingClauseException True False := by
  unfold riskSharingClauseException
  decide

example : governmentStandardCompulsory True True False False := by
  unfold governmentStandardCompulsory
  decide

example : ¬ governmentStandardCompulsory True True True False := by
  unfold governmentStandardCompulsory
  decide

example : ¬ disciplinaryProcedureRegulationGate True True False := by
  unfold disciplinaryProcedureRegulationGate
  decide

example : radiologyPermitRuleSatisfied True True False := by
  unfold radiologyPermitRuleSatisfied
  decide

example : ¬ radiologyPermitRuleSatisfied True False False := by
  unfold radiologyPermitRuleSatisfied
  decide

end QuebecLaw.ProfessionalCode.GovernmentRegulationAndRadiology
