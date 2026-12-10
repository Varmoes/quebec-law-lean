namespace QuebecLaw.NationalStudentOmbudsman.RecruitmentAndSelectionRegulation

inductive GazetteLanguage where
  | french
  | english
  deriving DecidableEq, Repr

/-- M.O. 2023-001 takes effect on the fifteenth day following January 25, 2023. -/
def originalRegulationApplies (dateYYYYMMDD : Nat) (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ 20230209 ≤ dateYYYYMMDD

/-- M.O. 2023-001, FR s. 1, EN s. 1. -/
def recruitmentNoticeDutyComplies (listOfQualifiedPersonsNeeded
    nationalOmbudsmanPublishedQuebecWide invitationToApplyIncluded : Prop)
    (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (listOfQualifiedPersonsNeeded →
    nationalOmbudsmanPublishedQuebecWide ∧ invitationToApplyIncluded)

/-- M.O. 2023-001, FR s. 2, EN s. 2. -/
def recruitmentNoticeContentsComply (roleAndLikelyWorkplace
    eligibilitySelectionAndSpecialRequirements confidentialityAndConsultationInformation
    applicationDeadlineAndAddress : Prop) (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (roleAndLikelyWorkplace ∧
    eligibilitySelectionAndSpecialRequirements ∧ confidentialityAndConsultationInformation ∧
    applicationDeadlineAndAddress)

/-- M.O. 2023-001, FR s. 3, EN s. 3. -/
def recruitmentNoticeCopyDutyComplies (language : GazetteLanguage)
    (copyToEducationRecreationAndSportsMinister copyToMinisterResponsibleForAct : Prop)
    (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (
    match language with
    | .french => copyToEducationRecreationAndSportsMinister
    | .english => copyToMinisterResponsibleForAct)

/-- M.O. 2023-001, FR s. 4, EN s. 4. -/
def minimumExperienceCriterionMet (yearsRelevantExperience yearsOfQualifyingExtraStudies : Nat)
    (countedStudiesMeetRequirementsOfApplicableEdition : Prop) (verifiedOriginalEditionApplies :
    Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (countedStudiesMeetRequirementsOfApplicableEdition ∧ 5 ≤
    yearsRelevantExperience + yearsOfQualifyingExtraStudies)

/-- M.O. 2023-001, FR s. 5, EN s. 5. -/
def standardApplicationCoreComplies (language : GazetteLanguage)
    (resumeAndCommonRequiredInformationSent applicableQualificationAndHistoryInformationSent
    writtenConsentToChecksAndConsultationsSent frenchPriorApplicationDisclosureIncludedIfRequired :
    Prop) (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (resumeAndCommonRequiredInformationSent ∧
    applicableQualificationAndHistoryInformationSent ∧ writtenConsentToChecksAndConsultationsSent ∧
    (language = .french → frenchPriorApplicationDisclosureIncludedIfRequired))

/-- M.O. 2023-001, FR s. 6. -/
def invitedCandidacyMayBeSolicited (language : GazetteLanguage) (invitationRoute : Prop)
    (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (language = .french ∧ invitationRoute)

/-- M.O. 2023-001, FR s. 7, EN s. 6. -/
def selectionCommitteeFormationComplies (recruitmentNoticePublished
    nationalOmbudsmanFormedCommittee statutorySection6CompliedWith : Prop)
    (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (recruitmentNoticePublished ∧ nationalOmbudsmanFormedCommittee ∧
    statutorySection6CompliedWith)

/-- M.O. 2023-001, FR s. 8, EN s. 7. -/
def potentialBiasDisclosureDutyComplies (factCouldRaiseReasonableApprehension
    immediatelyDisclosedToOtherMembers : Prop) (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (factCouldRaiseReasonableApprehension →
    immediatelyDisclosedToOtherMembers)

/-- M.O. 2023-001, FR s. 9, EN s. 8. -/
def committeeMemberMustWithdraw (impartialityOtherwiseQuestionable spouseOrFormerSpouse
    relationshipWithinFirstCousin coveredWorkOrBusinessRelationshipWithinTenYears
    memberInPublicService directSupervisionRelationship : Prop) (verifiedOriginalEditionApplies :
    Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (impartialityOtherwiseQuestionable ∨ spouseOrFormerSpouse ∨
    relationshipWithinFirstCousin ∨ (coveredWorkOrBusinessRelationshipWithinTenYears ∧ (¬
    memberInPublicService ∨ directSupervisionRelationship)))

/-- M.O. 2023-001, FR s. 10, EN s. 9. -/
def remainingCommitteeMembersDecide (memberWithdrawsIsAbsentOrUnable remainingMembersMadeDecision :
    Prop) (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (memberWithdrawsIsAbsentOrUnable → remainingMembersMadeDecision)

/-- M.O. 2023-001, FR s. 11, EN s. 10. -/
def selectionCommitteeOathDutyComplies (language : GazetteLanguage)
    (prescribedOathBeforeTakingOffice beforePersonAuthorizedToAdministerOaths
    writtenOathInCommitteeReport writtenOathSentToNationalOmbudsman : Prop)
    (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (prescribedOathBeforeTakingOffice ∧
    beforePersonAuthorizedToAdministerOaths ∧ (match language with
    | .french => writtenOathInCommitteeReport
    | .english => writtenOathSentToNationalOmbudsman))

/-- M.O. 2023-001, FR s. 12, EN s. 11. -/
def simultaneousCommitteeMembershipPermitted (personAppointedToMoreThanOneCommittee : Prop)
    (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (personAppointedToMoreThanOneCommittee)

/-- M.O. 2023-001, FR s. 13, EN s. 12. -/
def selectionCommitteeFeeEligible (language : GazetteLanguage) (attendedSitting memberIsChair
    memberIsSchoolServiceCentreSchoolBoardOrPrivateSchoolStaffOrOfficer
    memberIsGovernmentDepartmentOrBodyEmployee : Prop) (verifiedOriginalEditionApplies : Prop) :
    Prop :=
  verifiedOriginalEditionApplies ∧ (attendedSitting ∧ ¬ memberIsChair ∧ (match language with
    | .french => ¬ memberIsSchoolServiceCentreSchoolBoardOrPrivateSchoolStaffOrOfficer
    | .english => ¬ memberIsGovernmentDepartmentOrBodyEmployee))

/-- M.O. 2023-001, FR s. 14, EN s. 13. -/
def candidateRecordsTransmissionComplies (nationalOmbudsmanSendsCandidateList
    sendsRecordsToCommitteeMembers : Prop) (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (nationalOmbudsmanSendsCandidateList ∧
    sendsRecordsToCommitteeMembers)

/-- M.O. 2023-001, FR s. 15, EN s. 14. -/
def candidateShortlistingGate (committeeReviewedRecord committeeFindsCandidateEligible
    meetsAnyAdditionalEvaluationMeasures : Prop) (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (committeeReviewedRecord ∧ committeeFindsCandidateEligible ∧
    meetsAnyAdditionalEvaluationMeasures)

/-- M.O. 2023-001, FR s. 16, EN s. 15. -/
def shortlistingNotificationsComply (selectedCandidatesToldMeetingDateAndPlace
    rejectedCandidatesToldNotRetainedAndNoInterview : Prop) (verifiedOriginalEditionApplies : Prop)
    : Prop :=
  verifiedOriginalEditionApplies ∧ (selectedCandidatesToldMeetingDateAndPlace ∧
    rejectedCandidatesToldNotRetainedAndNoInterview)

/-- M.O. 2023-001, FR s. 17, EN s. 20. -/
def preInterviewRejectionReasonsRecorded (candidateRejectedAtInitialReview
    includedInReportWithReasons : Prop) (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (candidateRejectedAtInitialReview → includedInReportWithReasons)

/-- M.O. 2023-001, FR s. 18, EN s. 16. -/
def selectionConsultationAvailable (matterConcernsCandidateRecordOrCandidacies
    coveredRelationshipWithinTenYears : Prop) (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (matterConcernsCandidateRecordOrCandidacies ∧
    coveredRelationshipWithinTenYears)

/-- M.O. 2023-001, FR s. 19, EN s. 17. -/
def selectionCriteriaConsidered (language : GazetteLanguage)
    (sharedPersonalSkillsAndRoleCriteriaConsidered frenchRelevantDiplomaAndExperienceConsidered
    englishEducationDisputeAndSchoolKnowledgeAndSpecialNeedsExpertiseConsidered : Prop)
    (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (sharedPersonalSkillsAndRoleCriteriaConsidered ∧ (match language
    with
    | .french => frenchRelevantDiplomaAndExperienceConsidered
    | .english => englishEducationDisputeAndSchoolKnowledgeAndSpecialNeedsExpertiseConsidered))

/-- M.O. 2023-001, FR s. 20, EN s. 18. -/
def additionalCandidateEvaluationAvailable (candidateMeetsEligibility measuresDeterminedByCommittee
    : Prop) (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (candidateMeetsEligibility ∧ measuresDeterminedByCommittee)

/-- M.O. 2023-001, FR s. 21, EN s. 19. -/
def selectionDecisionPasses (members votesCast votesFor : Nat) (chairCastsDecidingVoteFor : Prop)
    (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (0 < members ∧ votesCast ≤ members ∧ votesFor ≤ votesCast ∧
    (members < 2 * votesFor ∨ (0 < votesCast ∧ votesCast = 2 * votesFor ∧
    chairCastsDecidingVoteFor)))

/-- M.O. 2023-001, FR s. 22, EN s. 20. -/
def selectionReportCoreComplies (language : GazetteLanguage) (daysAfterRequest : Nat)
    (qualifiedInterviewedCandidatesDetailsIncluded appropriateCommentsIncluded
    firstSentToNationalOmbudsman forwardedToMinister submittedToMinister
    englishRejectedCandidateListsAndReasonsIncluded : Prop) (verifiedOriginalEditionApplies : Prop)
    : Prop :=
  verifiedOriginalEditionApplies ∧ (qualifiedInterviewedCandidatesDetailsIncluded ∧
    appropriateCommentsIncluded ∧ (match language with
    | .french => firstSentToNationalOmbudsman ∧ daysAfterRequest ≤ 30 ∧ forwardedToMinister
    | .english => submittedToMinister ∧ englishRejectedCandidateListsAndReasonsIncluded))

/-- M.O. 2023-001, FR s. 23, EN s. 21. -/
def qualifiedApplicantTargetMet (vacancies qualified : Nat) (unableToReachTarget : Prop)
    (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (unableToReachTarget ∨ 2 * vacancies ≤ qualified)

/-- M.O. 2023-001, FR s. 24, EN s. 22. -/
def reportDissentMayBeRecorded (committeeMember dissentConcernsAllOrPartOfReport : Prop)
    (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (committeeMember ∧ dissentConcernsAllOrPartOfReport)

/-- M.O. 2023-001, FR s. 25, EN s. 23. -/
def qualificationResultNoticeComplies (nationalOmbudsmanWrittenNotice
    informsCandidateWhetherQualified : Prop) (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (nationalOmbudsmanWrittenNotice ∧
    informsCandidateWhetherQualified)

/-- FR s. 26 and EN s. 24. Validity lasts three years from register entry. -/
def qualificationDeclarationWithinValidity
    (registered withinThreeYearsOfRegistration verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ registered ∧ withinThreeYearsOfRegistration

/-- M.O. 2023-001, FR s. 26, EN s. 24. -/
def qualificationRegisterEntryShouldBeRemoved (qualificationPeriodExpired
    appointedRegionalOmbudsman candidateDied withdrawalRequested : Prop)
    (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (qualificationPeriodExpired ∨ appointedRegionalOmbudsman ∨
    candidateDied ∨ withdrawalRequested)

/-- M.O. 2023-001, FR s. 27, EN s. 25. -/
def updatedQualificationListTransmissionDutyComplies (positionVacant
    immediatelySentUpdatedListToMinister : Prop) (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (positionVacant → immediatelySentUpdatedListToMinister)

/-- M.O. 2023-001, FR s. 28, EN s. 26. -/
def newRecruitmentNoticeRequired (language : GazetteLanguage)
    (nationalOmbudsmanConsidersNoSuitableRecommendation ministerConsidersNoSuitableAppointment :
    Prop) (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (
    match language with
    | .french => nationalOmbudsmanConsidersNoSuitableRecommendation
    | .english => ministerConsidersNoSuitableAppointment)

/-- M.O. 2023-001, FR s. 29, EN s. 25. -/
def qualifiedCandidateRecommendationComplies (nationalOmbudsmanRecommendedCandidateToMinister
    candidateDeclaredQualified : Prop) (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (nationalOmbudsmanRecommendedCandidateToMinister ∧
    candidateDeclaredQualified)

/-- M.O. 2023-001, FR s. 30, EN s. 27. -/
def selectionMaterialIsConfidential (candidateName committeeReport
    registerOrListOfQualifiedCandidates materialRelatingToConsultationOrDecision : Prop)
    (verifiedOriginalEditionApplies : Prop) : Prop :=
  verifiedOriginalEditionApplies ∧ (candidateName ∨ committeeReport ∨
    registerOrListOfQualifiedCandidates ∨ materialRelatingToConsultationOrDecision)

end QuebecLaw.NationalStudentOmbudsman.RecruitmentAndSelectionRegulation
