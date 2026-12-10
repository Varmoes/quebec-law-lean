import QuebecLaw.SustainableForestDevelopment.Provisions346To411

namespace QuebecLaw.SustainableForestDevelopment.Provisions346To411

example : legacyHolderEntitledToTimberGuarantee True True True 20111231 20130331 :=
  ⟨trivial, trivial, trivial, by decide, by decide⟩
example : ¬ revisedVolumeSubjectToReduction .firSpruceJackPineLarch 100000 := by
  unfold revisedVolumeSubjectToReduction reductionThreshold
  decide
example : ¬ otherFormerRegulationContinues True True False 9 := fun h => h.2.2.2.2 rfl
example : formerProceedingContinuesUnderFormerAct True := trivial
example : creeAgreementTransitionalRegulationConditions True True True 20130102 45 :=
  ⟨by decide, trivial, trivial, trivial, by decide⟩
example : namedFormerRuleContinues "186.5 paragraph 1" False := by
  unfold namedFormerRuleContinues preservedFormerProvisions
  exact ⟨by decide, id⟩

end QuebecLaw.SustainableForestDevelopment.Provisions346To411
