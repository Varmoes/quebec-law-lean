namespace QuebecLaw.LabourStandards

inductive OvertimeDeemedDay where
  | annualLeave | paidStatutoryGeneralHoliday | other
  deriving DecidableEq, Repr

/-- N-1.1, s. 56. These leave days count as days of work for overtime. -/
def leaveCountsForOvertime (day : OvertimeDeemedDay) : Bool :=
  day != .other

inductive DeemedWorkPeriod where
  | waitingAtWork (availableAndRequiredToWait : Bool)
  | employerGrantedBreak (section79BarsCounting : Bool)
  | employerRequiredTravel
  | employerRequiredTrialOrTraining
  | other
  deriving DecidableEq, Repr

/-- N-1.1, s. 57. The break rule remains subject to s. 79. -/
def periodDeemedWork : DeemedWorkPeriod → Bool
  | .waitingAtWork qualifies => qualifies
  | .employerGrantedBreak excluded => !excluded
  | .employerRequiredTravel | .employerRequiredTrialOrTraining => true
  | .other => false

/-- N-1.1, s. 58. The s. 55 amount is an input in the same unit as the hourly rate. -/
def reportingPayIndemnity
    (reportedAtWorkOnExpressDemandOrInRegularCourse superiorForce requiresMultipleShortAppearances
      ordinarilyCompletedWithinThreeHours : Bool)
    (consecutiveMinutesWorked prevailingHourlyRate section55Amount : Nat) : Option Nat :=
  if reportedAtWorkOnExpressDemandOrInRegularCourse && (consecutiveMinutesWorked < 180) &&
      !superiorForce && !requiresMultipleShortAppearances && !ordinarilyCompletedWithinThreeHours then
    some (max (3 * prevailingHourlyRate) section55Amount)
  else none

/-- N-1.1, s. 59.0.1(1). A regular schedule uses both limits and therefore the shorter period. -/
def exceedsDailyWorkRefusalLimit
    (flexibleOrNoncontinuous : Bool) (minutesBeyondRegularDailyHours minutesWorkedIn24Hours : Nat) :
    Bool :=
  if flexibleOrNoncontinuous then 12 * 60 < minutesWorkedIn24Hours
  else (2 * 60 < minutesBeyondRegularDailyHours) || (14 * 60 < minutesWorkedIn24Hours)

/-- N-1.1, s. 59.0.1(2). The effect of s. 53 is supplied as an input. -/
def exceedsWeeklyWorkRefusalLimit
    (isolatedAreaOrJamesBay section53BarsWeeklyRefusal : Bool) (minutesWorkedInWeek : Nat) :
    Bool :=
  !section53BarsWeeklyRefusal &&
    ((if isolatedAreaOrJamesBay then 60 else 50) * 60 < minutesWorkedInWeek)

/-- N-1.1, s. 59.0.1(3). Required services within the paragraph 1 limits are an express exception. -/
def workRefusalForShortNotice
    (dutiesRequireAvailability farmWorker servicesRequiredWithinDailyLimits : Bool)
    (noticeDays : Nat) : Bool :=
  (noticeDays < 5) && !dutiesRequireAvailability && !farmWorker &&
    !servicesRequiredWithinDailyLimits

/-- N-1.1, s. 59.0.1. Emergencies, superior force and inconsistent professional ethics
disable the modeled section for each ground. -/
def mayRefuseWorkUnder59_0_1
    (dailyGround weeklyGround noticeGround dangerToWorkersOrPopulation
      dangerOfDestructionOrSeriousPropertyDeterioration superiorForce inconsistentWithEthics : Bool) :
    Bool :=
  (dailyGround || weeklyGround || noticeGround) && !dangerToWorkersOrPopulation &&
    !dangerOfDestructionOrSeriousPropertyDeterioration && !superiorForce && !inconsistentWithEthics

/-- N-1.1, s. 59.1. Day counts exclude the National Holiday. -/
def generalHolidaysDivisionExcluded
    (hasCollectiveAgreementOrDecreeEntitlement sameEstablishmentAsCoveredEmployee : Bool)
    (divisionPaidDays agreementPaidDays employeePaidDays : Nat) : Bool :=
  (hasCollectiveAgreementOrDecreeEntitlement && (divisionPaidDays ≤ agreementPaidDays)) ||
    (sameEstablishmentAsCoveredEmployee && (divisionPaidDays ≤ agreementPaidDays) &&
      (agreementPaidDays ≤ employeePaidDays))

def paidDayIndemnityWageBaseUnder59_1
    (withinSpecifiedTaxationActSections : Bool) (wages attributedOrReportedTips : Nat) : Nat :=
  wages + (if withinSpecifiedTaxationActSections then attributedOrReportedTips else 0)

inductive GeneralHolidayDate where
  | january1 | goodFriday | easterMonday | mondayBeforeMay25 | july1 | july2
  | firstMondayOfSeptember | secondMondayOfOctober | december25 | other
  deriving DecidableEq, Repr

inductive EasterHolidayChoice where
  | goodFriday | easterMonday
  deriving DecidableEq, Repr

/-- N-1.1, s. 60. Date labels take their ordinary calendar meaning. -/
def isStatutoryGeneralHoliday (easterChoice : EasterHolidayChoice) (july1FallsOnSunday : Bool) :
    GeneralHolidayDate → Bool
  | .goodFriday => easterChoice == .goodFriday
  | .easterMonday => easterChoice == .easterMonday
  | .july1 => !july1FallsOnSunday
  | .july2 => july1FallsOnSunday
  | .january1 | .mondayBeforeMay25 | .firstMondayOfSeptember | .secondMondayOfOctober |
      .december25 => true
  | .other => false

/-- N-1.1, s. 62. Represent the exact amount as a fraction of a monetary unit,
leaving rounding to the payment implementation. -/
structure GeneralHolidayIndemnity where
  numerator : Nat
  denominator : Nat
  deriving DecidableEq, Repr

def generalHolidayIndemnity
    (paidWhollyOrPartlyOnCommission : Bool)
    (priorFourCompletePayWeeksWagesExcludingOvertime priorTwelveCompletePayWeeksWages : Nat) :
    GeneralHolidayIndemnity :=
  if paidWhollyOrPartlyOnCommission then ⟨priorTwelveCompletePayWeeksWages, 60⟩
  else ⟨priorFourCompletePayWeeksWagesExcludingOvertime, 20⟩

/-- N-1.1, s. 63. Use the absolute number of days before or after the holiday. -/
def workedHolidayCompensatoryDayTimely
    (absoluteDaysFromHoliday : Nat) (agreementOrDecreePeriodDays : Option Nat) : Bool :=
  absoluteDaysFromHoliday ≤ max 21 (agreementOrDecreePeriodDays.getD 21)

def workedHolidayEntitlementMet
    (paidWagesForHolidayWork paidSection62Indemnity grantedOneCompensatoryDay
      compensatoryDayTimely : Bool) : Bool :=
  paidWagesForHolidayWork &&
    (paidSection62Indemnity || (grantedOneCompensatoryDay && compensatoryDayTimely))

/-- N-1.1, s. 64. Covers the annual-leave and off-schedule routes. -/
def holidayOnLeaveOrOutsideSchedule (onAnnualLeave outsideRegularSchedule : Bool) : Bool :=
  onAnnualLeave || outsideRegularSchedule

def leaveOrOffScheduleHolidayEntitlementMet
    (paidSection62Indemnity grantedOneCompensatoryDay
      dateAgreedByEmployerAndEmployee dateFixedByAgreementOrDecree : Bool) : Bool :=
  paidSection62Indemnity ||
    (grantedOneCompensatoryDay && (dateAgreedByEmployerAndEmployee || dateFixedByAgreementOrDecree))

inductive HolidayAdjacentWorkingDay where
  | present | absenceAuthorized | absenceWithValidCause | absenceWithoutAuthorizationOrValidCause
  deriving DecidableEq, Repr

/-- N-1.1, s. 65. Check the employee's working day on each side of the holiday. -/
def satisfiesHolidayAttendanceCondition
    (previousWorkingDay nextWorkingDay : HolidayAdjacentWorkingDay) : Bool :=
  previousWorkingDay != .absenceWithoutAuthorizationOrValidCause &&
    nextWorkingDay != .absenceWithoutAuthorizationOrValidCause

end QuebecLaw.LabourStandards
