namespace QuebecLaw.PublicHealth.Provisions001To048

/-- Verify the archived version and applicable transition rules before application. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

/-- S-2.2, s. 1. Models protection and improvements as paired statutory objectives. -/
def publicHealthObject (law : Applicability)
    (protectsPopulationHealth fostersMaintenanceAndImprovement : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (protectsPopulationHealth ∧ fostersMaintenanceAndImprovement)

/-- S-2.2, s. 2. Recognizes the statutory institutional authority classes. -/
def publicHealthAuthority (law : Applicability)
    (healthMinister nationalDirectorUnderM192 regionalDirectorUnderG1021 regionalDirectorUnderS42 regionalDirectorUnderS5 : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (healthMinister ∨ nationalDirectorUnderM192 ∨ regionalDirectorUnderG1021 ∨ regionalDirectorUnderS42 ∨ regionalDirectorUnderS5)

/-- S-2.2, s. 3. Models the prevention and health determinants purposes. -/
def preventionAndCoordinationPurpose (law : Applicability)
    (preventionOfPopulationHealthProblems promotesHealthDeterminants : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (preventionOfPopulationHealthProblems ∧ promotesHealthDeterminants)

/-- S-2.2, s. 4. Models the paired subjects of ongoing surveillance. -/
def populationSurveillancePurpose (law : Applicability)
    (monitorsPopulationHealth monitorsDeterminants : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (monitorsPopulationHealth ∧ monitorsDeterminants)

/-- S-2.2, s. 5. Models the collective-benefit condition on individual-focused action. -/
def collectiveHealthActionGate (law : Applicability)
    (focusesOnIndividual benefitsCommunity benefitsGroup : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (focusesOnIndividual → benefitsCommunity ∨ benefitsGroup)

/-- S-2.2, s. 6. Models three State actor classes bound by the Act. -/
def stateActorsBound (law : Applicability)
    (government governmentDepartment stateMandatary : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (government ∨ governmentDepartment ∨ stateMandatary)

/-- S-2.2, s. 7. Models four ministerial duties for the national programme. -/
def nationalProgramMinisterialDuties (law : Applicability)
    (developedNationalProgram establishesQualityNorms assessesOutcomes updatesRegularly : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (developedNationalProgram ∧ establishesQualityNorms ∧ assessesOutcomes ∧ updatesRegularly)

/-- S-2.2, s. 8. Models two required subject areas for programme orientations, objectives and priorities. -/
def nationalProgramMandatoryScope (law : Applicability)
    (addressesSurveillance addressesPrevention : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (addressesSurveillance ∧ addressesPrevention)

/-- S-2.2, s. 9. Models two permitted programme components. -/
def nationalProgramOptionalComponents (law : Applicability)
    (specifiesActionsOrServices identifiesExpectedOutcomes : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (specifiesActionsOrServices ∨ identifiesExpectedOutcomes)

/-- S-2.2, s. 10. Models selected institutional reporting requirements. -/
def populationReportParameters (law : Applicability)
    (parametersSetByNationalProgram coordinatedMinisterAndDirectors reportsMadePublic : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (parametersSetByNationalProgram ∧ coordinatedMinisterAndDirectors ∧ reportsMadePublic)

/-- S-2.2, s. 11. Models collaboration and substantive constraints on the regional plan. -/
def regionalPlanDevelopment (law : Applicability)
    (collaboratedWithRegionalCommunityCentres consistentWithNationalProgram accountsForRegionalPopulation : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (collaboratedWithRegionalCommunityCentres ∧ consistentWithNationalProgram ∧ accountsForRegionalPopulation)

/-- S-2.2, s. 12. Models the duty to include a resource mobilization plan. -/
def regionalResourceMobilizationPlan (law : Applicability)
    (regionalPlanIncludesInstitutionalResourceMobilization : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (regionalPlanIncludesInstitutionalResourceMobilization)

/-- S-2.2, s. 13. Models two required aspects of regional planning. -/
def regionalPlanResponsibilities (law : Applicability)
    (accountsForCareOfferedByLocalPhysicians identifiesInstitutionalResponsibilities : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (accountsForCareOfferedByLocalPhysicians ∧ identifiesInstitutionalResponsibilities)

/-- S-2.2, s. 15. Models sequencing of director consultation and implementation. -/
def preImplementationConsultation (law : Applicability)
    (consultedAffectedResourcesBeforeImplementation : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (consultedAffectedResourcesBeforeImplementation)

/-- S-2.2, s. 16. Models common reporting and evaluation requirements for programmes and regional plans. -/
def publicHealthPlanEvaluationFramework (law : Applicability)
    (reportingMechanisms outcomeAssessmentFramework : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (reportingMechanisms ∧ outcomeAssessmentFramework)

/-- S-2.2, s. 17. Models the prior deposit duty of the director. -/
def regionalPlanDeposit (law : Applicability)
    (depositedWithMinisterBeforeImplementation : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (depositedWithMinisterBeforeImplementation)

/-- S-2.2, s. 18. Models responsibility for coordination of the network and national institute. -/
def networkInstituteCoordination (law : Applicability)
    (ministerCoordinatesNetworkAndNationalInstitute : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (ministerCoordinatesNetworkAndNationalInstitute)

/-- S-2.2, s. 33. Models two surveillance objectives. -/
def populationSurveillanceSelectedObjectives (law : Applicability)
    (obtainsOverallPopulationPicture monitorsTrends : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (obtainsOverallPopulationPicture ∧ monitorsTrends)

/-- S-2.2, s. 34. Models direct authority and Institut authority under ministerial mandate. -/
def populationSurveillanceInstitutionalAuthority (law : Applicability)
    (minister publicHealthDirector instituteWithMinisterialMandate : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (minister ∨ publicHealthDirector ∨ instituteWithMinisterialMandate)

/-- S-2.2, s. 35. Models selected plan content requirements for each authority. -/
def surveillancePlanContent (law : Applicability)
    (specifiesPurposeAndObjects identifiesNecessaryInformation : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (specifiesPurposeAndObjects ∧ identifiesNecessaryInformation)

/-- S-2.2, s. 36. Models ethics submission and the triggers for sending the opinion to the privacy Commission. -/
def surveillancePlanEthicsAndPrivacy (law : Applicability)
    (submittedToEthicsCommittee qualifyingAgreementSentToCommission commissionExaminesMandate opinionForwarded : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (submittedToEthicsCommittee ∧ ((qualifyingAgreementSentToCommission ∨ commissionExaminesMandate) → opinionForwarded))

/-- S-2.2, s. 37. Models the periodic plan re-evaluation duty. -/
def surveillancePlanReevaluation (law : Applicability)
    (periodicallyReevaluatesRetentionOrChangeOfEachPlan : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (periodicallyReevaluatesRetentionOrChangeOfEachPlan)

/-- S-2.2, s. 38. Models requesting authority, recipient classes and necessity for a surveillance plan. -/
def surveillanceInformationDemandGate (law : Applicability)
    (ministerOrDirector physician department body neededForPlan : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (ministerOrDirector ∧ (physician ∨ department ∨ body) ∧ neededForPlan)

/-- S-2.2, s. 38.1. Models the source and necessity conditions for a use-limiting agreement. -/
def surveillanceUseLimitationAgreementGate (law : Applicability)
    (ministerOrDirector informationNecessaryForPlan governmentDepartment otherBody healthSocialServicesBody : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (ministerOrDirector ∧ informationNecessaryForPlan ∧ (governmentDepartment ∨ otherBody ∧ ¬ healthSocialServicesBody))

/-- S-2.2, s. 39. Models institutional survey frequency and purpose. -/
def recurringSurveyPurpose (law : Applicability)
    (periodic gathersNecessaryRecurrentInformation : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (periodic ∧ gathersNecessaryRecurrentInformation)

/-- S-2.2, s. 40. Models alternative pathways for ministerial surveys or information acquisition. -/
def ministerSurveyAlternatives (law : Applicability)
    (conductsSurvey ensuresOtherSurveyDataTransmittedToMinisterOrAvailableToDirectors : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (conductsSurvey ∨ ensuresOtherSurveyDataTransmittedToMinisterOrAvailableToDirectors)

/-- S-2.2, s. 41. Models ministerial duty to set objectives after consulting public health directors. -/
def nationalSurveyObjectiveSetting (law : Applicability)
    (ministerChoosesNationalSurvey consultedDirectors objectivesSet : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (ministerChoosesNationalSurvey → consultedDirectors ∧ objectivesSet)

/-- S-2.2, s. 42. Models national survey assignee and objective constraint. -/
def nationalSurveyInstitution (law : Applicability)
    (entrustedToInstitutStatistique conformsToMinisterObjectives : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (entrustedToInstitutStatistique ∧ conformsToMinisterObjectives)

/-- S-2.2, s. 43. Models prior ethics submission or the ministerial exemption for a national survey reviewed by the statistics institute ethics committee. -/
def surveyEthicsOpinion (law : Applicability)
    (submittedForEthicsOpinion nationalSurvey reviewedByStatisticsInstituteEthicsCommittee ministerGrantedExemption : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (submittedForEthicsOpinion ∨ nationalSurvey ∧ reviewedByStatisticsInstituteEthicsCommittee ∧ ministerGrantedExemption)

/-- S-2.2, s. 44. Models ministerial establishment, maintenance and event scope. -/
def vitalStatisticsSystem (law : Applicability)
    (systemEstablished systemMaintained coversBirthsStillbirthsAndDeaths : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (systemEstablished ∧ systemMaintained ∧ coversBirthsStillbirthsAndDeaths)

/-- S-2.2, s. 45. Models role and fallback for completing the birth certificate. -/
def birthCertificateSigner (law : Applicability)
    (physician midwife physicianOrMidwifePresent assistedWithBirth : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (physician ∨ midwife ∨ ¬ physicianOrMidwifePresent ∧ assistedWithBirth)

/-- S-2.2, s. 46. Models the institutional route for ensuring completion by a physician or nurse. -/
def institutionDeathCertificateGate (law : Applicability)
    (inFacilityMaintainedByInstitution certificateByPhysician certificateByNurse : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (inFacilityMaintainedByInstitution → certificateByPhysician ∨ certificateByNurse)

/-- S-2.2, s. 47. Models scope and actor of discretionary health-information systems. -/
def otherSurveillanceSystems (law : Applicability)
    (ministerEstablishesOrMaintains systemForStatutoryPopulationHealthInformation : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (ministerEstablishesOrMaintains ∧ systemForStatutoryPopulationHealthInformation)

end QuebecLaw.PublicHealth.Provisions001To048
