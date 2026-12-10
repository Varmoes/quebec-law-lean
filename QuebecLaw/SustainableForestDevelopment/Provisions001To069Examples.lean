import QuebecLaw.SustainableForestDevelopment.Provisions001To069

open QuebecLaw.SustainableForestDevelopment.Provisions001To069

example : ¬ creeAgreementExempts True True False := by simp [creeAgreementExempts]

example : creeDraftRegulationConsultationComplies True 45 := by
  simp [creeDraftRegulationConsultationComplies]

example : ¬ creeDraftRegulationConsultationComplies True 44 := by
  simp [creeDraftRegulationConsultationComplies]

example : ¬ protectedForestBoundaryChangeAvailable True False True False := by
  simp [protectedForestBoundaryChangeAvailable]

example : ¬ protectedForestAuthorizationAvailable True True True False := by
  simp [protectedForestAuthorizationAvailable]

example : ¬ salmonRiverActivityProhibited True True True := by simp [salmonRiverActivityProhibited]

example : chiefForesterAppointmentComplies True True False 0 0 5 := by
  simp [chiefForesterAppointmentComplies]

example : allowableCutRegime 20180331 = .beforeApril2018 := rfl
example : allowableCutRegime 20180401 = .fromApril2018 := rfl

example : operationalChangeConsultationRequired False True := by
  simp [operationalChangeConsultationRequired]

example : ¬ specialPlanMayBePrepared True False False := by simp [specialPlanMayBePrepared]
