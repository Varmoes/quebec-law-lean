import QuebecLaw.StudentFinancialAssistance.Provisions040To077

namespace QuebecLaw.StudentFinancialAssistance.Provisions040To077Examples

open QuebecLaw.StudentFinancialAssistance.Provisions040To077

example : partTimeLoanCrossApplication True True 31 1 false :=
  ⟨True.intro, True.intro, by decide⟩

example : ¬ partTimeLoanCrossApplication True True 29 0 false :=
  fun crossApplication => (by decide : ¬ ((23 ≤ 29 ∧ 29 ≤ 28) ∨
    (29 = 29 ∧ false = true) ∨ (29 : Nat) = 30 ∨ (29 : Nat) = 31)) crossApplication.2.2

example : studentAddressChangeNotificationDuty True True True 30 :=
  ⟨True.intro, fun _ => ⟨True.intro, by decide⟩⟩

example : ¬ unentitledBursaryImmediateRepaymentGate True True False False True :=
  fun repayment => repayment.2.2.2.2 True.intro

example : falseDeclarationStudentAidIneligibilityGate True True False True :=
  ⟨True.intro, True.intro, Or.inr True.intro⟩

example : ¬ formerStudentDebtRecoveryGate True True True :=
  fun recovery => recovery.2.2 True.intro

end QuebecLaw.StudentFinancialAssistance.Provisions040To077Examples
