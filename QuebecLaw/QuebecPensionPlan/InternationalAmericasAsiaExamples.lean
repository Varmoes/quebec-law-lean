import QuebecLaw.QuebecPensionPlan.InternationalAmericasAsia

namespace QuebecLaw.QuebecPensionPlan.InternationalAmericasAsia

example : understandingSignatureDate .barbados = 19851127 := rfl
example : understandingSignatureDate .jamaica = 19880621 := rfl
example : understandingSignatureDate .philippines = 19961022 := rfl

example : sectionOneApplies (⟨True, True, True, False⟩ : CaseFacts .barbados) := by
  simp [sectionOneApplies]

example : ¬ sectionTwoImplementationConditions
    (⟨True, True, True, False⟩ : CaseFacts .jamaica) := by
  simp [sectionTwoImplementationConditions, sectionOneApplies]

example : ¬ sectionOneApplies (⟨False, True, True, True⟩ : CaseFacts .philippines) := by
  simp [sectionOneApplies]

end QuebecLaw.QuebecPensionPlan.InternationalAmericasAsia
