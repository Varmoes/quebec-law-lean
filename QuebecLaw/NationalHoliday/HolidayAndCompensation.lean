namespace QuebecLaw.NationalHoliday

/-- Sections 1–2. The National Holiday is June 24. The employee-specific substitution
operates for sections 4 to 6. -/
def nationalHolidayJuneDay : Nat := 24

def employeeHolidayJuneDay (june24IsSunday sundayIsRegularWorkingDay : Bool) : Nat :=
  if june24IsSunday && !sundayIsRegularWorkingDay then 25 else nationalHolidayJuneDay

/-- Section 4. The wage inputs represent complete pay weeks. The four-week input
excludes overtime. Reported or attributed tips are supplied separately for each period. -/
structure HolidayPayBasis where
  fourWeekWagesExcludingOvertime : Nat
  twelveWeekWages : Nat
  fourWeekApplicableTips : Nat
  twelveWeekApplicableTips : Nat
  whollyOrPartlyCommissioned : Bool
  coveredBySpecifiedTaxationActProvisions : Bool

/-- An exact fraction in the wage input unit, before payroll rounding. -/
structure HolidayIndemnity where
  numerator : Nat
  denominator : Nat
  deriving DecidableEq, Repr

def HolidayPayBasis.indemnity (basis : HolidayPayBasis) : HolidayIndemnity :=
  if basis.whollyOrPartlyCommissioned then
    ⟨basis.twelveWeekWages +
      (if basis.coveredBySpecifiedTaxationActProvisions then basis.twelveWeekApplicableTips else 0),
      60⟩
  else
    ⟨basis.fourWeekWagesExcludingOvertime +
      (if basis.coveredBySpecifiedTaxationActProvisions then basis.fourWeekApplicableTips else 0),
      20⟩

/-- Section 5. Pay for work performed is due independently of the chosen holiday benefit. -/
def workOnHolidayRequirements (workContinuesDueToNature workedOnEmployeeHoliday
    wagesForWorkPaid indemnityPaid oneDayCompensatoryLeaveOnAdjacentWorkingDay : Prop) : Prop :=
  (workContinuesDueToNature ∧ workedOnEmployeeHoliday) →
    wagesForWorkPaid ∧ (indemnityPaid ∨ oneDayCompensatoryLeaveOnAdjacentWorkingDay)

/-- Section 6. A qualifying pay basis permits the statutory indemnity as an alternative
to compensatory leave. Leave must match a regular day of work. -/
def nonWorkingHolidayRequirements (holidayNotRegularWorkingDay
    equivalentDayOfCompensatoryLeave remuneratedOnTimeProductionOrOtherBasis indemnityPaid :
    Prop) : Prop :=
  holidayNotRegularWorkingDay →
    equivalentDayOfCompensatoryLeave ∨
      (remuneratedOnTimeProductionOrOtherBasis ∧ indemnityPaid)

def nonWorkingHolidayLeaveTiming (onAnnualLeaveAtRelevantTime onAdjacentWorkingDay
    dateAgreedByEmployerAndEmployee : Prop) : Prop :=
  (onAnnualLeaveAtRelevantTime ∧ dateAgreedByEmployerAndEmployee) ∨
    (¬ onAnnualLeaveAtRelevantTime ∧ onAdjacentWorkingDay)

/-- Section 8(a). Agreements may improve indemnity or compensatory leave. -/
def moreFavourableHolidayAgreementProtected (greaterIndemnity longerCompensatoryLeave : Prop) :
    Prop :=
  greaterIndemnity ∨ longerCompensatoryLeave

end QuebecLaw.NationalHoliday
