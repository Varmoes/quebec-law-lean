namespace QuebecLaw.AdministrativeLabourTribunal

/-- T-15.1, s. 19. Joinder does not depend on identity of parties. -/
def mayJoinTribunalMatters
    (orderedByPresidentOrDesignee substantiallySameIssues mattersFittinglyCombined : Bool) : Bool :=
  orderedByPresidentOrDesignee && (substantiallySameIssues || mattersFittinglyCombined)

def tribunalMayRevokeJoinder
    (tribunalInitiativeOrPartyRequest tribunalHearingMatter interestsOfJusticeBetterServed : Bool) :
    Bool :=
  tribunalInitiativeOrPartyRequest && tribunalHearingMatter && interestsOfJusticeBetterServed

/-- T-15.1, s. 20. The disqualifying professional measure must arise under the
Professional Code or legislation governing a profession. -/
def chosenTribunalRepresentativeEligible (subjectToListedProfessionalRestriction : Bool) :
    Bool :=
  !subjectToListedProfessionalRestriction

/-- T-15.1, s. 21. -/
def tribunalConciliatorReferralAuthorized
    (allPartiesConsent requestedByPresidentOrDesignatedMemberOrStaff : Bool) : Bool :=
  allPartiesConsent && requestedByPresidentOrDesignatedMemberOrStaff

/-- T-15.1, s. 22. The consent removes the conciliation-specific evidentiary bar. -/
def conciliationEvidenceBarApplies
    (saidOrWrittenDuringConciliationSession allPartiesConsentToAdmission : Bool) : Bool :=
  saidOrWrittenDuringConciliationSession && !allPartiesConsentToAdmission

/-- T-15.1, s. 23. The attachment and conciliator signature facts hold
when the respective requirements have been satisfied or do not arise. -/
def conciliationAgreementFormalitiesMet
    (written allReferencedDocumentsAttached partiesSigned conciliatorSignedIfApplicable : Bool) :
    Bool :=
  written && allReferencedDocumentsAttached && partiesSigned && conciliatorSignedIfApplicable

def conciliationAgreementBindsParties (formalitiesMet : Bool) : Bool :=
  formalitiesMet

def ordinaryConciliationAgreementApprovalRequestWithinPeriod
    (requestedByEitherParty : Bool) (monthsSinceAgreement : Nat) : Bool :=
  requestedByEitherParty && (monthsSinceAgreement ≤ 12)

inductive ConciliationAgreementDisposition where
  | pending
  | terminatedByExpiryOfApprovalPeriod
  | terminatedByRatificationAsTribunalDecision
  deriving DecidableEq, Repr

def conciliationAgreementDisposition
    (occupationalHealthAndSafetyDivision validAgreementRatifiedByMember
      timelyApprovalRequestSubmitted approvalWindowExpired : Bool) :
    ConciliationAgreementDisposition :=
  if occupationalHealthAndSafetyDivision then
    if validAgreementRatifiedByMember then .terminatedByRatificationAsTribunalDecision else .pending
  else if approvalWindowExpired && !timelyApprovalRequestSubmitted then
    .terminatedByExpiryOfApprovalPeriod
  else .pending

def occupationalSafetyAgreementMemberRatificationRequired
    (occupationalHealthAndSafetyDivision agreementConformsToLaw : Bool) : Bool :=
  occupationalHealthAndSafetyDivision && agreementConformsToLaw

/-- T-15.1, s. 24. -/
def tribunalMustHearMatterAsSoonAsPossible
    (noConciliationAgreement tribunalRefusedRatification : Bool) : Bool :=
  noConciliationAgreement || tribunalRefusedRatification

/-- T-15.1, s. 25. The separate rules address adjudicative disclosure and public access. -/
def designatedConciliatorDisclosureOrProductionProhibited
    (tribunalDesignatedForSettlement learnedOrCreatedOrObtainedInRole
      beforeCourtOrJudicialOrQuasijudicialAuthority : Bool) : Bool :=
  tribunalDesignatedForSettlement && learnedOrCreatedOrObtainedInRole &&
    beforeCourtOrJudicialOrQuasijudicialAuthority

def conciliationDocumentAccessBarApplies
    (coveredConciliationDocument basisForAgreement basisForRatificationDecision : Bool) : Bool :=
  coveredConciliationDocument && !(basisForAgreement && basisForRatificationDecision)

/-- T-15.1, ss. 26–27. -/
def tribunalMayCallPrehearingConference : Bool := true

inductive PrehearingConferencePurpose where
  | defineIssues | clarifyPositionsAndConclusions | ensureDocumentExchange
  | planProceedingAndOrderOfEvidence | examineAdmissionsAndSwornStatements
  | simplifyOrAccelerateHearing | seekAgreementEndingMatter
  deriving DecidableEq, Repr

def tribunalPrehearingConferencePresidingRequirementMet (heldByTribunalMember : Bool) : Bool :=
  heldByTribunalMember

/-- T-15.1, s. 28. -/
def prehearingConferenceMinutesCompliant
    (recordsAgreementsAdmissionsAndMemberDecisions filedInRecord copiedToParties : Bool) : Bool :=
  recordsAgreementsAdmissionsAndMemberDecisions && filedInRecord && copiedToParties

def recordedPrehearingPointGovernsProceeding
    (appliesToProceeding tribunalPermitsDepartureAtHearingToPreventInjustice : Bool) : Bool :=
  appliesToProceeding && !tribunalPermitsDepartureAtHearingToPreventInjustice

/-- T-15.1, s. 29. The special certification procedure is under C-27, s. 28. -/
def ordinaryTribunalMemberHearingRuleApplies (matterConcernsCertificationGrantedUnderC27_28 : Bool) :
    Bool :=
  !matterConcernsCertificationGrantedUnderC27_28

def presidentMayAssignThreeMemberPanel (presidentConsidersAppropriate : Bool) : Bool :=
  presidentConsidersAppropriate

/-- T-15.1, ss. 30–31. -/
def occupationalSafetyAssessmentAssignmentAuthorized
    (memberSitsInOccupationalHealthAndSafetyDivision assessorAppointedUnder84
      presidentConsidersExpedient : Bool) : Bool :=
  memberSitsInOccupationalHealthAndSafetyDivision && assessorAppointedUnder84 &&
    presidentConsidersExpedient

def presidentMayPrioritizeTribunalMatter (soundAdministrationOfJustice : Bool) : Bool :=
  soundAdministrationOfJustice

/-- T-15.1, s. 32. -/
def memberRecusationDisclosureDutyMet
    (knowsValidPersonalCause writtenDeclarationFiled partiesAdvised : Bool) : Bool :=
  !knowsValidPersonalCause || (writtenDeclarationFiled && partiesAdvised)

/-- T-15.1, s. 33. -/
def partyRecusationApplicationRequirementsMet
    (beforeDecision partyActedWithDispatch seriousReasonsToBelieveCause addressedToPresident : Bool) :
    Bool :=
  beforeDecision && partyActedWithDispatch && seriousReasonsToBelieveCause && addressedToPresident

def recusationApplicationRequiresDecisionByPresidentOrDesignee (memberAlreadyRecused : Bool) :
    Bool :=
  !memberAlreadyRecused

/-- T-15.1, s. 34. -/
def tribunalInquiryReportDistributionDutyMet
    (tribunalConductedInquiry reportFiledInRecord copiedToAllInterestedParties : Bool) : Bool :=
  !tribunalConductedInquiry || (reportFiledInRecord && copiedToAllInterestedParties)

def presidentOrVicePresidentBarredFromSittingAlone (tribunalConductedInquiry : Bool) : Bool :=
  tribunalConductedInquiry

/-- T-15.1, s. 35. -/
def tribunalMayProceedOnRecord (allPartiesConsent tribunalConsidersAppropriate : Bool) : Bool :=
  allPartiesConsent && tribunalConsidersAppropriate

def tribunalOpportunityToBeHeardRequirementMet
    (partiesAllowedToBeHeardByAuthorizedMeans validProceedingOnRecord : Bool) : Bool :=
  partiesAllowedToBeHeardByAuthorizedMeans || validProceedingOnRecord

inductive ViolenceAllegationEvidenceFact where
  | allegedVictimReputation
  | allegedVictimSexualBehaviour (factPertainsToProceeding invokedToAttackCredibility : Bool)
  | didNotAskForConductToCease
  | didNotComplainOrExerciseRecourse
  | delayedReporting (usedForReasonableGroundsForDeadlineExtensionOrRelief : Bool)
  | maintainedRelationshipWithAllegedPerpetrator
  | other
  deriving DecidableEq, Repr

/-- T-15.1, s. 35.1. The legal presumption is a relevance rule rather than
an automatic decision on admissibility. -/
def tribunalFactPresumedIrrelevant
    (allegationsOfSexualOrSpousalViolence : Bool) (fact : ViolenceAllegationEvidenceFact) : Bool :=
  allegationsOfSexualOrSpousalViolence &&
    match fact with
    | .allegedVictimReputation | .didNotAskForConductToCease | .didNotComplainOrExerciseRecourse |
      .maintainedRelationshipWithAllegedPerpetrator => true
    | .allegedVictimSexualBehaviour pertainsToProceeding attacksCredibility =>
      !pertainsToProceeding && attacksCredibility
    | .delayedReporting deadlinePurpose => !deadlinePurpose
    | .other => false

def tribunalAdmissibilityDebateUsesArticle209AndInCamera
    (admissibilityDebateConcernsFactCoveredBy35_1 : Bool) : Bool :=
  admissibilityDebateConcernsFactCoveredBy35_1

/-- T-15.1, s. 36. Holidays do not exclude a sitting. -/
def tribunalSittingLocationPermitted (inQuebec : Bool) : Bool := inQuebec

def courtClerkMustProvideTribunalPremisesFree
    (hearingLocalityHasCourt premisesOccupiedByCourtSittings : Bool) : Bool :=
  hearingLocalityHasCourt && !premisesOccupiedByCourtSittings

/-- T-15.1, s. 37. -/
def tribunalHearingNoticeCompliant
    (sentInReasonableTime statesPurposeDateTimeAndPlace statesRightToAssistanceOrRepresentation
      statesAuthorityToProceedOnUnexcusedAbsenceWithoutFurtherNoticeOrDelay : Bool) : Bool :=
  sentInReasonableTime && statesPurposeDateTimeAndPlace && statesRightToAssistanceOrRepresentation &&
    statesAuthorityToProceedOnUnexcusedAbsenceWithoutFurtherNoticeOrDelay

/-- T-15.1, s. 38. Due notice is required before proceeding in either modeled case. -/
def tribunalMayProceedAfterAbsenceOrChoiceNotToBeHeard
    (dulyNotified failsToAppear validExcuseProvided choosesNotToBeHeard : Bool) : Bool :=
  dulyNotified && ((failsToAppear && !validExcuseProvided) || choosesNotToBeHeard)

end QuebecLaw.AdministrativeLabourTribunal
