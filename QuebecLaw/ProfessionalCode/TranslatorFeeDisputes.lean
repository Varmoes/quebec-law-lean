namespace QuebecLaw.ProfessionalCode.TranslatorFeeDisputes

/-- Section 1. Written conciliation application for unpaid professional bill. -/
def unpaidConciliation (professionalFeeDispute whollyUnpaid writtenToSyndic recoveryProceedingsInstituted : Prop) : Prop :=
  professionalFeeDispute ∧ whollyUnpaid ∧ writtenToSyndic ∧ ¬ recoveryProceedingsInstituted

/-- Section 2. Written application after whole or partial payment. -/
def paidConciliation (daysSinceBillReceipt : Nat) (professionalFeeDispute paidInWholeOrPart writtenToSyndic : Prop) : Prop :=
  professionalFeeDispute ∧ paidInWholeOrPart ∧ writtenToSyndic ∧ daysSinceBillReceipt ≤ 45

/-- Section 3. Bar before expiry of 45 days from bill receipt. -/
def initialRecoveryBar (fortyFiveDayPeriodExpired : Prop) : Prop :=
  ¬ fortyFiveDayPeriodExpired

/-- Section 4. Bar after application while conciliation or arbitration remains available. -/
def pendingRecoveryBar (syndicReceivedRequest stillResolvableByConciliationOrArbitration : Prop) : Prop :=
  syndicReceivedRequest ∧ stillResolvableByConciliationOrArbitration

/-- Section 5. Syndic chooses conciliation procedure. -/
def syndicConciliationProcess (syndicUsesProcedureDeemedMostAppropriate : Prop) : Prop :=
  syndicUsesProcedureDeemedMostAppropriate

/-- Section 6. Conciliation agreement form. -/
def conciliationSettlement (inWriting clientSigned memberSigned filedWithSyndic : Prop) : Prop :=
  inWriting ∧ clientSigned ∧ memberSigned ∧ filedWithSyndic

/-- Section 7. Report and form after no agreement within 30 days. -/
def unsuccessfulConciliationReport (noAgreementWithinThirtyDays reportSentByRegisteredMailToBoth scheduleOneSentToClient : Prop) : Prop :=
  noAgreementWithinThirtyDays → reportSentByRegisteredMailToBoth ∧ scheduleOneSentToClient

/-- Section 8. Arbitration filing window and required documents. -/
def arbitrationApplication (daysSinceReportReceipt : Nat) (scheduleOneSentToSecretary reportCopyEnclosed : Prop) : Prop :=
  daysSinceReportReceipt ≤ 30 ∧ scheduleOneSentToSecretary ∧ reportCopyEnclosed

/-- Section 9. Three-day member notice. -/
def memberArbitrationNotice (daysSinceApplicationReceipt : Nat) (memberNotified : Prop) : Prop :=
  daysSinceApplicationReceipt ≤ 3 ∧ memberNotified

/-- Section 10. Withdrawal by written notice. -/
def withdrawal (writtenNoticeToSecretary : Prop) : Prop :=
  writtenNoticeToSecretary

/-- Section 11. Deposit, remittance and remaining dispute. -/
def acknowledgedRefund (amountAcknowledged depositedWithSecretary remittedToClient arbitrationLimitedToRemainder : Prop) : Prop :=
  amountAcknowledged → depositedWithSecretary ∧ remittedToClient ∧ arbitrationLimitedToRemainder

/-- Section 12. Agreement after arbitration application. -/
def arbitrationSettlement (inWriting partiesSigned filedWithSecretary afterAppointment recordedInAward : Prop) : Prop :=
  inWriting ∧ partiesSigned ∧ filedWithSecretary ∧ (afterAppointment → recordedInAward)

/-- Section 13. Appointment and membership. -/
def councilAppointment (boardAppointedMembersAndSecretary boardChoseChairFromCouncil chairAndMembersInOrder : Prop) : Prop :=
  boardAppointedMembersAndSecretary ∧ boardChoseChairFromCouncil ∧ chairAndMembersInOrder

/-- Section 14. One arbitrator below 2,000 dollars, three otherwise. -/
def panelSize (count disputedCents : Nat) : Prop :=
  count = (if disputedCents < 200000 then 1 else 3)

/-- Section 15. Notice to arbitrators and parties. -/
def appointmentNotice (secretaryNotifiedArbitratorsAndParties : Prop) : Prop :=
  secretaryNotifiedArbitratorsAndParties

/-- Section 16. Schedule II oath before action. -/
def oathBeforeActing (scheduleTwoOathTakenBeforeActing : Prop) : Prop :=
  scheduleTwoOathTakenBeforeActing

/-- Section 17. Recusal grounds, written notice and fifteen-day deadline. -/
def recusalRequest (daysSinceApplicableTrigger : Nat) (article202Ground writtenToRecipients : Prop) : Prop :=
  article202Ground ∧ writtenToRecipients ∧ daysSinceApplicableTrigger ≤ 15

/-- Section 18. Minimum hearing notice and particulars. -/
def hearingNotice (daysOfNotice : Nat) (writtenToRecipients containsDateTimePlace : Prop) : Prop :=
  15 ≤ daysOfNotice ∧ writtenToRecipients ∧ containsDateTimePlace

/-- Section 19. Representation or assistance by an advocate. -/
def legalAssistance (canBeRepresented canBeAssisted : Prop) : Prop :=
  canBeRepresented ∧ canBeAssisted

/-- Section 20. Hearing, evidence and default. -/
def hearingConduct (diligent heardPartiesAndReceivedEvidenceOrRecordedDefault choseAppropriateProcedure : Prop) : Prop :=
  diligent ∧ heardPartiesAndReceivedEvidenceOrRecordedDefault ∧ choseAppropriateProcedure

/-- Section 21. Requester pays testimony recording costs. -/
def recordingCosts (partyRequestedRecording bearsRecordingCosts : Prop) : Prop :=
  partyRequestedRecording → bearsRecordingCosts

/-- Section 22. Continuation or rehearing following death or inability to act. -/
def arbitratorUnavailable (soleArbitrator chairAppointedReplacement disputeReheard othersConcluded : Prop) : Prop :=
  (soleArbitrator → chairAppointedReplacement ∧ disputeReheard) ∧
    (¬ soleArbitrator → othersConcluded)

/-- Section 23. Thirty-day award deadline. -/
def awardDeadline (daysSinceHearingEnded : Nat) : Prop :=
  daysSinceHearingEnded ≤ 30

/-- Section 24. Majority, reasons and signatures or stated exception. -/
def awardForm (majority reasons allSigned refusalOrInabilityRecordedByOthers : Prop) : Prop :=
  majority ∧ reasons ∧ (allSigned ∨ refusalOrInabilityRecordedByOthers)

/-- Section 25. Parties bear their own arbitration costs. -/
def partyCosts (eachPartyBearsOwnCosts : Prop) : Prop :=
  eachPartyBearsOwnCosts

/-- Section 26. Heads of award authority. -/
def awardAuthority (addressedAccountOrPaymentOrAcknowledgedAmountSentWithApplication : Prop) : Prop :=
  addressedAccountOrPaymentOrAcknowledgedAmountSentWithApplication

/-- Section 27. Ten percent cap for Order expenses allocated in the award. -/
def orderExpenseCap (allocatedExpenseCents disputedCents : Nat) : Prop :=
  10 * allocatedExpenseCents ≤ disputedCents

/-- Section 28. Homologation gate for forced execution of binding award. -/
def forcedExecutionGate (homologatedUnderArticles645To647 : Prop) : Prop :=
  homologatedUnderArticles645To647

/-- Section 29. Immediate transmission of award. -/
def awardTransmission (secretarySentWithoutDelayToPartiesOrAdvocates : Prop) : Prop :=
  secretarySentWithoutDelayToPartiesOrAdvocates

/-- Schedule I. Arbitration application form. -/
def arbitrationForm (clientNameAndDomicile memberNameAndClaimOrRefundAndAmount includesReportCopy seeksArbitrationUnderRegulation acknowledgesRegulation acceptsProcedureAndPaymentIfRequired signed : Prop) : Prop :=
  clientNameAndDomicile ∧ memberNameAndClaimOrRefundAndAmount ∧ includesReportCopy ∧ seeksArbitrationUnderRegulation ∧ acknowledgesRegulation ∧ acceptsProcedureAndPaymentIfRequired ∧ signed

/-- Schedule II. Arbitrator oath and attestation fields. -/
def arbitratorOath (faithfulImpartialHonestService bestAbilityAndKnowledge nondisclosureExceptAsAuthorizedByLaw arbitratorSigned attestationIdentifiesAdministratorPlaceAndDate administratorSigned : Prop) : Prop :=
  faithfulImpartialHonestService ∧ bestAbilityAndKnowledge ∧ nondisclosureExceptAsAuthorizedByLaw ∧ arbitratorSigned ∧ attestationIdentifiesAdministratorPlaceAndDate ∧ administratorSigned

end QuebecLaw.ProfessionalCode.TranslatorFeeDisputes
