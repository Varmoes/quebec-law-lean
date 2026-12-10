namespace QuebecLaw.HealthInformation.GovernanceRegulationControls

/-- Section 20. The original regulation came into force July 1, 2024.
Verification of the applicable version is independent of its commencement. -/
def originalRegulationApplies (originalVersionGoverns : Prop) (date : Nat) : Prop :=
  originalVersionGoverns ∧ 20240701 ≤ date

/-- Section 11. Retention must comply with any applicable section 7 restriction or section 8 refusal. -/
def protectedRetentionConforms (hasRestrictionUnder7 hasRefusalUnder8
    respectsApplicableRestrictionOrRefusal : Prop) : Prop :=
  (hasRestrictionUnder7 ∨ hasRefusalUnder8) → respectsApplicableRestrictionOrRefusal

/-- Section 12. Qualitative safeguards are assessed independently under the legal standard. -/
def destructionConforms (secure adaptedToSensitivityAndMedium acceptedBestPractices
    irreversible : Prop) : Prop :=
  secure ∧ adaptedToSensitivityAndMedium ∧ acceptedBestPractices ∧ irreversible

structure ThirdPartyDestructionTerms where
  writtenContract : Prop
  actSection77TermsIncluded : Prop
  destructionProcessSpecified : Prop
  reportingApplicable : Prop
  reportingDutyIncluded : Prop
  recurringReportingDutyIncluded : Prop
  subcontractorNoticeAndComplianceTermsIncluded : Prop

/-- Section 13. The French publication expressly describes applicable reporting as regular. -/
def destructionContractCoreConforms (facts : ThirdPartyDestructionTerms) : Prop :=
  facts.writtenContract ∧ facts.actSection77TermsIncluded ∧
    facts.destructionProcessSpecified ∧
    (facts.reportingApplicable → facts.reportingDutyIncluded) ∧
    facts.subcontractorNoticeAndComplianceTermsIncluded

def destructionContractConformsUnderFrenchReportingTerm
    (facts : ThirdPartyDestructionTerms) : Prop :=
  destructionContractCoreConforms facts ∧
    (facts.reportingApplicable → facts.recurringReportingDutyIncluded)

def subcontractorMaterialsTransmittedToThirdParty (personOrGroupRetained
    confidentialityUndertakingAndNoticeSentToThirdParty : Prop) : Prop :=
  personOrGroupRetained → confidentialityUndertakingAndNoticeSentToThirdParty

/-- Section 14. Destruction proof is retained. -/
def destructionProofRequired (informationDestroyed : Prop) : Prop := informationDestroyed

/-- Section 15. Product nonconformity or a discontinued service triggers mitigation duties. -/
def technologicalDiscontinuationDutiesApply (productNoLongerFitForIntendedUse
    usedServiceNoLongerProvided : Prop) : Prop :=
  productNoLongerFitForIntendedUse ∨ usedServiceNoLongerProvided

def technologicalContinuityCompliance (necessaryAvoidanceOrMitigationMeasures
    knownOrExpectedCessationsCalendar timelyRetentionOrReplacementAssessment : Prop) : Prop :=
  necessaryAvoidanceOrMitigationMeasures ∧ knownOrExpectedCessationsCalendar ∧
    timelyRetentionOrReplacementAssessment

/-- Section 16. Designation must be from personnel or practising professionals. -/
def technologicalStandardsDesignationConforms (eligiblePersonnelOrPractisingProfessional
    designatedForApplicableStandardsAndRules
    supervisesImplementationAndMaintenanceOfSecurityMeasures : Prop) : Prop :=
  eligiblePersonnelOrPractisingProfessional ∧ designatedForApplicableStandardsAndRules ∧
    supervisesImplementationAndMaintenanceOfSecurityMeasures

/-- Section 17. The periodic duty and modified-special-rule duty arise independently. -/
def productOrServiceEvaluationRequired (twoYearPeriodDue applicableSpecialRuleModified : Prop) :
    Prop :=
  twoYearPeriodDue ∨ applicableSpecialRuleModified

/-- Section 18. Placement and independent labour temporarily have the original amended scope. -/
def trainingTransitionalScopeApplies (date : Nat) : Prop :=
  20240701 ≤ date ∧ date < 20241201

def coveredTransitionalTrainingWorker (suppliedByLicenceRequiredAgency
    independentLabourUnderS4_2Section338_2 : Prop) : Prop :=
  suppliedByLicenceRequiredAgency ∨ independentLabourUnderS4_2Section338_2

/-- Section 19. Section 103 needs separately verified commencement, not an XML placeholder. -/
def interimLoggingAndRegisterRuleApplies (originalRegulationGoverns
    actSection103HasCommenced : Prop) : Prop :=
  originalRegulationGoverns ∧ ¬ actSection103HasCommenced

structure InterimGovernanceAssessment where
  loggingComplianceAssessedIfApplicable : Prop
  section265RegisterComplianceAssessed : Prop
  securityMeasureEffectivenessAssessed : Prop
  registerOrSecurityRevisionNecessary : Prop
  registerAndMeasuresReviewedAsNeeded : Prop
  loggingRevisionNecessary : Prop
  loggingMechanismsReviewed : Prop

def interimGovernanceAssessmentConforms (facts : InterimGovernanceAssessment) : Prop :=
  facts.loggingComplianceAssessedIfApplicable ∧ facts.section265RegisterComplianceAssessed ∧
    facts.securityMeasureEffectivenessAssessed ∧
    (facts.registerOrSecurityRevisionNecessary → facts.registerAndMeasuresReviewedAsNeeded)

def interimGovernanceAssessmentConformsUnderFrenchLoggingTerm
    (facts : InterimGovernanceAssessment) : Prop :=
  interimGovernanceAssessmentConforms facts ∧
    (facts.loggingRevisionNecessary → facts.loggingMechanismsReviewed)

end QuebecLaw.HealthInformation.GovernanceRegulationControls
