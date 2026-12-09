namespace QuebecLaw.OccupationalHealthAndSafety

def section165_auditAndCertificateRequirements
    (annualAuditorGeneralAudit governmentOrderedOtherAudit orderedAuditPerformed
      auditorCertificateAccompaniesAnnualReport : Prop) : Prop :=
  annualAuditorGeneralAudit ∧ (governmentOrderedOtherAudit → orderedAuditPerformed) ∧
    auditorCertificateAccompaniesAnnualReport

def section166_commissionPolicyFunctions (preparesProposesAndImplementsWorkerHealthAndSafetyPolicy
    aimsAtImprovedWorkEnvironments : Prop) : Prop :=
  preparesProposesAndImplementsWorkerHealthAndSafetyPolicy ∧ aimsAtImprovedWorkEnvironments

inductive CommissionListedFunction where
  | interventionAndSectorAssociationPriorities | workerEmployerRightsAndObligationsInformation
  | committeeAndSectorAssociationAssistance | participationAssistanceIncludingUnrepresentedWorkers
  | researchPriorities | conductOrCommissionResearch | annualResearchInstituteGrant
  | collectInformation | maintainStatisticalInformationSystem | analyzeDataAndCompileStatistics
  | maintainToxicologicalIndex | assessInterventions | informationCampaigns
  | trainingAndInformationPrograms | recommendationsForIntegrationIntoTeaching
  | trainingOrInformationProjectFunding | trainingCertificatesAndRecognition
  | recommendationsOnHealthContractServiceOfferAndQuality | cooperateWithSimilarExternalBodies
  | settlementsOrCompromisesForCommissionOrFund

def section167_isListedFunction (_function : CommissionListedFunction) : Prop := True

def section167_projectFundingGround (associationOrBody occupationalSafetyTrainingOrInformationProject
    takesAccountOfCommissionPriorities receivedOtherAmountUnderActForSamePeriod : Prop) : Prop :=
  associationOrBody ∧ occupationalSafetyTrainingOrInformationProject ∧
    takesAccountOfCommissionPriorities ∧ ¬ receivedOtherAmountUnderActForSamePeriod

def section167_maySettleOrCompromise
    (matterWithinJurisdictionUnderThisActOrIndustrialAccidentsAct : Prop) : Prop :=
  matterWithinJurisdictionUnderThisActOrIndustrialAccidentsAct

def section167_1_mayEstablishCertificationProgram
    (promotesEmployerResponsibilityForWorkplaceHealthAndSafety : Prop) : Prop :=
  promotesEmployerResponsibilityForWorkplaceHealthAndSafety

def section167_1_certificationRegulationDuty
    (programEstablished regulationSetsCasesConditionsAndTermsForCertification
      regulationDesignatesAuthorizedCertifiers : Prop) : Prop :=
  programEstablished → regulationSetsCasesConditionsAndTermsForCertification ∧
    regulationDesignatesAuthorizedCertifiers

def section167_2_financialIncentiveEligibility
    (employerImplementsWorkerHealthSafetyAndIntegrityMeasures : Prop) : Prop :=
  employerImplementsWorkerHealthSafetyAndIntegrityMeasures

def section167_2_incentiveRegulationRequirements (formDefined calculationDefined
    grantingTermsAndConditionsDefined : Prop) : Prop :=
  formDefined ∧ calculationDefined ∧ grantingTermsAndConditionsDefined

def section168_occupationalHealthResearchApprovalRequirement
    (coveredFacilityResearchContractRequiresAdditionalStaffOrNewEquipment
      ministerOfHealthAndSocialServicesApprovesInWriting : Prop) : Prop :=
  coveredFacilityResearchContractRequiresAdditionalStaffOrNewEquipment →
    ministerOfHealthAndSocialServicesApprovesInWriting

def section169_governmentMayEstablishResearchBody (ministerRecommends researchInOccupationalHealthAndSafety :
    Prop) : Prop :=
  ministerRecommends ∧ researchInOccupationalHealthAndSafety

def section169_governmentDeterminesMemberTerms (governmentDeterminesAppointments
    governmentDeterminesTermAndCompensation : Prop) : Prop :=
  governmentDeterminesAppointments ∧ governmentDeterminesTermAndCompensation

inductive CommissionApplicationAgreementPartner where
  | quebecDepartmentOrAgency | otherGovernment | otherGovernmentsDepartmentOrAgency

def section170_mayEnterApplicationAgreement (_partner : CommissionApplicationAgreementPartner)
    (accordingToLaw forApplicationOfAdministeredLegislation : Prop) : Prop :=
  accordingToLaw ∧ forApplicationOfAdministeredLegislation

def section170_mayRegulateAgreementImplementation (agreementExtendsBenefitsToCoveredPerson
    measuresNecessaryForApplication : Prop) : Prop :=
  agreementExtendsBenefitsToCoveredPerson ∧ measuresNecessaryForApplication

def section170_tablingRequirement
    (assemblyInSession agreementAndRegulationImmediatelyTabled
      bothTabledWithinFifteenDaysOfNextSessionOpeningOrResumption : Prop) : Prop :=
  (assemblyInSession → agreementAndRegulationImmediatelyTabled) ∧
    (¬ assemblyInSession → bothTabledWithinFifteenDaysOfNextSessionOpeningOrResumption)

def section170_1_mayAgreeToObtainGovernmentResourcesOrServices
    (partnerGovernmentDepartmentOrBody resourcesOrServicesAvailableUnderActsIn176_0_1Or176_0_2 :
      Prop) : Prop :=
  partnerGovernmentDepartmentOrBody ∧ resourcesOrServicesAvailableUnderActsIn176_0_1Or176_0_2

inductive CommissionDecisionDelegate where
  | boardChair | presidentAndChiefExecutive | executiveCommittee | viceChair
  | officer | designatedPerson

def section172_examinationAndDecisionMayBeDelegated (_delegate : CommissionDecisionDelegate)
    (questionWithinCommissionJurisdictionUnderAdministeredLegislation : Prop) : Prop :=
  questionWithinCommissionJurisdictionUnderAdministeredLegislation

inductive CommissionExaminationPower where
  | inquiryPowerOrImmunityOtherThanImprisonment | imposeImprisonment

def section172_delegateExaminationPower (authorizedPersonOrCommitteeMember examiningQuestion :
    Prop) : CommissionExaminationPower → Prop
  | .inquiryPowerOrImmunityOtherThanImprisonment => authorizedPersonOrCommitteeMember ∧ examiningQuestion
  | .imposeImprisonment => False

def section172_examinationCostsMayBeAwarded (commissionOrAuthorizedDelegate examiningQuestion
    natureAmountAndCircumstancesComplyWithRegulation : Prop) : Prop :=
  commissionOrAuthorizedDelegate ∧ examiningQuestion ∧ natureAmountAndCircumstancesComplyWithRegulation

inductive RelatedCommissionPowersAct where
  | payEquityAct | actRespectingLabourStandards

def section172_1_commissionMayAuthorizeExercise (_act : RelatedCommissionPowersAct)
    (powerConferredOnCommissionUnderAct : Prop) : Prop :=
  powerConferredOnCommissionUnderAct

def section172_1_inquiryPowersApply
    (personAuthorizedUnder172_1 examiningQuestion : Prop) : CommissionExaminationPower → Prop :=
  section172_delegateExaminationPower personAuthorizedUnder172_1 examiningQuestion

def section173_commissionMayRequireInformation (necessaryToApplyAdministeredLegislation : Prop) :
    Prop :=
  necessaryToApplyAdministeredLegislation

inductive CommissionDocumentRequirement where
  | mediumOrTechnology | methodOfTransmission

def section173_1_mayImposeByRegulation (_requirement : CommissionDocumentRequirement)
    (documentNecessaryForAdministeredActOrRegulation : Prop) : Prop :=
  documentNecessaryForAdministeredActOrRegulation

def section173_1_assistanceDuty (personRequestsHelpUsingPrescribedMediumOrTechnology
    commissionAssists : Prop) : Prop :=
  personRequestsHelpUsingPrescribedMediumOrTechnology → commissionAssists

def section174_generalConfidentialityDuty
    (informationObtainedByCommission protectsConfidentiality : Prop) : Prop :=
  informationObtainedByCommission → protectsConfidentiality

def section174_publicDisclosureAllowed (depersonalizedAnalysis : Prop) : Prop :=
  depersonalizedAnalysis

inductive CommissionInformationRecipient where
  | regieDuBatiment | commissionDeLaConstruction | ministerOfEmploymentAndSocialSolidarity
  | ministerOfHealthAndSocialServices | ministerOfMunicipalAffairs | ministerOfPublicSecurity
  | ministerOfEnvironment | sectorAssociation

def section174_specificDisclosureAllowed
    (necessaryForRecipientsListedActOrFunction relatesToPaidOrPotentialIndemnityOrMedicalAssistance : Prop) :
    CommissionInformationRecipient → Prop
  | .ministerOfEmploymentAndSocialSolidarity =>
    necessaryForRecipientsListedActOrFunction ∧ relatesToPaidOrPotentialIndemnityOrMedicalAssistance
  | _ => necessaryForRecipientsListedActOrFunction

def section174_1_informationAgreementDuty
    (commissionAndEmploymentMinisterAgreementCoversNecessaryActInformation : Prop) : Prop :=
  commissionAndEmploymentMinisterAgreementCoversNecessaryActInformation

def section174_1_1_parentalInsuranceInformationAgreementDuty
    (commissionAndRetraiteQuebecAgreementCoversNecessaryParentalInsuranceInformation : Prop) : Prop :=
  commissionAndRetraiteQuebecAgreementCoversNecessaryParentalInsuranceInformation

def section174_2_guiltyFindingDisclosureDuty (informationRelatesToFindingOfGuiltUnderAct
    necessaryForBuildingActLicensing disclosedToRegieDuBatiment : Prop) : Prop :=
  (informationRelatesToFindingOfGuiltUnderAct ∧ necessaryForBuildingActLicensing) →
    disclosedToRegieDuBatiment

def section174_3_professionalConductMeasuresDuty
    (commissionImplementsComplianceMeasuresForEmployeesInProfessionalOrders : Prop) : Prop :=
  commissionImplementsComplianceMeasuresForEmployeesInProfessionalOrders

inductive ProfessionalCommissionInformationPurpose where
  | study | teaching | research

def section175_professionalAccessAllowed (_purpose : ProfessionalCommissionInformationPurpose)
    (commissionAuthorized accessActSections67_2_1Through67_2_3Met : Prop) : Prop :=
  commissionAuthorized ∧ accessActSections67_2_1Through67_2_3Met

def section176_commissionHasExclusiveJurisdiction
    (powerAuthorityOrDiscretionConferredOnCommissionOnQuestion : Prop) : Prop :=
  powerAuthorityOrDiscretionConferredOnCommissionOnQuestion

end QuebecLaw.OccupationalHealthAndSafety
