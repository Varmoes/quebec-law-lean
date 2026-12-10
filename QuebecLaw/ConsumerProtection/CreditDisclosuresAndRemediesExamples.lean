import QuebecLaw.ConsumerProtection.CreditDisclosuresAndRemedies

namespace QuebecLaw.ConsumerProtection.CreditDisclosuresAndRemedies

example : additionalChargeAfterFailedPayment 43 (.incompleteAgreedTransfer true) = none := rfl
example : additionalChargeAfterFailedPayment 43 (.incompleteAgreedTransfer false) = some 43 := rfl

example : ¬ billingErrorResponseConforms True True False False False 61 .correction := by
  unfold billingErrorResponseConforms
  decide

example : ¬ creditIncreaseAmendmentConforms True True True True False := by
  unfold creditIncreaseAmendmentConforms
  decide

example : exemptedSections true .openCredit = [71, 83] := rfl

example : ¬ separateRateIncreaseNoticeRequired True False 400 500 := by
  unfold separateRateIncreaseNoticeRequired
  decide

example : separateRateIncreaseNoticeRequired True False 400 501 := by
  unfold separateRateIncreaseNoticeRequired
  decide

example : assigneeSolidaryLiabilityCap 700 (some 500) = 500 := rfl
example : judicialSuspensionAmount true true true true true 100 50 = none := rfl
example : judicialSuspensionAmount true true false false true 100 50 = some 50 := rfl
example : assessmentFailureRefund true 267 = some 267 := rfl

example : ¬ highCostObligationPresumedExcessive True 4500 4500 := by
  unfold highCostObligationPresumedExcessive
  decide

example : ¬ acceleratedBalancePayable True True True := by
  unfold acceleratedBalancePayable
  decide

end QuebecLaw.ConsumerProtection.CreditDisclosuresAndRemedies
