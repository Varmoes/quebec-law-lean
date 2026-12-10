import QuebecLaw.FireSafety.PolicyPlanAppendix

namespace QuebecLaw.FireSafety.PolicyPlanAppendix

example : ¬ requiredPlanDocumentsAccompanyProposal True True False := by
  simp [requiredPlanDocumentsAccompanyProposal]

example : selectedPlanGuideTopicsAddressed True ⟨True, True, True, False, False⟩ := by
  simp [selectedPlanGuideTopicsAddressed]

example : ¬ selectedPlanGuideTopicsAddressed True ⟨True, True, True, True, False⟩ := by
  simp [selectedPlanGuideTopicsAddressed]

end QuebecLaw.FireSafety.PolicyPlanAppendix
