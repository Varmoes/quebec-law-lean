namespace QuebecLaw.ConsumerProtection.OpenCredit

inductive AllocationPhase where
  | entirePaymentByRate
  | minimumByRate
  | requiredInstalment
  | remainderByRate
  deriving DecidableEq

/-- Section 118. Advance extension that the consumer may draw on in parts or periodically under agreed terms. -/
def openCredit
    (advanceExtension byMerchantToConsumer drawnFromTimeToTimeSubjectToTerms : Prop) : Prop :=
  advanceExtension ∧ byMerchantToConsumer ∧ drawnFromTimeToTimeSubjectToTerms

/-- Section 119. Nonpayment charges on an open-credit contract are credit charges. -/
def nonPaymentChargeIsCreditCharge
    (openCreditContract chargeForNonpaymentWhenDue : Prop) : Prop :=
  openCreditContract ∧ chargeForNonpaymentWhenDue

/-- Section 119.1. Application form or attachments disclose rate, variable index and relation, grace period, charges and effective date. -/
def cardApplicationDisclosureCompliant
    (creditRateDisclosed variableRate initialRateIndexAndRelationshipDisclosed gracePeriodDisclosed natureAndCalculationDisclosed disclosureEffectiveDate : Prop) : Prop :=
  creditRateDisclosed ∧ (variableRate → initialRateIndexAndRelationshipDisclosed) ∧ gracePeriodDisclosed ∧ natureAndCalculationDisclosed ∧ disclosureEffectiveDate

/-- Section 119.2. Refuses applications without a stated limit and bars granting a higher limit than requested. -/
def applicationDecisionCompliant
    (requestedLimit grantedLimit : Option Nat) : Prop :=
  match requestedLimit, grantedLimit with
  | none, none => True
  | some requested, some granted => granted ≤ requested
  | some _, none => True
  | none, some _ => False

/-- Section 120. Written application prerequisite for initial card issue or sending. -/
def initialCardIssueOrSendPermitted
    (appliedInWriting : Prop) : Prop :=
  appliedInWriting

/-- Section 121. Same-condition renewal or replacement of prior card, subject to written cancellation. -/
def renewalOrReplacementPermitted
    (priorCardAppliedForOrUsed sameConditions consumerSentWrittenCancellation : Prop) : Prop :=
  priorCardAppliedForOrUsed ∧ sameConditions ∧ ¬ consumerSentWrittenCancellation

/-- Section 122. Written request by party consumer required for multiple cards with same number. -/
def duplicateCardNumberPermitted
    (writtenRequestByPartyConsumer : Prop) : Prop :=
  writtenRequestByPartyConsumer

/-- Section 122.1. Release for post-notice use after written notice and contemporaneous proof of notice to co-consumer; subsequent payment rule below. -/
def postNoticeSolidaryRelease
    (solidaryConsumers merchantReceivedWrittenNotice proofOfNoticeToOtherConsumer subsequentUse : Prop) : Prop :=
  solidaryConsumers ∧ merchantReceivedWrittenNotice ∧ proofOfNoticeToOtherConsumer ∧ subsequentUse

/-- Section 123. Zero liability for qualifying use after notice, $50 ceiling before notice, and §123.1 override. -/
def unauthorizedUseLiabilityCents
    (issuerProvesGrossFault postNotification : Bool) (issuerLossCents : Nat) : Nat :=
  if issuerProvesGrossFault then issuerLossCents else if postNotification then 0 else min 5000 issuerLossCents

/-- Section 123.1. Override requires issuer proof of gross fault in protecting the relevant PIN. -/
def grossFaultOverrideApplies
    (issuerProvesGrossFaultProtectingPIN : Prop) : Prop :=
  issuerProvesGrossFaultProtectingPIN

/-- Section 124. Merchant and issuer stop collection and debits at their separate receipt triggers. -/
def preauthorizedPaymentStopCompliance
    (merchantReceivedTermination issuerReceivedCopy merchantStoppedCollecting issuerStoppedDebiting : Prop) : Prop :=
  (merchantReceivedTermination → merchantStoppedCollecting) ∧ (issuerReceivedCopy → issuerStoppedDebiting)

/-- Section 125. Prescribed form and selected financial terms; remaining statutory fields bundled. -/
def openCreditDisclosureCompliant
    (conformsToPrescribedModel creditLimit rateTerms chargeInformation gracePeriod allOtherStatutoryAndRegulatoryFields : Prop) : Prop :=
  conformsToPrescribedModel ∧ creditLimit ∧ rateTerms ∧ chargeInformation ∧ gracePeriod ∧ allOtherStatutoryAndRegulatoryFields

/-- Section 125.1. Optional or transaction-specific information permitted in a timely separate document. -/
def separateDocumentAllowed
    (optionalContractOrSpecificTransaction informationDeliveredBeforeDebtorPerformance : Prop) : Prop :=
  optionalContractOrSpecificTransaction ∧ informationDeliveredBeforeDebtorPerformance

/-- Section 125.2. Publish updated consumer card contract versions on issuer website where one exists. -/
def websitePostingCompliant
    (issuerHasWebsite postsCurrentVersionsOfAllOfferedConsumerContracts : Prop) : Prop :=
  issuerHasWebsite → postsCurrentVersionsOfAllOfferedConsumerContracts

/-- Section 126. Prompt account statements with listed contents and identifiable transactions. -/
def statementCompliant
    (sentWithoutDelay includesAllStatutoryFields describesTransactionsEnoughToIdentify : Prop) : Prop :=
  sentWithoutDelay ∧ includesAllStatutoryFields ∧ describesTransactionsEnoughToIdentify

/-- Section 126.1. Five percent floor excluding special instalment debt. -/
def creditCardMinimumCompliant
    (currentRuleApplicable : Prop) (reportedBalance instalmentDebt minimumPayment : Nat) : Prop :=
  currentRuleApplicable ∧ 5 * (reportedBalance - instalmentDebt) ≤ 100 * minimumPayment

/-- Section 126.2. Statement omission allowed only for a zero closing balance and no advances or payments. -/
def statementMayBeOmitted
    (noAdvances noPayments : Prop) (endBalance : Nat) : Prop :=
  noAdvances ∧ noPayments ∧ endBalance = 0

/-- Section 126.3. Send requested voucher copies free within 60 days of request being sent. -/
def voucherResponseCompliant
    (sentFreeCopiesOfRequestedTransactions : Prop) (daysAfterRequestSent : Nat) : Prop :=
  sentFreeCopiesOfRequestedTransactions ∧ daysAfterRequestSent ≤ 60

/-- Section 127. Electronic consent and persistence, arrival of notice, qualifying website availability and ability to retain a copy. -/
def electronicStatementDeemedSent
    (expressAuthorization notWithdrawn availabilityNoticeReceived postedForPrescribedPeriod copyRetainable : Prop) : Prop :=
  expressAuthorization ∧ notWithdrawn ∧ availabilityNoticeReceived ∧ postedForPrescribedPeriod ∧ copyRetainable

/-- Section 127.1. 21-day minimum grace period with money-advance exception. -/
def gracePeriodCompliant
    (moneyAdvance : Prop) (daysAfterPeriodEnd : Nat) : Prop :=
  moneyAdvance ∨ 21 ≤ daysAfterPeriodEnd

/-- Section 127.2. Orders minimum, instalment and remainder phases when special terms apply, otherwise pure high-rate-first allocation. -/
def allocationPhaseOrder
    (hasSpecialInstalment : Bool) : List AllocationPhase :=
  if hasSpecialInstalment then [.minimumByRate, .requiredInstalment, .remainderByRate] else [.entirePaymentByRate]

/-- Section 128. Express request and upper bound at requested amount; limit-exceeding transaction alone does not establish express request. -/
def creditIncreasePermitted
    (expressRequest : Prop) (requestedNewLimit intendedNewLimit : Nat) : Prop :=
  expressRequest ∧ intendedNewLimit ≤ requestedNewLimit

/-- Section 128.1. Separate notice routes and no-charge condition; excludes withholding from transaction classification. -/
def overLimitTransactionAllowed
    (hasDesignatedTechnologicalAddress immediateLowCreditNotice fallbackExceedanceNotice noOverLimitCharge : Prop) : Prop :=
  (hasDesignatedTechnologicalAddress → immediateLowCreditNotice) ∧ (¬ hasDesignatedTechnologicalAddress → fallbackExceedanceNotice) ∧ noOverLimitCharge

/-- Section 128.2. Unilateral increase is not opposable, and excess charges above old limit are not payable. -/
def excessNotPayableAfterUnilateralIncrease
    (unilateralIncrease : Prop) (oldLimit amountCharged : Nat) : Prop :=
  unilateralIncrease ∧ oldLimit < amountCharged

/-- Section 128.3. Prohibits unilateral increase clauses and fees for exceeding or refusal on limit grounds. -/
def creditLimitClauseProhibited
    (unilateralIncreaseClause chargeForExceedanceClause chargeForRefusalClause : Prop) : Prop :=
  unilateralIncreaseClause ∨ chargeForExceedanceClause ∨ chargeForRefusalClause

/-- Section 129. Limits eligible increases and prescribed notice; noncompliant increases cannot be invoked against consumer. -/
def creditContractIncreasePermitted
    (enumeratedFeeOrRateIncrease noticeSentWithinPrescribedTime showsOnlyOldAndNewClausesAndEffectiveDate : Prop) : Prop :=
  enumeratedFeeOrRateIncrease ∧ noticeSentWithinPrescribedTime ∧ showsOnlyOldAndNewClausesAndEffectiveDate

/-- Section 130. Bars retention-of-title clause in qualifying open-credit consumer sales. -/
def openCreditDeferredTitleClauseProhibited
    (openCreditContract merchantSaleToConsumer titleDependentOnPartOrAllPerformance : Prop) : Prop :=
  openCreditContract ∧ merchantSaleToConsumer ∧ titleDependentOnPartOrAllPerformance

/-- Section 122.1. Subsequent payments go only to debts incurred before sending notice. -/
def subsequentPaymentAllocationAllowed (paymentAfterNotice debtContractedBeforeNotice : Prop) :
    Prop :=
  paymentAfterNotice → debtContractedBeforeNotice

/-- Section 123. The parties cannot contract away the statutory unauthorized-use protection. -/
def contraryLiabilityClauseProhibited (clauseContraryToSection123 : Prop) : Prop :=
  clauseContraryToSection123

/-- Section 127. Until receipt, credit charges on the unpaid balance are barred except advances. -/
def chargeBeforeStatementBar (statementReceivedAtAddress moneyAdvance : Prop) : Prop :=
  ¬ statementReceivedAtAddress ∧ ¬ moneyAdvance

/-- Section 127.2. Rates must be considered in descending order within a rate phase. -/
def descendingRateOrder : List Nat → Prop
  | [] | [_] => True
  | higher :: lower :: rest => lower ≤ higher ∧ descendingRateOrder (lower :: rest)

/-- Section 128.1. The threshold is $100 unless the consumer specified another amount. -/
def lowCreditThresholdCents (consumerSpecified : Option Nat) : Nat :=
  consumerSpecified.getD 10000

def transactionForOverLimitRule (isTransaction withholdingOnCard : Prop) : Prop :=
  isTransaction ∧ ¬ withholdingOnCard

end QuebecLaw.ConsumerProtection.OpenCredit
