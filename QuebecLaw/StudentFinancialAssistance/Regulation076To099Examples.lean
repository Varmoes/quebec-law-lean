import QuebecLaw.StudentFinancialAssistance.Regulation076To099

namespace QuebecLaw.StudentFinancialAssistance.Regulation076To099Examples

open QuebecLaw.StudentFinancialAssistance.Regulation076To099
open Std.Internal (Rat)

example : ministerInterestRateBasisPoints True 300 461 :=
  ⟨True.intro, by decide⟩

example : borrowerVariableInterestBasisPoints True 450 500 :=
  ⟨True.intro, by decide⟩

example : precariousIncomeThreshold 15 1 true = (31575175 : Rat) / 10000 := by decide

example : minimumAffordableMonthlyPayment 10000 2000 0 false = 2000 := by decide

example : ¬ studentLoanDefaultGround True False False True 30 := by
  intro rule
  rcases rule.2 with bankruptcy | agreement | missed
  · exact bankruptcy
  · exact agreement
  · exact (by decide : ¬ 30 < 30) missed.2

example : partTimeResourcesEligibilityGate True true false false 0 74999 :=
  ⟨True.intro, by decide⟩

example : ¬ partTimeResourcesEligibilityGate True true true false 0 43575 :=
  fun rule => (by decide : ¬ (43575 : Rat) < 43575) rule.2

example : partTimeHourlySchoolFeeAllowance True .privateCollege 10 (1408 / 10) :=
  ⟨True.intro, by decide⟩

end QuebecLaw.StudentFinancialAssistance.Regulation076To099Examples
