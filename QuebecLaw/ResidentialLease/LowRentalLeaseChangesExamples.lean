import QuebecLaw.ResidentialLease.LowRentalLeaseChanges

namespace QuebecLaw.ResidentialLease

example : article1991NoticeMonths true true false = some 3 := rfl
example : article1991NoticeMonths true true true = none := rfl
example : article1991NoticeMonths false true false = none := rfl
example : article1991NoticeMonths true false false = none := rfl

example : article1992RentIncreaseProcedure true = ⟨false, false, none⟩ := rfl
example : article1992RentIncreaseProcedure false = ⟨false, false, some 2⟩ := rfl

example : article1993Effect .changeToTermOrOtherLeaseCondition .noApplicationWindowStillOpen =
    .courtChallengeAvailable := rfl
example : article1993Effect .changeToTermOrOtherLeaseCondition .filedWithinMonthOfReceipt =
    .timelyChallengeFiled := rfl
example : article1993Effect .changeToTermOrOtherLeaseCondition .noTimelyApplicationWindowExpired =
    .deemedAcceptanceOfNewConditions := rfl
example : article1993Effect (.resiliation false) .filedWithinMonthOfReceipt =
    .outsideSpecifiedNoticeCases := rfl
example : article1993Effect (.resiliation true) .noTimelyApplicationWindowExpired =
    .deemedAcceptanceOfResiliation := rfl

example : article1994ReductionRequired true false true = true := rfl
example : article1994ReductionRequired false true true = false := rfl
example : article1994MayApplyForReduction true true false false = false := rfl
example : article1994MayApplyForReduction true false true true = true := rfl
example : article1994FormerRentRestored 10000 9999 = false := by decide
example : article1994FormerRentRestored 10000 10000 = true := by decide
example : article1994FormerRentRestored 10000 15000 = true := by decide
example : article1994MayContestRestoration true true = true := rfl
example : article1994MayContestRestoration true false = false := rfl

example : article1995LowRentalLeaseProcedure = ⟨false, false, 3⟩ := rfl

end QuebecLaw.ResidentialLease
