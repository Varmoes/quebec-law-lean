namespace QuebecLaw.ProfessionalCode.HumanResourcesAccountConciliation

inductive ArbitrationClock where
  | reportReceived (daysSinceReceipt : Nat)
  | noReport (daysSinceApplicationReceipt : Nat)

/-- Section 1.01. Defines the counsellor as the member whose account is disputed by a client. -/
def counsellorInDispute
    (member disputedClientAccount : Prop) : Prop :=
  member ∧ disputedClientAccount

/-- Section 1.02. The Interpretation Act applies. -/
def interpretationActApplies
    (interpretingRegulation : Prop) : Prop :=
  interpretingRegulation

/-- Section 2.01. Syndic sends a copy to anyone requesting one. -/
def syndicMustSupplyCopy
    (requested : Prop) : Prop :=
  requested

/-- Section 2.02. Completed Schedule 1 form by registered mail to syndic before arbitration. -/
def conciliationApplicationMade
    (completedScheduleOne sentToSyndic byRegisteredMail beforeSeekingArbitration : Prop) : Prop :=
  completedScheduleOne ∧ sentToSyndic ∧ byRegisteredMail ∧ beforeSeekingArbitration

/-- Section 2.03. Dispatch before the day of service of the counsellor’s related claim. -/
def conciliationBeforeService
    (dispatchDay serviceDay : Nat) : Prop :=
  dispatchDay < serviceDay

/-- Section 2.04. Registered-mail copy to counsellor within five days of receipt. -/
def syndicNotificationTimely
    (daysFromReceipt : Nat) (copySentToCounsellor registeredMail : Prop) : Prop :=
  daysFromReceipt ≤ 5 ∧ copySentToCounsellor ∧ registeredMail

/-- Section 2.05. Syndic chooses appropriate method. -/
def chosenConciliationMethod
    (syndicConsideredMethodMostAppropriate : Prop) : Prop :=
  syndicConsideredMethodMostAppropriate

/-- Section 2.06. Prompt report to both parties within 30 days of receipt. -/
def conciliationReportTimely
    (daysFromReceipt : Nat) (sentToBoth asSoonAsPossible : Prop) : Prop :=
  daysFromReceipt ≤ 30 ∧ sentToBoth ∧ asSoonAsPossible

/-- Section 2.07. Failed conciliation, with 15-day receipt-of-report and 45-day no-report routes. -/
def arbitrationWindowOpen
    (noAgreement : Prop) (clock : ArbitrationClock) : Prop :=
  noAgreement ∧ (match clock with | .reportReceived days => days ≤ 15 | .noReport days => days ≤ 45)

/-- Section 3.01.01. Two completed and client-signed Schedule 2 copies filed with secretary. -/
def arbitrationSubmissionFiled
    (copies : Nat) (filedWithSecretary scheduleTwoComplete signedByClient : Prop) : Prop :=
  copies = 2 ∧ filedWithSecretary ∧ scheduleTwoComplete ∧ signedByClient

/-- Section 3.01.02. Secretary sends signed submission copy by registered mail within five days. -/
def secretaryForwardingTimely
    (daysFromReceipt : Nat) (signedSubmissionCopySentToCounsellor registeredMail : Prop) : Prop :=
  daysFromReceipt ≤ 5 ∧ signedSubmissionCopySentToCounsellor ∧ registeredMail

/-- Section 3.01.03. Counsellor signs and returns the copy within ten days. -/
def counsellorReturnTimely
    (daysFromReceipt : Nat) (signed returnedToSecretary : Prop) : Prop :=
  daysFromReceipt ≤ 10 ∧ signed ∧ returnedToSecretary

/-- Section 3.02.01. Board constitutes three-member council, selects chair and appoints clerk. -/
def councilConstitutionSatisfied
    (members : Nat) (allOrderMembers constitutedByBoard chairChosenFromMembers clerkAppointedByBoard : Prop) : Prop :=
  members = 3 ∧ allOrderMembers ∧ constitutedByBoard ∧ chairChosenFromMembers ∧ clerkAppointedByBoard

/-- Section 3.02.02. Clerk notifies arbitrators and parties of council formation. -/
def formationNotificationSatisfied
    (clerkNotifiedArbitrators clerkNotifiedParties : Prop) : Prop :=
  clerkNotifiedArbitrators ∧ clerkNotifiedParties

/-- Section 3.02.03. Article 202 ground, writing, named recipients and ten-day deadline. -/
def recusalRequestAdmissible
    (daysFromAwareness : Nat) (article202Ground written sentToClerkArbitratorsAndParties : Prop) : Prop :=
  daysFromAwareness ≤ 10 ∧ article202Ground ∧ written ∧ sentToClerkArbitratorsAndParties

/-- Section 3.02.04. Take Professional Code Schedule II oath before acting. -/
def arbitratorMayActUnderOathRule
    (scheduleTwoProfessionalCodeOathAlreadyTaken : Prop) : Prop :=
  scheduleTwoProfessionalCodeOathAlreadyTaken

/-- Section 3.02.05. Board replaces unavailable arbitrator or chair and replacement learns record in parties’ presence. -/
def replacementOnDeathOrInability
    (deathOrInability replacementAppointed acquaintedWithRecordInPartiesPresence : Prop) : Prop :=
  deathOrInability → (replacementAppointed ∧ acquaintedWithRecordInPartiesPresence)

/-- Section 3.03.01. Chair sets hearing, clerk gives written notice ten days ahead. -/
def hearingNoticeSatisfied
    (daysBeforeHearing : Nat) (chairFixedDateTimePlace clerkNotifiedArbitratorsAndPartiesInWriting : Prop) : Prop :=
  10 ≤ daysBeforeHearing ∧ chairFixedDateTimePlace ∧ clerkNotifiedArbitratorsAndPartiesInWriting

/-- Section 3.03.02. Council may request party statements and documents within a set deadline. -/
def writtenPositionRequestAvailable
    (councilRequests partyStatementAndSupportingDocuments deadlineGiven : Prop) : Prop :=
  councilRequests ∧ partyStatementAndSupportingDocuments ∧ deadlineGiven

/-- Section 3.03.03. Convene and hear parties, receive evidence or record default. -/
def hearingProcedureSatisfied
    (partiesConvened heard evidenceOffered evidenceReceived defaultRecorded : Prop) : Prop :=
  partiesConvened ∧ heard ∧ ((evidenceOffered → evidenceReceived) ∧ (¬ evidenceOffered → defaultRecorded))

/-- Section 3.03.04. Prompt hearing using procedure and evidence mode deemed appropriate. -/
def hearingDispatchSatisfied
    (proceedsPromptly procedureAndEvidenceModeConsideredAppropriate : Prop) : Prop :=
  proceedsPromptly ∧ procedureAndEvidenceModeConsideredAppropriate

/-- Section 3.03.05. Recording on council or party request. -/
def testimonyRecordingAllowed
    (councilRequests partyRequests : Prop) : Prop :=
  councilRequests ∨ partyRequests

/-- Section 3.03.06. Minutes evidence their contents absent serious obvious error or contrary proof. -/
def minutesProveContents
    (properMinutes seriousObviousError contraryProof : Prop) : Prop :=
  properMinutes ∧ ¬ seriousObviousError ∧ ¬ contraryProof

/-- Section 3.03.07. Code of Civil Procedure arts. 644 and 648 apply with adaptations. -/
def civilProcedureCrossReferenceApplies
    (arbitrationUnderRegulation : Prop) : Prop :=
  arbitrationUnderRegulation

/-- Section 3.04.01. Decision within 60 days of hearing end or agreed written extension. -/
def decisionTimely
    (daysAfterHearing : Nat) (writtenExtension withinAgreedExtension : Prop) : Prop :=
  daysAfterHearing ≤ 60 ∨ (writtenExtension ∧ withinAgreedExtension)

/-- Section 3.04.02. Council acts as amiable compositeur and gives the decision it considers appropriate. -/
def decisionStandardSatisfied
    (actsAsAmiableCompositeur decisionConsideredMostAppropriate : Prop) : Prop :=
  actsAsAmiableCompositeur ∧ decisionConsideredMostAppropriate

/-- Section 3.04.03. Majority or chair fallback, reasons, signatures or noted refusals, prompt dispatch. -/
def decisionFormSatisfied
    (majorityOrChairFallback reasonsDelivered endorsementsSignedOrRefusalsRecorded sentPromptly : Prop) : Prop :=
  majorityOrChairFallback ∧ reasonsDelivered ∧ endorsementsSignedOrRefusalsRecorded ∧ sentPromptly

/-- Section 3.04.04. Each bears its arbitration expenses without recovery from opposing party. -/
def partyExpenseRuleSatisfied
    (eachPaysOwnExpenses chargedAdverseParty : Prop) : Prop :=
  eachPaysOwnExpenses ∧ ¬ chargedAdverseParty

/-- Section 3.04.05. Arbitration fees bounded by actual expense and ten percent of amount in dispute. -/
def arbitrationFeeAwardWithinLimits
    (fees actualOrderCosts disputedAmount : Nat) : Prop :=
  fees ≤ actualOrderCosts ∧ 10 * fees ≤ disputedAmount

/-- Section 3.04.06. Decision is final. French additionally states without appeal. -/
def decisionFinal
    (arbitrationDecision : Prop) : Prop :=
  arbitrationDecision

/-- Section 3.04.07. Restricted copy access subject to express authorization by parties. -/
def arbitrationRecordCopyAllowed
    (partyOrLawyerOrSyndicOrBoardMember expresslyAuthorizedByParties : Prop) : Prop :=
  partyOrLawyerOrSyndicOrBoardMember ∨ expresslyAuthorizedByParties

/-- Schedule 1. Sworn and signed request with account, dispute grounds, representation and regulatory declaration. -/
def conciliationFormComplete
    (identityAndAddress representativeAuthorityIfApplicable sworn signed accountAttached claimAndServiceDates refusalReasons acknowledgmentIfApplicable requestsConciliation regulationReceivedAndRead : Prop) : Prop :=
  identityAndAddress ∧ representativeAuthorityIfApplicable ∧ sworn ∧ signed ∧ accountAttached ∧ claimAndServiceDates ∧ refusalReasons ∧ acknowledgmentIfApplicable ∧ requestsConciliation ∧ regulationReceivedAndRead

/-- Schedule 2. Arbitration submission identification, dispute details, eight declarations and agreements, signatures and dates. -/
def arbitrationFormComplete
    (partiesIdentified authorityIfApplicable accountAndClaimDetails refusalAndAcknowledgment disputedAmountStated agreedArbitrationAndReceipt prescriptionWaiver civilClaimStandstill bindingAwardAndEnforcement writtenConsentTermination signaturesAndDates : Prop) : Prop :=
  partiesIdentified ∧ authorityIfApplicable ∧ accountAndClaimDetails ∧ refusalAndAcknowledgment ∧ disputedAmountStated ∧ agreedArbitrationAndReceipt ∧ prescriptionWaiver ∧ civilClaimStandstill ∧ bindingAwardAndEnforcement ∧ writtenConsentTermination ∧ signaturesAndDates

end QuebecLaw.ProfessionalCode.HumanResourcesAccountConciliation
