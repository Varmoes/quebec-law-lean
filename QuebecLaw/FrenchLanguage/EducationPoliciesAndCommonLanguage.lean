namespace QuebecLaw.FrenchLanguage

structure SharedEducationLanguagePolicyTopics where
  implementationFollowUpAndComplaints : Prop
  highestOfficerResponsibilities : Prop
  studentAndStaffConsultation : Prop
  givesCollegeInstructionInEnglish : Prop
  priorityMeasuresForEligibleStudentsWhereOversubscribed : Prop

def SharedEducationLanguagePolicyTopics.satisfied (topics : SharedEducationLanguagePolicyTopics) :
    Prop :=
  topics.implementationFollowUpAndComplaints ∧ topics.highestOfficerResponsibilities ∧
    topics.studentAndStaffConsultation ∧
    (topics.givesCollegeInstructionInEnglish → topics.priorityMeasuresForEligibleStudentsWhereOversubscribed)

def section88_2_frenchInstitutionOrGovernmentBodyPolicy
    (shared : SharedEducationLanguagePolicyTopics) (instructionMaterialsAndAssessmentLanguage
    officialAndOtherAdministrativeCommunications frenchQualityAndProficiencyOfStudentsAndStaff
    workplaceLanguage otherLanguageConditionsLawfulAndAvoidSystematicUse : Prop) : Prop :=
  shared.satisfied ∧ instructionMaterialsAndAssessmentLanguage ∧
    officialAndOtherAdministrativeCommunications ∧ frenchQualityAndProficiencyOfStudentsAndStaff ∧
    workplaceLanguage ∧ otherLanguageConditionsLawfulAndAvoidSystematicUse

def section88_3_englishInstitutionPolicy (shared : SharedEducationLanguagePolicyTopics)
    (graduateFrenchAndTerminologyForQuebecDomiciledStudents writtenCommunicationsWithQuebecEntities
      frenchAsSecondLanguage officialLanguageServices : Prop) : Prop :=
  shared.satisfied ∧ graduateFrenchAndTerminologyForQuebecDomiciledStudents ∧
    writtenCommunicationsWithQuebecEntities ∧ frenchAsSecondLanguage ∧ officialLanguageServices

def section88_4_transmittalAndReview (governmentBody sentToInstitutingActsResponsibleMinister
    sentToHigherEducationMinister forwardedToFrenchLanguageMinister reviewedAndComplianceOrCorrectionNoticeGiven :
    Prop) : Prop :=
  (governmentBody → sentToInstitutingActsResponsibleMinister) ∧
    (¬ governmentBody → sentToHigherEducationMinister) ∧ forwardedToFrenchLanguageMinister ∧
    reviewedAndComplianceOrCorrectionNoticeGiven

def section88_5_policyDissemination (sharedWithStaffAndStudents postedToWebsite : Prop) : Prop :=
  sharedWithStaffAndStudents ∧ postedToWebsite

def section88_6_policyReporting (reportSentEveryThreeYears ministerRequestedInformation
    requestedInformationSent : Prop) : Prop :=
  reportSentEveryThreeYears ∧ (ministerRequestedInformation → requestedInformationSent)

def section88_7_policyReview (reviewedAtLeastEveryTenYears noAmendmentAfterReview ministerNotified :
    Prop) : Prop :=
  reviewedAtLeastEveryTenYears ∧ (noAmendmentAfterReview → ministerNotified)

def section88_8_participationInReviewAndReport (staffAndStudentsInvolvedInReport
    staffAndStudentsInvolvedInReview adaptedConsultationMechanismsApplied : Prop) : Prop :=
  staffAndStudentsInvolvedInReport ∧ staffAndStudentsInvolvedInReview ∧ adaptedConsultationMechanismsApplied

inductive FrenchCommonLanguageRole where
  | newcomerWelcomeAndIntegration | interculturalCommunicationAndPublicLife
  | distinctCultureParticipation

def section88_9_frenchHasListedCommonLanguageRole (_role : FrenchCommonLanguageRole) : Prop := True

def section88_10_immigrationPolicyRequirement (consistentWithFrenchAsCommonLanguageObjective : Prop) :
    Prop := consistentWithFrenchAsCommonLanguageObjective

def section88_11_invitationToLearnFrench (quebecDomiciled unableToCommunicateInFrench : Prop) : Prop :=
  quebecDomiciled ∧ unableToCommunicateInFrench

def section88_12_francisationQuebecServiceDuty (quebecDomiciled notSubjectToCompulsorySchool
    providesFrenchServicesForCommonLanguageSkillsAndCulturalConnection : Prop) : Prop :=
  (quebecDomiciled ∧ notSubjectToCompulsorySchool) →
    providesFrenchServicesForCommonLanguageSkillsAndCulturalConnection

def section88_12_workersIncluded (unableToCommunicateInFrench employedAtSection149Enterprise : Prop)
    (employeeCount : Nat) : Prop :=
  unableToCommunicateInFrench ∧ (employedAtSection149Enterprise ∨ employeeCount < 5)

def section88_13_frenchInstructionInEnglishEducationDuty
    (quebecDomiciledStudentReceivesCoveredEnglishInstruction responsibleActorTakesReasonableMeans
      instructionDesignedForCommonLanguageSkillsAcrossAllLevels : Prop) : Prop :=
  quebecDomiciledStudentReceivesCoveredEnglishInstruction →
    responsibleActorTakesReasonableMeans ∧ instructionDesignedForCommonLanguageSkillsAcrossAllLevels

def section88_14_governmentMeasures (promotesUniversalUseAndLearning promotesVitalityAndPreservation :
    Prop) : Prop :=
  promotesUniversalUseAndLearning ∧ promotesVitalityAndPreservation

def section88_15_interpretationRespectsProtectiveLanguageRights
    (respectsRightsConferredToProtectFrench : Prop) : Prop := respectsRightsConferredToProtectFrench

def section88_16_provisionsPrevail
    (provisionInTitleOneOrTitleTwoChapterFourOrFive contraryActSubsequentToJune1Of2022
      laterActExpresslyAppliesDespiteCharter : Prop) : Prop :=
  provisionInTitleOneOrTitleTwoChapterFourOrFive ∧ contraryActSubsequentToJune1Of2022 ∧
    ¬ laterActExpresslyAppliesDespiteCharter

end QuebecLaw.FrenchLanguage
