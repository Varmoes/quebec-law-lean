namespace QuebecLaw.LabourStandards

/-- Both rates are in the same units. The floor is supplied from the applicable regulation. -/
def section40MinimumWageMet (payableWage prescribedMinimum : Nat) : Bool :=
  decide (prescribedMinimum ≤ payableWage)

def section41PecuniaryBenefitExcluded (benefitHasPecuniaryValue : Bool) : Bool :=
  benefitHasPecuniaryValue

def section41_1EmployerRateProhibited (sameEmployer sameTasks sameEstablishment
    differenceSolelyDueToEmploymentStatus : Bool) (employeeRate comparatorRate : Nat) : Bool :=
  sameEmployer && sameTasks && sameEstablishment && differenceSolelyDueToEmploymentStatus &&
    decide (employeeRate < comparatorRate)

def section41_2AgencyRateProhibited (clientEnterpriseEmployeeComparator sameTasks
    sameEstablishment differenceSolelyDueToEmploymentStatus : Bool)
    (agencyEmployeeRate comparatorRate : Nat) : Bool :=
  clientEnterpriseEmployeeComparator && sameTasks && sameEstablishment &&
    differenceSolelyDueToEmploymentStatus && decide (agencyEmployeeRate < comparatorRate)

inductive WagePaymentForm where
  | cash (sealedEnvelope : Bool)
  | cheque
  | bankTransfer
  | other
  deriving DecidableEq, Repr

def section42PaymentFormAllowed : WagePaymentForm → Bool
  | .cash sealed => sealed
  | .cheque | .bankTransfer => true
  | .other => false

inductive ChequeCashabilityDateBasis where
  | publishedFrenchReceipt
  | publishedEnglishIssue
  deriving DecidableEq, Repr

def section42ChequeDeemedUnpaid (basis : ChequeCashabilityDateBasis)
    (cashableWithinTwoWorkingDaysAfterReceipt cashableWithinTwoWorkingDaysAfterIssue : Bool) :
    Bool :=
  match basis with
  | .publishedFrenchReceipt => !cashableWithinTwoWorkingDaysAfterReceipt
  | .publishedEnglishIssue => !cashableWithinTwoWorkingDaysAfterIssue

def section43RegularIntervalCompliant
    (regularIntervals qualifiesForMonthlyInterval intervalWithinOneCalendarMonth : Bool)
    (intervalDays : Nat) : Bool :=
  regularIntervals && (if qualifiesForMonthlyInterval then intervalWithinOneCalendarMonth
    else decide (intervalDays ≤ 16))

def section43ExtraWagesMayBeDeferred
    (earnedExtraInWeekBeforePayment paidAtNextRegularPayment
      paidAsSpecifiedByCollectiveAgreementOrDecree : Bool) : Bool :=
  earnedExtraInWeekBeforePayment &&
    (paidAtNextRegularPayment || paidAsSpecifiedByCollectiveAgreementOrDecree)

def section43FirstPaymentWithinPeriod (withinOneMonthOfEmploymentCommencement : Bool) : Bool :=
  withinOneMonthOfEmploymentCommencement

inductive WageDelivery where
  | inPersonToEmployee (atWork onWorkingDay : Bool)
  | transferOrMail
  | thirdParty (employeeRequestedInWriting : Bool)
  deriving DecidableEq, Repr

/-- This checks delivery. The form of payment is classified separately under section 42. -/
def section44DeliveryPermitted : WageDelivery → Bool
  | .inPersonToEmployee atWork onWorkingDay => atWork && onWorkingDay
  | .transferOrMail => true
  | .thirdParty requested => requested

end QuebecLaw.LabourStandards
