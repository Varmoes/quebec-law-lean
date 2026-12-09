namespace QuebecLaw.ProfessionalCode.DisciplinePanelAndSyndicInquiry

/-- Section 118.4. Continuation with two remaining members including chair. -/
def remainingPanelMayContinue
    (replacedUnder118Point2 twoRemainingMembers includesChair : Prop) : Prop :=
  replacedUnder118Point2 ∧ twoRemainingMembers ∧ includesChair

/-- Section 118.5. Continued hearing using existing evidence before conviction decision. -/
def retainEvidenceBeforeConviction
    (newChairDesignated priorToConvictionDecision partiesConsent : Prop) : Prop :=
  newChairDesignated ∧ priorToConvictionDecision ∧ partiesConsent

/-- Section 118.6. Continuing validity of prior interlocutory decisions. -/
def interlocutoryDecisionsRemainValid
    (renderedBeforeResumption : Prop) : Prop :=
  renderedBeforeResumption

/-- Section 120. Temporary secretary appointment. -/
def secretaryReplacement
    (secretaryAbsentOrUnable boardAppointedForDuration : Prop) : Prop :=
  secretaryAbsentOrUnable ∧ boardAppointedForDuration

/-- Section 120.1. Secretary’s records and hearing roll duties. -/
def secretaryRecords
    (preparesAndKeepsRecords maintainsHearingRoll ensuresAccessUnder120Point2 : Prop) : Prop :=
  preparesAndKeepsRecords ∧ maintainsHearingRoll ∧ ensuresAccessUnder120Point2

/-- Section 120.2. Hearing roll posting location and minimum notice. -/
def hearingRollPostedInTime
    (daysBeforeHearing : Nat)
    (postedAtHeadOffice : Prop) : Prop :=
  10 ≤ daysBeforeHearing ∧ postedAtHeadOffice

/-- Section 121. Inquiry gate for corresponding syndic. -/
def correspondingSyndicInquiry
    (isCorrespondingSyndic actsUnderSyndicDirection : Prop) : Prop :=
  isCorrespondingSyndic ∧ actsUnderSyndicDirection

/-- Section 121.0.1. Training duties for appointed syndics. -/
def syndicTraining
    (boardRequiresAndEnsuresAvailability jobRelevant coversListedMisconduct : Prop) : Prop :=
  boardRequiresAndEnsuresAvailability ∧ jobRelevant ∧ coversListedMisconduct

/-- Section 121.1. Board’s duty to preserve syndic independence. -/
def syndicOfficeIndependence
    (boardMeasuresMaintainIndependence : Prop) : Prop :=
  boardMeasuresMaintainIndependence

/-- Section 121.2. Exceptions to syndic’s incompatibility rule. -/
def permittedOtherSyndicFunction
    (section88AccountsConciliation chapterSevenInquiry : Prop) : Prop :=
  section88AccountsConciliation ∨ chapterSevenInquiry

/-- Section 121.3. Ad hoc appointment routes. -/
def adHocAppointmentGround
    (reviewCommitteeSuggestion syndicRequest exceptionalCircumstances : Prop)
    (statedInBoardResolution : Prop) : Prop :=
  reviewCommitteeSuggestion ∨ syndicRequest ∨ (exceptionalCircumstances ∧ statedInBoardResolution)

/-- Section 122. Basis for inquiry and related information demands. -/
def syndicInquiryGround
    (informationAllegesSection116Offence : Prop) : Prop :=
  informationAllegesSection116Offence

/-- Section 122.0.1. Prosecution-based interim request gate. -/
def interimRequestGate
    (maximumImprisonmentYears : Nat)
    (prosecutionInstituted syndicConsidersRelatedToPractice : Prop) : Prop :=
  prosecutionInstituted ∧ 5 ≤ maximumImprisonmentYears ∧ syndicConsidersRelatedToPractice

/-- Section 122.0.2. Service, hearing and decision thresholds. -/
def interimHearingTimeLimits
    (clearBusinessDaysNotice daysFromServiceToHearing daysFromHearingEndToDecision : Nat) : Prop :=
  2 ≤ clearBusinessDaysNotice ∧ daysFromServiceToHearing ≤ 10 ∧ daysFromHearingEndToDecision ≤ 7

/-- Section 122.0.3. Actual or deemed service route. -/
def interimOrderEnforceability
    (servedUnderProcedure partyPresentWhenOrderMade isThatParty : Prop) : Prop :=
  servedUnderProcedure ∨ (partyPresentWhenOrderMade ∧ isThatParty)

/-- Section 122.0.4. Disjunctive expiry triggers. -/
def interimOrderEnds
    (allChargesStayedOrWithdrawnByProsecutor allChargesAcquittedOrStayedByDecision syndicDeclinesRelatedComplaint : Prop)
    (finalEnforceableRelatedSection130Decision oneHundredTwentyDaysExpired complaintOrRenewalFiledInTime : Prop) : Prop :=
  allChargesStayedOrWithdrawnByProsecutor ∨ allChargesAcquittedOrStayedByDecision ∨ syndicDeclinesRelatedComplaint ∨ finalEnforceableRelatedSection130Decision ∨ (oneHundredTwentyDaysExpired ∧ ¬ complaintOrRenewalFiledInTime)

/-- Section 122.0.5. Adapted hearing and order provisions for renewals. -/
def interimRenewalProcedure
    (adaptedHearingRequirements adaptedInterimOrderRequirements : Prop) : Prop :=
  adaptedHearingRequirements ∧ adaptedInterimOrderRequirements

/-- Section 122.1. Mandatory notice to inspection committee. -/
def inspectionNoticeRequired
    (reasonableGroundsForSection112Inspection : Prop) : Prop :=
  reasonableGroundsForSection112Inspection

/-- Section 122.2. Assistance for inquiry requester. -/
def requesterMayBeAssisted
    (isInquiryRequester coveredInquiryOrResultingComplaintStage : Prop) : Prop :=
  isInquiryRequester ∧ coveredInquiryOrResultingComplaintStage

/-- Section 123. Written decision and applicable reasons and review information. -/
def inquiryOutcomeNotice
    (writtenDecisionNotice noComplaintDecision writtenReasons : Prop)
    (reviewOptionExplained referredForInspection : Prop) : Prop :=
  writtenDecisionNotice ∧ (noComplaintDecision → writtenReasons ∧ reviewOptionExplained) ∧ (referredForInspection → writtenReasons)

/-- Section 123.1. Progress reporting on day 90 and every 60 days thereafter. -/
def progressReportDue
    (daysSinceRequest : Nat)
    (inquiryIncomplete : Prop) : Prop :=
  inquiryIncomplete ∧ 90 ≤ daysSinceRequest ∧ (daysSinceRequest - 90) % 60 = 0

/-- Section 123.2. Disclosure duties to inquiry requester after complaint. -/
def requesterHearingAndDecisionNotice
    (hearingDateTimePlaceNotified coveredDecisionSent includesConfidentialityOrder : Prop)
    (informedBoundByOrder : Prop) : Prop :=
  hearingDateTimePlaceNotified ∧ coveredDecisionSent ∧ (includesConfidentialityOrder → informedBoundByOrder)

/-- Section 123.3. Constitution of review committee. -/
def reviewCommitteeComposition
    (appointedMembers qualifyingOfficeAppointees : Nat)
    (boardDesignatesChairFromMembers : Prop) : Prop :=
  3 ≤ appointedMembers ∧ 1 ≤ qualifyingOfficeAppointees ∧ boardDesignatesChairFromMembers

/-- Section 123.4. Request and written opinion deadlines. -/
def reviewTiming
    (daysSinceNoComplaintDecisionReceived daysSinceReviewRequestReceived : Nat) : Prop :=
  daysSinceNoComplaintDecisionReceived ≤ 30 ∧ daysSinceReviewRequestReceived ≤ 90

/-- Section 123.5. Permitted opinion conclusions. -/
def reviewOutcome
    (noCauseConclusion completesInquirySuggestion causeConclusion : Prop)
    (adHocAppointmentSuggestion : Prop) : Prop :=
  noCauseConclusion ∨ completesInquirySuggestion ∨ (causeConclusion ∧ adHocAppointmentSuggestion)

/-- Section 123.6. Gate for proposing conciliation. -/
def conciliationProposalGate
    (beforeComplaintFiled syndicConsidersSettlementPossible publicProtectionOrConfidenceAtRisk : Prop)
    (allegedListedDerogatoryActs : Prop) : Prop :=
  beforeComplaintFiled ∧ syndicConsidersSettlementPossible ∧ ¬ publicProtectionOrConfidenceAtRisk ∧ ¬ allegedListedDerogatoryActs

/-- Section 123.7. Conciliation settlement form. -/
def conciliationSettlement
    (written approvedByConciliatingSyndic requesterSigned : Prop)
    (professionalSigned : Prop) : Prop :=
  written ∧ approvedByConciliatingSyndic ∧ requesterSigned ∧ professionalSigned

/-- Section 123.8. Exception to exclusion of conciliation statements against professional. -/
def conciliationEvidenceException
    (disciplinaryCouncilHearing allegedKnowinglyFalseStatementWithIntentToMislead : Prop) : Prop :=
  disciplinaryCouncilHearing ∧ allegedKnowinglyFalseStatementWithIntentToMislead

end QuebecLaw.ProfessionalCode.DisciplinePanelAndSyndicInquiry
