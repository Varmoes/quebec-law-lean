import QuebecLaw.Expropriation.Provisions064To126

namespace QuebecLaw.Expropriation.Provisions064To126

example : examinationDurationAllowed 300 False := by simp [examinationDurationAllowed]
example : ¬ examinationDurationAllowed 301 False := by simp [examinationDurationAllowed]
example : examinationDurationAllowed 301 True := by simp [examinationDurationAllowed]
example : expenditureBudgetRequired 700000 750000 := by
  unfold expenditureBudgetRequired
  decide
example : ¬ compensationApproachListed true 3 := by simp [compensationApproachListed]
example : compensationApproachListed true 4 := by simp [compensationApproachListed]
example : residentialInjuryMinimum 900 150 = 2850 := by rfl
example : ¬ highestApplicableProvenAward 9 [] := by simp [highestApplicableProvenAward]
example : ¬ lowestApplicableProvenAward 9 [] := by simp [lowestApplicableProvenAward]
example : ¬ appreciationIndemnityEligible True True True := by simp [appreciationIndemnityEligible]
example : ¬ durationThreshold False True False := by simp [durationThreshold]
example : provisionalOverpaymentRestitution 500 700 = 200 := by rfl

end QuebecLaw.Expropriation.Provisions064To126
