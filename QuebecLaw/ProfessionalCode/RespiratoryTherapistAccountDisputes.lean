/-! Partial models of C-26, r. 175. -/

namespace QuebecLaw.ProfessionalCode.RespiratoryTherapistAccountDisputes

structure VersionContext where
  date : Nat
  versionApplies : Prop

def VersionContext.applies (c : VersionContext) : Prop :=
  20120901 ≤ c.date ∧ c.versionApplies

inductive PaidAccountTiming where
  | receivedAccount | learnedOfWithdrawalOrWithholding
  deriving DecidableEq

def paidAccountTimingTrigger (takenFromFundsHeldOrReceivedOnClientsBehalf : Bool) :
    PaidAccountTiming :=
  if takenFromFundsHeldOrReceivedOnClientsBehalf then .learnedOfWithdrawalOrWithholding
  else .receivedAccount

def recoveryBarAfterRequest (c : VersionContext)
    (syndicReceivedRequest disputeStillSettleableByConciliationOrArbitration : Prop) : Prop :=
  c.applies ∧ syndicReceivedRequest ∧ disputeStillSettleableByConciliationOrArbitration

def provisionalMeasuresMayBeRequested (c : VersionContext) (article623ConditionsMet : Prop) :
    Prop := c.applies ∧ 20160101 ≤ c.date ∧ article623ConditionsMet

def interestAndIndemnityMayBeAwarded (c : VersionContext)
    (accountUpheldInWholeOrPart refundGranted civilCodeCalculationFromConciliationRequest : Prop) :
    Prop := c.applies ∧ (accountUpheldInWholeOrPart ∨ refundGranted) ∧
      civilCodeCalculationFromConciliationRequest

structure ArbitrationApplicationForm where
  clientNameAndDomicile : Prop
  identifiesMemberAndProfessionalAccountDispute : Prop
  attachesConciliationReport : Prop
  requestsArbitrationUnderRegulation : Prop
  declaresReceiptAndReviewOfRegulation : Prop
  undertakesToSubmitAndPayIfRequired : Prop
  signedByClient : Prop

/-- Schedule I. Application form attached to the conciliation report under sections 7 and 8. -/
def ArbitrationApplicationForm.compliant (f : ArbitrationApplicationForm) : Prop :=
  f.clientNameAndDomicile ∧ f.identifiesMemberAndProfessionalAccountDispute ∧
    f.attachesConciliationReport ∧ f.requestsArbitrationUnderRegulation ∧
    f.declaresReceiptAndReviewOfRegulation ∧ f.undertakesToSubmitAndPayIfRequired ∧
    f.signedByClient

structure ArbitratorOathForm where
  faithfulImpartialHonestPerformanceToBestAbilityAndKnowledge : Prop
  nondisclosureUnlessAuthorizedByLaw : Prop
  signedByArbitrator : Prop
  administeringPersonsNameAndCapacity : Prop
  municipalityAndDate : Prop
  signedByAdministeringPerson : Prop

/-- Schedule II. Declaration of duties and secrecy and attestation fields. -/
def ArbitratorOathForm.compliant (f : ArbitratorOathForm) : Prop :=
  f.faithfulImpartialHonestPerformanceToBestAbilityAndKnowledge ∧
    f.nondisclosureUnlessAuthorizedByLaw ∧ f.signedByArbitrator ∧
    f.administeringPersonsNameAndCapacity ∧ f.municipalityAndDate ∧
    f.signedByAdministeringPerson

/-- Section 1. Written conciliation request for unpaid account before recovery proceedings. -/
def unpaidAccountConciliationAllowed (c : VersionContext)
    (clientDisputesAmount unpaidProfessionalAccount writtenApplicationToSyndic recoveryProceedingsInstituted : Prop) : Prop :=
  c.applies ∧ (clientDisputesAmount ∧ unpaidProfessionalAccount ∧ writtenApplicationToSyndic ∧ ¬ recoveryProceedingsInstituted)

/-- Section 2. Sixty days from receipt, or knowledge of withdrawal or withholding on client’s behalf. -/
def paidAccountConciliationTimely (c : VersionContext)
    (daysFromApplicableTrigger : Nat) (paidInWholeOrPart professionalAccountDisputed writtenToSyndic : Prop) : Prop :=
  c.applies ∧ (daysFromApplicableTrigger ≤ 60 ∧ paidInWholeOrPart ∧ professionalAccountDisputed ∧ writtenToSyndic)

/-- Section 3. Recovery proceedings barred until sixty-day period expires after receipt of bill. -/
def recoveryWaitingPeriodElapsed (c : VersionContext)
    (daysElapsed : Nat) : Prop :=
  c.applies ∧ (60 ≤ daysElapsed)

/-- Section 4. Syndic notifies member within three days and sends client regulation. Separate gates for recovery bar and provisional measures. -/
def conciliationNotificationCompliant (c : VersionContext)
    (daysFromRequest : Nat) (memberNotified clientSentRegulation : Prop) : Prop :=
  c.applies ∧ (daysFromRequest ≤ 3 ∧ memberNotified ∧ clientSentRegulation)

/-- Section 5. Syndic chooses appropriate procedure. -/
def conciliationProcedureAllowed (c : VersionContext)
    (syndicConsidersProcedureAppropriate : Prop) : Prop :=
  c.applies ∧ (syndicConsidersProcedureAppropriate)

/-- Section 6. Written signed settlement filed with secretary. -/
def conciliationSettlementCompliant (c : VersionContext)
    (inWriting signedByBoth filedWithSecretary : Prop) : Prop :=
  c.applies ∧ (inWriting ∧ signedByBoth ∧ filedWithSecretary)

/-- Section 7. No agreement within ninety days triggers report to both and form and instructions to client. -/
def unresolvedConciliationReportCompliant (c : VersionContext)
    (noAgreementWithinNinetyDays reportByRegisteredMailToBoth reportDetailsIfApplicable clientSentScheduleAndInstructions : Prop) : Prop :=
  c.applies ∧ (noAgreementWithinNinetyDays ∧ reportByRegisteredMailToBoth ∧ reportDetailsIfApplicable ∧ clientSentScheduleAndInstructions)

/-- Section 8. Thirty-day application with prescribed form and copy of report. -/
def arbitrationApplicationTimely (c : VersionContext)
    (daysFromReportReceipt : Nat) (scheduleFormSentToSecretary copyOfReportEnclosed : Prop) : Prop :=
  c.applies ∧ (daysFromReportReceipt ≤ 30 ∧ scheduleFormSentToSecretary ∧ copyOfReportEnclosed)

/-- Section 9. Secretary notifies member within three days. -/
def arbitrationNoticeTimely (c : VersionContext)
    (daysFromApplicationReceipt : Nat) (secretaryNotifiesMember : Prop) : Prop :=
  c.applies ∧ (daysFromApplicationReceipt ≤ 3 ∧ secretaryNotifiesMember)

/-- Section 10. Written withdrawal notice to secretary. -/
def withdrawalCompliant (c : VersionContext)
    (writtenNotificationToSecretary : Prop) : Prop :=
  c.applies ∧ (writtenNotificationToSecretary)

/-- Section 11. Deposit acknowledged refund, remit and confine arbitration to balance. -/
def acknowledgedRefundProcessCompliant (c : VersionContext)
    (acknowledgedAmountDepositedWithSecretary remittedToClient limitedToRemainingDispute : Prop) : Prop :=
  c.applies ∧ (acknowledgedAmountDepositedWithSecretary ∧ remittedToClient ∧ limitedToRemainingDispute)

/-- Section 12. Before panel formation written signed filed agreement, afterward recorded in award. -/
def postApplicationSettlementCompliant (c : VersionContext)
    (councilFormed awardRecordsSettlement writtenSignedAndFiled : Prop) : Prop :=
  c.applies ∧ ((councilFormed ∧ awardRecordsSettlement) ∨ (¬ councilFormed ∧ writtenSignedAndFiled))

/-- Section 13. Three arbitrators at $1,000 or above, one below. -/
def councilSizeCompliant (c : VersionContext)
    (amountCents members : Nat) : Prop :=
  c.applies ∧ (members = (if 100000 ≤ amountCents then 3 else 1))

/-- Section 14. Board appoints Order members and names chair and secretary for panel of three. -/
def councilAppointmentCompliant (c : VersionContext)
    (boardAppointedOrderMembers panelOfThree chairAndSecretaryDesignated : Prop) : Prop :=
  c.applies ∧ (boardAppointedOrderMembers ∧ (panelOfThree → chairAndSecretaryDesignated))

/-- Section 15. Take Schedule II oath before acting. -/
def arbitratorMayAct (c : VersionContext)
    (scheduleIIOathTaken : Prop) : Prop :=
  c.applies ∧ (scheduleIIOathTaken)

/-- Section 16. Secretary sends written formation notice to all parties and arbitrators. -/
def formationNoticeCompliant (c : VersionContext)
    (secretarySentWrittenNoticeToArbitratorsAndParties : Prop) : Prop :=
  c.applies ∧ (secretarySentWrittenNoticeToArbitratorsAndParties)

/-- Section 17. Fifteen-day written recusal using Code art. 202 and statutory recipients. -/
def recusalRequestCompliant (c : VersionContext)
    (daysAfterNoticeOrKnowledge : Nat) (groundUnderArticle202 inWriting allRecipientsSent : Prop) : Prop :=
  c.applies ∧ (20160101 ≤ c.date ∧ daysAfterNoticeOrKnowledge ≤ 15 ∧ groundUnderArticle202 ∧ inWriting ∧ allRecipientsSent)

/-- Section 18. Thirty-day written hearing notice with time, venue and proper recipients. -/
def hearingNoticeCompliant (c : VersionContext)
    (daysAhead : Nat) (written directedToRequiredRecipients dateTimePlaceSpecified : Prop) : Prop :=
  c.applies ∧ (30 ≤ daysAhead ∧ written ∧ directedToRequiredRecipients ∧ dateTimePlaceSpecified)

/-- Section 19. Party may be represented or assisted by advocate. -/
def counselParticipationAllowed (c : VersionContext)
    (isParty : Prop) : Prop :=
  c.applies ∧ (isParty)

/-- Section 20. Hear or record default promptly using suitable procedure. -/
def hearingProcedureCompliant (c : VersionContext)
    (prompt heardPartiesAndEvidenceOrRecordedDefault suitableProcedure : Prop) : Prop :=
  c.applies ∧ (prompt ∧ heardPartiesAndEvidenceOrRecordedDefault ∧ suitableProcedure)

/-- Section 21. Requesting party pays the cost of recording testimony. -/
def requestingPartyBearsRecordingCost (c : VersionContext)
    (partyRequestedRecording : Prop) : Prop :=
  c.applies ∧ (partyRequestedRecording)

/-- Section 22. Sole arbitrator replaced and hearing restarted, while surviving panel continues. -/
def replacementProcedureCompliant (c : VersionContext)
    (soleArbitrator replacedAndReheard remainingArbitratorsComplete : Prop) : Prop :=
  c.applies ∧ ((soleArbitrator ∧ replacedAndReheard) ∨ (¬ soleArbitrator ∧ remainingArbitratorsComplete))

/-- Section 23. Award within forty-five days from end of hearing. -/
def awardTimely (c : VersionContext)
    (daysFromHearingEnd : Nat) : Prop :=
  c.applies ∧ (daysFromHearingEnd ≤ 45)

/-- Section 24. Majority, reasons and signatures or documented refusal or inability. -/
def awardFormCompliant (c : VersionContext)
    (members approving : Nat) (reasoned allSigned qualifiedAbsenceOfSignatureRecorded : Prop) : Prop :=
  c.applies ∧ (members < 2 * approving ∧ reasoned ∧ (allSigned ∨ qualifiedAbsenceOfSignatureRecorded))

/-- Section 25. Party pays its own expenses. -/
def ownExpensesBorneByParty (c : VersionContext)
    (partyIncurredExpenses : Prop) : Prop :=
  c.applies ∧ (partyIncurredExpenses)

/-- Section 26. Uphold or reduce account and determine payment, reimbursement and acknowledged amount. -/
def awardRemediesCompliant (c : VersionContext)
    (accountMaintainedOrReduced paymentOrRefundWithinEntitlement acknowledgedAmountAddressedIfApplicable : Prop) : Prop :=
  c.applies ∧ (accountMaintainedOrReduced ∧ paymentOrRefundWithinEntitlement ∧ acknowledgedAmountAddressedIfApplicable)

/-- Section 27. Order expense allocation capped at ten percent, with separate Civil Code interest and indemnity predicate. -/
def arbitrationExpensesWithinCap (c : VersionContext)
    (orderExpensesCents amountInArbitrationCents : Nat) : Prop :=
  c.applies ∧ (10 * orderExpensesCents ≤ amountInArbitrationCents)

/-- Section 28. Binding award only forcibly executable after homologation under Code arts. 645–647. -/
def awardForciblyEnforceable (c : VersionContext)
    (awardHomologatedUnderCode : Prop) : Prop :=
  c.applies ∧ (20160101 ≤ c.date ∧ awardHomologatedUnderCode)

/-- Section 29. File with secretary and send within ten days to parties or counsel. -/
def awardFilingAndTransmissionCompliant (c : VersionContext)
    (daysAfterFiling : Nat) (filedWithSecretary sentToEachPartyOrCounsel : Prop) : Prop :=
  c.applies ∧ (daysAfterFiling ≤ 10 ∧ filedWithSecretary ∧ sentToEachPartyOrCounsel)

end QuebecLaw.ProfessionalCode.RespiratoryTherapistAccountDisputes
