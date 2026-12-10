namespace QuebecLaw.HighwaySafety.EnforcementProcedure


/-- Section 548. Power to supply a compatible procedure where governing provisions are lacking. -/
def maySupplyProcedure
    (applicableProvisionsLacking compatibleWithCode : Prop) : Prop :=
  applicableProvisionsLacking ∧ compatibleWithCode

/-- Section 549. Rebuttable evidentiary effect of a filed document. -/
def recordProvesContents
    (filedInSocieteRecords contraryProof : Prop) : Prop :=
  filedInSocieteRecords ∧ ¬ contraryProof

/-- Section 549.1. Only a Société notice confirms technological receipt; separate rule below for an unintelligibility notice. -/
def electronicReceiptConfirmed
    (societeReceiptNotice : Prop) : Prop :=
  societeReceiptNotice

/-- Section 550. Written reasons for specified decisions and adverse review outcomes, and opportunity to present observations on review. -/
def decisionProcedureCompliant
    (coveredInitialDecision writtenWithReasons reviewRequested observationsAllowed denialOrUpholding reviewWrittenWithReasons : Prop) : Prop :=
  (coveredInitialDecision → writtenWithReasons) ∧ (reviewRequested → observationsAllowed) ∧ (denialOrUpholding → reviewWrittenWithReasons)

/-- Section 550.1. Personal delivery or provable transmission to the last recorded address. -/
def physicalTransmissionCompliant
    (givenToPerson sentToLastRecordedAddress meansProvesReceipt : Prop) : Prop :=
  givenToPerson ∨ (sentToLastRecordedAddress ∧ meansProvesReceipt)

/-- Section 550.2. Deemed receipt requires consent, designated filing, and notice by the last recorded preferred technological means at transmission. -/
def electronicDeemedReceipt
    (coveredDecisionOrNotice agreedToElectronicTransmission filedAtDesignatedLocation filingNoticeByLastRecordedPreferredMeans : Prop) : Prop :=
  coveredDecisionOrNotice ∧ agreedToElectronicTransmission ∧ filedAtDesignatedLocation ∧ filingNoticeByLastRecordedPreferredMeans

/-- Section 551. Appeal alone leaves corresponding points and §185 decisions unaffected. -/
def appealDoesNotStay
    (convictionUnderAppeal coveredPointsOrDecision courtOrdersOtherwise : Prop) : Prop :=
  convictionUnderAppeal ∧ coveredPointsOrDecision ∧ ¬ courtOrdersOtherwise

/-- Section 551.1. Appeal judge's power to stay cancellation or suspension of the right to obtain a licence; proof-based new licence modeled below. -/
def mayOrderLicenceStay
    (section180ConvictionOrPenaltyUnderAppeal hearingJudge : Prop) : Prop :=
  section180ConvictionOrPenaltyUnderAppeal ∧ hearingJudge

/-- Section 552. Complementary report request and 90-day cap; duty-trigger modeled below. -/
def complementaryReportRequestAvailable
    (qualifyingSituation beforeDecision byNotice : Prop) (daysAllowed : Nat) : Prop :=
  qualifyingSituation ∧ beforeDecision ∧ byNotice ∧ daysAllowed ≤ 90

/-- Section 553. Advance notice and observation period; ordinary 12-day and subsequent third-day rules modeled below. -/
def proposedDecisionNoticeCompliant
    (section5Applies advanceNotice statesApplicableObservationPeriod : Prop) : Prop :=
  section5Applies → advanceNotice ∧ statesApplicableObservationPeriod

/-- Section 554. Decision communication must explain consequences and review or contestation rights. -/
def decisionCommunicationCompliant
    (consequencesDisclosed proceedingRightDisclosed : Prop) : Prop :=
  consequencesDisclosed ∧ proceedingRightDisclosed

/-- Section 555. Textual statutory bar for judicial review or injunction against specified official-capacity actors. -/
def statutoryReviewOrInjunctionBar
    (judicialReviewOrInjunction protectedTarget officialCapacity : Prop) : Prop :=
  judicialReviewOrInjunction ∧ protectedTarget ∧ officialCapacity

/-- Section 556. Court of Appeal judge's summary annulment authority on application. -/
def appealJudgeMayAnnul
    (courtOfAppealJudge applicationMade contraryToSection555 : Prop) : Prop :=
  courtOfAppealJudge ∧ applicationMade ∧ contraryToSection555

/-- Section 557. Review or cancellation on own initiative or affected person's application; formal corrections separately modeled below. -/
def mayReviewOrCancel
    (societeDecision tribunalProceedingBrought authorizedInitiative : Prop) : Prop :=
  societeDecision ∧ ¬ tribunalProceedingBrought ∧ authorizedInitiative

/-- Section 558. Return request following review, correction or annulment under §557. -/
def mayRequestDocumentReturn
    (section557Disposition issuedUnderAffectedDecision : Prop) : Prop :=
  section557Disposition ∧ issuedUnderAffectedDecision

/-- Section 559. Immediate duty to hand over document after noncompliance with §558 and reasoned officer request. -/
def mustRemitDocumentImmediately
    (requestForReturnNotCompliedWith officerAuthorized officerRequestsAndGivesReason : Prop) : Prop :=
  requestForReturnNotCompliedWith ∧ officerAuthorized ∧ officerRequestsAndGivesReason

/-- Section 560. Contestation of listed original decisions or a refusal to review or confirmation on review. -/
def tribunalContestationAvailable
    (listedInitialDecision refusalOrUpholdingOfListedDecision : Prop) : Prop :=
  listedInitialDecision ∨ refusalOrUpholdingOfListedDecision

/-- Section 549.1. An unintelligibility notice defeats the receipt presumption. -/
def electronicReceiptPresumptionExcluded (unintelligibilityNoticeAtDesignatedLocation : Prop) : Prop :=
  unintelligibilityNoticeAtDesignatedLocation

/-- Section 551.1. Issuance requires proof of the order and satisfaction of other conditions. -/
def newLicenceIssuanceRequired (proofOfOrder otherConditionsSatisfied : Prop) : Prop :=
  proofOfOrder ∧ otherConditionsSatisfied

/-- Section 552. Trigger on receipt of the report or expiry without it. -/
def decisionAfterReportRequired (reportReceived periodExpired : Prop) : Prop :=
  reportReceived ∨ periodExpired

/-- Section 553. The ordinary observation period and shortest authorized alternative. -/
def observationPeriodAllowed (proficiencyExamSuspension : Prop) (days : Nat) : Prop :=
  days = 12 ∨ (proficiencyExamSuspension ∧ days < 12)

/-- Section 553. Ordinary day on which the proposed decision becomes the decision. -/
def ordinaryDecisionDay (observationDeadline : Nat) : Nat :=
  observationDeadline + 3

/-- Section 557. The formal defect correction power has its own textual conditions. -/
def mayCorrectDecision (societeDecision formalDefect authorizedInitiative : Prop) : Prop :=
  societeDecision ∧ formalDefect ∧ authorizedInitiative

end QuebecLaw.HighwaySafety.EnforcementProcedure
