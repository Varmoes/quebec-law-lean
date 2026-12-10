namespace QuebecLaw.PenalProcedure.FurtherAppealAndPayment

/-- Article 296. Written application, judgment attachment and 30-day clock or judicial extension. -/
def leaveApplicationComplies
    (written groundsAndConclusionsStated conciseAndCompliant judgmentAttached extensionGranted
    withinExtension : Prop) (daysFromJudgment : Nat) : Prop :=
  written ∧ groundsAndConclusionsStated ∧ conciseAndCompliant ∧ judgmentAttached ∧
    (daysFromJudgment ≤ 30 ∨ (extensionGranted ∧ withinExtension))

/-- Article 297. Service stays execution except judgment under which defendant is imprisoned. -/
def executionStayedOnLeaveService
    (leaveApplicationServed judgmentUnderWhichDefendantImprisoned : Prop) : Prop :=
  leaveApplicationServed ∧ ¬ judgmentUnderWhichDefendantImprisoned

/-- Article 298. Conditional release and one-clear-day prosecutor notice. Continued detention entails expediting terms. -/
def appellateReleaseRequired
    (defendantApplied qualifyingLeaveApplicationServed prosecutorServed
    judgeSatisfiedWouldFleeOrNotKeepPeace : Prop) (clearNoticeDays : Nat) : Prop :=
  defendantApplied ∧ qualifyingLeaveApplicationServed ∧ prosecutorServed ∧ 1 ≤ clearNoticeDays ∧
    ¬ judgeSatisfiedWouldFleeOrNotKeepPeace

/-- Article 299. Judicial conditions securing judgment, with two exceptions and separate costs authority on refusal. -/
def appealSecurityConditionAvailable
    (leaveGranted guaranteesExecution appellantIsAttorneyGeneral appellantIsDCPP : Prop) : Prop
    :=
  leaveGranted ∧ guaranteesExecution ∧ ¬ appellantIsAttorneyGeneral ∧ ¬ appellantIsDCPP

/-- Article 300. Appeal brought upon clerk filing judgment granting leave. -/
def appealBrought
    (clerkFiledLeaveJudgmentInCourtOfAppealOffice : Prop) : Prop :=
  clerkFiledLeaveJudgmentInCourtOfAppealOffice

/-- Article 301. Parties receive copy unless present; DCPP notice and application copy. -/
def leaveJudgmentNotificationComplies
    (partiesPresentAtGrant judgmentCopyToAbsentParties notifiedDCPP sentApplicationCopyToDCPP :
    Prop) : Prop :=
  (¬ partiesPresentAtGrant → judgmentCopyToAbsentParties) ∧ notifiedDCPP ∧
    sentApplicationCopyToDCPP

/-- Article 302. Duplicate documents to court and judge, record promptly on appeal judge request. -/
def leaveRecordDispatchComplies
    (sentApplicationAndJudgmentToOriginalOfficeAndJudge appealJudgeRequestedRecord
    promptlyDispatchedUnderRegulations : Prop) : Prop :=
  sentApplicationAndJudgmentToOriginalOfficeAndJudge ∧ (appealJudgeRequestedRecord →
    promptlyDispatchedUnderRegulations)

/-- Article 303. Ten days from knowledge, with leave for late appearance and one-clear-day notice. -/
def respondentAppearanceTimely
    (written filedWithCourtOfAppeal judicialLatePermission : Prop) (daysSinceKnowledge : Nat) :
    Prop :=
  written ∧ filedWithCourtOfAppeal ∧ (daysSinceKnowledge ≤ 10 ∨ judicialLatePermission)

/-- Article 304. Appellant factum and proof within 60 days from leave. -/
def appellantFactumTimely
    (filedWithCourtOfAppeal proofOfRespondentService : Prop) (daysSinceGrant : Nat) : Prop :=
  filedWithCourtOfAppeal ∧ proofOfRespondentService ∧ daysSinceGrant ≤ 60

/-- Article 305. Respondent factum and proof within 60 days from appellant filing. -/
def respondentFactumTimely
    (filedWithCourt proofOfAppellantService : Prop) (daysSinceAppellantFiling : Nat) : Prop :=
  filedWithCourt ∧ proofOfAppellantService ∧ daysSinceAppellantFiling ≤ 60

/-- Article 306. Grounds, argument and conclusions under court regulations. -/
def factumContentsComply
    (grounds arguments conclusions conformsToCourtRegulations : Prop) : Prop :=
  grounds ∧ arguments ∧ conclusions ∧ conformsToCourtRegulations

/-- Article 307. Dismissal or pleading bar for late factum on application after notice, based on defaulting party. -/
def factumDefaultReliefAvailable
    (application noticeServedOnAdverseParty partyMissedFactumDeadline : Prop) : Prop :=
  application ∧ noticeServedOnAdverseParty ∧ partyMissedFactumDeadline

/-- Article 308. Discretionary oral appeal without factums on joint request. -/
def oralAppealExemptionAvailable
    (jointApplication appealJudgeApproves : Prop) : Prop :=
  jointApplication ∧ appealJudgeApproves

/-- Article 309. Clerk enters ready appeal on roll. -/
def ordinaryAppealRollEntryRequired
    (appealReadyForHearing : Prop) : Prop :=
  appealReadyForHearing

/-- Article 310. Special roll at one year, 60-day notice and separate abandonment decision. -/
def specialRollNoticeComplies
    (notReadyWithinOneYear enteredOnSpecialRoll notifiedBothPartiesWithHearingDate : Prop)
    (advanceDays : Nat) : Prop :=
  notReadyWithinOneYear → enteredOnSpecialRoll ∧ notifiedBothPartiesWithHearingDate ∧ 60 ≤
    advanceDays

/-- Article 311. Notice, copies and record return. Costs discretionary. -/
def appealAbandonmentComplies
    (noticeFiled servedOnRespondent copyToOriginalCourtAndDCPP
    transmittedRecordReturnedIfApplicable : Prop) : Prop :=
  noticeFiled ∧ servedOnRespondent ∧ copyToOriginalCourtAndDCPP ∧
    transmittedRecordReturnedIfApplicable

/-- Article 312. Inherited powers and listed evidentiary and justice powers. -/
def appealCourtPowerAvailable
    (trialJudgeCodePower admitsNewEvidence compelsRelatedProduction summonsCompellableWitness
    interestsOfJusticeOrder : Prop) : Prop :=
  trialJudgeCodePower ∨ admitsNewEvidence ∨ compelsRelatedProduction ∨ summonsCompellableWitness
    ∨ interestsOfJusticeOrder

/-- Article 313. Adapted appellate judgment rules and sentencing remittal option. -/
def appealJudgmentProcedureComplies
    (appliesAdaptedArts286To290 refersSentencingToTrialOrSuperiorCourt : Prop) : Prop :=
  appliesAdaptedArts286To290 ∨ refersSentencingToTrialOrSuperiorCourt

/-- Article 314. Court of Appeal judge and adapted stay/release rules during SCC appeal. -/
def supremeCourtAppealReleaseRouteComplies
    (appliesToCourtOfAppealJudge adaptedArticles297And298Met : Prop) : Prop :=
  appliesToCourtOfAppealJudge ∧ adaptedArticles297And298Met

/-- Article 315. Recovery chapter applies, witnesses treated as defendants for recovery. -/
def statutoryRecoveryApplies
    (sumDueFromPartyOrWitness underJudicialOrderUnderCode : Prop) : Prop :=
  sumDueFromPartyOrWitness ∧ underJudicialOrderUnderCode

/-- Article 316. Ordering judge or qualified substitute, plus option in originating district in specified cases. -/
def recoveryJudgeAuthorized
    (originalJudgeAvailableAndCompetent alternateCompetentJudgeInOrderDistrict
    specifiedOtherVenue caseDistrictJudgeCompetent : Prop) : Prop :=
  originalJudgeAvailableAndCompetent ∨ (¬ originalJudgeAvailableAndCompetent ∧
    alternateCompetentJudgeInOrderDistrict) ∨ (specifiedOtherVenue ∧ caseDistrictJudgeCompetent)

/-- Article 317. Regulated costs allocation and limited imprisonment-cost exception. -/
def executionCostsChargeable
    (costsFixedByRegulation chargedAgainstLosingParty defendantImprisonmentCosts
    defaultOfPaymentImprisonment : Prop) : Prop :=
  costsFixedByRegulation ∧ chargedAgainstLosingParty ∧ (defendantImprisonmentCosts →
    defaultOfPaymentImprisonment)

/-- Article 318. Default public ownership, fund and forfeiture destinations, preserving specific statutory payee rules. -/
def stateFundsAndForfeitureRulesApply
    (contraryRule : Prop) : Prop :=
  ¬ contraryRule

/-- Article 319. Finance Minister payment from designated budget or Consolidated Revenue Fund after certified copy. -/
def statePaymentRequired
    (sumDueFromState certifiedOrderCopyReceived : Prop) : Prop :=
  sumDueFromState ∧ certifiedOrderCopyReceived

/-- Article 320. Costs order executes on beneficiary application according to applicable civil forum and procedure. -/
def prosecutorCostsOrderExecutable
    (entitledPartyApplied executionUnderCCP appropriateCourtByAmount : Prop) : Prop :=
  entitledPartyApplied ∧ executionUnderCCP ∧ appropriateCourtByAmount

/-- Article 321. Debt paid from un-forfeited security, with excess or full return if no debt. -/
def securityAppliedToDebt
    (securityFurnished notForfeited : Prop) (sumDue securityAmount : Nat) : Prop :=
  securityFurnished ∧ notForfeited ∧ 0 < sumDue ∧ 0 < securityAmount

/-- Article 322. Ministerial appointment and scoped powers, judgment notice and applicable payment demand. -/
def collectorNoticeComplies
    (judgmentSatisfied noticeSentWithoutDelay demandIfApplicable : Prop) : Prop :=
  ¬ judgmentSatisfied → noticeSentWithoutDelay ∧ demandIfApplicable

/-- Article 322.1. Collector summons on executable order, proper forum and corporate addressee. -/
def financialExaminationSummonsAvailable
    (paymentOrderExecutory eligibleJudgeOrClerk eligibleDistrict properAddressee : Prop) : Prop
    :=
  paymentOrderExecutory ∧ eligibleJudgeOrClerk ∧ eligibleDistrict ∧ properAddressee

/-- Article 322.2. Judicial documents order or authorized examination of knowledgeable person. -/
def financialProductionOrThirdPartyExaminationAvailable
    (collectorApplied judgeOrdersRelevantDocumentsOrAuthorizesInformedPersonBeforeClerk : Prop)
    : Prop :=
  collectorApplied ∧ judgeOrdersRelevantDocumentsOrAuthorizesInformedPersonBeforeClerk

/-- Article 323. Judicial governmental information order within exceptions, plus possible designated employee examination. -/
def governmentInformationOrderAvailable
    (paymentOrderExecutory collectorApplied defendantCannotBeFound competentAuthority
    coveredLocationOrEmploymentInformation expressOverridingStatute professionalSecrecyException
    : Prop) : Prop :=
  paymentOrderExecutory ∧ collectorApplied ∧ defendantCannotBeFound ∧ competentAuthority ∧
    coveredLocationOrEmploymentInformation ∧ ¬ expressOverridingStatute ∧ ¬
    professionalSecrecyException

/-- Article 298. The judge continuing detention must make an order capable of expediting hearing. -/
def continuedAppellateDetentionComplies (detentionContinued expeditingOrderMade : Prop) : Prop :=
  detentionContinued → expeditingOrderMade

/-- Article 299. The judge may award regulated costs when denying leave. -/
def denialCostsAvailable (leaveRefused costsFixedByRegulation : Prop) : Prop :=
  leaveRefused ∧ costsFixedByRegulation

/-- Article 303. A late appearance application needs one clear day of notice to the appellant. -/
def lateAppearanceApplicationNoticeComplies (servedOnAppellant : Prop) (clearDays : Nat) : Prop :=
  servedOnAppellant ∧ 1 ≤ clearDays

/-- Article 307. The appellant may seek entry on the roll after respondent is barred from pleading. -/
def rollEntryRequestAvailable (respondentBarredFromPleading : Prop) : Prop :=
  respondentBarredFromPleading

/-- Article 310. Abandonment may be declared on the hearing date subject to the parties' rights. -/
def specialRollAbandonmentAvailable (appealNotReadyOnSpecifiedDate partiesOpportunityToBeHeard
    validReasonPresented : Prop) : Prop :=
  appealNotReadyOnSpecifiedDate ∧ partiesOpportunityToBeHeard ∧ ¬ validReasonPresented

/-- Article 315. Recovery from a witness follows the same manner as recovery from a defendant. -/
def witnessRecoveredAsDefendant (witnessSumDueUnderCodeOrder : Prop) : Prop :=
  witnessSumDueUnderCodeOrder

/-- Article 318. A specified statutory fine payee survives substitution of either official. -/
def specificFinePayeeUnchanged (otherActIdentifiesPayee substitutedAttorneyGeneralOrDCPP : Prop) :
    Prop :=
  otherActIdentifiesPayee ∧ substitutedAttorneyGeneralOrDCPP

/-- Article 321. For applicable security, return the excess to the person who paid it. -/
def returnableSecurityAmount (securityCents sumDueCents : Nat) : Nat :=
  securityCents - sumDueCents

/-- Article 322. Collector acts within the instrument of appointment. -/
def collectorPowerAvailable (appointedByJusticeMinister withinAppointmentScope : Prop) : Prop :=
  appointedByJusticeMinister ∧ withinAppointmentScope

inductive FinancialSummonsRecipient where
  | individual | localLegalPerson | foreignPartnershipOrLegalPersonDoingBusinessInQuebec

/-- Article 322.1. Recipient category determines which person is addressed. -/
def financialSummonsAddresseeComplies (recipient : FinancialSummonsRecipient)
    (defendantAddressed seniorOfficerAddressed agentAddressed : Prop) : Prop :=
  match recipient with
  | .individual => defendantAddressed
  | .localLegalPerson => seniorOfficerAddressed
  | .foreignPartnershipOrLegalPersonDoingBusinessInQuebec => agentAddressed

end QuebecLaw.PenalProcedure.FurtherAppealAndPayment
