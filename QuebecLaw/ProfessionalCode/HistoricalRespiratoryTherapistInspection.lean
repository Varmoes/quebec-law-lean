namespace QuebecLaw.ProfessionalCode.HistoricalRespiratoryTherapistInspection

/-- Supply independently verified applicability. Dates use YYYYMMDD.
    The effective replacement date supplies the upper bound. -/
def historicallyApplicable (verified : Prop) (date : Nat) : Prop :=
  verified ∧ date < 20180201

/-- Section 1. Five appointed members with five years on roll, excluding board and discipline council members. -/
def committeeComposition (verified : Prop) (date : Nat)
    (members : Nat) (boardAppointed allOnRollFiveYears noBoardOrDisciplineMembers : Prop) : Prop :=
  historicallyApplicable verified date ∧ (members = 5 ∧ boardAppointed ∧ allOnRollFiveYears ∧ noBoardOrDisciplineMembers)

/-- Section 2. Two-year renewable mandate and oath before taking office. -/
def memberMayEnterOffice (verified : Prop) (date : Nat)
    (termYears : Nat) (tookSection111Oath : Prop) : Prop :=
  historicallyApplicable verified date ∧ (termYears = 2 ∧ tookSection111Oath)

/-- Section 3. Board names chair and secretary from committee membership. -/
def officersDesignated (verified : Prop) (date : Nat)
    (boardDesignatedChairAndSecretaryFromCommittee : Prop) : Prop :=
  historicallyApplicable verified date ∧ (boardDesignatedChairAndSecretaryFromCommittee)

/-- Section 4. Chair directs committee work. -/
def chairDutySatisfied (verified : Prop) (date : Nat)
    (directsCommitteeWork : Prop) : Prop :=
  historicallyApplicable verified date ∧ (directsCommitteeWork)

/-- Section 5. Secretary assists chair, coordinates work and informs board. -/
def secretaryDutySatisfied (verified : Prop) (date : Nat)
    (assistsChair coordinatesWork keepsBoardInformed : Prop) : Prop :=
  historicallyApplicable verified date ∧ (assistsChair ∧ coordinatesWork ∧ keepsBoardInformed)

/-- Section 6. Three-member quorum. -/
def committeeQuorum (verified : Prop) (date : Nat)
    (membersPresent : Nat) : Prop :=
  historicallyApplicable verified date ∧ (3 ≤ membersPresent)

/-- Section 7. Secretariat at Order headquarters with committee records retained there. -/
def secretariatCustodySatisfied (verified : Prop) (date : Nat)
    (atHeadquarters documentsKeptThere : Prop) : Prop :=
  historicallyApplicable verified date ∧ (atHeadquarters ∧ documentsKeptThere)

/-- Section 8. Particular inquiry file per therapist, excluding identifying details of initiator. -/
def particularInquiryFileSatisfied (verified : Prop) (date : Nat)
    (particularInquiry fileCreatedAndUpdated initiatorIdentifiable : Prop) : Prop :=
  historicallyApplicable verified date ∧ (particularInquiry → (fileCreatedAndUpdated ∧ ¬ initiatorIdentifiable))

/-- Section 9. File includes reports, notices and recommendations where applicable. -/
def inspectionFileContentsSatisfied (verified : Prop) (date : Nat)
    (reports notices recommendationExists recommendations : Prop) : Prop :=
  historicallyApplicable verified date ∧ (reports ∧ notices ∧ (recommendationExists → recommendations))

/-- Section 10. Supervised own-file consultation and written-consent exception to third-party harm restriction. -/
def ownFileConsultationAllowed (verified : Prop) (date : Nat)
    (ownFile atSecretariat supervised seriousThirdPartyHarm writtenConsent : Prop) : Prop :=
  historicallyApplicable verified date ∧ (ownFile ∧ atSecretariat ∧ supervised ∧ (seriousThirdPartyHarm → writtenConsent))

/-- Section 11. Committee’s general programme requires prior board approval. -/
def supervisionProgrammeValid (verified : Prop) (date : Nat)
    (setByCommittee previouslyApprovedByBoard : Prop) : Prop :=
  historicallyApplicable verified date ∧ (setByCommittee ∧ previouslyApprovedByBoard)

/-- Section 12. Fifteen-day notice to therapists and registered notice to workplace officials. -/
def generalInspectionNoticeSatisfied (verified : Prop) (date : Nat)
    (daysBefore : Nat) (therapistsNotified registeredNoticeToNamedOfficials dateAndTimeIncluded : Prop) : Prop :=
  historicallyApplicable verified date ∧ (15 ≤ daysBefore ∧ therapistsNotified ∧ registeredNoticeToNamedOfficials ∧ dateAndTimeIncluded)

/-- Section 13. Therapist must receive and attend inspection, or notify secretary on receipt if unavailable. -/
def generalInspectionParticipationSatisfied (verified : Prop) (date : Nat)
    (available receivesAndAttends notifiedSecretaryOnReceipt : Prop) : Prop :=
  historicallyApplicable verified date ∧ ((available ∧ receivesAndAttends) ∨ (¬ available ∧ notifiedSecretaryOnReceipt))

/-- Section 14. Produce secretary-signed proof of authority on request. -/
def certificateProductionSatisfied (verified : Prop) (date : Nat)
    (requested producedSignedBySecretary : Prop) : Prop :=
  historicallyApplicable verified date ∧ (requested → producedSignedBySecretary)

/-- Section 15. Authorize inspection and copying of third-party-held material on qualifying request. -/
def thirdPartyRecordsAuthorizationRequired (verified : Prop) (date : Nat)
    (heldByThirdParty requestedByMemberOrInspector : Prop) : Prop :=
  historicallyApplicable verified date ∧ (heldByThirdParty ∧ requestedByMemberOrInspector)

/-- Section 16. Report prepared and sent within 90 days after general inspection. -/
def generalReportTimely (verified : Prop) (date : Nat)
    (daysFromEnd : Nat) (preparedAndSentToCommittee : Prop) : Prop :=
  historicallyApplicable verified date ∧ (daysFromEnd ≤ 90 ∧ preparedAndSentToCommittee)

/-- Section 17. Grounds identified after general inspection trigger prompt report to secretary. -/
def particularInquiryReferralSatisfied (verified : Prop) (date : Nat)
    (groundsAfterGeneralInspection promptReportToSecretary : Prop) : Prop :=
  historicallyApplicable verified date ∧ (groundsAfterGeneralInspection → promptReportToSecretary)

/-- Section 18. Five-day registered notice with place, date and time. -/
def particularInquiryNoticeSatisfied (verified : Prop) (date : Nat)
    (daysBefore : Nat) (registeredMail placeDateAndTimeIncluded : Prop) : Prop :=
  historicallyApplicable verified date ∧ (5 ≤ daysBefore ∧ registeredMail ∧ placeDateAndTimeIncluded)

/-- Section 19. Notify secretary and agree alternate arrangements if unable to meet investigator. -/
def alternateArrangementDutySatisfied (verified : Prop) (date : Nat)
    (cannotAttend informedSecretaryOnReceipt agreedNewArrangements : Prop) : Prop :=
  historicallyApplicable verified date ∧ (cannotAttend → (informedSecretaryOnReceipt ∧ agreedNewArrangements))

/-- Section 20. Particular inquiry may proceed without notice if notice could compromise its purpose. -/
def inquiryWithoutNoticePermitted (verified : Prop) (date : Nat)
    (noticeCouldCompromisePurpose : Prop) : Prop :=
  historicallyApplicable verified date ∧ (noticeCouldCompromisePurpose)

/-- Section 21. Cross-applies section 13 first paragraph and sections 14–15 with adaptations. -/
def inquiryInspectionRulesApply (verified : Prop) (date : Nat)
    (particularInquiry : Prop) : Prop :=
  historicallyApplicable verified date ∧ (particularInquiry)

/-- Section 22. Investigator sends particular inquiry report to secretary within five days. -/
def particularInquiryReportTimely (verified : Prop) (date : Nat)
    (daysFromEnd : Nat) (preparedAndSentToSecretary : Prop) : Prop :=
  historicallyApplicable verified date ∧ (daysFromEnd ≤ 5 ∧ preparedAndSentToSecretary)

/-- Section 23. Own-initiative inquiry requires reasons recorded in therapist’s file. -/
def ownInitiativeReasonsRecorded (verified : Prop) (date : Nat)
    (ownInitiative reasonsRecordedInFile : Prop) : Prop :=
  historicallyApplicable verified date ∧ (ownInitiative → reasonsRecordedInFile)

/-- Section 24. After general inspection, send appropriate comments to named therapists and workplace officials. -/
def generalCommentsTransmissionSatisfied (verified : Prop) (date : Nat)
    (commentsAppropriate sentToTherapistsSupervisorAndDirector : Prop) : Prop :=
  historicallyApplicable verified date ∧ (commentsAppropriate → sentToTherapistsSupervisorAndDirector)

/-- Section 25. Committee may request written report addressing recommendations by deadline. -/
def correctiveReportRequestAvailable (verified : Prop) (date : Nat)
    (respondsToSection24Recommendations requestedWrittenReportWithDeadline : Prop) : Prop :=
  historicallyApplicable verified date ∧ (respondsToSection24Recommendations ∧ requestedWrittenReportWithDeadline)

/-- Section 26. Ten-day notice to therapist and conditional board notice when no measure recommended. -/
def noRecommendationNoticeSatisfied (verified : Prop) (date : Nat)
    (daysFromDecision : Nat) (therapistNotified boardRequestedInquiry boardNotifiedAtNextRegularMeeting : Prop) : Prop :=
  historicallyApplicable verified date ∧ (daysFromDecision ≤ 10 ∧ therapistNotified ∧ (boardRequestedInquiry → boardNotifiedAtNextRegularMeeting))

/-- Section 27. Fifteen-day registered notice with response rights and listed documents. -/
def intendedRecommendationNoticeSatisfied (verified : Prop) (date : Nat)
    (daysFromDecision : Nat) (registered noticeOfObservationRight reportCopy proposedRecommendationsAndSection113 regulationCopy responseForm : Prop) : Prop :=
  historicallyApplicable verified date ∧ (daysFromDecision ≤ 15 ∧ registered ∧ noticeOfObservationRight ∧ reportCopy ∧ proposedRecommendationsAndSection113 ∧ regulationCopy ∧ responseForm)

/-- Section 28. Return form and applicable observations within fifteen days. -/
def responseFormTimely (verified : Prop) (date : Nat)
    (daysFromReceipt : Nat) (formReturned writtenObservationsApplicable observationsIncluded : Prop) : Prop :=
  historicallyApplicable verified date ∧ (daysFromReceipt ≤ 15 ∧ formReturned ∧ (writtenObservationsApplicable → observationsIncluded))

/-- Section 29. Registered hearing notice at least fifteen days before, with timing, venue, recording terms and default warning. -/
def hearingNoticeSatisfied (verified : Prop) (date : Nat)
    (daysBefore : Nat) (requested registered signedBySecretary timeAndPlace recordingTerms defaultWarning : Prop) : Prop :=
  historicallyApplicable verified date ∧ (requested ∧ 15 ≤ daysBefore ∧ registered ∧ signedBySecretary ∧ timeAndPlace ∧ recordingTerms ∧ defaultWarning)

/-- Section 30. Closed session unless committee finds public interest in opening. -/
def sessionMustBeClosed (verified : Prop) (date : Nat)
    (committeeFindsPublicInterestInOpening : Prop) : Prop :=
  historicallyApplicable verified date ∧ (¬ committeeFindsPublicInterestInOpening)

/-- Section 31. Participating investigator abstains from recommendation deliberations and decisions. -/
def investigatorMustAbstain (verified : Prop) (date : Nat)
    (committeeMemberConductedInquiryOrInspection : Prop) : Prop :=
  historicallyApplicable verified date ∧ (committeeMemberConductedInquiryOrInspection)

/-- Section 32. After hearing, committee may maintain, defer, amend or cancel proposed recommendations. -/
def postHearingOptionsAvailable (verified : Prop) (date : Nat)
    (hearingHeld : Prop) : Prop :=
  historicallyApplicable verified date ∧ (hearingHeld)

/-- Section 33. Majority of members present or casting vote by chair on tie. -/
def recommendationCarries (verified : Prop) (date : Nat)
    (supporters present : Nat) (tied chairCastsFor : Prop) : Prop :=
  historicallyApplicable verified date ∧ (supporters ≤ present ∧ (present < 2 * supporters ∨ (tied ∧ chairCastsFor)))

/-- Section 34. Reasons, signatures, prompt transmission and inclusion in file. -/
def recommendationsCommunicated (verified : Prop) (date : Nat)
    (reasoned signedBySupporters registeredNoticeToTherapist sentPromptlyToBoardSecretary addedToFile : Prop) : Prop :=
  historicallyApplicable verified date ∧ (reasoned ∧ signedBySupporters ∧ registeredNoticeToTherapist ∧ sentPromptlyToBoardSecretary ∧ addedToFile)

/-- Section 35. Replaces predecessor inspection regulation under decision of June 10, 1998. -/
def predecessorReplaced (verified : Prop) (date : Nat)
    (decision19980610 : Prop) : Prop :=
  historicallyApplicable verified date ∧ (decision19980610)

end QuebecLaw.ProfessionalCode.HistoricalRespiratoryTherapistInspection
