import QuebecLaw.StudentFinancialAssistance.Regulation026To050

namespace QuebecLaw.StudentFinancialAssistance.Regulation026To050

example : monthlyExpenseExclusion True False False False False False 3 :=
  ⟨trivial, Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (by decide)))))⟩

example : schoolFeeCapMet True True 6000 :=
  ⟨trivial, trivial, by decide⟩

example : ¬ compensatoryLoanEligible True True 900 900 :=
  fun h => (by decide : ¬ 900 < 900) h.2.2

example : deemedEnrollmentLivingExpenseDecicents true 400000 = 663000 := rfl

example : trainingLivingExpenseDollars 5 = 2810 := rfl

example : childDayCarePaymentQuarterCents true 49 900 = 0 := rfl
example : childDayCarePaymentQuarterCents true 50 900 = 38700 := rfl
example : childDayCarePaymentQuarterCents true 51 900 = 77400 := rfl

example : medicalExpenseFrenchCents 2500 = 900 := rfl
example : medicalExpenseEnglishLiteralCents 2500 = 0 := rfl

example : ¬ interruptionSupplementEligible True True True True True 4 :=
  fun h => h.2.2.2.2.1 trivial

end QuebecLaw.StudentFinancialAssistance.Regulation026To050
