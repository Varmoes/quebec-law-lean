namespace QuebecLaw.IndustrialAccidents.AssessmentPaymentAndRecovery

/-- Section 315: payment of the assessment to the Commission on prescribed terms. -/
def assessmentPaymentRequired (assessmentPayable : Prop) : Prop := assessmentPayable

inductive PeriodicPaymentSchedule where
  | taxationAct | commissionRegulation
  deriving DecidableEq

/-- Section 315.1: classification by employer and wages. -/
def periodicPaymentSchedule (taxationActEmployer regulatedOtherEmployer domesticWages : Bool) :
    Option PeriodicPaymentSchedule :=
  if domesticWages then none
  else if taxationActEmployer then some .taxationAct
  else if regulatedOtherEmployer then some .commissionRegulation
  else none

def revenueRemittanceAndReceiptPowersApply (amountPayableUnderTaxationAct1015 : Prop) : Prop :=
  amountPayableUnderTaxationAct1015

/-- Section 315.2: authority to impose a provisional rate for a periodic payment. -/
def mayImposeProvisionalRate (computingPeriodicPayment : Prop) : Prop := computingPeriodicPayment

/-- Section 315.3: exact proportional share, expressed without rounding by cross multiplication. -/
def allocatedPeriodicPayment (paid totalDeclared periodicDeclared allocated : Nat) : Prop :=
  paid < totalDeclared ∧ periodicDeclared ≤ totalDeclared ∧
    allocated * totalDeclared = paid * periodicDeclared

/-- Section 315.4: remittances recur at least monthly and reflect agreed adjustments. -/
def compliantRevenueRemittance
    (atLeastMonthly agreedFeesDeducted agreementAdjustmentsApplied : Prop) : Prop :=
  atLeastMonthly ∧ agreedFeesDeducted ∧ agreementAdjustmentsApplied

/-- Section 315.5: the required agreement prevails over S-2.1, s. 174. -/
def informationAgreementRequired (administersEmployerPeriodicPayments : Prop) : Prop :=
  administersEmployerPeriodicPayments

structure ContractorAssessment where
  servicesRetained : Prop
  assessmentDue : Prop
  servicesRetentionProven : Prop
  assessmentPaidByEmployer : Prop

/-- Section 316: demand, optional labour-cost basis, recoupment, and disclosure. -/
def mayDemandContractorAssessment (facts : ContractorAssessment) : Prop :=
  facts.servicesRetained ∧ facts.assessmentDue

def mayUseAgreedPriceLabourShare (facts : ContractorAssessment) : Prop :=
  mayDemandContractorAssessment facts

def contractorReimbursementDue (facts : ContractorAssessment) : Prop :=
  facts.servicesRetained ∧ facts.assessmentPaidByEmployer

def mayWithholdContractorReimbursement (facts : ContractorAssessment)
    (sumsOwedToContractor : Prop) : Prop :=
  contractorReimbursementDue facts ∧ sumsOwedToContractor

def mayDiscloseContractorAssessmentStatus (facts : ContractorAssessment) : Prop :=
  facts.servicesRetentionProven

inductive RedeterminationSubject where
  | classification | benefitsImputation | assessment | penalty | interest

/-- Section 317: the Commission may set regulations governing each listed subject. -/
def mayRegulateRedetermination (_subject : RedeterminationSubject) : Prop := True

def mayRedetermine (regulatoryCircumstances timing conditions standards : Prop) : Prop :=
  regulatoryCircumstances ∧ timing ∧ conditions ∧ standards

/-- Section 318: projected duration is assessed at the commencement of activities. -/
def mayRequireShortActivitySecurity (atCommencement appearsUnderTwelveMonths : Prop) : Prop :=
  atCommencement ∧ appearsUnderTwelveMonths

def shortActivitySumRecoverableAsAssessment (sumRequiredUnderSection318 : Prop) : Prop :=
  sumRequiredUnderSection318

/-- Section 319: daily penalty for overdue section 291 information, in dollars. -/
def overdueInformationPenalty (daysInDefault : Nat) : Nat := min (25 * daysInDefault) 2500

/-- Section 321: discretionary additional assessment for injury during default. -/
def mayAssessInjuryDuringDefault
    (documentDefault assessmentPaymentDefault workerInjuredDuringDefault : Prop) : Prop :=
  (documentDefault ∨ assessmentPaymentDefault) ∧ workerInjuredDuringDefault

def injuryDefaultAssessment (capitalizedBenefitCost : Nat) : Nat :=
  max 100 capitalizedBenefitCost

/-- Section 321.1: an assessment notice may demand an omitted or facially insufficient payment. -/
def mayDemandPeriodicPaymentByNotice (overdue faciallyInsufficient : Prop) : Prop :=
  overdue ∨ faciallyInsufficient

def laterPaymentLeavesDelayChargesDue (subsequentlyPaid accruedDelayCharges : Prop) : Prop :=
  subsequentlyPaid ∧ accruedDelayCharges

private def delayPenaltyPercent (delay : Nat) : Nat :=
  if delay ≤ 7 then 7 else if delay ≤ 14 then 11 else 15

/-- Section 321.2: percentage of the missed payment, when a deadline has been missed. -/
def latePeriodicPaymentPenaltyPercent (daysLate : Nat) : Option Nat :=
  if daysLate = 0 then none else some (delayPenaltyPercent daysLate)

/-- Section 321.3: additional payment and percentage of the deficiency. -/
def periodicPaymentDifference (shouldPay paid : Nat) : Nat := shouldPay - paid

def deficiencyPenaltyPercent (shouldPay paid : Nat) (daysUntilMadeUp : Option Nat) : Option Nat :=
  if paid < shouldPay then
    some (daysUntilMadeUp.elim 15 delayPenaltyPercent)
  else none

inductive CollectableDebt where
  | assessment | penalty | interest | section321BenefitCost

structure DefaultCertificate where
  debtorName : String
  debtorAddress : String
  amountDue : Nat
  interestRateUntilPaid : String
  debtExigible : Prop

/-- Section 322: certificate after expiry, followed by deposit with the competent court clerk. -/
def mayIssueDefaultCertificate (_kind : CollectableDebt) (unpaid paymentPeriodExpired : Prop) :
    Prop := unpaid ∧ paymentPeriodExpired

def enforceableAsFinalDecision (certificateIssued filedWithCompetentCourtClerk : Prop) : Prop :=
  certificateIssued ∧ filedWithCompetentCourtClerk

inductive InterestDebtor where
  | employer | commission

/-- Section 323: either debtor may owe interest under regulation, including capitalization. -/
def interestDue (_debtor : InterestDebtor) (regulatoryCase conditions terms : Prop) : Prop :=
  regulatoryCase ∧ conditions ∧ terms

def mayCapitalizeInterest (regulationProvidesCapitalization : Prop) : Prop :=
  regulationProvidesCapitalization

inductive EmployerCharge where
  | interest | penalty | fee

/-- Section 323.1: whole or partial waiver or cancellation, followed by annual reporting. -/
def mayWaiveEmployerCharge (_kind : EmployerCharge) (payable : Prop) : Prop := payable

def mayCancelEmployerCharge (_kind : EmployerCharge) (payable : Prop) : Prop := payable

def compliantStatisticalSummary (toBoard byPresidentCEO withinFourMonths : Prop) : Prop :=
  toBoard ∧ byPresidentCEO ∧ withinFourMonths

structure DirectorDefault where
  legalPersonEmployer : Prop
  defaultedOnAssessment : Prop
  directorInOfficeAtDefault : Prop
  executionReturnedUnfulfilledAfterCertificateFiled : Prop
  windingUpOrdered : Prop
  bankruptcyUnderFederalAct : Prop
  claimFiled : Prop
  employerInstitutedWindingUp : Prop
  employerInstitutedDissolution : Prop
  dissolved : Prop
  reasonableCareDiligenceAndSkill : Prop
  couldNotHaveKnown : Prop

/-- Section 323.2: liability extends to the assessment and related interest and penalties. -/
def directorLiabilityTrigger (facts : DirectorDefault) : Prop :=
  facts.legalPersonEmployer ∧ facts.defaultedOnAssessment ∧ facts.directorInOfficeAtDefault ∧
    (facts.executionReturnedUnfulfilledAfterCertificateFiled ∨
      ((facts.windingUpOrdered ∨ facts.bankruptcyUnderFederalAct) ∧ facts.claimFiled) ∨
      facts.employerInstitutedWindingUp ∨ facts.employerInstitutedDissolution ∨ facts.dissolved)

/-- Section 323.3: either diligence or inability to know defeats the liability trigger. -/
def directorExcused (facts : DirectorDefault) : Prop :=
  facts.reasonableCareDiligenceAndSkill ∨ facts.couldNotHaveKnown

def directorSolidarilyLiable (facts : DirectorDefault) : Prop :=
  directorLiabilityTrigger facts ∧ ¬ directorExcused facts

/-- Section 323.5: two independent bars against assessing a director. -/
def directorAssessmentBarred (employerMustPayUnder316 afterTwoYearsFromLastCessation : Prop) :
    Prop := employerMustPayUnder316 ∨ afterTwoYearsFromLastCessation

/-- Section 323.4: assess under the employer regime with the necessary modifications. -/
def mustAssessDirectorAsEmployer (facts : DirectorDefault)
    (employerMustPayUnder316 afterTwoYearsFromLastCessation : Prop) : Prop :=
  directorSolidarilyLiable facts ∧
    ¬ directorAssessmentBarred employerMustPayUnder316 afterTwoYearsFromLastCessation

end QuebecLaw.IndustrialAccidents.AssessmentPaymentAndRecovery
