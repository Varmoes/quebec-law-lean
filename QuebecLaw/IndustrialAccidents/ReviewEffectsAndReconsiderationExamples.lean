import QuebecLaw.IndustrialAccidents.ReviewEffectsAndReconsideration

namespace QuebecLaw.IndustrialAccidents.ReviewEffectsAndReconsideration

example : section360Routes true .chapterIX 30 = ⟨true, true⟩ := by decide
example : section360Routes true .chapterX 60 = ⟨false, true⟩ := by decide
example : section360Routes true .bureauMedicalOpinion 61 = ⟨false, false⟩ := by decide
example : section360Routes true .other 0 = ⟨false, false⟩ := by decide
example : tribunalMustReferToCommission true true = true := by decide
example : originalDecisionEffect false true = .uponFinality := by decide
example : reviewDecisionEffect false false true = .uponFinality := by decide
example : mayCountForEmployerAssessment true false = true := by decide
example : paidBenefitRecoverable true false false = false := by decide
example : paidBenefitRecoverable true false true = true := by decide
example : indemnityInterest true false 100 [1 / 10, 1 / 10] = 21 := by decide
example : errorReconsiderationAvailable false true false true true 0 = false := by decide
example : errorReconsiderationAvailable false true false true false 90 = true := by decide
example : newFactReconsiderationAvailable false true 91 = false := by decide
example : newFactReconsiderationAvailable true true 0 = false := by decide
example : 363 ∈ provisionsApplyingToReconsideration := by decide
example : tribunalExpenseWithinContributionScope false true = false := by decide

end QuebecLaw.IndustrialAccidents.ReviewEffectsAndReconsideration
