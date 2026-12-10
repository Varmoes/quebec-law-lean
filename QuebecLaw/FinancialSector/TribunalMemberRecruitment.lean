/-! Partial model of E-6.1, r. 0.2, sections 1–15, as originally published
under Order in Council 1728-2022. -/
namespace QuebecLaw.FinancialSector.TribunalMemberRecruitment

/-- Section 1. -/
def recruitmentPublicationCompliant (qualificationListNeeded
    associateSecretaryGeneralPublishedAcrossQuebecInvitingApplications : Prop) : Prop :=
  qualificationListNeeded → associateSecretaryGeneralPublishedAcrossQuebecInvitingApplications

structure RecruitmentNotice where
  dutiesDescribed : Prop
  eligibilityCriteriaAndAnyParticularQualificationsStated : Prop
  confidentialityAndConsultationPossibilityStated : Prop
  workingConditionsStated : Prop
  applicationDeadlineAndProcedureStated : Prop

/-- Section 2. -/
def recruitmentNoticeCompliant (notice : RecruitmentNotice) : Prop :=
  notice.dutiesDescribed ∧ notice.eligibilityCriteriaAndAnyParticularQualificationsStated ∧
    notice.confidentialityAndConsultationPossibilityStated ∧ notice.workingConditionsStated ∧
    notice.applicationDeadlineAndProcedureStated

/-- Section 3. -/
def noticeDistributionCompliant (copyToFinanceMinister copyToTribunalPresident : Prop) : Prop :=
  copyToFinanceMinister ∧ copyToTribunalPresident

structure ApplicationRecord where
  submittedByNoticeDeadline : Prop
  resume : Prop
  homeContactAndAnyApplicableWorkContact : Prop
  dateOfBirth : Prop
  relevantActivitiesAndPeriods : Prop
  applicableEmploymentAndMembershipHistoryForTenYears : Prop
  applicableProofOfRequirements : Prop
  applicableCriminalAndDisciplinaryInformation : Prop
  qualifyingPenalOffenceInformationIfApplicable : Prop
  interestStatement : Prop
  writtenAgreementToVerificationAndApplicableConsultations : Prop

/-- Section 4. -/
def applicationRecordCompliant (facts : ApplicationRecord) : Prop :=
  facts.submittedByNoticeDeadline ∧ facts.resume ∧ facts.homeContactAndAnyApplicableWorkContact ∧
    facts.dateOfBirth ∧ facts.relevantActivitiesAndPeriods ∧
    facts.applicableEmploymentAndMembershipHistoryForTenYears ∧ facts.applicableProofOfRequirements ∧
    facts.applicableCriminalAndDisciplinaryInformation ∧
    facts.qualifyingPenalOffenceInformationIfApplicable ∧ facts.interestStatement ∧
    facts.writtenAgreementToVerificationAndApplicableConsultations

def penalOffenceInformationRequired (penalConviction reasonablyThreatensIntegrityImpartiality
    reasonablyInterferesWithDuties reasonablyUnderminesPublicTrust : Prop) : Prop :=
  penalConviction ∧
    (reasonablyThreatensIntegrityImpartiality ∨ reasonablyInterferesWithDuties ∨
      reasonablyUnderminesPublicTrust)

inductive TribunalRepresentative where
  | president
  | otherMember (presidentConsulted : Prop)

def TribunalRepresentative.eligible : TribunalRepresentative → Prop
  | .president => True
  | .otherMember consulted => consulted

/-- Section 5. The public representative cannot belong to or represent the
Administration, the AMF or a body whose decisions are contestable before the Tribunal. -/
def selectionCommitteeCompositionCompliant (establishedAfterPublicationByAssociateSecretary
    chairDesignated : Prop) (tribunalRepresentative : TribunalRepresentative)
    (executiveCouncilOrFinanceStaff publicRepresentativeFromEligibleCommunity
      publicRepresentativeBelongsToOrRepresentsExcludedEntity : Prop) : Prop :=
  establishedAfterPublicationByAssociateSecretary ∧ chairDesignated ∧
    tribunalRepresentative.eligible ∧ executiveCouncilOrFinanceStaff ∧
    publicRepresentativeFromEligibleCommunity ∧ ¬ publicRepresentativeBelongsToOrRepresentsExcludedEntity

/-- Section 6. The direct-supervision qualification concerns the listed
employment or professional relationship ground. Other impartiality concerns remain separate. -/
def withdrawalRequired (impartialityOtherwiseQuestionable spouseCurrentOrPast
    relativeWithinFirstCousin qualifyingWorkRelationshipWithinTenYears
    publicServiceEmployee directSupervisionRelationship : Prop) : Prop :=
  impartialityOtherwiseQuestionable ∨ spouseCurrentOrPast ∨ relativeWithinFirstCousin ∨
    (qualifyingWorkRelationshipWithinTenYears ∧
      (publicServiceEmployee → directSupervisionRelationship))

def biasNotificationCompliant (reasonableApprehensionFact immediatelyToldOtherMembers : Prop) :
    Prop :=
  reasonableApprehensionFact → immediatelyToldOtherMembers

def remainingMembersMustDecide (memberWithdrewAbsentOrUnable : Prop) : Prop :=
  memberWithdrewAbsentOrUnable

/-- Section 7. -/
def confidentialityOathCompliant (beforeTakingOffice prescribedOathSworn
    empoweredExecutiveCouncilOrFinanceStaff writtenEvidenceSentToAssociateSecretary : Prop) :
    Prop :=
  beforeTakingOffice ∧ prescribedOathSworn ∧ empoweredExecutiveCouncilOrFinanceStaff ∧
    writtenEvidenceSentToAssociateSecretary

/-- Section 8. A concurrent appointment creates no disqualification by itself. -/
def concurrentAppointmentPermitted (otherwiseEligible _servesOnAnotherCommittee : Prop) : Prop :=
  otherwiseEligible

inductive CommitteeRole where
  | chair | member

def CommitteeRole.feePerHalfDay : CommitteeRole → Nat
  | .chair => 250
  | .member => 200

/-- Section 9. This concerns fees separately from expense reimbursement. -/
def committeeFeeEntitlement (role : CommitteeRole) (halfDaysAttended amountDollars : Nat)
    (tribunalMember governmentEmployee : Prop) : Prop :=
  ¬ tribunalMember ∧ ¬ governmentEmployee ∧ amountDollars = role.feePerHalfDay * halfDaysAttended

def expenseReimbursementCompliant (followsDecret2500Of1983Rules : Prop) : Prop :=
  followsDecret2500Of1983Rules

/-- Section 10. -/
def committeeRecordTransmissionCompliant (listSentToMembers recordsSentToMembers : Prop) :
    Prop :=
  listSentToMembers ∧ recordsSentToMembers

/-- Section 11. Additional evaluation is conditional on its justified use. -/
def candidateMayBeShortlisted (recordsAnalyzed committeeFindsEligible
    furtherEvaluationApplied justifiedByPositionsOrCandidateCount furtherEvaluationSatisfied :
    Prop) : Prop :=
  recordsAnalyzed ∧ committeeFindsEligible ∧
    (furtherEvaluationApplied → justifiedByPositionsOrCandidateCount ∧ furtherEvaluationSatisfied)

/-- Section 12. -/
def candidateNoticeCompliant (shortlisted meetingDateAndPlaceProvided
    rejectionAndNoMeetingCommunicated : Prop) : Prop :=
  (shortlisted → meetingDateAndPlaceProvided) ∧ (¬ shortlisted → rejectionAndNoMeetingCommunicated)

/-- Section 13. This concerns candidates turned down at the initial screening. -/
def screeningReportCompliant (screeningRejectionsListed reasonsIncluded : Prop) : Prop :=
  screeningRejectionsListed ∧ reasonsIncluded

inductive GazetteEdition where
  | fr | en

inductive ConsultationSource where
  | employerPartnerOrSuperior (withinTenYears : Prop)
  | organizationOrAssociation (candidateMemberWithinTenYears : Prop)
  | other

/-- Section 14. The French original introduces the list with “notamment.”
The English original lists the sources without this qualifier. -/
def consultationSupportedByWording (edition : GazetteEdition)
    (candidateRelatedMatter : Prop) (source : ConsultationSource) : Prop :=
  candidateRelatedMatter ∧
    match source with
    | .employerPartnerOrSuperior withinTenYears => withinTenYears
    | .organizationOrAssociation withinTenYears => withinTenYears
    | .other => edition = .fr

structure SelectionAssessment where
  experienceConsidered : Prop
  knowledgeAndSkillsAgainstNoticeConsidered : Prop
  personalIntellectualQualitiesAndAbilitiesConsidered : Prop
  understandingOfDutiesConsidered : Prop

/-- Section 15. -/
def selectionAssessmentCompliant (assessment : SelectionAssessment) : Prop :=
  assessment.experienceConsidered ∧ assessment.knowledgeAndSkillsAgainstNoticeConsidered ∧
    assessment.personalIntellectualQualitiesAndAbilitiesConsidered ∧
    assessment.understandingOfDutiesConsidered

end QuebecLaw.FinancialSector.TribunalMemberRecruitment
