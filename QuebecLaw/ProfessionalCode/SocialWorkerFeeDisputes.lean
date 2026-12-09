namespace QuebecLaw.ProfessionalCode.SocialWorkerFeeDisputes

/-- Section 1. Written conciliation request for unpaid account before recovery proceedings. -/
def unpaidAccountConciliationAvailable
    (disputedUnpaidProfessionalAccount writtenToSyndic courtRecoveryAlreadySought : Prop) : Prop
    :=
  disputedUnpaidProfessionalAccount ∧ writtenToSyndic ∧ ¬ courtRecoveryAlreadySought

/-- Section 2. Paid account dispute deadline and alternative awareness trigger. -/
def paidAccountConciliationAvailable
    (disputedPaidOrPartiallyPaidAccount writtenToSyndic : Prop)
    (paymentTakenOrWithheldFromClientFunds : Bool) (daysFromReceipt daysFromAwareness : Nat) :
    Prop :=
  disputedPaidOrPartiallyPaidAccount ∧ writtenToSyndic ∧ (if
    paymentTakenOrWithheldFromClientFunds then daysFromAwareness else daysFromReceipt) ≤ 45

/-- Section 3. No recovery suit before the 45 days following account receipt expire. -/
def recoveryWaitingPeriodElapsed
    (fortyFiveDaysExpiredAfterClientReceivedAccount : Prop) : Prop :=
  fortyFiveDaysExpiredAfterClientReceivedAccount

/-- Section 4. Three-day notice, client copy and separate litigation bar with provisional measure exception. -/
def conciliationNoticeComplies
    (notifiedWorkerPersonally cannotNotifyPersonallyInTime notifiedFirm
    sentRegulationCopyToClient : Prop) (daysAfterReceipt : Nat) : Prop :=
  daysAfterReceipt ≤ 3 ∧ (notifiedWorkerPersonally ∨ (cannotNotifyPersonallyInTime ∧
    notifiedFirm)) ∧ sentRegulationCopyToClient

/-- Section 5. Syndic selects appropriate conciliation procedure. -/
def conciliationProcedureComplies
    (syndicFollowsChosenAppropriateProcedure : Prop) : Prop :=
  syndicFollowsChosenAppropriateProcedure

/-- Section 6. Written signed settlement filed with secretary. -/
def conciliationSettlementComplies
    (written signedByBoth depositedWithOrderSecretary : Prop) : Prop :=
  written ∧ signedByBoth ∧ depositedWithOrderSecretary

/-- Section 7. Registered report and applicant package after 60 days without agreement. -/
def failedConciliationReportComplies
    (noAgreementWithinSixtyDays mailedRegisteredToBoth applicableReportContents
    scheduleIAndProcedureAndDeadlineSentToClient : Prop) : Prop :=
  noAgreementWithinSixtyDays → mailedRegisteredToBoth ∧ applicableReportContents ∧
    scheduleIAndProcedureAndDeadlineSentToClient

/-- Section 8. Send Schedule I and conciliation report within 20 days of receipt. -/
def arbitrationApplicationTimely
    (scheduleITransmittedToSecretary conciliationReportCopyEnclosed : Prop)
    (daysAfterReportReceipt : Nat) : Prop :=
  scheduleITransmittedToSecretary ∧ conciliationReportCopyEnclosed ∧ daysAfterReportReceipt ≤ 20

/-- Section 9. Secretary's three-day notice and firm fallback. -/
def arbitrationApplicationNoticeComplies
    (notifiedWorkerPersonally cannotNotifyPersonallyInTime notifiedFirm : Prop)
    (daysAfterReceipt : Nat) : Prop :=
  daysAfterReceipt ≤ 3 ∧ (notifiedWorkerPersonally ∨ (cannotNotifyPersonallyInTime ∧
    notifiedFirm))

/-- Section 10. Client withdraws by written notice. -/
def arbitrationWithdrawalComplies
    (clientNotifiedOrderSecretaryInWriting : Prop) : Prop :=
  clientNotifiedOrderSecretaryInWriting

/-- Section 11. Admitted refund, remittance and arbitration confined to balance. -/
def acknowledgedRefundDispositionComplies
    (workerAcknowledgesRefund depositedWithSecretary remittedToClient
    arbitrationLimitedToRemainingDispute : Prop) : Prop :=
  workerAcknowledgesRefund → depositedWithSecretary ∧ remittedToClient ∧
    arbitrationLimitedToRemainingDispute

/-- Section 12. Post-request agreement recorded in award if after panel formation, otherwise signed and filed. -/
def postApplicationSettlementComplies
    (panelFormed settlementRecordedInAward writtenSignedSettlementFiled : Prop) : Prop :=
  (panelFormed → settlementRecordedInAward) ∧ (¬ panelFormed → writtenSignedSettlementFiled)

/-- Section 13. Three arbitrators at $1,500 or more, one below. -/
def arbitrationPanelSize
    (disputedAmountCents : Nat) : Nat :=
  if 150000 ≤ disputedAmountCents then 3 else 1

/-- Section 14. Executive appointment and officer designation on three-member panel. -/
def panelAppointmentComplies
    (executiveAppointedFromOrderMembers threeArbitrators designatedChairAndSecretary : Prop) :
    Prop :=
  executiveAppointedFromOrderMembers ∧ (threeArbitrators → designatedChairAndSecretary)

/-- Section 15. Prior oath as prescribed by Schedule II. -/
def arbitratorMayAct
    (scheduleIIOathAlreadyTaken : Prop) : Prop :=
  scheduleIIOathAlreadyTaken

/-- Section 16. Written formation notice to parties and arbitrators. -/
def panelFormationNoticeComplies
    (secretaryNotifiedArbitratorsAndPartiesInWriting : Prop) : Prop :=
  secretaryNotifiedArbitratorsAndPartiesInWriting

/-- Section 17. Twenty-day recusal request on statutory grounds to required recipients. -/
def arbitratorRecusalRequestComplies
    (groundUnderCCP202 written sentToOrderSecretaryAndCouncil andPartiesOrCounsel : Prop)
    (daysFromApplicableTrigger : Nat) : Prop :=
  groundUnderCCP202 ∧ written ∧ sentToOrderSecretaryAndCouncil ∧ andPartiesOrCounsel ∧
    daysFromApplicableTrigger ≤ 20

/-- Section 18. Ten-day written hearing notice with date, time and place. -/
def hearingNoticeComplies
    (secretaryGivesWrittenNoticeToArbitratorsAndPartiesOrCounsel dateTimePlaceIncluded : Prop)
    (advanceDays : Nat) : Prop :=
  secretaryGivesWrittenNoticeToArbitratorsAndPartiesOrCounsel ∧ dateTimePlaceIncluded ∧ 10 ≤
    advanceDays

/-- Section 19. Representation or assistance by counsel. -/
def counselParticipationRight
    (isParty : Prop) : Prop :=
  isParty

/-- Section 20. Diligence, procedure, evidence and default handling. -/
def hearingConductComplies
    (diligent appropriateProcedure partyParticipates partyHeardAndEvidenceReceived partyDefaults
    defaultRecorded : Prop) : Prop :=
  diligent ∧ appropriateProcedure ∧ (partyParticipates → partyHeardAndEvidenceReceived) ∧
    (partyDefaults → defaultRecorded)

/-- Section 21. Party requesting recording bears its cost. -/
def testimonyRecordingExpenseBorneByRequester
    (partyRequestedRecording : Prop) : Prop :=
  partyRequestedRecording

/-- Section 22. Remaining panel continues or sole arbitrator replaced and hearing restarted. -/
def arbitratorDepartureDispositionComplies
    (arbitratorDiesOrUnable soleArbitrator othersComplete replacement rehearing : Prop) : Prop
    :=
  arbitratorDiesOrUnable → (soleArbitrator → replacement ∧ rehearing) ∧ (¬ soleArbitrator →
    othersComplete)

/-- Section 23. Award within 60 days of hearing end. -/
def awardTimely
    (daysAfterHearingEnd : Nat) : Prop :=
  daysAfterHearingEnd ≤ 60

/-- Section 24. Majority award, reasons and signatures with documented exception. -/
def awardFormComplies
    (majority reasoned allSigned memberRefusedOrUnable othersRecordedException : Prop) : Prop :=
  majority ∧ reasoned ∧ (allSigned ∨ (memberRefusedOrUnable ∧ othersRecordedException))

/-- Section 25. Party bears its own arbitration expenses. -/
def ownPartyCostsApply
    (partyIncurredArbitrationExpenses : Prop) : Prop :=
  partyIncurredArbitrationExpenses

/-- Section 26. Available award heads including client remittance. -/
def awardDispositionAvailable
    (maintainsOrReducesAccount determinesPaymentOrRefund rulesOnAcknowledgedAndRemittedAmount :
    Prop) : Prop :=
  maintainsOrReducesAccount ∨ determinesPaymentOrRefund ∨ rulesOnAcknowledgedAndRemittedAmount

/-- Section 27. Ten-percent cap on Order arbitration disbursements, and separate interest and indemnity authority. -/
def orderArbitrationExpensesWithinCap
    (expensesCents disputedAmountCents : Nat) : Prop :=
  10 * expensesCents ≤ disputedAmountCents

/-- Section 28. Award binds independently of judicial homologation, which is required for forced execution. -/
def awardForcedExecutionAvailable
    (homologatedUnderCCP645To647 : Prop) : Prop :=
  homologatedUnderCCP645To647

/-- Section 29. Filing and dispatch to parties or counsel in ten days. -/
def awardFilingAndDispatchComplies
    (filedWithOrderSecretary sentToEachPartyOrCounsel : Prop) (daysAfterFiling : Nat) : Prop :=
  filedWithOrderSecretary ∧ sentToEachPartyOrCounsel ∧ daysAfterFiling ≤ 10

/-- Section 30. Replacement of R.R.Q., 1981, c. C-26, r. 186. -/
def formerAccountsRegulationReplaced
    (isRRQ1981C26Regulation186 : Prop) : Prop :=
  isRRQ1981C26Regulation186

/-- Section 4. The bar starts when the syndic receives the conciliation request. -/
def conciliationRecoveryBarApplies (syndicReceivedRequest disputeCanStillBeResolved : Prop) :
    Prop :=
  syndicReceivedRequest ∧ disputeCanStillBeResolved

/-- Section 4. Article 623 provisional measures remain available under its own conditions. -/
def provisionalMeasureRequestAvailable (conditionsUnderCCP623Met : Prop) : Prop :=
  conditionsUnderCCP623Met

/-- Section 7. Four content categories, subject to their respective applicability. -/
def conciliationReportContentsComply (accountAmount statedAdmittedBalance statedAdmittedRefundOrOffer
    statedSyndicProposal : Prop) : Prop :=
  accountAmount ∧ statedAdmittedBalance ∧ statedAdmittedRefundOrOffer ∧ statedSyndicProposal

/-- Section 17. The executive committee decides recusal and replaces where required. -/
def recusalDispositionComplies (executiveCommitteeDecides replacementRequired replaced : Prop) :
    Prop :=
  executiveCommitteeDecides ∧ (replacementRequired → replaced)

/-- Section 27. Eligible interest and indemnity run from the conciliation application. -/
def awardInterestAndIndemnityAvailable (accountUpheldInWholeOrPart reimbursementGranted
    civilCodeCalculation fromConciliationApplication : Prop) : Prop :=
  (accountUpheldInWholeOrPart ∨ reimbursementGranted) ∧
    civilCodeCalculation ∧ fromConciliationApplication

/-- Section 28. The issued award binds its parties. -/
def awardBindsParties (awardIssued isParty : Prop) : Prop :=
  awardIssued ∧ isParty

/-- Schedule I, section 8. Required form information and declarations. -/
def scheduleIApplicationComplies (clientNameAndDomicile workerName andProfessionalFeeDisputeStated
    conciliationReportEnclosed arbitrationRequested receivedAndReadRegulation
    undertakesToFollowProcedureAndPayIfRequired signed : Prop) : Prop :=
  clientNameAndDomicile ∧ workerName ∧ andProfessionalFeeDisputeStated ∧
    conciliationReportEnclosed ∧ arbitrationRequested ∧ receivedAndReadRegulation ∧
    undertakesToFollowProcedureAndPayIfRequired ∧ signed

/-- Schedule II, section 15. Required declarations and administration of oath. -/
def scheduleIIArbitratorOathComplies (faithfulImpartialHonestToBestOfAbilityAndKnowledge
    secrecySubjectToLegalAuthorization signed swornPlaceAndDate enteredBeforeCommissioner :
    Prop) : Prop :=
  faithfulImpartialHonestToBestOfAbilityAndKnowledge ∧ secrecySubjectToLegalAuthorization ∧
    signed ∧ swornPlaceAndDate ∧ enteredBeforeCommissioner

end QuebecLaw.ProfessionalCode.SocialWorkerFeeDisputes
