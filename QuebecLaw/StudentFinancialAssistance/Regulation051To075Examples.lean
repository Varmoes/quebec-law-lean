import QuebecLaw.StudentFinancialAssistance.Regulation051To075

namespace QuebecLaw.StudentFinancialAssistance.Regulation051To075

example : incomeDropSupplementMatches True True True True 10000 9000 600 300 100 := by
  simp [incomeDropSupplementMatches]

example : ¬ partTimeStudentDeemedFullTime True True False 19 True True False False := by
  simp [partTimeStudentDeemedFullTime]

example : monthlyLoanIncreaseMatches True 2 .collegeUnsubsidizedProgram 100 910 := by
  simp [monthlyLoanIncreaseMatches, monthlyLoanIncreaseDollars]

example : smallBursaryRequiresLoanOnly True 2499 := by
  simp [smallBursaryRequiresLoanOnly]

example : ¬ smallBursaryRequiresLoanOnly True 2500 := by
  simp [smallBursaryRequiresLoanOnly]

example : ¬ bursaryLossLoanPortionIncreaseMatches True True 0 0 100 200 100 := by
  simp [bursaryLossLoanPortionIncreaseMatches]

example : ordinaryLoanEligibilityPeriodMatches True .collegeTechnical 32 47 := by
  unfold ordinaryLoanEligibilityPeriodMatches
  decide

example : guaranteedLoanDebtWithinCap True .undergraduate 28 36000 := by
  simp [guaranteedLoanDebtWithinCap, maximumDebtDollars]

example : ¬ guaranteedLoanDebtWithinCap True .undergraduate 27 36000 := by
  simp [guaranteedLoanDebtWithinCap, maximumDebtDollars]

example : fullExemptionInterruptionExtensionMatches True True (.electedStudentAssociationService 30) 24 := by
  unfold fullExemptionInterruptionExtensionMatches
  decide

example : technicalCollegeLoanRemissionMatches True True True True True 10000 1200 1200 := by
  unfold technicalCollegeLoanRemissionMatches
  decide

end QuebecLaw.StudentFinancialAssistance.Regulation051To075
