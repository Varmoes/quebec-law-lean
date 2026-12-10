import QuebecLaw.ConsumerProtection.CreditInsuranceAndLoanTerms

namespace QuebecLaw.ConsumerProtection.CreditInsuranceAndLoanTerms

example : applicationServedTimely false = false := rfl
example : priorityHearingFactors.length = 6 := rfl
example : consumerObligationExtinguished true false = false := by decide
example : paymentsNeedNotBeReturned true true = true := by decide
example : specifiedInsurerConditionProhibited true true = true := by decide
example : choiceDisclosureRequired true = true := rfl
example : refusalOfConsumersInsuranceProhibited true true true = false := by decide
example : groupInsuranceConfirmationRequired true false = false := by decide
example : individualInsuranceDeliveryComplies 30 true true false = false := by decide
example : individualInsuranceDeliveryComplies 31 true false false = false := by decide
example : insuranceAmendmentRequired true false = false := by decide
example : amendmentChoiceComplies true true (some .payment) .term = false := by decide
example : amendmentChoiceComplies true true none .term = true := by decide
example : insuranceAmendmentComplies 10 true true true true = true := by decide
example : insuranceAmendmentComplies 11 true true true true = false := by decide
example : loanDisclosuresComply ⟨true, true, true, true, true, true, true, false,
    true, true, true, true⟩ = false := by decide
example : variableRateDisclosuresComply true true true true false true = true := by decide
example : consumerSaleDeemedLoan true 100 100 = false := by decide
example : consumerSaleDeemedLoan true 101 100 = true := by decide
example : renewalNoticeRequired true true = false := by decide
example : renewalNoticeComplies 21 true true false false = true := by decide
example : renewalNoticeComplies 21 true true true false = false := by decide
example : lateRenewalContinuationDays = 21 := rfl

end QuebecLaw.ConsumerProtection.CreditInsuranceAndLoanTerms
