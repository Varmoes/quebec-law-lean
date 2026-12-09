import QuebecLaw.GeneralLease.GeneralLeaseRemediesAndTransfer

namespace QuebecLaw.GeneralLease

example : (LesseeWorkAccounting.mk true true false false).compliesWithArticle1869 = true := rfl
example : (LesseeWorkAccounting.mk true true true false).compliesWithArticle1869 = false := rfl
example : (LesseeWorkAccounting.mk true false true true).compliesWithArticle1869 = false := rfl
example : article1869ReimbursementWithinAuthorization 300 100 (some 300) = some 200 := by decide
example : article1869ReimbursementWithinAuthorization 100 200 none = some 0 := by decide
example : article1869ReimbursementWithinAuthorization 301 100 (some 300) = none := by decide

example : article1870GeneralRequirementsMet ⟨true, true, true⟩ true = true := rfl
example : article1870GeneralRequirementsMet ⟨true, true, false⟩ true = false := rfl
example : article1870GeneralRequirementsMet ⟨true, true, true⟩ false = false := rfl

example : article1871GeneralEffect .noReasonsWithinFifteenDays = .deemedConsent := rfl
example : article1871GeneralEffect .waitingWhileResponseWindowOpen = .awaitingResponse := rfl
example : article1871GeneralEffect .gaveNonSeriousReasonWithinFifteenDays =
    .refusalLacksSeriousReason := rfl

example : article1872DemandWithinLimit 100 100 = true := by decide
example : article1872DemandWithinLimit 101 100 = false := by decide

example : article1873FormerLesseeDischarged true true = true := rfl
example : article1873FormerLesseeDischarged false true = false := rfl
example : article1873FormerLesseeDischarged false false = true := rfl

example : article1874SublesseeLiabilityWithinLimit 100 100 = true := by decide
example : article1874SublesseeLiabilityWithinLimit 101 100 = false := by decide
example : article1874MaySetUpPayment true true false false = false := rfl
example : article1874MaySetUpPayment true true true false = true := rfl
example : article1874MaySetUpPayment true false false true = true := rfl

example : article1875LessorMayApplyForSubleaseResiliation true true = true := rfl
example : article1875LessorMayApplyForSubleaseResiliation true false = false := rfl
example : article1876SublesseeMaySeekPerformance true = true := rfl
example : article1876SublesseeMaySeekPerformance false = false := rfl

end QuebecLaw.GeneralLease
