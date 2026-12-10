/-! Partial models for G-1.03 archive positions 35–67. -/

namespace QuebecLaw.InformationResourcesGovernance.Provisions035To067

/-- Section 12.13. Delegated manager supports bodies and manager and applies governing instructions, rules and measures. -/
def digitalDataDeputyCompliance (applies : Prop) (supportsAttachedBodies supportsDigitalDataManager appliesRelevantInstructionsAndRules : Prop) : Prop :=
  applies ∧ (supportsAttachedBodies ∧ supportsDigitalDataManager ∧ appliesRelevantInstructionsAndRules)

/-- Section 12.14. Joint recommendation for designation and non-exempt obligation to use or supply official-source data. -/
def officialDataSourceDesignationPermitted (applies : Prop) (governmentDesignation publicBody jointRecommendation : Prop) : Prop :=
  applies ∧ (governmentDesignation ∧ publicBody ∧ jointRecommendation)

/-- Section 12.14. Joint recommendation for designation and non-exempt obligation to use or supply official-source data. -/
def officialDataSourceUseRequired (applies : Prop) (coveredData coveredBody exempt : Prop) : Prop :=
  applies ∧ (coveredData ∧ coveredBody ∧ ¬ exempt)

/-- Section 12.15. Necessity and authorized purpose for communication. -/
def personalDataCommunicationGate (applies : Prop) (publicBodyToSourceOrSourceToPublicBody requiredForOrderPurpose publicInterestOrBenefit : Prop) : Prop :=
  applies ∧ (publicBodyToSourceOrSourceToPublicBody ∧ requiredForOrderPurpose ∧ publicInterestOrBenefit)

/-- Section 12.15. Necessity and authorized purpose for communication. -/
def indirectIdentificationFormRequired (applies : Prop) (coveredUseOrCommunication possibleWithoutDirectIdentification : Prop) : Prop :=
  applies ∧ (coveredUseOrCommunication ∧ possibleWithoutDirectIdentification)

/-- Section 12.16. Privacy evaluation and governance rules sent before personal information processing. -/
def officialSourcePrerequisitesMet (applies : Prop) (officialSource privacyEvaluationMade evaluationSentToCommission governanceRulesEstablished rulesSentToCommission completedBeforeProcessing : Prop) : Prop :=
  applies ∧ (officialSource ∧ privacyEvaluationMade ∧ evaluationSentToCommission ∧ governanceRulesEstablished ∧ rulesSentToCommission ∧ completedBeforeProcessing)

/-- Section 12.17. Annual report to Commission within 45 days. -/
def officialSourceReportTimely (applies : Prop) (officialSource requiredContents sentToCommission : Prop) (daysAfterFiscalYear : Nat) : Prop :=
  applies ∧ (officialSource ∧ requiredContents ∧ sentToCommission ∧ daysAfterFiscalYear ≤ 45)

/-- Section 12.18. Dedicated website disclosure and prompt copies. -/
def sourcePublicationDutiesMet (applies : Prop) (officialSource rulesAndReportPublishedOnDedicatedWebSection promptlySentCopiesToDigitalDataManager : Prop) : Prop :=
  applies ∧ (officialSource ∧ rulesAndReportPublishedOnDedicatedWebSection ∧ promptlySentCopiesToDigitalDataManager)

/-- Section 12.19. External audit gate for mandated recipients and ministerial exceptions. -/
def externalPrivacyAuditRequired (applies : Prop) (qualifyingCommunication coveredOrderPurpose statutoryMandateOrContract ministerialException : Prop) : Prop :=
  applies ∧ (qualifyingCommunication ∧ coveredOrderPurpose ∧ statutoryMandateOrContract ∧ ¬ ministerialException)

/-- Section 12.20. Mandated circulation and effect of terms governing use. -/
def openDataCirculationDuty (applies : Prop) (managerEntrustedMandate : Prop) : Prop :=
  applies ∧ (managerEntrustedMandate)

/-- Section 12.20. Mandated circulation and effect of terms governing use. -/
def openDataReuseTermsBind (applies : Prop) (publicBody termsIncludeUseRules : Prop) : Prop :=
  applies ∧ (publicBody ∧ termsIncludeUseRules)

/-- Section 12.21. Regulation-making gate. -/
def governmentMayPrescribeDataRules (applies : Prop) (byRegulation authorizedDataGovernanceSubject : Prop) : Prop :=
  applies ∧ (byRegulation ∧ authorizedDataGovernanceSubject)

/-- Section 13. Required planning tool categories. -/
def planningToolsComplete (applies : Prop) (strategyAligned investmentAndExpenditureProgram updatedAssetInventoryAndCondition workforceAndConsultantsPortrait allocatedAmountUse ministerRequiredOtherTools : Prop) : Prop :=
  applies ∧ (strategyAligned ∧ investmentAndExpenditureProgram ∧ updatedAssetInventoryAndCondition ∧ workforceAndConsultantsPortrait ∧ allocatedAmountUse ∧ ministerRequiredOtherTools)

/-- Section 14. Delivery or availability to both information officers. -/
def planningToolsDelivered (applies : Prop) (deliveredToChiefInformationOfficer deliveredToAttachedInformationOfficer : Prop) : Prop :=
  applies ∧ (deliveredToChiefInformationOfficer ∧ deliveredToAttachedInformationOfficer)

/-- Section 15. Advisory opinion recipients. -/
def planningAdvisoryOpinionDelivered (applies : Prop) (chiefInformationOfficer allConcernedPublicBodies : Prop) : Prop :=
  applies ∧ (chiefInformationOfficer ∧ allConcernedPublicBodies)

/-- Section 16. Consultation with responsible minister for specified section 2 categories. -/
def planningConditionsConsultationRequired (applies : Prop) (prescribedBodyCategory relevantPlanningToolsOrDocuments : Prop) : Prop :=
  applies ∧ (prescribedBodyCategory ∧ relevantPlanningToolsOrDocuments)

/-- Section 16.1. Annual investment and expenditure plan contents. -/
def ministerialAnnualPlanCompliant (applies : Prop) (sentAnnuallyToTreasuryChair contributionAndAlignment plannedInvestments projectsAboveThresholdAndGovernmentWide assetInventoryAndCondition : Prop) : Prop :=
  applies ∧ (sentAnnuallyToTreasuryChair ∧ contributionAndAlignment ∧ plannedInvestments ∧ projectsAboveThresholdAndGovernmentWide ∧ assetInventoryAndCondition)

/-- Section 16.2. Two tiers of compliance. -/
def projectManagementRequirementsMet (applies : Prop) (governmentStageOpinionAndAuthorizationRules metMinisterAuthorizationAndFollowUpConditions : Prop) : Prop :=
  applies ∧ (governmentStageOpinionAndAuthorizationRules ∧ metMinisterAuthorizationAndFollowUpConditions)

/-- Section 16.3. Project definition and university exclusion, plus government-wide classifications. -/
def isInformationResourceProject (applies : Prop) (developAcquireUpdateOrReplace assetOrService coveredUniversityTeachingOrResearchProject : Prop) : Prop :=
  applies ∧ (developAcquireUpdateOrReplace ∧ assetOrService ∧ ¬ coveredUniversityTeachingOrResearchProject)

/-- Section 16.3. Project definition and university exclusion, plus government-wide classifications. -/
def projectOfGovernmentWideInterest (applies : Prop) (informationResourceProject governmentDesignation involvesOfficialSourceDesignation : Prop) : Prop :=
  applies ∧ (informationResourceProject ∧ (governmentDesignation ∨ involvesOfficialSourceDesignation))

/-- Section 16.3.1. CIO opinion or information request gate for acquisition strategy monitoring. -/
def acquisitionStrategyOversightPermitted (applies : Prop) (informationResourceProject concernsAcquisitionStrategy publicBody adequateMonitoring : Prop) : Prop :=
  applies ∧ (informationResourceProject ∧ concernsAcquisitionStrategy ∧ publicBody ∧ adequateMonitoring)

/-- Section 16.4. CIO-required reporting on specified project aspects. -/
def projectAspectReportingMayBeRequired (applies : Prop) (chiefInformationOfficer determinedAspects publicBodyProject : Prop) : Prop :=
  applies ∧ (chiefInformationOfficer ∧ determinedAspects ∧ publicBodyProject)

/-- Section 16.5. Provide information needed to implement imposed support measures. -/
def supportMeasureDisclosureRequired (applies : Prop) (supportMeasuresImposed requestByResponsiblePerson deemedNecessaryForSupport : Prop) : Prop :=
  applies ∧ (supportMeasuresImposed ∧ requestByResponsiblePerson ∧ deemedNecessaryForSupport)

/-- Section 16.6. CIO publishes periodic project reports for qualifying projects. -/
def projectReportPublicationRequired (applies : Prop) (publicBodyProject ministerialCriteriaMet : Prop) : Prop :=
  applies ∧ (publicBodyProject ∧ ministerialCriteriaMet)

/-- Section 16.6.1. Different scope for Minister or CIO requests and for specialized officers. -/
def activityInformationMustBeSent (applies : Prop) (publicBody requiredByMinisterOrCIO relatesToInformationResources requiredBySpecializedOfficer withinSpecializedOfficerJurisdiction : Prop) : Prop :=
  applies ∧ (publicBody ∧ ((requiredByMinisterOrCIO ∧ relatesToInformationResources) ∨ (requiredBySpecializedOfficer ∧ withinSpecializedOfficerJurisdiction)))

/-- Section 16.6.2. Five-year audit cycle anchored in 2023. -/
def isPeriodicComplianceAuditYear (applies : Prop) (year : Nat) : Prop :=
  applies ∧ (2023 ≤ year ∧ (year - 2023) % 5 = 0)

/-- Section 16.6.3. Authority for governance control and audit. -/
def ministerialAuditPowerAvailable (applies : Prop) (warrantedBySituation cioRecommendation actObjectives : Prop) : Prop :=
  applies ∧ (warrantedBySituation ∧ cioRecommendation ∧ actObjectives)

/-- Section 16.7. Report impact and contribution and publish annually. -/
def missionContributionReportCompliant (applies : Prop) (publicBody reportsContributionAndImpact reportingConditionsMet madePublicAnnually : Prop) : Prop :=
  applies ∧ (publicBody ∧ reportsContributionAndImpact ∧ reportingConditionsMet ∧ madePublicAnnually)

/-- Section 17. Thirty-day publication deadline. -/
def enterprisePolicyPublicationTimely (applies : Prop) (governmentEnterprise adoptedQualifyingPolicy : Prop) (daysAfterAdoption : Nat) : Prop :=
  applies ∧ (governmentEnterprise ∧ adoptedQualifyingPolicy ∧ daysAfterAdoption ≤ 30)

/-- Section 18. Protected information exception. -/
def enterpriseInformationRequestBarred (applies : Prop) (governmentEnterprise shownLikelyToRevealInvestmentStrategy shownLikelyToSubstantiallyReduceCompetitiveMargin : Prop) : Prop :=
  applies ∧ (governmentEnterprise ∧ (shownLikelyToRevealInvestmentStrategy ∨ shownLikelyToSubstantiallyReduceCompetitiveMargin))

/-- Section 19. Governance policy role and public administration leadership. -/
def ministerialGovernanceResponsibilities (applies : Prop) (policyDevelopmentAndProposal leadsDigitalTransformationAndCybersecurity : Prop) : Prop :=
  applies ∧ (policyDevelopmentAndProposal ∧ leadsDigitalTransformationAndCybersecurity)

/-- Section 19.1. Minister may communicate digital transformation expectations to public bodies. -/
def digitalTransformationExpectationsPermitted (applies : Prop) (minister publicBody aboutDigitalTransformation : Prop) : Prop :=
  applies ∧ (minister ∧ publicBody ∧ aboutDigitalTransformation)

/-- Section 19.2. Ministerial authority on digital sovereignty. -/
def digitalSovereigntyMeasuresWithinMandate (applies : Prop) (minister informationResourcesGovernanceOrManagement reinforcesDigitalSovereignty : Prop) : Prop :=
  applies ∧ (minister ∧ informationResourcesGovernanceOrManagement ∧ reinforcesDigitalSovereignty)

/-- Section 20. Directive-making authority. -/
def ministerialDirectiveWithinMandate (applies : Prop) (minister governanceOrManagementDirective appliesToPublicBodies : Prop) : Prop :=
  applies ∧ (minister ∧ governanceOrManagementDirective ∧ appliesToPublicBodies)

/-- Section 21. Standards and management guidelines. -/
def resourceStandardOrGuidelineWithinMandate (applies : Prop) (minister informationResourceStandardOrManagementGuideline forPublicBodies : Prop) : Prop :=
  applies ∧ (minister ∧ informationResourceStandardOrManagementGuideline ∧ forPublicBodies)

/-- Section 22. Government can assign all or part of a project and provide remuneration. -/
def projectResponsibilityMayBeConferred (applies : Prop) (governmentDecision ministerRecommendation designatedPublicBody prescribedConditions metRemunerationRequirement : Prop) : Prop :=
  applies ∧ (governmentDecision ∧ ministerRecommendation ∧ designatedPublicBody ∧ prescribedConditions ∧ metRemunerationRequirement)

/-- Section 22.1. Compulsory service or transfer gate excluding adjudicative administrative bodies. -/
def governmentMayRequireServiceOrTransfer (applies : Prop) (ministerRecommendation governmentPrescribedConditions qualifyingServiceOrAssetTransfer administrativeAdjudicativeBody : Prop) : Prop :=
  applies ∧ (ministerRecommendation ∧ governmentPrescribedConditions ∧ qualifyingServiceOrAssetTransfer ∧ ¬ administrativeAdjudicativeBody)

end QuebecLaw.InformationResourcesGovernance.Provisions035To067
