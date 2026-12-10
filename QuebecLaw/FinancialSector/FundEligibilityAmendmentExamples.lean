import QuebecLaw.FinancialSector.FundEligibilityAmendment

namespace QuebecLaw.FinancialSector.FundEligibilityAmendment

example : ¬ claimSubmissionComplies True True True True True False := by
  simp [claimSubmissionComplies]

example : ¬ inabilityToSubmitEstablished True False := by
  simp [inabilityToSubmitEstablished]

example : scheduledRateDollars .section17 .mutualFundDealing = 180 := rfl

example : roundContributionCentsToDollars 10050 = 101 := rfl

example : transitionalSection16TableStatedByEdition .french True 60000000 := by
  simp [transitionalSection16TableStatedByEdition]

example : ¬ transitionalSection16TableStatedByEdition .english True 60000000 := by
  simp [transitionalSection16TableStatedByEdition]

example : amendmentEffectiveYYYYMMDD = 20260604 := rfl

end QuebecLaw.FinancialSector.FundEligibilityAmendment
