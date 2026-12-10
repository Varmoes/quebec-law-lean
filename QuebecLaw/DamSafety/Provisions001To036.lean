namespace QuebecLaw.DamSafety.Provisions001To036

/-- S-3.1.01 s. 1. Statutory purpose. -/
def damSafetyActProtectivePurpose (increasesSafetyOfCoveredDams
    protectsPersonsAndPropertyAgainstDamRisks : Prop) : Prop :=
  increasesSafetyOfCoveredDams ∧ protectsPersonsAndPropertyAgainstDamRisks

/-- S-3.1.01 s. 2. Classification gate and alternative impounding works. -/
def worksCountAsDam (heightAtLeastOneMetre crossesWatercourseOrAtLakeOutlet createsReservoir
    otherWorksIntendedToImpoundStoredWater : Prop) : Prop :=
  (heightAtLeastOneMetre ∧ crossesWatercourseOrAtLakeOutlet ∧ createsReservoir) ∨
    otherWorksIntendedToImpoundStoredWater

/-- S-3.1.01 s. 2.1. General safe working order duty. -/
def damGeneralMaintenanceDutySatisfied (maintainedSoUnlikelyToCompromiseSafetyOfPersonsOrProperty :
    Prop) : Prop :=
  maintainedSoUnlikelyToCompromiseSafetyOfPersonsOrProperty

/-- S-3.1.01 s. 2.2. Individual high-capacity statutory thresholds as legal facts. -/
def damHighCapacityClassificationCriterion (heightAtLeastOneMetre capacityAboveOneMillion
    heightAtLeastTwoPointFiveMetres capacityAboveThirtyThousand : Prop) : Prop :=
  (heightAtLeastOneMetre ∧ capacityAboveOneMillion) ∨ (heightAtLeastTwoPointFiveMetres ∧
    capacityAboveThirtyThousand)

/-- S-3.1.01 s. 2.3. Notice and comment period. -/
def damCapacityClassificationPredecisionComplies (observationDays : Nat)
    (requiredPriorNoticeGivenToOwner : Prop) : Prop :=
  requiredPriorNoticeGivenToOwner ∧ 15 ≤ observationDays

/-- S-3.1.01 s. 3. Binding effect for government entities. -/
def damSafetyActBindsPublicEntity (government governmentDepartment stateMandataryBody : Prop) : Prop :=
  government ∨ governmentDepartment ∨ stateMandataryBody

/-- S-3.1.01 s. 5. Ministerial authorization triggers. -/
def highCapacityDamAuthorizationRequired (highCapacityDam constructionAlterationOrRemoval
    safetyAffectingChangeInUse permanentOrTemporaryStoppage : Prop) : Prop :=
  highCapacityDam ∧ (constructionAlterationOrRemoval ∨ safetyAffectingChangeInUse ∨
    permanentOrTemporaryStoppage)

/-- S-3.1.01 s. 6. Authorization notice and engineer documents. -/
def damAuthorizationFilingCoreComplies (filedByPromoterOrOwner generalProjectDescription
    highCapacityConstructionOrStructuralAlteration requiredEngineerPlansAndCertification : Prop) : Prop
    :=
  filedByPromoterOrOwner ∧ generalProjectDescription ∧ (highCapacityConstructionOrStructuralAlteration →
    requiredEngineerPlansAndCertification)

/-- S-3.1.01 s. 7. Prior approval trigger. -/
def damPlanModificationApprovalRequired (modification resultsFromUpdateOfSupportingTechnicalMaterial :
    Prop) : Prop :=
  modification ∧ resultsFromUpdateOfSupportingTechnicalMaterial

/-- S-3.1.01 s. 8. Power to request further application records. -/
def damApplicationSupplementRequestPermitted (authorizationOrApprovalApplication
    materialMinisterConsidersNecessaryForAssessment : Prop) : Prop :=
  authorizationOrApprovalApplication ∧ materialMinisterConsidersNecessaryForAssessment

/-- S-3.1.01 s. 9. Power to impose completion deadline and other conditions. -/
def damDecisionConditionsMayBeImposed (onIssuingAuthorizationOrApproval : Prop) : Prop :=
  onIssuingAuthorizationOrApproval

/-- S-3.1.01 s. 10. Engineer certificate and 90-day deadline from owner notification. -/
def damCompletionCertificationTimely (daysAfterOwnerNotifiedMinister : Nat) (authorizedWorkCompleted
    certificateSentByOwner qualifyingEngineerCertificate : Prop) : Prop :=
  authorizedWorkCompleted ∧ certificateSentByOwner ∧ qualifyingEngineerCertificate ∧
    daysAfterOwnerNotifiedMinister ≤ 90

/-- S-3.1.01 s. 11. New authorization trigger. -/
def damReauthorizationRequired (coveredConstructionAlterationOrRemoval notUndertakenWithinTwoYears :
    Prop) : Prop :=
  coveredConstructionAlterationOrRemoval ∧ notUndertakenWithinTwoYears

/-- S-3.1.01 s. 12. Deemed completion after no timely opposition. -/
def damTransferDeemedComplete (daysSinceMinisterReceivedNotice : Nat) (authorizationOrApprovalTransfer
    transfereeGaveNotice noOppositionNoticeWithinThirtyDays : Prop) : Prop :=
  authorizationOrApprovalTransfer ∧ transfereeGaveNotice ∧ 30 ≤ daysSinceMinisterReceivedNotice ∧
    noOppositionNoticeWithinThirtyDays

/-- S-3.1.01 s. 13. Register and publication duty. -/
def damAuthorizationRegisterComplies (recordsApplicationsAndGrants ministerPublishesOnDepartmentWebsite
    : Prop) : Prop :=
  recordsApplicationsAndGrants ∧ ministerPublishesOnDepartmentWebsite

/-- S-3.1.01 s. 14. Risk classification contestation. -/
def damRiskClassificationContestTimely (daysAfterDecisionNotification : Nat) (highCapacityDam
    filedByOwner beforeAdministrativeTribunalOfQuebec : Prop) : Prop :=
  highCapacityDam ∧ filedByOwner ∧ beforeAdministrativeTribunalOfQuebec ∧ daysAfterDecisionNotification
    ≤ 30

/-- S-3.1.01 s. 15. Regulation duty. -/
def highCapacityDamSafetyStandardsRegulationDuty
    (governmentSetsRegulatorySafetyStandardsForHighCapacityDams : Prop) : Prop :=
  governmentSetsRegulatorySafetyStandardsForHighCapacityDams

/-- S-3.1.01 s. 16. Engineer review requirements as legal facts. -/
def highCapacityDamSafetyReviewComplies (performedByEngineer prescribedTimingAndConditions
    addressesStatutoryReviewRequirements : Prop) : Prop :=
  performedByEngineer ∧ prescribedTimingAndConditions ∧ addressesStatutoryReviewRequirements

/-- S-3.1.01 s. 17. Submission obligations. -/
def highCapacityDamRemedialApprovalSubmissionComplies (forwardedReview
    submittedOutlineAndScheduleForApproval metPrescribedTime : Prop) : Prop :=
  forwardedReview ∧ submittedOutlineAndScheduleForApproval ∧ metPrescribedTime

/-- S-3.1.01 s. 17.1. Public remedial approval register. -/
def damRemedialApprovalRegisterComplies (recordsApplicationsAndGrants
    ministerPublishesOnDepartmentWebsite : Prop) : Prop :=
  recordsApplicationsAndGrants ∧ ministerPublishesOnDepartmentWebsite

/-- S-3.1.01 s. 18. Minister's intervention at owner's expense on enumerated failures. -/
def damRemedialInterventionAtOwnersExpenseAvailable (failedRequiredSafetyReview
    failedApprovedRemedialSchedule failedToSubmitRequiredRevisionOnTime : Prop) : Prop :=
  failedRequiredSafetyReview ∨ failedApprovedRemedialSchedule ∨ failedToSubmitRequiredRevisionOnTime

/-- S-3.1.01 s. 19. Operative planning and ministerial availability duties only. -/
def highCapacityDamPlanDutiesComply (engineerManagementPlanCurrent emergencyPlanCurrentWithAuthorities
    bothMeetRegulatoryRequirements ownerEnsuresApplication availableToMinister : Prop) : Prop :=
  engineerManagementPlanCurrent ∧ emergencyPlanCurrentWithAuthorities ∧ bothMeetRegulatoryRequirements ∧
    ownerEnsuresApplication ∧ availableToMinister

/-- S-3.1.01 s. 20. Regular monitoring and maintenance duty. -/
def highCapacityDamMonitoringAndMaintenanceComplies (monitoredRegularly maintainedRegularly
    meetsApplicableRegulatoryConditions : Prop) : Prop :=
  monitoredRegularly ∧ maintainedRegularly ∧ meetsApplicableRegulatoryConditions

/-- S-3.1.01 s. 21. Dam register. -/
def highCapacityDamRegisterComplies (established current recordsRequiredObservationsAndInformation
    availableForMinisterInspection : Prop) : Prop :=
  established ∧ current ∧ recordsRequiredObservationsAndInformation ∧ availableForMinisterInspection

/-- S-3.1.01 s. 22. Notification duty. -/
def highCapacityDamSafetyNotificationComplies (safetyPossiblyCompromised threatToPersonsOrProperty
    informedMinisterWithoutDelay informedEmergencyAuthoritiesWithoutDelay : Prop) : Prop :=
  safetyPossiblyCompromised → informedMinisterWithoutDelay ∧ (threatToPersonsOrProperty →
    informedEmergencyAuthoritiesWithoutDelay)

/-- S-3.1.01 s. 22.1. Regulatory exemption scope and conditions. -/
def highCapacityDamExemptionApplies (governmentRegulationCoversSetAndProvision sharedCharacteristicsMet
    prescribedConditionsMet : Prop) : Prop :=
  governmentRegulationCoversSetAndProvision ∧ sharedCharacteristicsMet ∧ prescribedConditionsMet

/-- S-3.1.01 s. 23. Approval threshold and five-year limit in whole months. -/
def highCapacityDamSafetyProgramEligibleForApproval (termMonths : Nat) (ownerSubmitted
    levelAtLeastRegulatory excludesSection15StandardsFromReplacement : Prop) : Prop :=
  ownerSubmitted ∧ levelAtLeastRegulatory ∧ excludesSection15StandardsFromReplacement ∧ termMonths ≤ 60

/-- S-3.1.01 s. 24. Rulemaking scope. -/
def damSafetyProgramRegulatoryAuthority (governmentRegulation
    prescribesApprovalConditionsOrMinimumContent : Prop) : Prop :=
  governmentRegulation ∧ prescribesApprovalConditionsOrMinimumContent

/-- S-3.1.01 s. 25. Program-specific termination procedure. -/
def damSafetyProgramTerminationComplies (terminationInMannerSpecifiedInProgram : Prop) : Prop :=
  terminationInMannerSpecifiedInProgram

/-- S-3.1.01 s. 26. Compliance via approved substitution. -/
def substitutedDamProgramComplianceSuffices (ministerApproved regulationCoveredByProgram
    compliantWithCorrespondingProgramProvision : Prop) : Prop :=
  ministerApproved ∧ regulationCoveredByProgram ∧ compliantWithCorrespondingProgramProvision

/-- S-3.1.01 s. 27. Program register coverage and update duty. -/
def damSafetyProgramRegisterComplies (includesRequiredProgramDetails
    updatesRenewalModificationEarlyTermination publiclyAccessibleInformation : Prop) : Prop :=
  includesRequiredProgramDetails ∧ updatesRenewalModificationEarlyTermination ∧
    publiclyAccessibleInformation

/-- S-3.1.01 s. 29. Declaration trigger. -/
def lowCapacityDamDeclarationRequired (lowCapacityDam constructionStructuralAlterationOrRemoval : Prop)
    : Prop :=
  lowCapacityDam ∧ constructionStructuralAlterationOrRemoval

/-- S-3.1.01 s. 30. Power to request additional assessment material. -/
def lowCapacityDamDeclarationSupplementRequestPermitted (declarationFiled
    necessaryInMinistersViewToAssessSafety : Prop) : Prop :=
  declarationFiled ∧ necessaryInMinistersViewToAssessSafety

/-- S-3.1.01 s. 31. Owner notification duty. -/
def damExistenceNoticeRequired (ownerOfCoveredDam : Prop) : Prop :=
  ownerOfCoveredDam

/-- S-3.1.01 s. 2.3. Tribunal contest deadline for a notified capacity classification. -/
def damCapacityClassificationContestTimely (daysAfterNotification : Nat)
    (byOwner beforeAdministrativeTribunalOfQuebec : Prop) : Prop :=
  byOwner ∧ beforeAdministrativeTribunalOfQuebec ∧ daysAfterNotification ≤ 30

end QuebecLaw.DamSafety.Provisions001To036
