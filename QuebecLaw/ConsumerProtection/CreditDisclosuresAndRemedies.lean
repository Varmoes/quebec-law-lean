namespace QuebecLaw.ConsumerProtection.CreditDisclosuresAndRemedies

/-- Section 89. Exemption from sections 84, 85 and 87, with regulatory conditions. -/
def loanDisclosureExempt (moneyLoan regulatoryConditions
    fullRepaymentOnFixedDate payableOnDemand noFixedMaturity noFixedPayments : Prop) : Prop :=
  moneyLoan ∧ regulatoryConditions ∧
    (fullRepaymentOnFixedDate ∨ payableOnDemand ∨ noFixedMaturity ∨ noFixedPayments)

/-- Section 90. Provide distinct capital portions to avoid counting a payment twice. -/
def chargeableNetCapitalBase (receivedFromMerchant creditedOrPaidIntoAccountOnly : Nat) : Nat :=
  receivedFromMerchant + creditedOrPaidIntoAccountOnly

/-- Sections 91 and 92. The regulation supplies the actuarial method; specified components
under section 72 are excepted from the section 92 requirement. -/
def actuarialComputationRequired (creditCharge exceptedSection72Component : Prop) : Prop :=
  creditCharge ∧ ¬ exceptedSection72Component

inductive FailedPaymentKind where
  | refusedPaymentInstrument
  | incompleteAgreedTransfer (merchantAtFault : Bool)
  | other

def additionalChargeAfterFailedPayment (chargesActuallyPaid : Nat) :
    FailedPaymentKind → Option Nat
  | .refusedPaymentInstrument | .incompleteAgreedTransfer false => some chargesActuallyPaid
  | .incompleteAgreedTransfer true | .other => none

/-- Section 93. The outstanding amount includes only the net capital balance and
actuarially computed credit charges. -/
def outstandingCreditBalance (netCapitalBalance actuarialCreditCharges : Nat) : Nat :=
  netCapitalBalance + actuarialCreditCharges

def earlyPaymentPermitted (consumerCreditObligation : Prop) : Prop := consumerCreditObligation

/-- Section 94. Time, form and required contents are determined by regulation. -/
def creditAccountStatementConforms (sentToConsumer prescribedTime prescribedForm
    prescribedInformation : Prop) : Prop :=
  sentToConsumer ∧ prescribedTime ∧ prescribedForm ∧ prescribedInformation

/-- Sections 95–97. Billing disputes and consequences of a noncompliant response. -/
def billingErrorNoticeConforms (writtenToMerchant identifiesConsumer statesError
    statesSumWhenApplicable givesGrounds : Prop) : Prop :=
  writtenToMerchant ∧ identifiesConsumer ∧ statesError ∧ statesSumWhenApplicable ∧ givesGrounds

inductive BillingResponse where
  | correction
  | refusal
  deriving DecidableEq

def billingErrorResponseConforms (inWriting correctedErrorAndErroneousCharges
    explainedRefusal requestedDocuments suppliedDocumentsWithoutCharge : Prop)
    (daysAfterMailing : Nat) : BillingResponse → Prop
  | .correction => inWriting ∧ daysAfterMailing ≤ 60 ∧ correctedErrorAndErroneousCharges
  | .refusal =>
    inWriting ∧ daysAfterMailing ≤ 60 ∧ explainedRefusal ∧
      (requestedDocuments → suppliedDocumentsWithoutCharge)

def merchantLosesClaimForDisputedCharges (violatedSection96 : Prop) : Prop :=
  violatedSection96

/-- Section 98. A scheduled change in a variable rate does not count as an amendment. -/
def amendmentFormalitiesApply (changesContractTerms preexistingVariableRateChange : Prop) :
    Prop :=
  changesContractTerms ∧ ¬ preexistingVariableRateChange

def riderCopiesDeliveredCompliantly (paperCopies authorizedElectronic
    sentToProvidedAddress easyToRetainAndPrint allRequiredDocuments : Prop) : Prop :=
  allRequiredDocuments ∧
    (paperCopies ∨ (authorizedElectronic ∧ sentToProvidedAddress ∧ easyToRetainAndPrint))

def creditIncreaseAmendmentConforms (atConsumerRequest recordedInNewContractOrRider
    disclosuresComplete usesRider expressConsent : Prop) : Prop :=
  atConsumerRequest ∧ recordedInNewContractOrRider ∧ disclosuresComplete ∧
    (usesRider → expressConsent)

/-- Sections 99 and 100. Separate original debt particulars and limited exemptions. -/
def debtConsolidationDisclosureConforms (sameMerchant consolidation
    separateIdentificationAndPriorBalanceForEveryContract : Prop) : Prop :=
  sameMerchant ∧ consolidation ∧ separateIdentificationAndPriorBalanceForEveryContract

def exemptFromSection98 (moneyLoan noFixedMaturityOrPayments regulatedConditions
    agreedClericalCorrection : Prop) : Prop :=
  (moneyLoan ∧ noFixedMaturityOrPayments ∧ regulatedConditions) ∨ agreedClericalCorrection

inductive VariableRateContract where
  | moneyLoan | involvingCredit | openCredit

/-- Section 100.1. Conditional statutory exemptions depend on the variable-rate contract type. -/
def exemptedSections (regulatoryConditionsMet : Bool) :
    VariableRateContract → List Nat
  | .moneyLoan | .involvingCredit => if regulatoryConditionsMet then [71, 81, 83, 87] else []
  | .openCredit => if regulatoryConditionsMet then [71, 83] else []

/-- Section 100.2. An account statement in the previous twelve months removes only
the annual-statement requirement. Rates supplied in basis points. -/
def annualVariableRateStatementRequired (variableRate accountStatementWithinPrior12Months :
    Prop) : Prop :=
  variableRate ∧ ¬ accountStatementWithinPrior12Months

def separateRateIncreaseNoticeRequired (variableRate tiedToReferenceIndex : Prop)
    (lastDisclosedRateBps newRateBps : Nat) : Prop :=
  variableRate ∧ ¬ tiedToReferenceIndex ∧ lastDisclosedRateBps + 100 < newRateBps

def rateIncreaseNoticeConforms (newRate effectiveDate paymentEffect : Prop)
    (daysSinceIncrease : Nat) : Prop :=
  newRate ∧ effectiveDate ∧ paymentEffect ∧ daysSinceIncrease ≤ 30

/-- Sections 101–102. Discharge and prohibition on separate assignment. -/
def merchantMustGiveDischargeAndReturnSecurity (obligationDischargedInFull : Prop) : Prop :=
  obligationDischargedInFull

def separateInstrumentAssignmentProhibited (negotiableInstrumentSignedAtContract
    acknowledgedDeferredPayments assignedSeparately : Prop) : Prop :=
  negotiableInstrumentSignedAtContract ∧ acknowledgedDeferredPayments ∧ assignedSeparately

/-- Section 103. Post-assignment liability cap, with a distinct cap after reassignment. -/
def assigneeSolidaryLiabilityCap (debtAtAssignment : Nat) (paymentOnReassignment : Option Nat) :
    Nat :=
  paymentOnReassignment.getD debtAtAssignment

/-- Section 103.1. The borrower must have used the credit in the linked transaction. -/
def linkedCreditDefencesAvailable (creditUsedInTransaction contemporaneousAndRelated
    merchantAndLenderCollaborated coveredLoanOrOpenCredit : Prop) : Prop :=
  creditUsedInTransaction ∧ contemporaneousAndRelated ∧ merchantAndLenderCollaborated ∧
    coveredLoanOrOpenCredit

def linkedCreditAffirmativeRightsAvailable (linkedConditionsMet merchantInactive
    noQuebecAssets merchantInsolvent bankrupt : Prop) : Prop :=
  linkedConditionsMet ∧ (merchantInactive ∨ noQuebecAssets ∨ merchantInsolvent ∨ bankrupt)

inductive LinkedLiabilityCapBasis where
  | lenderRetainsDebt (debtAtContract : Nat)
  | assigneeDebt (debtAtAssignment : Nat)
  | lenderAssigned (paymentReceived : Nat)

def linkedLiabilityCap : LinkedLiabilityCapBasis → Nat
  | .lenderRetainsDebt amount | .assigneeDebt amount | .lenderAssigned amount => amount

/-- Section 103.1.1. Judicial power, excluding class actions, with distinct suspendible balances. -/
def judicialSuspensionAmount (consumerApplied consumerMerchantDispute classAction
    contractInvolvingCredit otherCreditMeetsLinkedConditions : Bool)
    (outstandingBalance linkedPortionOfBalance : Nat) : Option Nat :=
  if !consumerApplied || !consumerMerchantDispute || classAction then none
  else if contractInvolvingCredit then some outstandingBalance
  else if otherCreditMeetsLinkedConditions then some (min outstandingBalance linkedPortionOfBalance)
  else none

/-- Sections 103.2–103.3. Actual assessment, authorized forms of deemed compliance and
refund of all credit charges already paid after failure. -/
def repayCapacityAssessmentRequired (enteringCreditContract
    openCreditLimitIncrease : Prop) : Prop :=
  enteringCreditContract ∨ openCreditLimitIncrease

def capacityAssessmentComplies (actualAssessment regulatoryInformationAndMethodSatisfied
    listedInstitutionAndPrudentialRequirements : Prop) : Prop :=
  actualAssessment ∨ regulatoryInformationAndMethodSatisfied ∨
    listedInstitutionAndPrudentialRequirements

def assessmentObligationTransfers (contractTransferred transfereeApprovedContract : Prop) :
    Prop :=
  contractTransferred ∧ transfereeApprovedContract

def assessmentFailureRefund (assessmentNotPerformedOrDeemedAbsent : Bool)
    (creditChargesAlreadyPaid : Nat) : Option Nat :=
  if assessmentNotPerformedOrDeemedAbsent then some creditChargesAlreadyPaid else none

/-- Sections 103.4 and 103.5. High-cost credit disclosure and distinct debt ratio presumption. -/
def highCostCreditDisclosureConforms (beforeTransaction writtenAssessmentDocumentsDelivered
    debtRatioInformationGiven prescribedConditionsMet : Prop) : Prop :=
  beforeTransaction ∧ writtenAssessmentDocumentsDelivered ∧ debtRatioInformationGiven ∧
    prescribedConditionsMet

def highCostDisclosureFailureDeemsAssessmentAbsent (highCostDisclosureRequired
    meetsSecondParagraphAssessmentPresumption disclosureFailed : Prop) : Prop :=
  highCostDisclosureRequired ∧ meetsSecondParagraphAssessmentPresumption ∧ disclosureFailed

def highCostObligationPresumedExcessive (consumerEnteredHighCostContract : Prop)
    (regulatedThreshold debtRatio : Nat) : Prop :=
  consumerEnteredHighCostContract ∧ regulatedThreshold < debtRatio

/-- Sections 104–107. Acceleration requires a conforming received notice and statement,
expiration and uncured default, subject to judicial remedies. -/
def isForfeitureOfTermClause (requiresDefaultedConsumerToPayBalanceInWholeOrPartBeforeMaturity :
    Prop) : Prop :=
  requiresDefaultedConsumerToPayBalanceInWholeOrPartBeforeMaturity

def accelerationNoticeConforms (written compliantWithPrescribedModel
    accountStatementAttachedWithPrescribedInformation : Prop) : Prop :=
  written ∧ compliantWithPrescribedModel ∧ accountStatementAttachedWithPrescribedInformation

def accelerationMayTakeEffect (conformingNoticeAndStatementReceived
    thirtyDayPeriodExpired : Prop) : Prop :=
  conformingNoticeAndStatementReceived ∧ thirtyDayPeriodExpired

def acceleratedBalancePayable (accelerationEffective defaultUncured
    courtChangedPaymentTermsOrAuthorizedReturn : Prop) : Prop :=
  accelerationEffective ∧ defaultUncured ∧ ¬ courtChangedPaymentTermsOrAuthorizedReturn

end QuebecLaw.ConsumerProtection.CreditDisclosuresAndRemedies
