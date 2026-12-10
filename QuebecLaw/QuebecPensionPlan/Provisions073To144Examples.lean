import QuebecLaw.QuebecPensionPlan.Provisions073To144

namespace QuebecLaw.QuebecPensionPlan.Provisions073To144

private def verified : Applicability := ⟨True, True⟩
private def unverified : Applicability := ⟨True, False⟩

example : maximumContributoryEarnings verified 70000 3500 80000 66500 10000 := by
  simp [maximumContributoryEarnings, Applicability.verified, verified]
example : historicalBaseRate verified 1998 640 := by
  simp [historicalBaseRate, Applicability.verified, verified]
example : historicalBaseRate verified 2002 940 := by
  simp [historicalBaseRate, Applicability.verified, verified]
example : firstAdditionalRate verified 2041 200 := by
  simp [firstAdditionalRate, Applicability.verified, verified]
example : ¬ firstAdditionalRate verified 2042 200 := by
  simp [firstAdditionalRate, Applicability.verified, verified]
example : secondAdditionalRate verified 2024 800 := by
  simp [secondAdditionalRate, Applicability.verified, verified]
example : ¬ secondAdditionalRate unverified 2024 800 := by
  simp [secondAdditionalRate, Applicability.verified, unverified]
example : selfEmployedSecondAdditionalContribution verified 2024 800 1000 2000 1500 80 := by
  simp [selfEmployedSecondAdditionalContribution, Applicability.verified, verified, Nat.min_def]
example : filingObjection verified 90 True := by
  simp [filingObjection, Applicability.verified, verified]
example : ¬ filingObjection verified 91 True := by
  simp [filingObjection, Applicability.verified, verified]

end QuebecLaw.QuebecPensionPlan.Provisions073To144
