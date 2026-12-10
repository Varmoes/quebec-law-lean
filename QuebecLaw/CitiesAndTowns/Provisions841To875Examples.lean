import QuebecLaw.CitiesAndTowns.Provisions841To875

open QuebecLaw.CitiesAndTowns.Provisions841To875

example : ¬ boardPropertyDisclosureRequired 5000000 True ∧
    boardPropertyDisclosureRequired 5000001 True := by
  unfold boardPropertyDisclosureRequired
  decide

example : coownershipDirectorAppointmentRequired 33 99 ∧
    ¬ coownershipBudgetApprovalRequired 33 99 := by
  unfold coownershipDirectorAppointmentRequired coownershipBudgetApprovalRequired
  decide

example : ¬ financialReserveFundingSourceAllowed True False False True False := by
  unfold financialReserveFundingSourceAllowed
  decide

example : workingFundCapitalLimitComplies 21 100 True ∧
    ¬ workingFundCapitalLimitComplies 21 100 False := by
  unfold workingFundCapitalLimitComplies
  decide

example : maximumWorkingFundLoanYears .departureIncentive = 5 := rfl

example : ¬ ministerAliquotLoanResponseComplies False True True True := by
  unfold ministerAliquotLoanResponseComplies
  decide

example : defaultBoardContributionPaymentTimely 30 True True := by
  unfold defaultBoardContributionPaymentTimely
  decide

example : ¬ QuebecLaw.CitiesAndTowns.Provisions841To875.defaultBoardContributionPaymentTimely
    31 True True := by
  unfold QuebecLaw.CitiesAndTowns.Provisions841To875.defaultBoardContributionPaymentTimely
  simp
