namespace QuebecLaw.AutomobileInsurance.CoordinationAndReview

/-- Section 83.31. A successful claimant's qualifying written expert report is reimbursed
up to the regulatory cap. Amounts use the same monetary unit. -/
def expertReportReimbursement (qualifyingSuccess qualifyingReportFiled : Bool)
    (reportCost regulatoryCap : Nat) : Option Nat :=
  if qualifyingSuccess && qualifyingReportFiled then some (min reportCost regulatoryCap)
  else none

/-- Section 83.32. Interest runs from the decision which denied or failed to increase payment. -/
def interestStartOnSuccessfulReview (qualifyingReviewOrTribunalProceeding
    reversedDenialOrIncreasedIndemnity : Bool) (adverseDecisionDay : Nat) : Option Nat :=
  if qualifyingReviewOrTribunalProceeding && reversedDenialOrIncreasedIndemnity
  then some adverseDecisionDay else none

/-- Section 83.33. Date supplied by the legally applicable accident anniversary rule. -/
def incomeRevalorizationDue (coveredGrossAnnualIncome accidentAnniversary : Prop) : Prop :=
  coveredGrossAnnualIncome ∧ accidentAnniversary

/-- Section 83.34. A statutory amount has the January 1 rule. A regulatory amount
may already have another mechanism or an external rate. -/
inductive AmountBasis where
  | statutoryOrScheduleIII
  | regulatory (existingUpdateMechanism externalRate : Bool)

def januaryRevalorizationRequired : AmountBasis → Bool
  | .statutoryOrScheduleIII => true
  | .regulatory mechanism externalRate => !mechanism && !externalRate

/-- Section 83.36. Partial available data may be used if the December 1 release is incomplete. -/
def incompleteDecemberDataMayBeUsed (asOfDecember1 dataIncomplete : Prop) : Prop :=
  asOfDecember1 ∧ dataIncomplete

def statisticalMethodChangeApplies (changeYear updateYear : Nat) : Prop :=
  changeYear < updateYear

/-- Exact half-up rounding of a nonnegative ratio in the caller's chosen units.
Section 83.36 averages supplied observations; section 83.37 keeps one decimal.
Input monthly indices share their representation scale, for example 100 for two decimals. -/
private def roundScaledRatio (numerator positiveDenominator : Nat) : Nat :=
  (2 * numerator + positiveDenominator) / (2 * positiveDenominator)

def yearlyCpiTenths (observations : List Nat) (observationsScale : Nat) : Option Nat :=
  if observations.isEmpty || observationsScale = 0 then none
  else some (roundScaledRatio (10 * observations.sum) (observations.length * observationsScale))

/-- Section 83.38. Inputs must use one shared scale, and previous CPI must be positive. -/
def cpiRatioThousandths (currentIndex previousIndex : Nat) : Option Nat :=
  if previousIndex = 0 then none
  else some (roundScaledRatio (1000 * currentIndex) previousIndex)

/-- Sections 83.35 and 83.39. Apply the rounded CPI ratio and round to the nearest dollar.
Input amount is in cents to allow a precise source amount. -/
def revalorizedDollars (originalAmountCents ratioThousandths : Nat) : Nat :=
  roundScaledRatio (originalAmountCents * ratioThousandths) 100000

/-- Section 83.40. A private pension cannot be reduced because of revalorized gross income. -/
def privatePensionReductionProhibited (privateInsurancePension
    reductionByReasonOfGrossIncomeRevalorization : Prop) : Prop :=
  privateInsurancePension ∧ reductionByReasonOfGrossIncomeRevalorization

/-- Sections 83.41–83.42. Exclusive compensation jurisdiction, with named exceptions,
and power to establish applicable procedure. -/
def societeHasExclusiveJurisdiction (compensationUnderTitle exceptionUnder83_49Or83_67 :
    Prop) : Prop :=
  compensationUnderTitle ∧ ¬ exceptionUnder83_49Or83_67

def societeMaySetProcedure (madeByRegulation concernsMattersWithinJurisdiction : Prop) :
    Prop :=
  madeByRegulation ∧ concernsMattersWithinJurisdiction

inductive CompensationDecisionKind where
  | initialOfficer | societe | officerOnReview
  deriving DecidableEq

/-- Sections 83.43 and 83.48. Reasons and written transmission are mandatory. -/
def reasonsAndTransmissionSatisfied (statesReasons writtenTransmissionToInterestedPerson :
    Prop) : Prop :=
  statesReasons ∧ writtenTransmissionToInterestedPerson

def reviewNoticeRequired (kind : CompensationDecisionKind)
    (maximumIndemnityOrFullExpenses : Prop) : Prop :=
  kind = .initialOfficer ∧ ¬ maximumIndemnityOrFullExpenses

def tribunalNoticeRequired (kind : CompensationDecisionKind)
    (maximumIndemnityOrFullExpenses : Prop) : Prop :=
  kind = .initialOfficer ∨ ¬ maximumIndemnityOrFullExpenses

/-- Section 83.44. A change in entitlement or potential change in amount permits a new decision. -/
def newDecisionAuthorizedAfterChange (changeAffectsEntitlement changeMayAffectAmount :
    Prop) : Prop :=
  changeAffectsEntitlement ∨ changeMayAffectAmount

inductive ReconsiderationGround where
  | essentialFact | invalidatingDefect | clericalCalculationOrWritingError
  deriving DecidableEq

/-- Section 83.44.1. No reconsideration after a review request or Tribunal proceeding. -/
def reconsiderationAuthorized (reviewRequested tribunalProceeding
    qualifyingGroundEstablished : Prop) (_ground : ReconsiderationGround) : Prop :=
  ¬ reviewRequested ∧ ¬ tribunalProceeding ∧ qualifyingGroundEstablished

/-- Section 83.44.2. Expense reimbursement decisions operate only on their own subject. -/
def expenseDecisionRecognizesClaim (addressedByExpenseDecision : Prop) : Prop :=
  addressedByExpenseDecision

/-- Sections 83.45–83.46. Internal review requires notice-relative timing unless leave is granted. -/
def internalReviewApplicationConforms (initialOfficerDecision applicantBelievesWronged
    maximumIndemnityOrFullExpenses inWriting statesMainGrounds latePermissionGranted :
    Prop) (daysFromNotification : Nat) : Prop :=
  initialOfficerDecision ∧ applicantBelievesWronged ∧ ¬ maximumIndemnityOrFullExpenses ∧
    inWriting ∧ statesMainGrounds ∧ (daysFromNotification ≤ 60 ∨ latePermissionGranted)

def lateReviewPermissionAvailable (unableToActSooner seriousAndValidReasons : Prop) : Prop :=
  unableToActSooner ∧ seriousAndValidReasons

inductive ReviewDisposition where
  | confirm | quash | amend | grantAndSetIndemnity | noIndemnity
  deriving DecidableEq

/-- Section 83.47. Listed powers available where a review application is submitted. -/
def reviewDispositionAvailable (applicationSubmitted : Prop) (_disposition : ReviewDisposition) :
    Prop :=
  applicationSubmitted

/-- Section 83.49. Direct contest and contest for delay are separate. -/
def directTribunalContestTimely (societeOrReviewedDecision believesWronged
    maximumIndemnityOrFullExpenses : Prop) (daysFromNotification : Nat) : Prop :=
  societeOrReviewedDecision ∧ believesWronged ∧ ¬ maximumIndemnityOrFullExpenses ∧
    daysFromNotification ≤ 60

def tribunalDelayStartingDay (reviewApplicationReceivedDay : Nat)
    (submissionDayAfterApplicantRequest : Option Nat) : Nat :=
  submissionDayAfterApplicantRequest.getD reviewApplicationReceivedDay

def tribunalDelayDays (societeExtensionRequired : Bool) : Nat :=
  if societeExtensionRequired then 180 else 90

def tribunalContestForDelayAvailable (reviewApplicationMade noDecisionWithinApplicablePeriod :
    Prop) : Prop :=
  reviewApplicationMade ∧ noDecisionWithinApplicablePeriod

/-- Section 83.50. The ordinary three-year recovery window starts at payment. -/
def overpaymentDebt (amountReceived actualEntitlement : Nat) : Nat :=
  amountReceived - actualEntitlement

def overpaymentRecoveryAuthorized (positiveOverpayment withinThreeYearsOfPayment : Prop) : Prop :=
  positiveOverpayment ∧ withinThreeYearsOfPayment

def ordinaryDebtMayBeDeducted (sumDueFromSociete regulatoryDeductionConditions : Prop) : Prop :=
  sumDueFromSociete ∧ regulatoryDeductionConditions

/-- Section 83.51. The protection of sums already paid has two statutory exceptions. -/
def priorPaymentProtectedAfterReview (decisionAfterReviewOrTribunal reducesOrCancels
    obtainedByFraud proceedingConcerns83_50DebtDecision : Prop) : Prop :=
  decisionAfterReviewOrTribunal ∧ reducesOrCancels ∧ ¬ obtainedByFraud ∧
    ¬ proceedingConcerns83_50DebtDecision

/-- Section 83.52. Covers essential-fact or invalidating-defect reconsideration grounds. -/
def priorPaymentProtectedAfterReconsideration (coveredReconsideration obtainedByFraud : Prop) :
    Prop :=
  coveredReconsideration ∧ ¬ obtainedByFraud

/-- Section 83.53. Recovery starts from the act preventing subrogation. -/
def subrogationInterferenceRecoveryAuthorized (contraryTo83_59SecondParagraph
    blocksSocieteSubrogation withinThreeYearsOfAct : Prop) : Prop :=
  contraryTo83_59SecondParagraph ∧ blocksSocieteSubrogation ∧ withinThreeYearsOfAct

/-- Section 83.54. A qualifying decision puts the debtor in default and interrupts prescription. -/
def defaultDecisionConforms (statesAmount statesReasonsForExigibility : Prop) : Prop :=
  statesAmount ∧ statesReasonsForExigibility

/-- Section 83.55. Issuance after time limits or Tribunal decision, for remaining debt. -/
def recoveryCertificateMayIssue (debtOutstanding uncancelled
    applicableChallengePeriodsOverOrTribunalDecision : Prop) : Prop :=
  debtOutstanding ∧ uncancelled ∧ applicableChallengePeriodsOverOrTribunalDecision

def recoveryCertificateContentsConform (attestsRequiredProceduralStatus
    attestsExigibilityAndAmount : Prop) : Prop :=
  attestsRequiredProceduralStatus ∧ attestsExigibilityAndAmount

end QuebecLaw.AutomobileInsurance.CoordinationAndReview
