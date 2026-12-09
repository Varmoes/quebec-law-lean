import QuebecLaw.LabourStandards.AnnualLeaveAndRest

namespace QuebecLaw.LabourStandards

example : section66ReferenceYearMonths = 12 := rfl
example : section66DefaultCalendarBounds = ((5, 1), (4, 30)) := rfl
example : section66ReferenceYearStart (some 10) 5 = 10 := rfl
example : section67LeaveWorkingDays 11 10 = some 10 := rfl
example : section68ConsecutiveWeeksMinimum true = some 2 := rfl
example : section68_1AdditionalUnpaidDays true true 10 15 = some 5 := rfl
example : section68_1SchedulingCompliant false false false = true := rfl
example : section68_1SchedulingCompliant true true false = false := rfl
example : section69ConsecutiveWeeksMinimum 3 = some 3 := rfl
example : section70OrdinaryTimingCompliant (.duringReferenceYear true false) = false := rfl
example : section70MayDeferDueToAbsence .CanadianForcesReservistAbsentUnder81_17_1 = true := rfl
example : section70IndemnityDueIfNotDeferred (.qualifying79_1OrFamilyOrParentalAbsence false) false =
    true := rfl
example : section70InsuranceContinues true = true := rfl
example : section71DivisionPermitted true (.requestedTwoPeriods true) = false := rfl
example : section71DivisionPermitted true (.employerHistoricalClosure true true true false) =
    false := rfl
example : section71DivisionPermitted false (.requestedMoreThanTwoPeriods true) = false := rfl
example : section71_1DivisionOutcome .prohibitsDivision true = false := rfl
example : section72NoticeCompliant 4 = true := rfl
example : section73ReplacementByIndemnityPermitted false true true = true := rfl
example : section74OrdinaryIndemnity .underSection69 100000 = ⟨600000, 100⟩ := rfl
example : section74EnhancedIndemnityApplicable .under79_1FirstParagraph false = false := rfl
example : section74WeeklyAverageIndemnity .underSection67 ⟨500, 1⟩ (some (4, 10)) =
    ⟨4000, 10⟩ := rfl
example : section74HigherRegulatoryIndemnityAvailable .under81_2Or81_4 true = true := rfl
example : section74EnhancedIndemnityCapped ⟨100, 2⟩ ⟨40, 1⟩ = ⟨40, 1⟩ := rfl
example : section74_1DiscriminatoryLeaveTreatmentBarred true true true false = false := rfl
example : section75PaymentPermitted false (.addedToWages false) = false := rfl
example : section76TerminationIndemnity true .underSection68 50000 ⟨10, 1⟩ =
    some (⟨10, 1⟩, ⟨200000, 100⟩) := rfl
example : section77SpecificAnnualLeaveProvisionApplies (.realEstateBrokerLicenseHolder false) =
    true := rfl
example : section77SpecificAnnualLeaveProvisionApplies (.studentVacationCampOrSocialCommunityNonprofit true) =
    true := rfl
example : section78WeeklyRestRequirementMet false 31 = false := rfl
example : section78MayPostponeFarmWorkersRestToNextWeek true false = false := rfl
example : section79MealBreakRequired false 299 = false := rfl
example : section79MealBreakRequired false 300 = true := rfl
example : section79MealBreakMinutes = 30 := rfl
example : section79MealBreakMustBePaid true = true := rfl

end QuebecLaw.LabourStandards
