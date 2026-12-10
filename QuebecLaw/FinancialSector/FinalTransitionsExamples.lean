import QuebecLaw.FinancialSector.FinalTransitions

namespace QuebecLaw.FinancialSector.FinalTransitions

example : ¬ syndicMayFileLegacyComplaint True True 20040201 := by
  simp [syndicMayFileLegacyComplaint]

example : legacyAuthorityForAct .financialServicesCooperatives = .inspectorGeneral := rfl

example : legacyAuthorityDesignationApplies .capitalRegionalEtCooperatifDesjardins
    "20" True 20040131 := by
  simp [legacyAuthorityDesignationApplies, legacyAuthoritySections]

example : legacyOrganizationMayContinue True False True True :=
  ⟨trivial, Or.inr trivial, trivial⟩

example : ¬ predecessorRegulationContinues True True True := by
  simp [predecessorRegulationContinues]

example : transitionalRegulationEffectiveDate 20030401 (some 20030501) = 20030501 := rfl

example : ¬ transitionalRegulationMayApplyRetroactively True 20021210 := by
  simp [transitionalRegulationMayApplyRetroactively]

example : ministerResponsible = .finance := rfl

end QuebecLaw.FinancialSector.FinalTransitions
