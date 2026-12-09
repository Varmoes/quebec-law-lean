namespace QuebecLaw.ProfessionalCode.HistoricalCriminologistInspection

/-- Evidence of historical applicability, including any verified savings after the publisher notice. -/
structure VerifiedHistoricalApplicability where
  relevantDate : Nat
  archivedVersionApplies : Prop
  versionEvidence : archivedVersionApplies
  verifiedSavingsApplies : Prop
  temporalEvidence : relevantDate < 20261102 ∨ verifiedSavingsApplies

/-- Section 1. Five members and eligibility for each regular and replacement member. -/
def committeeCompositionComplies
    (_ : VerifiedHistoricalApplicability) (allEligibleIncludingReplacements : Prop) (members :
    Nat) : Prop :=
  allEligibleIncludingReplacements ∧ members = 5

/-- Section 2. Board selects a criminologist outside the committee. -/
def committeeSecretaryAppointmentComplies
    (_ : VerifiedHistoricalApplicability) (boardDesignated criminologist notCommitteeMember :
    Prop) : Prop :=
  boardDesignated ∧ criminologist ∧ notCommitteeMember

/-- Section 3. Three-year chair and two-year member terms, with holdover. -/
def committeeTermComplies
    (_ : VerifiedHistoricalApplicability) (chair : Bool) (termYears : Nat) : Prop :=
  termYears = (if chair then 3 else 2)

/-- Section 4. Separate appointment procedures for inspectors and experts. -/
def inspectionAppointmentsComply
    (_ : VerifiedHistoricalApplicability) (committeeAppointsCriminologistInspectors
    committeeListsExperts secretaryAppointsByExpertise : Prop) : Prop :=
  committeeAppointsCriminologistInspectors ∧ committeeListsExperts ∧
    secretaryAppointsByExpertise

/-- Section 5. Mandate ends upon notice of a qualifying practice, training or disciplinary decision. -/
def inspectionMandateEnds
    (_ : VerifiedHistoricalApplicability) (coveredAppointee coveredDecisionNotified : Prop) :
    Prop :=
  coveredAppointee ∧ coveredDecisionNotified

/-- Section 6. Remote participation counts as presence. Agenda direction, meeting arrangements and remote voting addressed separately. -/
def committeePresenceRecognized
    (_ : VerifiedHistoricalApplicability) (attendsPhysically participatesByTechnology : Prop) :
    Prop :=
  attendsPhysically ∨ participatesByTechnology

/-- Section 7. Head-office secretariat and records custody. -/
def secretariatCustodyComplies
    (_ : VerifiedHistoricalApplicability) (atOrderHeadOffice
    committeeRecordsReportsAndDocumentsKeptThere : Prop) : Prop :=
  atOrderHeadOffice ∧ committeeRecordsReportsAndDocumentsKeptThere

/-- Section 8. Restricted access subject to section 10. -/
def committeeDocumentsAccessible
    (_ : VerifiedHistoricalApplicability) (committeeMember committeeSecretary orderSecretary
    orderPresident section10Right : Prop) : Prop :=
  committeeMember ∨ committeeSecretary ∨ orderSecretary ∨ orderPresident ∨ section10Right

/-- Section 9. Open and update file for both questionnaire and inspection paths, with applicable contents. -/
def inspectionFileComplies
    (_ : VerifiedHistoricalApplicability) (questionnaireSent inspectionConducted
    fileCreatedAndUpdated applicableContentsIncluded : Prop) : Prop :=
  (questionnaireSent ∨ inspectionConducted) → fileCreatedAndUpdated ∧ applicableContentsIncluded

/-- Section 10. Own-file consultation and separate right to copies. -/
def professionalFileReviewAvailable
    (_ : VerifiedHistoricalApplicability) (ownFile requestedCommitteeSecretary atOrderHeadOffice
    secretaryOrDesigneePresent : Prop) : Prop :=
  ownFile ∧ requestedCommitteeSecretary ∧ atOrderHeadOffice ∧ secretaryOrDesigneePresent

/-- Section 11. Redact identifiers of the person who prompted inspection before consultation. -/
def inspectionInitiatorRedactionComplies
    (_ : VerifiedHistoricalApplicability) (reviewOfProfessionalFile
    identifyingInformationRedactedBySecretary : Prop) : Prop :=
  reviewOfProfessionalFile → identifyingInformationRedactedBySecretary

/-- Section 12. Committee determines program subject to board approval. -/
def monitoringProgramComplies
    (_ : VerifiedHistoricalApplicability) (committeeSetsProgram boardApproves : Prop) : Prop :=
  committeeSetsProgram ∧ boardApproves

/-- Section 13. Board publishes program annually on Order website. -/
def monitoringProgramPublicationComplies
    (_ : VerifiedHistoricalApplicability) (boardPublishesAnnually onOrderWebsite : Prop) : Prop
    :=
  boardPublishesAnnually ∧ onOrderWebsite

/-- Section 14. Duly completed questionnaire returned by day 30. -/
def selfAssessmentResponseComplies
    (_ : VerifiedHistoricalApplicability) (questionnaireReceived dulyCompleted
    returnedToCommittee : Prop) (daysAfterReceipt : Nat) : Prop :=
  questionnaireReceived → dulyCompleted ∧ returnedToCommittee ∧ daysAfterReceipt ≤ 30

/-- Section 15. Ten-day notice and risk-based shortened or waived notice; any notice still has required particulars. -/
def inspectionNoticeComplies
    (_ : VerifiedHistoricalApplicability) (purposeAtRisk committeeShortenedOrWaived noticeGiven
    completeAddressDateTimeAndApplicableIdentity : Prop) (advanceDays : Nat) : Prop :=
  ((purposeAtRisk ∧ committeeShortenedOrWaived) ∧ (noticeGiven →
    completeAddressDateTimeAndApplicableIdentity)) ∨ (noticeGiven ∧
    completeAddressDateTimeAndApplicableIdentity ∧ 10 ≤ advanceDays)

/-- Section 16. Attendance and assistance of choice without delay. -/
def inspectionAttendanceComplies
    (_ : VerifiedHistoricalApplicability) (presentAsRequired assistanceRequestDelaysInspection :
    Prop) : Prop :=
  presentAsRequired ∧ ¬ assistanceRequestDelaysInspection

/-- Section 17. Reasonable unavailability, notification, alternative terms, good cause documentation and 14-day default. -/
def inspectionReschedulingComplies
    (_ : VerifiedHistoricalApplicability) (reasonableInability promptNoticeToSecretary
    alternativeArranged supportingDocuments exceptionalCircumstances : Prop)
    (daysAfterOriginalDate : Nat) : Prop :=
  reasonableInability → promptNoticeToSecretary ∧ alternativeArranged ∧ supportingDocuments ∧
    (daysAfterOriginalDate ≤ 14 ∨ exceptionalCircumstances)

/-- Section 18. Inspecting officer immediately informs syndic of refusal. -/
def collaborationRefusalReportComplies
    (_ : VerifiedHistoricalApplicability) (refusedToCollaborate immediatelyReportedToSyndic :
    Prop) : Prop :=
  refusedToCollaborate → immediatelyReportedToSyndic

/-- Section 19. Authorization to review and where applicable copy third-party materials, plus separate inspection-method categories. -/
def thirdPartyInspectionMaterialAuthorizationRequired
    (_ : VerifiedHistoricalApplicability) (coveredThirdPartyMaterial requestedByAuthorizedActor
    : Prop) : Prop :=
  coveredThirdPartyMaterial ∧ requestedByAuthorizedActor

/-- Section 20. Order credential on request with attestation and proper signature. -/
def inspectionCredentialComplies
    (_ : VerifiedHistoricalApplicability) (requested orderIssued attestsCapacity
    signedByChairOrSecretary : Prop) : Prop :=
  requested → orderIssued ∧ attestsCapacity ∧ signedByChairOrSecretary

/-- Section 21. General report within 60 days and possible competence referral noted. -/
def generalInspectionReportComplies
    (_ : VerifiedHistoricalApplicability) (reportSentToSecretary
    reasonsToBelieveCompetenceInspectionNeeded indicatedInReport : Prop) (daysAfterInspection :
    Nat) : Prop :=
  reportSentToSecretary ∧ daysAfterInspection ≤ 60 ∧ (reasonsToBelieveCompetenceInspectionNeeded
    → indicatedInReport)

/-- Section 22. General monitoring inspection is unnecessary before a competence inspection. -/
def competenceInspectionMayProceed
    (_ : VerifiedHistoricalApplicability) (independentlyAuthorizedCompetenceInspection : Prop) :
    Prop :=
  independentlyAuthorizedCompetenceInspection

/-- Section 23. Notice through qualification rules apply with necessary adaptations. -/
def adaptedCompetenceInspectionRulesComply
    (_ : VerifiedHistoricalApplicability) (adaptedSections15To20Complied : Prop) : Prop :=
  adaptedSections15To20Complied

/-- Section 24. Competence report within 30 days. -/
def competenceInspectionReportTimely
    (_ : VerifiedHistoricalApplicability) (reportSentToSecretary : Prop) (daysAfterInspection :
    Nat) : Prop :=
  reportSentToSecretary ∧ daysAfterInspection ≤ 30

/-- Section 25. Reasons for own-initiative inspection recorded. -/
def selfInitiatedCompetenceInspectionComplies
    (_ : VerifiedHistoricalApplicability) (committeeOrMemberInitiated
    reasonsRecordedInProfessionalFile : Prop) : Prop :=
  committeeOrMemberInitiated → reasonsRecordedInProfessionalFile

/-- Section 26. Notice with report in 30 days and written conclusions to applicable requesting authority. -/
def noMeasureFollowupComplies
    (_ : VerifiedHistoricalApplicability) (recommendsNoSection113Measure noticeWithReport
    requestFromBoardOrSyndic writtenConclusionsSentToRequester : Prop) (daysAfterDecision : Nat)
    : Prop :=
  recommendsNoSection113Measure → noticeWithReport ∧ daysAfterDecision ≤ 30 ∧
    (requestFromBoardOrSyndic → writtenConclusionsSentToRequester)

/-- Section 27. Notice in 15 days and all five content requirements. -/
def proposedMeasureNoticeComplies
    (_ : VerifiedHistoricalApplicability) (recommendsSection113Measure notified
    memberSessionDetails reportCopy regulationCopy intendedRecommendations
    advisedOfHearingAndWrittenObservationRights : Prop) (daysAfterDecision : Nat) : Prop :=
  recommendsSection113Measure → notified ∧ daysAfterDecision ≤ 15 ∧ memberSessionDetails ∧
    reportCopy ∧ regulationCopy ∧ intendedRecommendations ∧
    advisedOfHearingAndWrittenObservationRights

/-- Section 28. Additional recommendation categories beyond refresher placement or course. -/
def additionalRecommendationAvailable
    (_ : VerifiedHistoricalApplicability) (professionalSupport
    professionalEventsOrPeerDevelopment directedReading : Prop) : Prop :=
  professionalSupport ∨ professionalEventsOrPeerDevelopment ∨ directedReading

/-- Section 29. Written election to be heard or comment within 10 days. Written observations have a separately set deadline of at least 15 days. -/
def hearingElectionTimely
    (_ : VerifiedHistoricalApplicability) (committeeInformedInWriting : Prop) (daysAfterNotice :
    Nat) : Prop :=
  committeeInformedInWriting ∧ daysAfterNotice ≤ 10

/-- Section 30. At least 15 days of hearing notice with logistics. -/
def hearingNoticeComplies
    (_ : VerifiedHistoricalApplicability) (wishesToBeHeard notifiedOfDateTimePlace : Prop)
    (advanceDays : Nat) : Prop :=
  wishesToBeHeard → notifiedOfDateTimePlace ∧ 15 ≤ advanceDays

/-- Section 31. Continues without further notice or delay in default. -/
def committeeProceedsWithoutFurtherNotice
    (_ : VerifiedHistoricalApplicability) (noTimelyExerciseOfRights failedToAttendHearing :
    Prop) : Prop :=
  noTimelyExerciseOfRights ∨ failedToAttendHearing

/-- Section 32. Requester-based cost allocation and separately tracked recording duty. -/
def recordingCostsComply
    (_ : VerifiedHistoricalApplicability) (committeeRequested criminologistRequested
    committeePaysAll equalShares : Prop) : Prop :=
  (committeeRequested → committeePaysAll) ∧ (¬ committeeRequested ∧ criminologistRequested →
    equalShares)

/-- Section 33. Reasons, majority or casting vote, 15-day adoption and prompt dual notice. -/
def recommendationComplies
    (_ : VerifiedHistoricalApplicability) (reasoned majorityOfPresent tied chairVotesInFavour
    promptlyNotifiedCriminologistAndBoard : Prop) (daysAfterHearing : Nat) : Prop :=
  reasoned ∧ (majorityOfPresent ∨ (tied ∧ chairVotesInFavour)) ∧
    promptlyNotifiedCriminologistAndBoard ∧ daysAfterHearing ≤ 15

/-- Section 34. Temporary alternative based on professional experience before January 1, 2022. -/
def temporaryCommitteeQualification
    (_ : VerifiedHistoricalApplicability) (fiveYearsProfessionalExperience
    notDirectorOrOrderEmployee : Prop) (appointmentDate : Nat) : Prop :=
  appointmentDate < 20220101 ∧ fiveYearsProfessionalExperience ∧ notDirectorOrOrderEmployee

/-- Section 1. Ordinary qualifications apply to both appointments and replacements. -/
def committeeMemberEligible (_ : VerifiedHistoricalApplicability)
    (criminologist notDirectorOrOrderEmployee : Prop) (yearsOnRoll : Nat) : Prop :=
  criminologist ∧ notDirectorOrOrderEmployee ∧ 5 ≤ yearsOnRoll

/-- Section 3. Appointment continues past expiry until reappointment or replacement. -/
def committeeMemberHoldsOver (_ : VerifiedHistoricalApplicability)
    (termExpired reappointedOrReplaced : Prop) : Prop :=
  termExpired ∧ ¬ reappointedOrReplaced

/-- Section 6. The chair directs work and the committee or chair sets meeting logistics. -/
def meetingAdministrationComplies (_ : VerifiedHistoricalApplicability)
    (chairDirectsWork committeeOrChairSetLogistics remoteVotingUsesChairMethod : Prop) : Prop :=
  chairDirectsWork ∧ committeeOrChairSetLogistics ∧ remoteVotingUsesChairMethod

/-- Section 10. On request to the secretary, a criminologist can obtain copies of their file. -/
def ownFileCopiesAvailable (_ : VerifiedHistoricalApplicability)
    (ownFile requestedCommitteeSecretary : Prop) : Prop :=
  ownFile ∧ requestedCommitteeSecretary

inductive InspectionMethod where
  | reviewAndAnalysis
  | questioning
  | directObservation
  | workplaceObservation
  | overallPracticeAssessment

/-- Section 19. The listed methods are available to an authorized inspecting actor. -/
def inspectionMethodAvailable (_ : VerifiedHistoricalApplicability)
    (authorizedActor conductingInspection : Prop) (_ : InspectionMethod) : Prop :=
  authorizedActor ∧ conductingInspection

/-- Section 29. The committee sets the observation deadline at least 15 days from notice. -/
def writtenObservationsTimely (_ : VerifiedHistoricalApplicability)
    (statedDeadlineDays elapsedDays : Nat) : Prop :=
  15 ≤ statedDeadlineDays ∧ elapsedDays ≤ statedDeadlineDays

/-- Section 32. The committee or criminologist can request recording of depositions. -/
def recordingRequired (_ : VerifiedHistoricalApplicability)
    (committeeRequested criminologistRequested : Prop) : Prop :=
  committeeRequested ∨ criminologistRequested

end QuebecLaw.ProfessionalCode.HistoricalCriminologistInspection
