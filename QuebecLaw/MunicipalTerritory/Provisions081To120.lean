namespace QuebecLaw.MunicipalTerritory.Provisions081To120

/-- O-9, s. 79: Interim regional county administration subject to municipal clerk jurisdiction. -/
def RegionalCountyProvisionalAdministrationApplies (firstElectedCouncilMajorityInOffice matterWithinMunicipalClerkJurisdiction : Prop) : Prop :=
  ¬ firstElectedCouncilMajorityInOffice ∧ ¬ matterWithinMunicipalClerkJurisdiction

/-- O-9, s. 80: Local municipality completes unperformed first-year fiscal acts. -/
def MunicipalityMustCompleteFirstYearFiscalAct (listedFiscalAct regionalCountyCompletedByOrderCommencement : Prop) : Prop :=
  listedFiscalAct ∧ ¬ regionalCountyCompletedByOrderCommencement

/-- O-9, s. 81: Constitution division subject to applicable agreement and order conditions. -/
def ConstitutionDivisionSubjectToAgreementOrOrder (agreementOrConstitutionOrderConditionApplies : Prop) : Prop :=
  agreementOrConstitutionOrderConditionApplies

/-- O-9, s. 82: Regional county municipality deeming for the chapter. -/
def AmalgamationChapterRegionalCountyDeemingApplies (metropolitanCommunity kativikRegionalGovernment : Prop) : Prop :=
  metropolitanCommunity ∨ kativikRegionalGovernment

/-- O-9, s. 83: Interested-person status based on hypothetical qualified voter list. -/
def AmalgamationInterestedPersonQualifies (wouldBeQualifiedVoterOnApplicantReferendumListAtStatutoryReferenceDate : Prop) : Prop :=
  wouldBeQualifiedVoterOnApplicantReferendumListAtStatutoryReferenceDate

/-- O-9, s. 84: Joint application by adjacent local municipalities seeking amalgamation. -/
def AdjacentMunicipalityJointAmalgamationApplicationAvailable (adjacentLocalMunicipalities seekToAmalgamate jointApplication : Prop) : Prop :=
  adjacentLocalMunicipalities ∧ seekToAmalgamate ∧ jointApplication

/-- O-9, s. 84.1: Municipal agreement for study of advisability of amalgamation. -/
def MunicipalAmalgamationStudyAgreementAvailable (localMunicipalities agreementForAdvisabilityStudy : Prop) : Prop :=
  localMunicipalities ∧ agreementForAdvisabilityStudy

/-- O-9, s. 85: Absolute council majority for filing authorization. -/
def AmalgamationAuthorizationVoteSufficient (authorizingBylaw : Prop) (affirmativeVotes councilMembers : Nat) : Prop :=
  authorizingBylaw ∧ councilMembers < 2 * affirmativeVotes

/-- O-9, s. 86: Name and surveyor-prepared territorial description among required contents. -/
def AmalgamationApplicationHasNameAndSurveyDescription (includesMunicipalityName includesSurveyorTerritoryDescription : Prop) : Prop :=
  includesMunicipalityName ∧ includesSurveyorTerritoryDescription

/-- O-9, s. 86.1: Recognized municipality's ability to stipulate listed conditions. -/
def RecognizedApplicantMayStipulateLanguageConditions (recognizedUnderFrenchLanguageCharter29Point1Paragraph2 : Prop) : Prop :=
  recognizedUnderFrenchLanguageCharter29Point1Paragraph2

/-- O-9, s. 87: Coming into force of authorizing by-laws triggers transmission. -/
def AmalgamationClerkTransmissionTrigger (allApplicantAuthorizingBylawsInForce : Prop) : Prop :=
  allApplicantAuthorizingBylawsInForce

/-- O-9, s. 88: Deemed toponymy approval after opinion deadline lapses. -/
def AmalgamationToponymyApprovalPresumed (applicationCopyReceived opinionSentByDeadline : Prop) (elapsedDays : Nat) : Prop :=
  applicationCopyReceived ∧ 60 ≤ elapsedDays ∧ ¬ opinionSentByDeadline

/-- O-9, s. 89: Deemed regional county approval after opinion deadline lapses. -/
def AmalgamationRegionalCountyApprovalPresumed (applicationCopyReceived opinionSentByDeadline : Prop) (elapsedDays : Nat) : Prop :=
  applicationCopyReceived ∧ 60 ≤ elapsedDays ∧ ¬ opinionSentByDeadline

/-- O-9, s. 90: Interested-person written objection within 30 days after required publication. -/
def AmalgamationInitialObjectionTimely (interestedPerson submittedInWritingToMinister : Prop) (daysAfterRequiredPublication : Nat) : Prop :=
  interestedPerson ∧ submittedInWritingToMinister ∧ daysAfterRequiredPublication ≤ 30

/-- O-9, s. 91: Minister must notify every applicant in writing of timely objection. -/
def AmalgamationInitialObjectionNoticeRequired (objectionReceivedWithinPrescribedTime : Prop) : Prop :=
  objectionReceivedWithinPrescribedTime

/-- O-9, s. 92: Publication triggers transmission to Minister by largest applicant's clerk. -/
def AmalgamationMinisterTransmissionDutyTriggered (applicationPublished : Prop) : Prop :=
  applicationPublished

/-- O-9, s. 93: Commission municipale must hold public hearing on request. -/
def AmalgamationInitialHearingRequired (ministerRequestsHearing : Prop) : Prop :=
  ministerRequestsHearing

/-- O-9, s. 94: Report to Minister followed by certified copy to each applicant. -/
def AmalgamationInitialHearingReportDistributionDuty (hearingHeld : Prop) : Prop :=
  hearingHeld

/-- O-9, s. 95: Minister may select one or more applicants' qualified voters for referendum consultation. -/
def AmalgamationReferendumConsultationPermitted (selectedQualifiedVotersOfOneOrMoreApplicants : Prop) : Prop :=
  selectedQualifiedVotersOfOneOrMoreApplicants

/-- O-9, s. 96: Minister may not propose withdrawing protected condition. -/
def AmalgamationAmendmentProposalWithdrawalBar (withdrawsConditionStipulatedUnder86Point1 : Prop) : Prop :=
  withdrawsConditionStipulatedUnder86Point1

/-- O-9, s. 97: Written council decision by 30-day deadline or authorized extension. -/
def AmalgamationApplicantAmendmentDecisionTimely (writtenCouncilDecisionSent : Prop) (elapsedDays effectiveDeadlineDays : Nat) : Prop :=
  writtenCouncilDecisionSent ∧ elapsedDays ≤ effectiveDeadlineDays

/-- O-9, s. 98: Sections 99–106 require approval and timely resolution receipt from each applicant. -/
def AmalgamationAmendmentFollowupSectionsApply (everyApplicantApproved ministerReceivedEveryResolutionWithinDeadline : Prop) : Prop :=
  everyApplicantApproved ∧ ministerReceivedEveryResolutionWithinDeadline

/-- O-9, s. 99: Ministerial request triggers transmission to regional county municipality. -/
def AmalgamationAmendmentMaterialTransmissionRequired (ministerRequestsTransmission : Prop) : Prop :=
  ministerRequestsTransmission

/-- O-9, s. 100: Written opinion by 30-day deadline or authorized extension. -/
def AmalgamationRegionalCountyAmendmentOpinionTimely (writtenOpinionSentToMinister : Prop) (elapsedDays effectiveDeadlineDays : Nat) : Prop :=
  writtenOpinionSentToMinister ∧ elapsedDays ≤ effectiveDeadlineDays

/-- O-9, s. 101: Ministerial direction triggers publication by largest applicant's clerk. -/
def AmalgamationAmendmentPublicationDutyTriggered (ministerRequiresPublication : Prop) : Prop :=
  ministerRequiresPublication

/-- O-9, s. 102: Written objection within 30 days after amendment notice publication. -/
def AmalgamationAmendmentObjectionTimely (interestedPerson writtenSubmissionToMinister : Prop) (elapsedDays : Nat) : Prop :=
  interestedPerson ∧ writtenSubmissionToMinister ∧ elapsedDays ≤ 30

/-- O-9, s. 103: Written notice to every applicant of timely amendment objection. -/
def AmalgamationAmendmentObjectionNoticeRequired (objectionReceivedWithinPrescribedTime : Prop) : Prop :=
  objectionReceivedWithinPrescribedTime

/-- O-9, s. 104: Commission public hearing on amendment at Minister request. -/
def AmalgamationAmendmentPublicHearingRequired (ministerRequestsHearing : Prop) : Prop :=
  ministerRequestsHearing

/-- O-9, s. 105: Toponymy copy when municipality name was subject of amendment hearing. -/
def AmalgamationAmendmentReportToponymyCopyRequired (nameWasSubjectOfPublicHearing : Prop) : Prop :=
  nameWasSubjectOfPublicHearing

/-- O-9, s. 106: Discretionary referendum consultation in amendment context. -/
def AmalgamationAmendmentReferendumMayBeOrdered (selectedQualifiedVotersOfOneOrMoreApplicants : Prop) : Prop :=
  selectedQualifiedVotersOfOneOrMoreApplicants

/-- O-9, s. 106.1: Applies sections 59–65 with necessary modifications. -/
def AmalgamationDetachmentProcedureApplies (amalgamationDetachesLocalMunicipalTerritoryFromRegionalCounty : Prop) : Prop :=
  amalgamationDetachesLocalMunicipalTerritoryFromRegionalCounty

/-- O-9, s. 107: Required prior approvals of amendment accompanying recommendation. -/
def AmalgamationRecommendationAmendmentApprovalsSatisfied (everyApplicantCouncilApproved qualifiedVoterApprovalApplicable qualifiedVotersApproved : Prop) : Prop :=
  everyApplicantCouncilApproved ∧ (qualifiedVoterApprovalApplicable → qualifiedVotersApproved)

/-- O-9, s. 108: Name and territory description among mandatory order contents. -/
def AmalgamationOrderHasNameAndTerritoryDescription (namesResultingMunicipality includesTerritoryDescriptionPreparedByResponsibleMinister : Prop) : Prop :=
  namesResultingMunicipality ∧ includesTerritoryDescriptionPreparedByResponsibleMinister

/-- O-9, s. 109: Approval of plan before Government order. -/
def AmalgamationOrderPlanConditionSatisfied (section87PlanApprovedByResponsibleMinisterBeforeGovernmentOrder : Prop) : Prop :=
  section87PlanApprovedByResponsibleMinisterBeforeGovernmentOrder

/-- O-9, s. 110: Commencement at publication or stated later date. -/
def AmalgamationOrderEffectiveDate (gazettePublicationDate : Nat) (laterDateIndicated : Option Nat) : Nat :=
  laterDateIndicated.getD gazettePublicationDate

/-- O-9, s. 110.1: Public notice by third day before first sitting. -/
def AmalgamationProvisionalFirstSittingNoticeTimely (clerkGaveRequiredPublicNotice : Prop) (daysBeforeSitting : Nat) : Prop :=
  clerkGaveRequiredPublicNotice ∧ 3 ≤ daysBeforeSitting

/-- O-9, s. 110.2: Notice halts related electoral district procedure. -/
def AmalgamationElectoralDivisionProcedureMustStop (ministerialInterruptionOrCancellationNoticeReceived noticeNotRescinded : Prop) : Prop :=
  ministerialInterruptionOrCancellationNoticeReceived ∧ noticeNotRescinded

/-- O-9, s. 111: Ordinary twelve-month election bar and exceptions. -/
def AmalgamationElectionProceedingsBarApplies (applicantMunicipality withinTwelveMonthsAfterApplicationPublication qualifyingMinisterFixedElection lacksQuorumDueToVacancies : Prop) : Prop :=
  applicantMunicipality ∧ withinTwelveMonthsAfterApplicationPublication ∧ ¬ qualifyingMinisterFixedElection ∧ ¬ lacksQuorumDueToVacancies

/-- O-9, s. 113: Applicant municipalities replaced by resulting municipality at commencement. -/
def AmalgamatingMunicipalitiesReplaced (constitutingOrderInForce : Prop) : Prop :=
  constitutingOrderInForce

end QuebecLaw.MunicipalTerritory.Provisions081To120
