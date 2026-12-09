namespace QuebecLaw.Police.EthicsInvestigationsAndReview

structure PreliminaryComplaintDecisionNotice where
  applicableComplainantNotified : Bool
  directorNotified : Bool
  officerNotified : Bool
  applicableExtraProvincialAuthorityNotified : Bool
  reasonsIncluded : Bool
  complainantInformedOfNewFactsReviewRightAndDeadline : Bool

def section169ComplaintDecisionNoticeComplies (notice : PreliminaryComplaintDecisionNotice) :
    Bool :=
  notice.applicableComplainantNotified && notice.directorNotified && notice.officerNotified &&
    notice.applicableExtraProvincialAuthorityNotified && notice.reasonsIncluded &&
    notice.complainantInformedOfNewFactsReviewRightAndDeadline

def section169ReportDecisionNoticeComplies
    (directorAndOfficerNotified reasonsGiven reporterIdentityKnown reporterNotifiedWithReasons :
      Bool) : Bool :=
  directorAndOfficerNotified && reasonsGiven && (!reporterIdentityKnown || reporterNotifiedWithReasons)

def section169ReviewRequestTimely (newFactsOrElementsSubmitted : Bool) (daysAfterNotification : Nat) :
    Bool :=
  newFactsOrElementsSubmitted && decide (daysAfterNotification ≤ 15)

def section169ReviewDecisionTimely (daysAfterReviewRequested : Nat) : Bool :=
  decide (daysAfterReviewRequested ≤ 10)

def section169ReviewDecisionFinal : Bool := true

def section170InvestigationDiscretionAvailable
    (complaintOrReportAndCircumstancesConsidered ownInitiativeOnApparentDutyRelatedEthicsTransgression :
      Bool) : Bool :=
  complaintOrReportAndCircumstancesConsidered || ownInitiativeOnApparentDutyRelatedEthicsTransgression

def section170InvestigationRequired
    (apparentEthicsTransgressionInPerformanceOfDuties ministerRequested caseUnder147_1Or165 : Bool) :
    Bool :=
  apparentEthicsTransgressionInPerformanceOfDuties && (ministerRequested || caseUnder147_1Or165)

def section170InvestigationNoticeComplies
    (investigationHeld writtenWithoutDelay notifiedApplicableComplainantOrReporter
      notifiedOfficerAndDirector notifiedApplicableExtraProvincialAuthority : Bool) : Bool :=
  !investigationHeld || (writtenWithoutDelay && notifiedApplicableComplainantOrReporter &&
    notifiedOfficerAndDirector && notifiedApplicableExtraProvincialAuthority)

inductive EthicsInvestigatorDesignationTrigger where
  | commissionersInvestigationDecision
  | ministersRequest
  | conciliationRefusedOrFailedOnDiscriminationComplaint

def section171DesignationTimely (_trigger : EthicsInvestigatorDesignationTrigger)
    (daysAfterTrigger : Nat) : Bool :=
  decide (daysAfterTrigger ≤ 15)

def section171InvestigatorAssignmentPermitted (currentlyOrFormerlyBelongedToForceInvolved : Bool) :
    Bool :=
  !currentlyOrFormerlyBelongedToForceInvolved

def section172CostsComply (borneByEmployerOfOfficerConcerned ministerialRatesUsed : Bool) : Bool :=
  borneByEmployerOfOfficerConcerned && ministerialRatesUsed

def section173InvestigatorCredentialsComply
    (requested identifiedSelf producedCertificateSignedByCommissioner : Bool) : Bool :=
  !requested || (identifiedSelf && producedCertificateSignedByCommissioner)

def section174StationEntryAndExaminationPermitted
    (commissionerOrInvestigatorUnderDivision priorNoticeToDirector policeStationOrPremises
      itemsRelateToInvestigation : Bool) : Bool :=
  commissionerOrInvestigatorUnderDivision && priorNoticeToDirector && policeStationOrPremises &&
    itemsRelateToInvestigation

def section176ReportWithinPermittedPeriod
    (withinSixMonths exceptionalCircumstancesEstablishedToCommissionersSatisfaction : Bool) :
    Bool :=
  withinSixMonths || exceptionalCircumstancesEstablishedToCommissionersSatisfaction

def section176DelayNoticeComplies
    (cannotSubmitWithinSixMonths sentWrittenNoticeToApplicableComplainantOfficerAndDirector :
      Bool) : Bool :=
  !cannotSubmitWithinSixMonths || sentWrittenNoticeToApplicableComplainantOfficerAndDirector

def section177SupplementaryInvestigationMayBeOrdered (commissionerReceivedReport : Bool) : Bool :=
  commissionerReceivedReport

def section177ExtraProvincialSupplementaryInvestigationMayBeRequested
    (complaintAboutQuebecOfficerLodgedWithOtherCanadianAuthority
      authorityProducedReportAboutConductInItsJurisdiction : Bool) : Bool :=
  complaintAboutQuebecOfficerLodgedWithOtherCanadianAuthority &&
    authorityProducedReportAboutConductInItsJurisdiction

inductive PostInvestigationEthicsDisposition where
  | dismissComplaint (noLegalBasisFrivolousVexatiousOrInsufficientEvidence : Bool)
  | noFollowUpOnReportOwnInitiativeOrMinisterRequest (insufficientEvidence : Bool)
  | citeBeforePoliceEthicsTribunal (evidenceWarrants : Bool)
  | referToDirectorOfCriminalAndPenalProsecutions

def section178ReportExaminationRequired (investigationComplete : Bool) : Bool :=
  investigationComplete

def section178DispositionAvailable (reportExaminedAfterCompletion : Bool)
    (disposition : PostInvestigationEthicsDisposition) : Bool :=
  reportExaminedAfterCompletion &&
    match disposition with
    | .dismissComplaint permitted | .noFollowUpOnReportOwnInitiativeOrMinisterRequest permitted |
      .citeBeforePoliceEthicsTribunal permitted => permitted
    | .referToDirectorOfCriminalAndPenalProsecutions => true

def section178CommissionerMayReviseForCause (cause : Bool)
    (disposition : PostInvestigationEthicsDisposition) : Bool :=
  cause &&
    match disposition with
    | .dismissComplaint _ | .noFollowUpOnReportOwnInitiativeOrMinisterRequest _ => true
    | _ => false

def section179PostInvestigationNoticeComplies
    (prompt noticeToApplicableComplainantOfficerDirectorAndExtraProvincialAuthority
      complaintDismissed sentReasonsAndReportSummary informedComplainantOfTribunalReviewRight :
      Bool) : Bool :=
  prompt && noticeToApplicableComplainantOfficerDirectorAndExtraProvincialAuthority &&
    (!complaintDismissed || (sentReasonsAndReportSummary && informedComplainantOfTribunalReviewRight))

def section180WrittenNoticeComplies (noticeRequiredUnder169Or179 written : Bool) : Bool :=
  !noticeRequiredUnder169Or179 || written

def section181TribunalReviewTimely (complainant contestsSection178ComplaintDismissal : Bool)
    (daysAfterNotification : Nat) : Bool :=
  complainant && contestsSection178ComplaintDismissal && decide (daysAfterNotification ≤ 30)

def section182ReviewApplicationComplies
    (filedWithPoliceEthicsTribunalRegistry writtenDeclaration statesSupportingGrounds : Bool) :
    Bool :=
  filedWithPoliceEthicsTribunalRegistry && writtenDeclaration && statesSupportingGrounds

inductive PoliceEthicsAdaptedReviewProvision where
  | section220 | section222 | section229 | section236 | section248 | section253
  deriving DecidableEq

def section183AdaptedReviewProvisions : List PoliceEthicsAdaptedReviewProvision :=
  [.section220, .section222, .section229, .section236, .section248, .section253]

def section184ReviewRecordComplies (decidedOnRecordPreparedByCommissioner : Bool) : Bool :=
  decidedOnRecordPreparedByCommissioner

inductive PoliceEthicsReviewRemedy where
  | confirm
  | quash
  | orderNewInvestigation
  | orderResumedInvestigation (tribunalSpecifiesTime : Bool)
  | orderCitation (withinFifteenDaysOfTribunalDecision : Bool)

def section185ReviewRemedyPermitted (decisionSubmittedForReview tribunalQuashedDecision : Bool)
    (remedy : PoliceEthicsReviewRemedy) : Bool :=
  decisionSubmittedForReview &&
    match remedy with
    | .confirm | .quash => true
    | .orderNewInvestigation => tribunalQuashedDecision
    | .orderResumedInvestigation specifiesTime => tribunalQuashedDecision && specifiesTime
    | .orderCitation withinFifteenDays => tribunalQuashedDecision && withinFifteenDays

def section186SameFactsCitationIneligibleForPriorReviewer
    (memberHeardSection181Review citationRelatesToSameFacts : Bool) : Bool :=
  memberHeardSection181Review && citationRelatesToSameFacts

def section187ObservationsPermitted
    (complaintDismissed investigationFromReportOwnInitiativeOrMinisterRequestNotFollowedUp
      seeksProfessionalImprovementAndEthicsPrevention : Bool) : Bool :=
  (complaintDismissed || investigationFromReportOwnInitiativeOrMinisterRequestNotFollowedUp) &&
    seeksProfessionalImprovementAndEthicsPrevention

def section187ObservationsHandlingComplies (throughLineOrImmediateSupervisor filedInPersonalRecord :
    Bool) : Bool :=
  throughLineOrImmediateSupervisor && !filedInPersonalRecord

inductive PoliceEthicsCommissionerRecommendation where
  | medicalEvaluationOrRefresherTrainingAtPoliceTrainingInstitution
  | acknowledgeAppropriateConduct
  | otherRecommendationConsideredExpedientForEthicsEnforcement

def section188RecommendationAvailable (_recommendation : PoliceEthicsCommissionerRecommendation)
    (communicatedToPoliceForceDirector : Bool) : Bool :=
  communicatedToPoliceForceDirector

def section189InformationOrDocumentDemandPermitted
    (commissionerOrInvestigatorUnderDivision considersNecessary recipientIsOfficerUnderInvestigation :
      Bool) : Bool :=
  commissionerOrInvestigatorUnderDivision && considersNecessary && !recipientIsOfficerUnderInvestigation

inductive PoliceEthicsInterference where
  | hindrance
  | concealmentOrFalseDeclarationMisleads
  | refusalOfInvestigationInformationOrDocument
  | refusalToPermitCopy
  | concealmentOrDestructionOfInvestigationDocument
  | other
  deriving DecidableEq

def section190InterferenceProhibited (directedAtCommissionerOrInvestigatorUnderDivision
    actorIsOfficerUnderInvestigation : Bool) (conduct : PoliceEthicsInterference) : Bool :=
  directedAtCommissionerOrInvestigatorUnderDivision && !actorIsOfficerUnderInvestigation &&
    decide (conduct ≠ .other)

def section191InquiryPowersAndImmunityApply (commissionerUnderDivision usedAgainstOfficerUnderInvestigation :
    Bool) : Bool :=
  commissionerUnderDivision && !usedAgainstOfficerUnderInvestigation

def section191PowerToImposeImprisonment : Bool := false

def section192Sections189Through191Excluded (officerWhoseConductUnderInvestigation : Bool) : Bool :=
  officerWhoseConductUnderInvestigation

def section192StatementUseBarred
    (policeOfficerCooperatedInAnotherOfficersInvestigation usedAgainstCooperatingOfficer perjury :
      Bool) : Bool :=
  policeOfficerCooperatedInAnotherOfficersInvestigation && usedAgainstCooperatingOfficer && !perjury

def section193JudicialReviewOrProvisionalRemedyBarApplies
    (againstPersonActingOfficiallyUnderTitle questionOfJurisdiction : Bool) : Bool :=
  againstPersonActingOfficiallyUnderTitle && !questionOfJurisdiction

end QuebecLaw.Police.EthicsInvestigationsAndReview
