import QuebecLaw.ManagementPersonnelPension.SupplementaryBenefitsRegulation

namespace QuebecLaw.ManagementPersonnelPension.SupplementaryBenefitsRegulation

example : actuarialValue 100 200 = 160 := by decide
example : assessmentRate 20020630 = some 534 := by decide
example : assessmentRate 20020801 = some 460 := by decide
example : relationshipPeriodCovered True True False True :=
  ⟨trivial, trivial, Or.inr trivial⟩
example : ¬ decreeSection5RemainsApplicable True False := fun h => h.2

end QuebecLaw.ManagementPersonnelPension.SupplementaryBenefitsRegulation
