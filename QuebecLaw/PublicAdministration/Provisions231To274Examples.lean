import QuebecLaw.PublicAdministration.Provisions231To274

namespace QuebecLaw.PublicAdministration.Provisions231To274

example : frenchBudgetReplacementApplies "A-21.1" "Schedule"
    "les prévisions budgétaires" "le budget de dépenses" := by
  unfold frenchBudgetReplacementApplies frenchBudgetDestinations frenchBudgetReplacements
  decide

example : contractRegulationAuthority .auditorGeneral "V-5.01" "61" := rfl

example : supplierRegistrationCarriesOver True True := ⟨trivial, trivial⟩

example : ¬ firstStrategicPlanTabledTimely True 20010401 :=
  fun h => (by decide : ¬ 20010401 < 20010401) h.2

example : governmentReportTimely 20051001 := by
  unfold governmentReportTimely
  decide

end QuebecLaw.PublicAdministration.Provisions231To274
