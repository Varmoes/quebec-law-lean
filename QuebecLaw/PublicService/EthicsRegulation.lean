namespace QuebecLaw.PublicService.EthicsRegulation

/-- Section 4 includes attempted acquisition of confidential information. -/
def obtainingInformationProhibited (confidential requiredForDuties obtainedOrAttempted : Prop) :
    Prop :=
  confidential ∧ ¬ requiredForDuties ∧ obtainedOrAttempted

/-- Section 6. Both customary character and modest value are required. -/
def mayAcceptBenefit (customary modestValue : Prop) : Prop :=
  customary ∧ modestValue

/-- Section 7. State property and work information each support the prohibition. -/
def privateUseProhibited (statePropertyOrWorkInformation benefitsThirdParty : Prop) : Prop :=
  statePropertyOrWorkInformation ∧ benefitsThirdParty

/-- Section 8. The need for prior permission turns on the subject matter. -/
def priorPermissionRequired (publicationOrInterview concernsDutiesOrAgencyActivities : Prop) :
    Prop :=
  publicationOrInterview ∧ concernsDutiesOrAgencyActivities

/-- Section 12. The prohibition follows the same proceeding, negotiation or transaction. -/
def formerOfficerActingProhibited (ceasedPublicDuties previouslyActedInMatter
    actingForAnotherInSameMatter : Prop) : Prop :=
  ceasedPublicDuties ∧ previouslyActedInMatter ∧ actingForAnotherInSameMatter

/-- Section 15. Count elapsed working days under the applicable calendar rules. -/
def provisionalSuspensionNoticeComplies (writtenDecisionDelivered
    availableAppealAndProcedureIndicated : Prop) (workingDaysAfterDecision : Nat) : Prop :=
  writtenDecisionDelivered ∧ availableAppealAndProcedureIndicated ∧ workingDaysAfterDecision ≤ 2


inductive RegulatoryPurpose where
  | specifyStatutoryStandards | establishNewStandards | stipulateApplicableMeasures
  deriving DecidableEq

/-- Section 1. The three stated functions pursue both public-service objectives. -/
def statedObjectives (_ : RegulatoryPurpose) : List String :=
  ["protect and strengthen confidence in integrity and impartiality",
    "maintain a high level of service quality"]

/-- Section 2. Doubt triggers the duty to act in accordance with the spirit of the standards. -/
def mustFollowSpiritOfStandards (inDoubt : Prop) : Prop := inDoubt

/-- Section 3. Work-acquired information falls within the statutory duty of discretion. -/
def discretionDutyExtendsTo (obtainedInPerformanceOfDuties : Prop) : Prop :=
  obtainedInPerformanceOfDuties

inductive ConflictDisclosureRecipient where
  | departmentDeputyMinisterOrBodyChiefExecutive | executiveCouncilSecretaryGeneral
  deriving DecidableEq

/-- Section 5. The first paragraph requires avoiding the conflict situation. -/
def conflictSituationMustBeAvoided (personalInterestConflictsWithPositionDuties : Prop) : Prop :=
  personalInterestConflictsWithPositionDuties

/-- Section 5. The special recipient applies to a deputy minister or Treasury Board secretary. -/
def conflictDisclosureRecipient
    (believesPossibleConflict isDeputyMinisterOrTreasuryBoardSecretary : Bool) :
    Option ConflictDisclosureRecipient :=
  if believesPossibleConflict then
    if isDeputyMinisterOrTreasuryBoardSecretary then some .executiveCouncilSecretaryGeneral
    else some .departmentDeputyMinisterOrBodyChiefExecutive
  else none

/-- Section 5 ordinary route: the recipient must advise and may seek a Justice opinion. -/
def ordinaryConflictAdviceRequired (recipient : ConflictDisclosureRecipient) : Prop :=
  recipient = .departmentDeputyMinisterOrBodyChiefExecutive

/-- Section 6. For a non-exempt benefit already received, either disposition suffices. -/
def receivedBenefitDispositionComplies (customary modestValue returnedToGiver
    handedToState : Prop) : Prop :=
  ¬ mayAcceptBenefit customary modestValue → returnedToGiver ∨ handedToState

/-- Section 7. Mixing State and personal property independently triggers the prohibition. -/
def propertyMixingProhibited (mixedStateAndPersonalProperty : Prop) : Prop :=
  mixedStateAndPersonalProperty

/-- Section 9. The three conditions on outside positions are cumulative. -/
def outsidePositionPermitted (noHindrance noConflict noOtherEthicsBreach : Prop) : Prop :=
  noHindrance ∧ noConflict ∧ noOtherEthicsBreach

/-- Section 9. In cases of doubt, a request for an opinion triggers the duty to advise. -/
def outsidePositionAdviceRequired (inDoubt askedDeputyMinisterOrChiefExecutive : Prop) : Prop :=
  inDoubt ∧ askedDeputyMinisterOrChiefExecutive

/-- Section 10. The undue-benefit prohibition is tied to the former public-service position. -/
def formerPositionBenefitProhibited (ceasedPublicDuties undueBenefitFromFormerPosition : Prop) :
    Prop :=
  ceasedPublicDuties ∧ undueBenefitFromFormerPosition

/-- Section 11. Confidential disclosure is independent of the restriction on giving advice. -/
def formerServantDisclosureOrAdviceProhibited (ceasedPublicDuties disclosesConfidentialInformation
    givesAdviceBasedOnNonpublicInformation concernsState
    concernsThirdPartyWithSignificantDirectContactInPriorYear : Prop) : Prop :=
  ceasedPublicDuties ∧ (disclosesConfidentialInformation ∨
    (givesAdviceBasedOnNonpublicInformation ∧
      (concernsState ∨ concernsThirdPartyWithSignificantDirectContactInPriorYear)))

/-- Section 13(1). The contact and post-service windows are supplied separately. -/
def formerSeniorOfficerEngagementProhibited (heldSection55Office withinFollowingYear
    acceptsBoardAppointmentMembershipDutiesOrEmployment employerListedInSchedule
    officialDirectSignificantDealingsWithEmployerInPriorYear : Prop) : Prop :=
  heldSection55Office ∧ withinFollowingYear ∧ acceptsBoardAppointmentMembershipDutiesOrEmployment ∧
    ¬ employerListedInSchedule ∧ officialDirectSignificantDealingsWithEmployerInPriorYear

/-- Section 13(2). The schedule status of the represented entity and target are separate facts. -/
def formerSeniorOfficerInterventionProhibited (heldSection55Office withinFollowingYear
    intervenesForEntity representedEntityListedInSchedule workedAtTargetDepartmentInPriorYear
    targetIsScheduledEntityWithOfficialDirectSignificantDealingsInPriorYear : Prop) : Prop :=
  heldSection55Office ∧ withinFollowingYear ∧ intervenesForEntity ∧
    ¬ representedEntityListedInSchedule ∧ (workedAtTargetDepartmentInPriorYear ∨
      targetIsScheduledEntityWithOfficialDirectSignificantDealingsInPriorYear)

inductive ArchivedLanguage where
  | french | english

/-- Section 14. The second sentence refers back to the person within the same matter. -/
def mustReportPostEmploymentViolation (edition : ArchivedLanguage)
    (discoveredSection12Or13Paragraph2ViolationInMatter personIsAnotherPublicServant : Prop) :
    Prop :=
  discoveredSection12Or13Paragraph2ViolationInMatter ∧
    (match edition with
      | .french => True
      | .english => personIsAnotherPublicServant)

/-- Section 14. The recipient takes necessary abstention measures if independently satisfied. -/
def officialMustTakeAbstentionMeasures (officialAgreesInSameMatter : Prop) : Prop :=
  officialAgreesInSameMatter

/-- Section 15. Timely sending and timely giving are alternative methods. -/
def provisionalSuspensionNoticeSentOrGivenComplies (writtenDecisionSent writtenDecisionGiven
    availableAppealAndProcedureIndicated : Prop) (workingDaysAfterDecision : Nat) : Prop :=
  provisionalSuspensionNoticeComplies (writtenDecisionSent ∨ writtenDecisionGiven)
    availableAppealAndProcedureIndicated workingDaysAfterDecision

/-- Section 16. The employment-conditions qualification must be independently evaluated. -/
def salaryContinuationRequired (provisionallySuspended employmentConditionsAllowContinuation :
    Prop) : Prop :=
  provisionallySuspended ∧ employmentConditionsAllowContinuation

inductive SuspensionAuthority where
  | reportingDeputyMinister | executiveCouncilSecretaryGeneral
  deriving DecidableEq

/-- Section 17. Ordinary authority depends on whether the officer is a deputy minister. -/
def ordinaryStateAdministratorSuspensionAuthority (isDeputyMinister : Bool) :
    SuspensionAuthority :=
  if isDeputyMinister then .executiveCouncilSecretaryGeneral else .reportingDeputyMinister

/-- Section 17. The special authority covers an immediate unpaid suspension or modification. -/
def immediateUnpaidSuspensionAuthorized (authority : SuspensionAuthority)
    (isStateAdministrator proposedSanctionDismissal newlySuspendsOrModifies : Prop)
    (durationDays : Nat) : Prop :=
  authority = .executiveCouncilSecretaryGeneral ∧ isStateAdministrator ∧
    proposedSanctionDismissal ∧ newlySuspendsOrModifies ∧ durationDays ≤ 30

inductive DisciplinaryMeasure where
  | reprimand | suspension | dismissal
  deriving DecidableEq

/-- Section 18. Choice among the listed measures depends on nature and gravity. -/
def disciplinaryMeasureAuthorized (measure : DisciplinaryMeasure)
    (appropriateGivenNatureAndGravity : DisciplinaryMeasure → Prop) : Prop :=
  appropriateGivenNatureAndGravity measure

/-- Section 19. The prescribed contents accompany written communication to the servant. -/
def disciplinaryNoticeComplies (communicatedInWriting describesNature describesTime describesPlace
    identifiesAvailableAppealAndProcedure : Prop) : Prop :=
  communicatedInWriting ∧ describesNature ∧ describesTime ∧ describesPlace ∧
    identifiesAvailableAppealAndProcedure

/-- Section 20. The responsible officer has oversight of compliance in the officer's own body. -/
def mustEnsureCompliance (isDeputyMinisterOrChiefExecutive servantInOfficerOrganization : Prop) :
    Prop :=
  isDeputyMinisterOrChiefExecutive ∧ servantInOfficerOrganization

/-- Section 21. Historical predecessor identified by its order in council number. -/
def replacedOrderInCouncil : String := "577-85"

structure ScheduleEntityFacts where
  auditorGeneralActBodyAgencyOrEnterprise : Prop
  universiteDuQuebecNetwork : Prop
  listedUniversityLevelInstitution : Prop
  generalAndVocationalCollege : Prop
  schoolServiceCentreCreeInuitNaskapiBoardOrMontrealCommittee : Prop
  subsidizedAccreditedPrivateInstitution : Prop
  otherEducationalInstitutionWithMajorityNonTransferEstimates : Prop
  coveredPublicOrPrivateHealthInstitutionUnderAgreement : Prop
  creeHealthRegionalCouncil : Prop
  municipalityOrListedMunicipalBody : Prop
  coveredRegionalConferenceOrLocalDevelopmentCentre : Prop
  listedLobbyingActAgency : Prop

/-- The Schedule's 12 alternative routes. Statutory cross-references are certified inputs. -/
def listedInSection13Schedule (entity : ScheduleEntityFacts) : Prop :=
  entity.auditorGeneralActBodyAgencyOrEnterprise ∨ entity.universiteDuQuebecNetwork ∨
    (entity.listedUniversityLevelInstitution ∧ ¬ entity.universiteDuQuebecNetwork) ∨
    entity.generalAndVocationalCollege ∨
    entity.schoolServiceCentreCreeInuitNaskapiBoardOrMontrealCommittee ∨
    entity.subsidizedAccreditedPrivateInstitution ∨
    entity.otherEducationalInstitutionWithMajorityNonTransferEstimates ∨
    entity.coveredPublicOrPrivateHealthInstitutionUnderAgreement ∨ entity.creeHealthRegionalCouncil ∨
    entity.municipalityOrListedMunicipalBody ∨ entity.coveredRegionalConferenceOrLocalDevelopmentCentre ∨
    entity.listedLobbyingActAgency

end QuebecLaw.PublicService.EthicsRegulation
