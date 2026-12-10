namespace QuebecLaw.PublicEducation.Provisions401To450

/-- I-13.3, s. 221. -/
def generalEducationSubdivisionApplies (verifiedEditionApplicability : Prop) (vocationalTrainingOrAdultEducation : Prop) : Prop :=
  verifiedEditionApplicability ∧ (¬ vocationalTrainingOrAdultEducation)

/-- I-13.3, s. 221.1. -/
def schoolProjectAssuranceDutySatisfied
    (verifiedEditionApplicability : Prop) (eachSchoolHasEducationalProject schoolPowersRespected : Prop) : Prop :=
  verifiedEditionApplicability ∧ (eachSchoolHasEducationalProject ∧ schoolPowersRespected)

/-- I-13.3, s. 222. -/
def generalSchoolRegulationHumanitarianExemptionGate
    (verifiedEditionApplicability : Prop) (humanitarianReasonOrAvoidsSeriousHarm reasonedRequestByAuthorizedApplicant certificationRuleAffected appliedToMinister : Prop) : Prop :=
  verifiedEditionApplicability ∧ (humanitarianReasonOrAvoidsSeriousHarm ∧
    reasonedRequestByAuthorizedApplicant ∧ (certificationRuleAffected → appliedToMinister))

/-- I-13.3, s. 222.1. -/
def specialSupportStudentSubjectExemptionAvailable
    (verifiedEditionApplicability : Prop) (principalRequested parentsConsulted respectsCertificationRules qualifyingSpecialSupportNeed subjectOutsideProtectedCorePrograms : Prop) : Prop :=
  verifiedEditionApplicability ∧ (principalRequested ∧
    parentsConsulted ∧ respectsCertificationRules ∧ qualifyingSpecialSupportNeed ∧ subjectOutsideProtectedCorePrograms)

/-- I-13.3, s. 223. -/
def additionalOccupationalProgramAvailable
    (verifiedEditionApplicability : Prop) (professionOrOccupationProgram ministerAuthorized applicableConditionsMet : Prop) : Prop :=
  verifiedEditionApplicability ∧ (professionOrOccupationProgram ∧ ministerAuthorized ∧ applicableConditionsMet)

/-- I-13.3, s. 224. -/
def generalStudentAndSpecialServicesProgramDuty
    (verifiedEditionApplicability : Prop) (coveredStudentOrSpecialEducationService underEducationMinistersJurisdiction : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredStudentOrSpecialEducationService ∧ underEducationMinistersJurisdiction)

/-- I-13.3, s. 224.1. -/
def coveredPreschoolOrganizationDutySatisfied
    (verifiedEditionApplicability : Prop) (centreReferredToUnderSection4611 ministerialConditionsAndProceduresFollowed servicesAndSchoolEnrollmentOrganized studentParentsActivitiesOrServicesOrganized : Prop) : Prop :=
  verifiedEditionApplicability ∧ (centreReferredToUnderSection4611 → (ministerialConditionsAndProceduresFollowed ∧
    servicesAndSchoolEnrollmentOrganized ∧ studentParentsActivitiesOrServicesOrganized))

/-- I-13.3, s. 230. -/
def generalSchoolInstructionalMaterialsDutySatisfied
    (verifiedEditionApplicability : Prop) (ministerialProgramsUseOnlyApprovedMaterials freeSection7TextbooksAndInstructionalMaterials freeReferenceAndReadingMaterials : Prop) : Prop :=
  verifiedEditionApplicability ∧ (ministerialProgramsUseOnlyApprovedMaterials ∧
    freeSection7TextbooksAndInstructionalMaterials ∧ freeReferenceAndReadingMaterials)

/-- I-13.3, s. 231. -/
def generalSchoolInternalExaminationAuthority
    (verifiedEditionApplicability : Prop) (subjectDeterminedByCentre endOfElementaryCycleOrFirstSecondaryCycle : Prop) : Prop :=
  verifiedEditionApplicability ∧ (subjectDeterminedByCentre ∧ endOfElementaryCycleOrFirstSecondaryCycle)

/-- I-13.3, s. 232. -/
def generalSchoolExternalLearningRecognitionRequired
    (verifiedEditionApplicability : Prop) (learningAcquiredOutsideBasicSchoolRegulation ministerialRecognitionCriteriaSatisfied : Prop) : Prop :=
  verifiedEditionApplicability ∧ (learningAcquiredOutsideBasicSchoolRegulation ∧ ministerialRecognitionCriteriaSatisfied)

/-- I-13.3, s. 233. -/
def generalSchoolPromotionRulesCompliant
    (verifiedEditionApplicability : Prop) (rulesCoverBothEnumeratedPromotionTransitions complyWithBasicSchoolRegulation : Prop) : Prop :=
  verifiedEditionApplicability ∧ (rulesCoverBothEnumeratedPromotionTransitions ∧ complyWithBasicSchoolRegulation)

/-- I-13.3, s. 234. -/
def individualSpecialEducationServiceAdaptationRequired
    (verifiedEditionApplicability : Prop) (coveredStudent educationalNeedsAndAbilitiesEvaluated respectsSections222And2221 : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredStudent ∧ educationalNeedsAndAbilitiesEvaluated ∧ respectsSections222And2221)

/-- I-13.3, s. 235. -/
def regularClassSpecialEducationIntegrationCondition
    (verifiedEditionApplicability : Prop) (individualAssessmentSupportsLearningAndSocialIntegration excessiveConstraint significantlyUnderminesOtherStudentsRights : Prop) : Prop :=
  verifiedEditionApplicability ∧ (individualAssessmentSupportsLearningAndSocialIntegration ∧
    ¬ excessiveConstraint ∧ ¬ significantlyUnderminesOtherStudentsRights)

/-- I-13.3, s. 236. -/
def schoolServiceCentreDeterminedSchoolServiceOfferings
    (verifiedEditionApplicability : Prop) (centreDeterminedServicesForEachOfItsSchools : Prop) : Prop :=
  verifiedEditionApplicability ∧ (centreDeterminedServicesForEachOfItsSchools)

/-- I-13.3, s. 238. -/
def generalSchoolCalendarEstablishmentSatisfied
    (verifiedEditionApplicability : Prop) (calendarEstablishedForCentreSchools basicSchoolRegulationTakenIntoAccount : Prop) : Prop :=
  verifiedEditionApplicability ∧ (calendarEstablishedForCentreSchools ∧ basicSchoolRegulationTakenIntoAccount)

/-- I-13.3, s. 239. -/
def oversubscribedSchoolEnrolmentCriteriaProcedurallyCompliant
    (verifiedEditionApplicability : Prop) (parentsCommitteeConsulted criteriaAdoptedAndInForce criteriaSentToEachGoverningBoard : Prop) (daysBeforeRegistrationBegins : Nat) : Prop :=
  verifiedEditionApplicability ∧ (parentsCommitteeConsulted ∧
    criteriaAdoptedAndInForce ∧ criteriaSentToEachGoverningBoard ∧ 15 ≤ daysBeforeRegistrationBegins)

/-- I-13.3, s. 240. -/
def specialProjectPublicSchoolEstablishmentAvailable
    (verifiedEditionApplicability : Prop) (parentsGroupRequested parentsCommitteeConsulted ministerApproved nonReligiousProject ministerialTermsAndPeriodSatisfied : Prop) : Prop :=
  verifiedEditionApplicability ∧ (parentsGroupRequested ∧
    parentsCommitteeConsulted ∧ ministerApproved ∧ nonReligiousProject ∧ ministerialTermsAndPeriodSatisfied)

/-- I-13.3, s. 241.1. -/
def publicSchoolAgeExceptionAdmissionAvailable
    (verifiedEditionApplicability : Prop) (childBelowOrdinaryAdmissionAge humanitarianReasonOrAvoidsSeriousPrejudice reasonedParentRequest eligibleByMinisterRegulation qualifyingPreschoolOrElementaryAgeRoute : Prop) : Prop :=
  verifiedEditionApplicability ∧ (childBelowOrdinaryAdmissionAge ∧
    humanitarianReasonOrAvoidsSeriousPrejudice ∧ reasonedParentRequest ∧ eligibleByMinisterRegulation ∧ qualifyingPreschoolOrElementaryAgeRoute)

/-- I-13.3, s. 241.4. -/
def publicSchoolExceptionalAdmissionsReportTimely
    (verifiedEditionApplicability : Prop) (reportsCountsUnderSections9617And9618And2411 sentToMinisterByMarch31 : Prop) : Prop :=
  verifiedEditionApplicability ∧ (reportsCountsUnderSections9617And9618And2411 ∧ sentToMinisterByMarch31)

/-- I-13.3, s. 242. -/
def studentTransferOrExpulsionProcedureCompliant
    (verifiedEditionApplicability : Prop) (principalRequested justAndSufficientCause studentAndParentsGivenHearingOpportunity decisionMadePromptly : Prop) (daysSinceRequest : Nat) : Prop :=
  verifiedEditionApplicability ∧ (principalRequested ∧
    justAndSufficientCause ∧ studentAndParentsGivenHearingOpportunity ∧ decisionMadePromptly ∧ daysSinceRequest ≤ 10)

/-- I-13.3, s. 242. The centre notifies youth protection on expulsion and sends the
decision to the assigned regional ombudsman if expulsion was necessary to stop bullying or violence. -/
def studentExpulsionNotificationDutiesSatisfied
    (verifiedEditionApplicability expelled studentWasExpelledToStopBullyingOrViolence
      youthProtectionDirectorInformed decisionSentToAssignedRegionalOmbudsman : Prop) : Prop :=
  verifiedEditionApplicability ∧
    (expelled → (youthProtectionDirectorInformed ∧
      (studentWasExpelledToStopBullyingOrViolence → decisionSentToAssignedRegionalOmbudsman)))

/-- I-13.3, s. 243. -/
def generalSchoolSystemMinisterialEvaluationDutiesSatisfied
    (verifiedEditionApplicability : Prop) (participatedInMinisterialPeriodicEvaluation transmittedStudentResultsForEachMinisterialExam : Prop) : Prop :=
  verifiedEditionApplicability ∧ (participatedInMinisterialPeriodicEvaluation ∧ transmittedStudentResultsForEachMinisterialExam)

/-- I-13.3, s. 244. -/
def generalSchoolTeacherConsultationProcedureCompliant
    (verifiedEditionApplicability : Prop) (coveredStatutoryPower : Prop) (collectiveAgreementProcedureExists teachersConsultedUnderCollectiveProcedure teachersConsultedUnderCentreFallbackProcedure : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredStatutoryPower → ((collectiveAgreementProcedureExists ∧
    teachersConsultedUnderCollectiveProcedure) ∨ (¬ collectiveAgreementProcedureExists ∧ teachersConsultedUnderCentreFallbackProcedure)))

/-- I-13.3, s. 245. -/
def vocationalAdultEducationSubdivisionApplies (verifiedEditionApplicability : Prop) (vocationalTrainingOrAdultEducation : Prop) : Prop :=
  verifiedEditionApplicability ∧ (vocationalTrainingOrAdultEducation)

/-- I-13.3, s. 245.1. -/
def educationCentreProjectAssuranceSatisfied
    (verifiedEditionApplicability : Prop) (eachCentreAdoptedEducationalProject centrePowersRespected : Prop) : Prop :=
  verifiedEditionApplicability ∧ (eachCentreAdoptedEducationalProject ∧ centrePowersRespected)

/-- I-13.3, s. 246. -/
def vocationalAdultRegulationHumanitarianExemptionGate
    (verifiedEditionApplicability : Prop) (humanitarianReasonOrAvoidsSeriousHarm reasonedRequestByAuthorizedApplicant certificationRuleAffected appliedToMinister : Prop) : Prop :=
  verifiedEditionApplicability ∧ (humanitarianReasonOrAvoidsSeriousHarm ∧
    reasonedRequestByAuthorizedApplicant ∧ (certificationRuleAffected → appliedToMinister))

/-- I-13.3, s. 246.1. -/
def vocationalAdultAdditionalOccupationalProgramAvailable
    (verifiedEditionApplicability : Prop) (professionOrOccupationProgram ministerAuthorized applicableConditionsMet : Prop) : Prop :=
  verifiedEditionApplicability ∧ (professionOrOccupationProgram ∧ ministerAuthorized ∧ applicableConditionsMet)

/-- I-13.3, s. 247. -/
def vocationalAdultSupportServiceProgramsCompliant
    (verifiedEditionApplicability : Prop) (allBasicRegulationStudentAndPopularEducationServicesHavePrograms regulatoryObjectivesMet : Prop) : Prop :=
  verifiedEditionApplicability ∧ (allBasicRegulationStudentAndPopularEducationServicesHavePrograms ∧ regulatoryObjectivesMet)

/-- I-13.3, s. 249. -/
def vocationalAdultInternalExaminationAvailable
    (verifiedEditionApplicability : Prop) (noMinisterialExamInSubject creditsCompulsoryForSecondaryOrVocationalDiploma : Prop) : Prop :=
  verifiedEditionApplicability ∧ (noMinisterialExamInSubject ∧ creditsCompulsoryForSecondaryOrVocationalDiploma)

/-- I-13.3, s. 250. -/
def centreVocationalAdultLearningRecognitionRequired
    (verifiedEditionApplicability : Prop) (enrolledInVocationalOrAdultEducation scholasticOrExperientialLearningMeetsMinisterialCriteria : Prop) : Prop :=
  verifiedEditionApplicability ∧ (enrolledInVocationalOrAdultEducation ∧ scholasticOrExperientialLearningMeetsMinisterialCriteria)

/-- I-13.3, s. 251. -/
def centreDeterminedVocationalAdultServiceOfferings
    (verifiedEditionApplicability : Prop) (educationalServicesDeterminedForEachVocationalOrAdultCentre : Prop) : Prop :=
  verifiedEditionApplicability ∧ (educationalServicesDeterminedForEachVocationalOrAdultCentre)

/-- I-13.3, s. 252. -/
def vocationalAdultSchoolCalendarEstablishmentSatisfied
    (verifiedEditionApplicability : Prop) (calendarEstablishedForVocationalAndAdultCentres respectsBasicSchoolRegulation : Prop) : Prop :=
  verifiedEditionApplicability ∧ (calendarEstablishedForVocationalAndAdultCentres ∧ respectsBasicSchoolRegulation)

/-- I-13.3, s. 253. -/
def vocationalAdultMinisterialEvaluationDutiesSatisfied
    (verifiedEditionApplicability : Prop) (participatedInMinisterialPeriodicEvaluation transmittedStudentResultsForEachMinisterialExam : Prop) : Prop :=
  verifiedEditionApplicability ∧ (participatedInMinisterialPeriodicEvaluation ∧ transmittedStudentResultsForEachMinisterialExam)

/-- I-13.3, s. 254. -/
def vocationalAdultTeacherConsultationProcedureCompliant
    (verifiedEditionApplicability : Prop) (coveredSubdivisionFunction collectiveAgreementProcedureExists teachersConsultedUnderCollectiveProcedure teachersConsultedUnderCentreFallbackProcedure : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredSubdivisionFunction → ((collectiveAgreementProcedureExists ∧
    teachersConsultedUnderCollectiveProcedure) ∨ (¬ collectiveAgreementProcedureExists ∧ teachersConsultedUnderCentreFallbackProcedure)))

/-- I-13.3, s. 255. -/
def schoolCentreSupplementaryActivityAvailable
    (verifiedEditionApplicability : Prop) (activityFitsListedPurpose mainObjectCommercialEnterprise : Prop) : Prop :=
  verifiedEditionApplicability ∧ (activityFitsListedPurpose ∧ ¬ mainObjectCommercialEnterprise)

/-- I-13.3, s. 255.1. -/
def schoolCentreSupplementaryActivityManagementDelegationAvailable
    (verifiedEditionApplicability : Prop) (coveredSection255Activity workforceTrainingActivity managementEntrustedToEstablishedCommitteeOrDesignatedBody compliesWithCentreTerms : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredSection255Activity ∧
    ¬ workforceTrainingActivity ∧ managementEntrustedToEstablishedCommitteeOrDesignatedBody ∧ compliesWithCentreTerms)

/-- I-13.3, s. 256. -/
def schoolChildcareProvisionDuty
    (verifiedEditionApplicability : Prop) (governingBoardRequested preschoolOrElementaryStudents : Prop) : Prop :=
  verifiedEditionApplicability ∧ (governingBoardRequested ∧ preschoolOrElementaryStudents)

/-- I-13.3, s. 256. A requested childcare parents’ committee includes the provider, the
principal or representative, and three to five qualified parent representatives. -/
def schoolChildcareParentsCommitteeDutySatisfied
    (verifiedEditionApplicability childcareProvided parentsRequestedCommittee
      boardFormedCommittee providerAndPrincipalOrRepresentativeIncluded parentsDulyElected : Prop)
    (parentMembers : Nat) : Prop :=
  verifiedEditionApplicability ∧
    ((childcareProvided ∧ parentsRequestedCommittee) →
      (boardFormedCommittee ∧ providerAndPrincipalOrRepresentativeIncluded ∧ parentsDulyElected ∧
        3 ≤ parentMembers ∧ parentMembers ≤ 5))

/-- I-13.3, s. 257. -/
def accessPromotingSchoolServiceAvailable (verifiedEditionApplicability : Prop) (servicePromotesAccessToEducation : Prop) : Prop :=
  verifiedEditionApplicability ∧ (servicePromotesAccessToEducation)

/-- I-13.3, s. 258. -/
def schoolCentreServiceStaffingOrAgreementAuthority
    (verifiedEditionApplicability : Prop) (hiringOrAgreementForSection255To257Purpose : Prop) : Prop :=
  verifiedEditionApplicability ∧ (hiringOrAgreementForSection255To257Purpose)

/-- I-13.3, s. 258.0.1. -/
def schoolCentreEthicsCodeStatutoryRequirementsSatisfied
    (verifiedEditionApplicability : Prop) (adoptedInMinisterForm coversPersonnelAndPeopleWorkingWithOrContactingCoveredStudents expectedConductIncluded immediateSafetyThreatNoncomplianceReportingIncluded publishedOnlineAndOtherwiseAccessibleOnRequest : Prop) : Prop :=
  verifiedEditionApplicability ∧ (adoptedInMinisterForm ∧
    coversPersonnelAndPeopleWorkingWithOrContactingCoveredStudents ∧ expectedConductIncluded ∧ immediateSafetyThreatNoncomplianceReportingIncluded ∧ publishedOnlineAndOtherwiseAccessibleOnRequest)

end QuebecLaw.PublicEducation.Provisions401To450
