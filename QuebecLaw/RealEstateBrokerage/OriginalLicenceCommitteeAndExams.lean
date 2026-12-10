import QuebecLaw.RealEstateBrokerage.OriginalBrokerLicenceRules

namespace QuebecLaw.RealEstateBrokerage.OriginalLicenceCommitteeAndExams

open QuebecLaw.RealEstateBrokerage.OriginalBrokerLicenceRules (OriginalVersionApplies)

/-- Section 21. Suspension or revocation takes effect at the Organization’s determined date and time. -/
def LicenceInterventionTakesEffectAt
    (verifiedApplicableVersion : Prop) (date : Nat)
    (suspensionOrRevocation : Prop) (organizationTime effectiveTime : Nat) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (suspensionOrRevocation ∧ effectiveTime = organizationTime)

/-- Section 22. Suspension or revocation does not itself entitle holder to a refund or reduction. -/
def NoFeeAdjustmentFromLicenceIntervention
    (verifiedApplicableVersion : Prop) (date : Nat)
    (suspendedOrRevoked : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (suspendedOrRevoked)

/-- Section 23. Board-appointed committee with chair, three-year mandate and membership bounds. -/
def LicensingCommitteeCompositionSatisfied
    (verifiedApplicableVersion : Prop) (date : Nat)
    (boardAppointed chaired termIsThreeYears : Prop) (memberCount : Nat) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (boardAppointed ∧ chaired ∧ termIsThreeYears ∧ 3 ≤ memberCount ∧ memberCount ≤ 9)

/-- Section 24. Division composition threshold and odd size, with chair or vice-chair. -/
def LicensingDivisionCompositionSatisfied
    (verifiedApplicableVersion : Prop) (date : Nat)
    (committeeSizeAllows chairedByChairOrDeputy : Prop) (memberCount : Nat) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (committeeSizeAllows ∧ chairedByChairOrDeputy ∧ 3 ≤ memberCount ∧ memberCount % 2 = 1)

/-- Section 25. Schedule A oath required for members. -/
def LicensingCommitteeOathSatisfied
    (verifiedApplicableVersion : Prop) (date : Nat)
    (committeeMember tookScheduleAOath : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (committeeMember → tookScheduleAOath)

/-- Section 26. Section 41 notice must identify documents opportunity and section 43 remedy. -/
def StatutoryNoticeSupplementSatisfied
    (verifiedApplicableVersion : Prop) (date : Nat)
    (noticeUnderAct41 informsOfDocumentOpportunity identifiesAct43Remedy : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (noticeUnderAct41 → informsOfDocumentOpportunity ∧ identifiesAct43Remedy)

/-- Section 27. Majority, written signed decision and reasons for specified adverse decisions. -/
def LicensingDecisionFormalitiesSatisfied
    (verifiedApplicableVersion : Prop) (date : Nat)
    (majorityOfMembers written signedByDecidingMembers coveredAdverseDecision reasoned : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (majorityOfMembers ∧ written ∧ signedByDecidingMembers ∧ (coveredAdverseDecision → reasoned))

/-- Section 28. Committee may decide despite an enumerated applicant or holder participation default. -/
def ParticipationDefaultDoesNotPreventDecision
    (verifiedApplicableVersion : Prop) (date : Nat)
    (article41NoticeSent failureToRespond absentFromMeeting noWrittenObservations noNecessaryDocuments : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (article41NoticeSent ∧ (failureToRespond ∨ absentFromMeeting ∨ noWrittenObservations ∨ noNecessaryDocuments))

/-- Section 29. Annual activity report and additional reports upon request. -/
def CommitteeReportsSatisfied
    (verifiedApplicableVersion : Prop) (date : Nat)
    (annualReportSent organizationRequestedReport requestedReportSent : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (annualReportSent ∧ (organizationRequestedReport → requestedReportSent))

/-- Section 30. Meeting participants deemed to attend through qualifying communications means. -/
def CommitteeParticipantsDeemedPresent
    (verifiedApplicableVersion : Prop) (date : Nat)
    (committeeMeeting meansAllowsParticipantsToCommunicateWithEachOther : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (committeeMeeting ∧ meansAllowsParticipantsToCommunicateWithEachOther)

/-- Section 31. Written adverse decision notice and agency notification where applicable. -/
def AdverseDecisionNotificationSatisfied
    (verifiedApplicableVersion : Prop) (date : Nat)
    (unfavourableDecision writtenNoticeToAffectedParty relevantAgency agencyNotified : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (unfavourableDecision → writtenNoticeToAffectedParty ∧ (relevantAgency → agencyNotified))

/-- Section 32. Covered licence decisions made public through register notation. -/
def LicenceInterventionRegisterPublicationSatisfied
    (verifiedApplicableVersion : Prop) (date : Nat)
    (suspensionRevocationConditionsOrRestrictions enteredInLicenceRegister : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (suspensionRevocationConditionsOrRestrictions → enteredInLicenceRegister)

/-- Section 33. Publication of covered final decisions and rectifying or revising decisions. -/
def CoveredDecisionNoticePublicationSatisfied
    (verifiedApplicableVersion : Prop) (date : Nat)
    (coveredFinalDecisionOrCorrectionOrRevision publishedThroughAuthorizedChannel : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (coveredFinalDecisionOrCorrectionOrRevision → publishedThroughAuthorizedChannel)

/-- Section 34. Qualification through licence, independent-practice gate, exam or prior qualification, and applicable training. -/
def AgencyExecutiveQualificationSatisfied
    (verifiedApplicableVersion : Prop) (date : Nat)
    (unrestrictedUnsuspendedCorrespondingLicence authorizedForOwnAccount executiveExamPassed qualifiedThreeOfLastFiveYears applicablePostExamTrainingSatisfied : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (unrestrictedUnsuspendedCorrespondingLicence ∧ authorizedForOwnAccount ∧ (executiveExamPassed ∨ qualifiedThreeOfLastFiveYears) ∧ applicablePostExamTrainingSatisfied)

/-- Section 35. Examination assesses the skills associated with role, licence, restriction or title. -/
def ExaminationScopeSatisfied
    (verifiedApplicableVersion : Prop) (date : Nat)
    (skillsCorrespondToRequestedLicenceRestrictionOfficerRoleOrSpecialistTitle : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (skillsCorrespondToRequestedLicenceRestrictionOfficerRoleOrSpecialistTitle)

/-- Section 36. Public accessibility and sending the skills list on request. -/
def ExamSkillsListDutySatisfied
    (verifiedApplicableVersion : Prop) (date : Nat)
    (listAccessible listRequested listSent : Prop) : Prop :=
  OriginalVersionApplies verifiedApplicableVersion date ∧ (listAccessible ∧ (listRequested → listSent))

end QuebecLaw.RealEstateBrokerage.OriginalLicenceCommitteeAndExams
