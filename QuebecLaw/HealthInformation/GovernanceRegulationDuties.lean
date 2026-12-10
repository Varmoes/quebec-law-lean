namespace QuebecLaw.HealthInformation.GovernanceRegulationDuties

/-- Section 1 and the temporary reading under section 18. -/
inductive TrainingRole where
  | staffOrPractisingProfessionalIncludingStudentOrTrainee
  | volunteerUnderProfessionalCode39point7Or39point8
  | employeeFromLicensedPlacementAgency
  | independentLabourUnderS4point2Section338point2
  | independentLabourUnder2023Chapter34Section668
  | other
  deriving DecidableEq

def trainingRoleCovered (onOrAfterDecember1_2024 : Prop) : TrainingRole → Prop
  | .staffOrPractisingProfessionalIncludingStudentOrTrainee
  | .volunteerUnderProfessionalCode39point7Or39point8
  | .employeeFromLicensedPlacementAgency
  | .independentLabourUnderS4point2Section338point2 => True
  | .independentLabourUnder2023Chapter34Section668 => onOrAfterDecember1_2024
  | .other => False

def entryTrainingComplies
    (verifiedApplicableVersion exercisesFunctionsInBody onOrAfterDecember1_2024
      receivedMinisterRecognizedTrainingAtEntry : Prop) (role : TrainingRole) : Prop :=
  verifiedApplicableVersion ∧ exercisesFunctionsInBody ∧
    trainingRoleCovered onOrAfterDecember1_2024 role → receivedMinisterRecognizedTrainingAtEntry

/-- Section 2. Annual refresher training covers the five named subjects. -/
structure RefresherTopics where
  rolesAndResponsibilities : Prop
  retentionDestructionAndAnonymization : Prop
  securityAndIncidentRiskMinimization : Prop
  confidentialityIncidentProcess : Prop
  safeTechnologyUse : Prop

def refresherTrainingComplies
    (verifiedApplicableVersion exercisesFunctionsInBody onOrAfterDecember1_2024 annualTraining :
      Prop) (role : TrainingRole) (topics : RefresherTopics) : Prop :=
  verifiedApplicableVersion ∧ exercisesFunctionsInBody ∧ trainingRoleCovered onOrAfterDecember1_2024 role →
    annualTraining ∧ topics.rolesAndResponsibilities ∧ topics.retentionDestructionAndAnonymization ∧
      topics.securityAndIncidentRiskMinimization ∧ topics.confidentialityIncidentProcess ∧
      topics.safeTechnologyUse

/-- Section 3. The body retains proof of each consent received under the Act. -/
def consentEvidenceDutyComplies (consentReceivedUnderActSection6 proofRetained : Prop) : Prop :=
  consentReceivedUnderActSection6 → proofRetained

/-- Section 4. Designation and the body's duty to ensure clear information about a restriction. -/
def restrictionInformationDutyComplies
    (personDesignatedFromStaffOrPractisingProfessionals qualifyingNoticeFiled
      potentialConsequencesAndRisksExplainedClearly : Prop) : Prop :=
  personDesignatedFromStaffOrPractisingProfessionals ∧
    (qualifyingNoticeFiled → potentialConsequencesAndRisksExplainedClearly)

/-- Section 4, second paragraph. French text uses a mandatory fallback when provider did not inform. -/
def restrictionFallbackDutyFrenchComplies
    (qualifyingNoticeFiled providerInformed designatedPersonOrDelegateContactedAndInformed : Prop) :
    Prop :=
  qualifyingNoticeFiled ∧ ¬ providerInformed → designatedPersonOrDelegateContactedAndInformed

/-- Section 4, second paragraph. English text describes contact and information as permitted. -/
def restrictionFallbackAvailableEnglish (qualifyingNoticeFiled providerInformed : Prop) : Prop :=
  qualifyingNoticeFiled ∧ ¬ providerInformed

/-- Section 5. Duty to take necessary measures preserving usability despite an incident. -/
def informationUsabilityDutyComplies (necessaryUsabilityMeasuresTaken : Prop) : Prop :=
  necessaryUsabilityMeasuresTaken

/-- Section 6, as temporarily read under section 19 before the Act's section 103 commences. -/
def annualGovernanceReviewComplies
    (annualReview categoriesAnalyzedAndRevisedIfRequired section103Commenced
      loggingComplianceAssessedAndRevisedIfRequired
      applicableLogsAndSection265RegisterAssessedAndRevisedIfRequired
      securityMeasuresAssessedAndRevisedIfRequired : Prop) : Prop :=
  annualReview ∧ categoriesAnalyzedAndRevisedIfRequired ∧
    (section103Commenced → loggingComplianceAssessedAndRevisedIfRequired) ∧
    (¬ section103Commenced → applicableLogsAndSection265RegisterAssessedAndRevisedIfRequired) ∧
    securityMeasuresAssessedAndRevisedIfRequired

/-- Section 7. Schedule II bodies have the annual minimum in place of monthly analysis. -/
def accessUseAndDisclosureReviewComplies
    (scheduleIIBody allCoveredUsesAndDisclosuresAnalyzed appropriateMeasuresIfNeeded
      analyzedAtLeastAnnually analyzedMonthly : Prop) : Prop :=
  allCoveredUsesAndDisclosuresAnalyzed ∧ appropriateMeasuresIfNeeded ∧
    (scheduleIIBody → analyzedAtLeastAnnually) ∧ (¬ scheduleIIBody → analyzedMonthly)

/-- Section 8. Governance committee duty for bodies outside Schedule II. -/
def governanceCommitteeDutyComplies
    (scheduleIIBody committeeEstablished supportsAndReportsToHighestAuthority
      privacyLeadIncluded section16DesigneeIncluded otherRequiredExpertiseIncluded : Prop) : Prop :=
  ¬ scheduleIIBody →
    committeeEstablished ∧ supportsAndReportsToHighestAuthority ∧ privacyLeadIncluded ∧
      section16DesigneeIncluded ∧ otherRequiredExpertiseIncluded

/-- Section 9. Integrity of records and uniform recording on the same medium. -/
def integrityAndUniformityComply (recordsKeptWithIntegrity informationOnSameMediumUniform : Prop) :
    Prop :=
  recordsKeptWithIntegrity ∧ informationOnSameMediumUniform

/-- Section 10. Continuous protection, including controlled access to premises. -/
def retentionSafeguardsComply (informationProtectedAtAllTimes premisesAccessControlled : Prop) :
    Prop :=
  informationProtectedAtAllTimes ∧ premisesAccessControlled

end QuebecLaw.HealthInformation.GovernanceRegulationDuties
