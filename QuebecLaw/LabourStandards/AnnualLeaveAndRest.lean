namespace QuebecLaw.LabourStandards

def section66ReferenceYearMonths : Nat := 12

def section66DefaultCalendarBounds : (Nat × Nat) × (Nat × Nat) :=
  ((5, 1), (4, 30))

def section66ReferenceYearStart (differentStartUnderAgreementOrDecree : Option Date)
    (precedingMay1 : Date) : Date :=
  differentStartUnderAgreementOrDecree.getD precedingMay1

def section67LeaveWorkingDays (completedMonthsOfUninterruptedServiceInReferenceYear
    workingDaysInTwoWeeks : Nat) : Option Nat :=
  if completedMonthsOfUninterruptedServiceInReferenceYear < 12 then
    some (min completedMonthsOfUninterruptedServiceInReferenceYear workingDaysInTwoWeeks)
  else none

def section68ConsecutiveWeeksMinimum (oneYearUninterruptedServiceWithSameEmployerDuringReferenceYear :
    Bool) : Option Nat :=
  if oneYearUninterruptedServiceWithSameEmployerDuringReferenceYear then some 2 else none

def section68_1AdditionalUnpaidDays (section68Applies employeeRequests : Bool)
    (annualLeaveWorkingDays workingDaysInThreeWeeks : Nat) : Option Nat :=
  if section68Applies && employeeRequests then some (workingDaysInThreeWeeks - annualLeaveWorkingDays)
  else none

def section68_1SchedulingCompliant (_immediatelyAfterSection68Leave
    divided replacedByIndemnity : Bool) : Bool :=
  !divided && !replacedByIndemnity

def section69ConsecutiveWeeksMinimum (completedYearsUninterruptedWithSameEmployerAtReferenceEnd :
    Nat) : Option Nat :=
  if 3 ≤ completedYearsUninterruptedWithSameEmployerAtReferenceEnd then some 3 else none

inductive Section70LeaveTiming where
  | withinTwelveMonthsAfterReferenceYear
  | followingYearUnderCollectiveAgreementOrDecree
  | duringReferenceYear (employeeRequested employerAllowed : Bool)
  deriving Repr, DecidableEq

def section70OrdinaryTimingCompliant : Section70LeaveTiming → Bool
  | .withinTwelveMonthsAfterReferenceYear | .followingYearUnderCollectiveAgreementOrDecree =>
      true
  | .duringReferenceYear requested allowed => requested && allowed

inductive Section70AbsenceAtDeadline where
  | qualifying79_1OrFamilyOrParentalAbsence (employeeRequestsDeferral : Bool)
  | CanadianForcesReservistAbsentUnder81_17_1
  | other
  deriving Repr, DecidableEq

def section70MayDeferDueToAbsence : Section70AbsenceAtDeadline → Bool
  | .qualifying79_1OrFamilyOrParentalAbsence requested => requested
  | .CanadianForcesReservistAbsentUnder81_17_1 => true
  | .other => false

def section70IndemnityDueIfNotDeferred (absence : Section70AbsenceAtDeadline)
    (leaveDeferred : Bool) : Bool :=
  absence != .other && !leaveDeferred

def section70InsuranceContinues (applicableInsuranceInterruptedByAnnualLeaveUnderFirstParagraph :
    Bool) : Bool :=
  applicableInsuranceInterruptedByAnnualLeaveUnderFirstParagraph

inductive Section71DivisionRoute where
  | requestedTwoPeriods (employerRefusesDueToClosingAtLeastAsLongAsLeave : Bool)
  | employerHistoricalClosure (section69Employee closedForAnnualLeaveBefore29March1995
      onePeriodMatchesClosing onePeriodAtLeastTwoConsecutiveWeeks : Bool)
  | requestedMoreThanTwoPeriods (employerConsents : Bool)
  deriving Repr, DecidableEq

def section71DivisionPermitted (leaveLongerThanOneWeek : Bool) (route : Section71DivisionRoute) :
    Bool :=
  leaveLongerThanOneWeek &&
    match route with
    | .requestedTwoPeriods employerRefuses => !employerRefuses
    | .employerHistoricalClosure eligible historical matchesClosing minimum =>
        eligible && historical && matchesClosing && minimum
    | .requestedMoreThanTwoPeriods consent => consent

inductive Section71_1SpecialTerm where
  | allowsDivision
  | prohibitsDivision
  | absent
  deriving Repr, DecidableEq

def section71_1DivisionOutcome (specialCollectiveAgreementOrDecreeTerm : Section71_1SpecialTerm)
    (ordinaryRulesPermit : Bool) : Bool :=
  match specialCollectiveAgreementOrDecreeTerm with
  | .allowsDivision => true
  | .prohibitsDivision => false
  | .absent => ordinaryRulesPermit

def section72NoticeCompliant (weeksOfAdvanceKnowledge : Nat) : Bool :=
  decide (4 ≤ weeksOfAdvanceKnowledge)

def section73ReplacementByIndemnityPermitted (specialCollectiveAgreementOrDecreeProvision
    employeeRequestsReplacementOfThirdWeek establishmentClosesTwoWeeksForAnnualLeave : Bool) :
    Bool :=
  specialCollectiveAgreementOrDecreeProvision ||
    (employeeRequestsReplacementOfThirdWeek && establishmentClosesTwoWeeksForAnnualLeave)

inductive AnnualLeaveServiceBand where
  | underSection67
  | underSection68
  | underSection69
  deriving Repr, DecidableEq

def AnnualLeaveServiceBand.grossWagePercentage : AnnualLeaveServiceBand → Nat
  | .underSection67 | .underSection68 => 4
  | .underSection69 => 6

def AnnualLeaveServiceBand.weeklyAverageMultiplier : AnnualLeaveServiceBand → Nat
  | .underSection67 | .underSection68 => 2
  | .underSection69 => 3

/-- Exact ratios keep monetary rounding out of the statutory calculation. -/
structure LeavePayRatio where
  numerator : Nat
  denominator : Nat
  deriving Repr, DecidableEq

def section74OrdinaryIndemnity (band : AnnualLeaveServiceBand) (grossReferenceYearWages : Nat) :
    LeavePayRatio :=
  ⟨band.grossWagePercentage * grossReferenceYearWages, 100⟩

inductive Section74Absence where
  | under79_1FirstParagraph
  | under81_2Or81_4
  | other
  deriving Repr, DecidableEq

def section74EnhancedIndemnityApplicable (absence : Section74Absence)
    (absenceReducedOrdinaryIndemnity : Bool) : Bool :=
  absence != .other && absenceReducedOrdinaryIndemnity

def section74WeeklyAverageIndemnity (band : AnnualLeaveServiceBand)
    (weeklyAverageForWorkPeriod : LeavePayRatio)
    (creditedAndTwoWeekDaysIfSection67PartialLeave : Option (Nat × Nat)) : LeavePayRatio :=
  let numerator := band.weeklyAverageMultiplier * weeklyAverageForWorkPeriod.numerator
  match band, creditedAndTwoWeekDaysIfSection67PartialLeave with
  | .underSection67, some (credited, twoWeekDays) =>
      ⟨numerator * credited, weeklyAverageForWorkPeriod.denominator * twoWeekDays⟩
  | _, _ => ⟨numerator, weeklyAverageForWorkPeriod.denominator⟩

def section74HigherRegulatoryIndemnityAvailable (absence : Section74Absence)
    (higherAmountProvidedByRegulation : Bool) : Bool :=
  absence == .under81_2Or81_4 && higherAmountProvidedByRegulation

def section74EnhancedIndemnityCapped (calculated noAbsenceEntitlement : LeavePayRatio) :
    LeavePayRatio :=
  if calculated.numerator * noAbsenceEntitlement.denominator ≤
      noAbsenceEntitlement.numerator * calculated.denominator then calculated
  else noAbsenceEntitlement

def section74_1DiscriminatoryLeaveTreatmentBarred (employeeUnder41_1
    comparisonSameTasksAndEstablishment reducedLeaveOrChangedIndemnityCalculation
    employmentStatusSoleReason : Bool) : Bool :=
  employeeUnder41_1 && comparisonSameTasksAndEstablishment && reducedLeaveOrChangedIndemnityCalculation &&
    employmentStatusSoleReason

inductive Section75PaymentMethod where
  | lumpSumBeforeLeave
  | ordinaryWagePaymentMethod
  | addedToWages (seasonalOrIntermittentActivityWarrants : Bool)
  | other
  deriving Repr, DecidableEq

def section75PaymentPermitted (collectiveAgreementOrDecreeAuthorizesMethod : Bool)
    (method : Section75PaymentMethod) : Bool :=
  collectiveAgreementOrDecreeAuthorizesMethod ||
    match method with
    | .lumpSumBeforeLeave | .ordinaryWagePaymentMethod => true
    | .addedToWages warranted => warranted
    | .other => false

def section76TerminationIndemnity (endedBeforeAllEntitledDaysTaken : Bool)
    (band : AnnualLeaveServiceBand) (currentYearGrossWages : Nat)
    (section74IndemnityForUnusedLeave : LeavePayRatio) : Option (LeavePayRatio × LeavePayRatio) :=
  if endedBeforeAllEntitledDaysTaken then
    some (section74IndemnityForUnusedLeave, section74OrdinaryIndemnity band currentYearGrossWages)
  else none

inductive Section77EmployeeCategory where
  | studentVacationCampOrSocialCommunityNonprofit (specificProvisionRestoredByRegulation : Bool)
  | realEstateBrokerLicenseHolder (entirelyCommissionPaid : Bool)
  | derivativesOrSecuritiesDealerOrAdvisorRepresentative (entirelyCommissionPaid : Bool)
  | financialProductsAndServicesRepresentative (entirelyCommissionPaid : Bool)
  | traineeInLegallyRecognizedVocationalTraining
  | other
  deriving Repr, DecidableEq

def section77SpecificAnnualLeaveProvisionApplies : Section77EmployeeCategory → Bool
  | .studentVacationCampOrSocialCommunityNonprofit restored => restored
  | .realEstateBrokerLicenseHolder entirely | .derivativesOrSecuritiesDealerOrAdvisorRepresentative entirely
  | .financialProductsAndServicesRepresentative entirely => !entirely
  | .traineeInLegallyRecognizedVocationalTraining => false
  | .other => true

def section78WeeklyRestRequirementMet (statutoryExceptionUnder39Or53 : Bool)
    (consecutiveRestHours : Nat) : Bool :=
  statutoryExceptionUnder39Or53 || decide (32 ≤ consecutiveRestHours)

def section78MayPostponeFarmWorkersRestToNextWeek (farmWorker employeeConsents : Bool) : Bool :=
  farmWorker && employeeConsents

/-- The five-hour threshold is reached at 300 minutes. Continued work past
that point falls under the break requirement unless a special provision applies. -/
def section79MealBreakRequired (differentProvisionInCollectiveAgreementOrDecree : Bool)
    (consecutiveWorkMinutes : Nat) : Bool :=
  !differentProvisionInCollectiveAgreementOrDecree && decide (300 ≤ consecutiveWorkMinutes)

def section79MealBreakMinutes : Nat := 30

def section79MealBreakMustBePaid (notAuthorizedToLeaveWorkStation : Bool) : Bool :=
  notAuthorizedToLeaveWorkStation

end QuebecLaw.LabourStandards
