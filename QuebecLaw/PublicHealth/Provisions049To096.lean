import Std

namespace QuebecLaw.PublicHealth.Provisions049To096

/-- Applicability is independently established for the event and legal text. -/
structure Applicability where
  verifiedTextForEvent : Prop
  verifiedTemporalScope : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.verifiedTextForEvent ∧ a.verifiedTemporalScope

/-- Section 48. Sections 45–47 materials must be transmitted to Minister according to regulation. -/
def ministerialTransmissionRegulatoryGate (a : Applicability) (coveredCertificateDataOrInformation transmittedToMinister inAccordanceWithRegulation : Prop) : Prop :=
  a.verified ∧ (coveredCertificateDataOrInformation ∧ transmittedToMinister ∧ inAccordanceWithRegulation)

/-- Section 49. Ordinary consent rules for recording and third-party access under preventive registry regulations. -/
def preventiveRegistryRegulationConsent (a : Applicability) (clinicalPreventiveCare populationHealthProtection consentRequiredForRecording consentRequiredForAccess : Prop) : Prop :=
  a.verified ∧ ((clinicalPreventiveCare ∨ populationHealthProtection) ∧ consentRequiredForRecording ∧ consentRequiredForAccess)

/-- Section 50. Commission reviews draft and unfavourable opinion requires Government approval. -/
def registryRegulationExternalReview (a : Applicability) (draftSubmittedToCommission commissionOpinionUnfavourable governmentApproved : Prop) : Prop :=
  a.verified ∧ (draftSubmittedToCommission ∧ (¬ commissionOpinionUnfavourable ∨ governmentApproved))

/-- Section 51. Applicable professional’s recording duty starts when regulation takes effect. -/
def inForceRegistryRecordingDuty (a : Applicability) (regulationUnder49Effective coveredHealthProfessional informationSpecifiedByRegulation : Prop) : Prop :=
  a.verified ∧ (regulationUnder49Effective ∧ coveredHealthProfessional ∧ informationSpecifiedByRegulation)

/-- Section 51.1. Regulated disclosure for identifying threats across two or more regions must ensure anonymity. -/
def multiRegionalThreatInformationRule (a : Applicability) (regions : Nat) (realOrApprehendedThreat informationSentAnonymously : Prop) : Prop :=
  a.verified ∧ (2 ≤ regions ∧ realOrApprehendedThreat ∧ informationSentAnonymously)

/-- Section 52. Minister manages directly or delegates to specified bodies. -/
def healthInformationOperationsManager (a : Applicability) (managedByMinister entrustedToRAMQ entrustedToStatutorilyListedBody : Prop) : Prop :=
  a.verified ∧ (managedByMinister ∨ entrustedToRAMQ ∨ entrustedToStatutorilyListedBody)

/-- Section 52.1. Delegated data management requires written agreement. -/
def healthInformationOperationsManagementAgreement (a : Applicability) (entrustedToExternalOperationsManager writtenAgreementWithManager : Prop) : Prop :=
  a.verified ∧ (entrustedToExternalOperationsManager ∧ writtenAgreementWithManager)

/-- Section 53. Public awareness authority limited to statutory actors, intervention level and purpose. -/
def publicPreventionInformationPower (a : Applicability) (minister publicHealthDirector communityServiceCentreInstitution appropriateLevelOfIntervention qualifyingPreventionPurpose : Prop) : Prop :=
  a.verified ∧ ((minister ∨ publicHealthDirector ∨ communityServiceCentreInstitution) ∧ appropriateLevelOfIntervention ∧ qualifyingPreventionPurpose)

/-- Section 54. Minister must be consulted on development of measures with potential significant effect on population health. -/
def ministerialConsultationOnHealthImpact (a : Applicability) (developingLegislativeOrRegulatoryMeasure couldSignificantlyAffectPopulationHealth : Prop) : Prop :=
  a.verified ∧ (developingLegislativeOrRegulatoryMeasure ∧ couldSignificantlyAffectPopulationHealth)

/-- Section 55. Director may formally seek assistance subject to prior notification to national director when Government authority involved. -/
def publicHealthDirectorRequestsCooperation (a : Applicability) (actualOrApprehendedRegionalHighAvoidableHealthRisk directorBelievesEffectiveSolutionsExist authorityInterventionAppearsUseful governmentDepartmentOrBody nationalPublicHealthDirectorNotifiedFirst : Prop) : Prop :=
  a.verified ∧ (actualOrApprehendedRegionalHighAvoidableHealthRisk ∧ directorBelievesEffectiveSolutionsExist ∧ authorityInterventionAppearsUseful ∧ (¬ governmentDepartmentOrBody ∨ nationalPublicHealthDirectorNotifiedFirst))

/-- Section 56. Minister may exercise section 55 power in collaboration with relevant directors. -/
def ministerExercisesDirectorCoordinationPower (a : Applicability) (ministerChoosesToExercise55 collaboratesWithConcernedPublicHealthDirectors : Prop) : Prop :=
  a.verified ∧ (ministerChoosesToExercise55 ∧ collaboratesWithConcernedPublicHealthDirectors)

/-- Section 57. Plant owner must monitor compliance with prescribed fluoride standard. -/
def fluoridationQualityComplianceDuty (a : Applicability) (waterTreatmentPlantOwner plantFluoridatesWaterSupplied : Prop) : Prop :=
  a.verified ∧ (waterTreatmentPlantOwner ∧ plantFluoridatesWaterSupplied)

/-- Section 58. Minister may set regulatory standards for quality monitoring. -/
def fluoridationMonitoringRegulatoryAuthority (a : Applicability) (ministerialRegulation addressesQualityMonitoringOfDrinkingWaterFluoridation : Prop) : Prop :=
  a.verified ∧ (ministerialRegulation ∧ addressesQualityMonitoringOfDrinkingWaterFluoridation)

/-- Section 59. National program must include actions promoting water fluoridation. -/
def publicHealthProgramFluoridationMandate (a : Applicability) (nationalPublicHealthProgram includesActionsEncouragingWaterFluoridation : Prop) : Prop :=
  a.verified ∧ (nationalPublicHealthProgram ∧ includesActionsEncouragingWaterFluoridation)

/-- Section 60. Minister may subsidize owners who apply for specified expenses. -/
def waterPlantSubsidyDiscretion (a : Applicability) (eligiblePlantOwner appliesToMinister coveredCostPurpose ministerFindsSubsidyAppropriate : Prop) : Prop :=
  a.verified ∧ (eligiblePlantOwner ∧ appliesToMinister ∧ coveredCostPurpose ∧ ministerFindsSubsidyAppropriate)

/-- Section 61. Record vaccinations in Québec and out-of-province vaccinations reported to and validated by health professionals. -/
def vaccinationRegistryGeographicScope (a : Applicability) (vaccinationOccurredQuebec outsideQuebec reportedToHealthProfessional validatedByHealthProfessional : Prop) : Prop :=
  a.verified ∧ (vaccinationOccurredQuebec ∨ (outsideQuebec ∧ reportedToHealthProfessional ∧ validatedByHealthProfessional))

/-- Section 61.1. Operations managed by Minister or a section 52 body. -/
def vaccinationRegistryManagerAuthority (a : Applicability) (managedByMinister managedByBodyUnder52 : Prop) : Prop :=
  a.verified ∧ (managedByMinister ∨ managedByBodyUnder52)

/-- Section 61.2. Delegating registry operations requires written agreement. -/
def vaccinationRegistryManagementAgreement (a : Applicability) (ministerDelegatesVaccinationRegistryOperations writtenAgreementWithManager : Prop) : Prop :=
  a.verified ∧ (ministerDelegatesVaccinationRegistryOperations ∧ writtenAgreementWithManager)

/-- Section 61.3. Regulation may require listed authorities to handle information on Minister’s behalf. -/
def regionalRegistryMinisterialDelegation (a : Applicability) (regulationSpecifiesRegionOrArea regionalActorIsListed bodyActsInMinistersName : Prop) : Prop :=
  a.verified ∧ (regulationSpecifiesRegionOrArea ∧ regionalActorIsListed ∧ bodyActsInMinistersName)

/-- Section 63. Minister informs public of registry purpose and operation. -/
def vaccinationRegistryPublicInformationDuty (a : Applicability) (informsPublicOfRegistryPurpose informsPublicHowRegistryWorks : Prop) : Prop :=
  a.verified ∧ (informsPublicOfRegistryPurpose ∧ informsPublicHowRegistryWorks)

/-- Section 64. Prescribed vaccination information released to operations manager for registration. -/
def vaccinationRegistryTransmissionGate (a : Applicability) (requiredInformationOnVaccination sentToRegistryManager forRegistration compliesWithPrescribedConditions : Prop) : Prop :=
  a.verified ∧ (requiredInformationOnVaccination ∧ sentToRegistryManager ∧ forRegistration ∧ compliesWithPrescribedConditions)

/-- Section 65. Permits vaccinator access for pre-vaccination verification. -/
def vaccinatorHistoryDisclosureGate (a : Applicability) (recipientIsVaccinator purposeIsHistoryVerification beforeVaccination : Prop) : Prop :=
  a.verified ∧ (recipientIsVaccinator ∧ purposeIsHistoryVerification ∧ beforeVaccination)

/-- Section 69. Professional reporting trigger requires an unusual manifestation and suspected link in vaccinated person or contact. -/
def unusualClinicalManifestationNotificationGate (a : Applicability) (healthProfessionalCanDiagnoseOrAssess observesUnusualClinicalManifestation inVaccinatedPersonOrContact temporalAssociationWithVaccination professionalSuspectsLink : Prop) : Prop :=
  a.verified ∧ (healthProfessionalCanDiagnoseOrAssess ∧ observesUnusualClinicalManifestation ∧ inVaccinatedPersonOrContact ∧ temporalAssociationWithVaccination ∧ professionalSuspectsLink)

/-- Section 70. Definition includes serious permanent injury or death. -/
def compensableBodilyInjuryMeaning (a : Applicability) (seriousPermanentPhysicalInjury seriousPermanentMentalInjury death : Prop) : Prop :=
  a.verified ∧ (seriousPermanentPhysicalInjury ∨ seriousPermanentMentalInjury ∨ death)

/-- Section 71. Minister compensates qualifying bodily injury regardless of responsibility. -/
def noFaultVaccinationInjuryCompensation (a : Applicability) (victim bodilyInjuryCausedByVaccination administeredInQuebec voluntaryAgainstListedDisease imposedUnder123 : Prop) : Prop :=
  a.verified ∧ (victim ∧ bodilyInjuryCausedByVaccination ∧ administeredInQuebec ∧ (voluntaryAgainstListedDisease ∨ imposedUnder123))

/-- Section 72. Apply compensation computation rules with necessary adaptations. -/
def automobileInsuranceCompensationRulesApply (a : Applicability) (compensationUnder71 computationRuleFromAutomobileInsuranceActOrRegulations : Prop) : Prop :=
  a.verified ∧ (compensationUnder71 ∧ computationRuleFromAutomobileInsuranceActOrRegulations)

/-- Section 73. Ordinary three-year prescription runs from vaccination, with separate death and gradual-injury rules. -/
def ordinaryCompensationPrescriptionYears (a : Applicability) (years : Nat) (deathBenefit graduallyApparentInjury : Prop) : Prop :=
  a.verified ∧ (¬ deathBenefit ∧ ¬ graduallyApparentInjury ∧ years = 3)

/-- Section 74. Victim retains civil action against liable person. -/
def vaccinationInjuryCivilProceedings (a : Applicability) (victim defendantLiableForInjury : Prop) : Prop :=
  a.verified ∧ (victim ∧ defendantLiableForInjury)

/-- Section 75. Subrogation limited to compensation paid or pension capital, independently verified. -/
def ministerCompensationSubrogationLimit (a : Applicability) (statutoryCompensationCapital claimedSubrogation : Nat) (personLiableForBodilyInjury : Prop) : Prop :=
  a.verified ∧ (personLiableForBodilyInjury ∧ claimedSubrogation ≤ statutoryCompensationCapital)

/-- Section 76. Contestation within sixty days of notification. -/
def vaccinationCompensationContestDeadline (a : Applicability) (noticeDay contestDay : Nat) (aggrievedClaimant decisionUnder71Or72 : Prop) : Prop :=
  a.verified ∧ (aggrievedClaimant ∧ decisionUnder71Or72 ∧ noticeDay ≤ contestDay ∧ contestDay ≤ noticeDay + 60)

/-- Section 77. Tribunal proceeding does not suspend pension payments. -/
def tribunalProceedingDoesNotSuspendPension (a : Applicability) (proceedingBeforeAdministrativeTribunal compensationPaidAsPension : Prop) : Prop :=
  a.verified ∧ (proceedingBeforeAdministrativeTribunal ∧ compensationPaidAsPension)

/-- Section 78. Necessary funds come from Consolidated Revenue Fund. -/
def consolidatedRevenueVaccinationFunding (a : Applicability) (necessaryForCompensationDivision : Prop) : Prop :=
  a.verified ∧ (necessaryForCompensationDivision)

/-- Section 79. Minister establishes regulated list and regional reporting route. -/
def reportableConditionsRegulation (a : Applicability) (ministerEstablishesListByRegulation reportToRegionalPublicHealthDirector : Prop) : Prop :=
  a.verified ∧ (ministerEstablishesListByRegulation ∧ reportToRegionalPublicHealthDirector)

/-- Section 80. Limit listing to medically recognized threats requiring vigilance or epidemiological investigation. -/
def reportableListQualification (a : Applicability) (medicallyRecognizedPopulationHealthThreat requiresPublicHealthVigilance requiresEpidemiologicalInvestigation : Prop) : Prop :=
  a.verified ∧ (medicallyRecognizedPopulationHealthThreat ∧ (requiresPublicHealthVigilance ∨ requiresEpidemiologicalInvestigation))

/-- Section 81. Report includes name/address and meets regulatory content, form and time. -/
def requiredReportIdentityAndTimeliness (a : Applicability) (reportNamesPerson reportProvidesAddress compliesWithPrescribedFormContentAndTime : Prop) : Prop :=
  a.verified ∧ (reportNamesPerson ∧ reportProvidesAddress ∧ compliesWithPrescribedFormContentAndTime)

/-- Section 82. Health professional required to report in applicable cases. -/
def reportDutyHealthProfessionalBranch (a : Applicability) (healthProfessionalAuthorizedToDiagnoseOrAssess observesListedCondition observesCharacteristicManifestations caseCoveredByRegulation : Prop) : Prop :=
  a.verified ∧ (healthProfessionalAuthorizedToDiagnoseOrAssess ∧ (observesListedCondition ∨ observesCharacteristicManifestations) ∧ caseCoveredByRegulation)

/-- Section 83. Legal prerequisites for mandatory-treatment listing based on verified medical findings. -/
def requiredTreatmentListQualification (a : Applicability) (medicallyRecognizedSeriousPopulationThreat effectiveTreatmentAvailableThatEndsContagion : Prop) : Prop :=
  a.verified ∧ (medicallyRecognizedSeriousPopulationThreat ∧ effectiveTreatmentAvailableThatEndsContagion)

/-- Section 84. Covered professional must promptly ensure necessary care or referral. -/
def professionalPromptCareOrReferralDuty (a : Applicability) (authorizedToDiagnoseOrAssess observesLikelyStatutorilyCoveredCondition takesPromptMeasuresOrRefersToCapableInstitution : Prop) : Prop :=
  a.verified ∧ (authorizedToDiagnoseOrAssess ∧ observesLikelyStatutorilyCoveredCondition ∧ takesPromptMeasuresOrRefersToCapableInstitution)

/-- Section 85. Resource-capable institution must admit qualifying person urgently. -/
def institutionUrgentAdmissionGate (a : Applicability) (regulatedCondition presentOrLikelyDiseaseOrInfection institutionHasRequiredResources : Prop) : Prop :=
  a.verified ∧ (regulatedCondition ∧ presentOrLikelyDiseaseOrInfection ∧ institutionHasRequiredResources)

/-- Section 86. Notify regional director promptly when likely affected person refuses or neglects examination. -/
def requiredExaminationRefusalNotification (a : Applicability) (professionalAuthorizedToDiagnoseOrAssess personLikelyHasCoveredCondition refusingOrNeglectingExamination : Prop) : Prop :=
  a.verified ∧ (professionalAuthorizedToDiagnoseOrAssess ∧ personLikelyHasCoveredCondition ∧ refusingOrNeglectingExamination)

/-- Section 87. Director investigates and may apply to court on refusal. -/
def regionalDirectorInquiryAndCourtApplication (a : Applicability) (directorReceived86Notice directorInvestigated examinationOrTreatmentRefused : Prop) : Prop :=
  a.verified ∧ (directorReceived86Notice ∧ directorInvestigated ∧ examinationOrTreatmentRefused)

/-- Section 88. Court may order examination and required treatment on reasonable grounds. -/
def courtHealthProtectionOrderGate (a : Applicability) (courtOfQuebecJudge reasonableGroundsPopulationHealthProtectionWarrantsOrder : Prop) : Prop :=
  a.verified ∧ (courtOfQuebecJudge ∧ reasonableGroundsPopulationHealthProtectionWarrantsOrder)

/-- Section 89. Regulatory isolation may be prescribed up to thirty days within statutory conditions. -/
def regulatoryIsolationMaximum (a : Applicability) (days : Nat) (qualifyingThreatClass statutoryRegulationConditionsSatisfied : Prop) : Prop :=
  a.verified ∧ (qualifyingThreatClass ∧ statutoryRegulationConditionsSatisfied ∧ days ≤ 30)

/-- Section 90. Observation of noncompliance triggers prompt notification to regional director. -/
def prophylacticNoncomplianceNotice (a : Applicability) (healthProfessional observedNoncomplianceWithRegulatedObligation : Prop) : Prop :=
  a.verified ∧ (healthProfessional ∧ observedNoncomplianceWithRegulatedObligation)

end QuebecLaw.PublicHealth.Provisions049To096
