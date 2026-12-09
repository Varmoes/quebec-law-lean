import QuebecLaw.IndustrialAccidents.IncomeReplacementAdjustments

namespace QuebecLaw.IndustrialAccidents

example : incomeReplacementReducedForNewEmployment 100 40 = 60 := rfl
example : olderWorkerReplacementRoute 59 true .newEmployment = .qualificationNotEstablished :=
  by decide
example : olderWorkerReplacementRoute 60 true (.refusedAvailableSuitableEmploymentWithEmployer true) =
    .refusalForValidReasonRequiresFurtherDetermination := rfl
example : commissionMustReviewIncomeReplacementAtTwoYears true 100 100 = false := by decide
example : commissionMustConductPeriodicIncomeReplacementReview 8 64 90 80 100 = true := by decide
example : commissionMustConductPeriodicIncomeReplacementReview 8 65 90 80 100 = false := by decide
example : incomeReplacementAgeReductionPercent .french 65 0 (some 0) = 0 := by decide
example : incomeReplacementAgeReductionPercent .english 65 0 (some 0) = 25 := by decide
example : incomeReplacementRightExtinguished false false false 64 true false = false := rfl
example : spouseReceivesContinuedIncomeReplacement true false true true = false := rfl
example : injuryEmployerOwesNetWagesForLostPartOfDisabilityOnsetDay true true false = false := rfl
example : firstFourteenDayIndemnityNumerator true true true 100 = 9000 := rfl
example : commissionOwesInterestOnInitialIndemnityReimbursement 10 14 = false := by decide
example : commissionMustReimbursePostReturnWages true true true = false := rfl
example : netSalaryForInitialIndemnityAndPostReturn 100 10 true (some 105)
    ⟨3, 4, 5, 6⟩ = 87 := rfl
example : weightedAnnualNetEmploymentIncome 100 ⟨2, 3, 4, 5⟩ = 86 := rfl
example : indemnityUsesHigherBracketWhenBetween 100 200 = 200 := by decide
example : incomeReplacementRecalculationUsesApplicableInputs true false = false := rfl
example : annualGrossIncomeForIndemnity 120 80 100 = 100 := by decide
example : maximumYearlyInsurableEarnings 1986 101 100 = some 33500 := by decide
example : commissionMustAdjustWagesForMethodChange true 101 100 = false := by decide
example : commissionMustAdjustWagesForMethodChange true 98 100 = true := by decide

end QuebecLaw.IndustrialAccidents
