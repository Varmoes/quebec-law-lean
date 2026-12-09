import QuebecLaw.CourtsOfJustice.JudicialBenefitsDutiesAndSittings

namespace QuebecLaw.CourtsOfJustice.JudicialBenefitsDutiesAndSittings

example : ¬ judicialExpenseReimbursable True True True True True := by
  unfold judicialExpenseReimbursable
  decide

example : supplementaryBenefitWithinCap 20 100 80 := by
  unfold supplementaryBenefitWithinCap
  decide

example : ¬ supplementaryBenefitWithinCap 21 100 80 := by
  unfold supplementaryBenefitWithinCap
  decide

example : ¬ annualGovernmentContributionSufficient True 100 99 := by
  unfold annualGovernmentContributionSufficient
  decide

example : orderEffectiveDate 20260102 none = 20260102 := rfl
example : orderEffectiveDate 20260102 (some 20260101) = 20260101 := rfl

example : ¬ arbitratorRolePermitted True False := by
  unfold arbitratorRolePermitted
  decide

example : ¬ sittingPresiderCountSatisfied 2 False := by
  unfold sittingPresiderCountSatisfied
  decide

end QuebecLaw.CourtsOfJustice.JudicialBenefitsDutiesAndSittings
