import QuebecLaw.MunicipalElections.Provisions521To560

namespace QuebecLaw.MunicipalElections.Provisions521To560

example : largeMonetaryContributionPaymentComplies 50 False False :=
  fun h => ((by decide : ¬ 50 < 50) h).elim
example : ¬ largeMonetaryContributionPaymentComplies 51 False False :=
  fun h => (h (by decide)).elim id id
example : ¬ politicalActivityReceiptsExceedLimit 3 100 := by
  unfold politicalActivityReceiptsExceedLimit
  decide
example : uncappedMatchingAmountCents 10 = 2500 := rfl
example : mayoralMatchingCapDollars true 19000 = 1000 := rfl
example : mayoralMatchingCapDollars false 50000 = 2000 := rfl
example : mayoralMatchingCapDollars false 1000000 = 10000 := rfl
example : ¬ electorLoanAndSuretyWithinLimit 4000 1001 := by
  unfold electorLoanAndSuretyWithinLimit
  decide
example : archivedAllowanceAppropriationCents 500000 100000 = some 10800000 := rfl
example : archivedAllowanceAppropriationCents 19999 1000 = none := rfl
example : electionExpenseFrequencyShare 4 6 = (4, 10) := rfl
example : ¬ advertisingAgencyExpenseWithinAuthorization True 101 100 :=
  fun h => (by decide : ¬ 101 ≤ 100) h.2
example : electionExpenseCoveredByFundRule False True := .inr trivial

end QuebecLaw.MunicipalElections.Provisions521To560
