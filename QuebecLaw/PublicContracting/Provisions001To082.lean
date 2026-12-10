namespace QuebecLaw.PublicContracting.Provisions001To082

/-- C-65.1, s. 1. -/
def publicContractingScope (contractBetweenPublicBodyAndQualifyingContractor : Prop) : Prop :=
  contractBetweenPublicBodyAndQualifyingContractor

/-- C-65.1, s. 2. -/
def contractRuleObjectives
    (applicableIntergovernmentalAgreementsRespected promotesPublicConfidence : Prop) : Prop :=
  applicableIntergovernmentalAgreementsRespected ∧ promotesPublicConfidence

/-- C-65.1, s. 3. -/
def procurementContractScope (publicExpenditure listedProcurementContractType : Prop) : Prop :=
  publicExpenditure ∧ listedProcurementContractType

/-- C-65.1, s. 4. -/
def departmentIsPublicBody (governmentDepartment : Prop) : Prop :=
  governmentDepartment

/-- C-65.1, s. 5. -/
def nationalAssemblyExclusionScope (assemblyOrCoveredAppointmentOrPersonnel : Prop) : Prop :=
  assemblyOrCoveredAppointmentOrPersonnel

/-- C-65.1, s. 6. -/
def judicialCouncilExclusionScope (conseilDeLaMagistrature : Prop) : Prop :=
  conseilDeLaMagistrature

/-- C-65.1, s. 7. -/
def governmentEnterpriseContractingPolicyDuty
    (listedGovernmentEnterprise subsidiaryOfListedGovernmentEnterprise : Prop) : Prop :=
  listedGovernmentEnterprise ∨ subsidiaryOfListedGovernmentEnterprise

/-- C-65.1, s. 8. -/
def departmentalChiefExecutiveRole (governmentDepartmentDeputyMinister : Prop) : Prop :=
  governmentDepartmentDeputyMinister

/-- C-65.1, s. 9. -/
def actPrecedenceOverConflictingStatute
    (coveredContract contraryGeneralOrSpecialAct : Prop) (contraryActExpresslyOverrides : Bool) : Prop :=
  coveredContract ∧ contraryGeneralOrSpecialAct ∧ contraryActExpresslyOverrides = false

/-- C-65.1, s. 10. -/
def generalPublicTenderThresholdGate
    (coveredSupplyServiceOrConstruction : Prop) (expenditureIncludingOptions threshold : Nat) : Prop :=
  coveredSupplyServiceOrConstruction ∧ threshold ≤ expenditureIncludingOptions

/-- C-65.1, s. 11. -/
def publicTenderPublicationGate (noticePublishedOnGovernmentApprovedElectronicSystem : Prop) : Prop :=
  noticePublishedOnGovernmentApprovedElectronicSystem

/-- C-65.1, s. 12. -/
def contractManipulationToAvoidTenderProhibited
    (splitsSegmentsOrAmends seeksToAvoidRequiredPublicTender : Prop) : Prop :=
  splitsSegmentsOrAmends ∧ seeksToAvoidRequiredPublicTender

/-- C-65.1, s. 13. -/
def aboveThresholdMutualAgreementExceptionalGround
    (atOrAboveThreshold specifiedException : Prop) : Prop :=
  atOrAboveThreshold ∧ specifiedException

/-- C-65.1, s. 13.1. -/
def directAwardNoticeLeadTime (daysBeforeContract : Nat) : Prop :=
  15 ≤ daysBeforeContract

/-- C-65.1, s. 13.2. -/
def decisionOnInterestLeadTime (daysBeforeProjectedContract : Nat) : Prop :=
  7 ≤ daysBeforeProjectedContract

/-- C-65.1, s. 14. -/
def belowThresholdContractingMethodScope (expenditureBelowTenderThreshold : Prop) : Prop :=
  expenditureBelowTenderThreshold

/-- C-65.1, s. 14.1. -/
def belowCetaThresholdReservationGate
    (coveredContract bodyCoveredByTreasuryDirective : Prop) (expenditureIncludingOptions lowestCetaThreshold : Nat) : Prop :=
  coveredContract ∧
    bodyCoveredByTreasuryDirective ∧ expenditureIncludingOptions < lowestCetaThreshold

/-- C-65.1, s. 14.2. -/
def regionalizedTenderPreferenceScope
    (sectionTenContract : Prop) (intergovernmentalAgreementApplies : Bool) : Prop :=
  sectionTenContract ∧ intergovernmentalAgreementApplies = false

/-- C-65.1, s. 14.3. -/
def belowThresholdTenderRegionalizationPreference
    (coveredBelowThresholdContract tenderingChosen : Prop) : Prop :=
  coveredBelowThresholdContract ∧ tenderingChosen

/-- C-65.1, s. 14.4. -/
def treasurySmallEnterpriseReservationProgramPower
    (treasuryDirective establishesReservationProgram : Prop) : Prop :=
  treasuryDirective ∧ establishesReservationProgram

/-- C-65.1, s. 14.5. -/
def treasuryDefinesDomesticProcurementTermsByRegulation
    (expressionListedBySectionFourteenFive : Prop) : Prop :=
  expressionListedBySectionFourteenFive

/-- C-65.1, s. 14.6. -/
def procurementEvaluationRequiredBeforeProcess
    (evaluationCompletedBeforeTenderingOrAward furthersRelevantPrinciples : Prop) : Prop :=
  evaluationCompletedBeforeTenderingOrAward ∧ furthersRelevantPrinciples

/-- C-65.1, s. 14.7. -/
def responsibleProcurementConditionPriority
    (atLeastOneEnvironmentalSocialOrEconomicConditionPrioritized : Prop) : Prop :=
  atLeastOneEnvironmentalSocialOrEconomicConditionPrioritized

/-- C-65.1, s. 14.8. -/
def responsibleConditionNexusGate
    (relatedToContractObject relatesToGoodsServicesOrWorksAtLifeCycleStage otherwiseAuthorizedByLaw : Prop) : Prop :=
  relatedToContractObject ∨ relatesToGoodsServicesOrWorksAtLifeCycleStage ∨ otherwiseAuthorizedByLaw

/-- C-65.1, s. 14.9. -/
def treasuryMayRequireResponsibleProcurementCondition
    (treasuryDirective caseDeterminedByTreasury : Prop) : Prop :=
  treasuryDirective ∧ caseDeterminedByTreasury

/-- C-65.1, s. 14.10. -/
def procurementInnovationObjectiveScope (objectiveListedBySectionFourteenTen : Prop) : Prop :=
  objectiveListedBySectionFourteenTen

/-- C-65.1, s. 14.11. -/
def chairMayAuthorizeObjectiveRelatedMeasure
    (governmentObjectiveUnderSectionFourteenTen : Prop) : Prop :=
  governmentObjectiveUnderSectionFourteenTen

/-- C-65.1, s. 14.12. -/
def governmentOtherMeasureGate (treasuryRecommendation governmentRegulation : Prop) : Prop :=
  treasuryRecommendation ∧ governmentRegulation

/-- C-65.1, s. 14.13. -/
def treasuryOtherMeasureRegulatoryForm (treasuryRegulation : Prop) : Prop :=
  treasuryRegulation

/-- C-65.1, s. 14.14. -/
def ministersMustAssistUponChairRequest (requestedByTreasuryChair : Prop) : Prop :=
  requestedByTreasuryChair

/-- C-65.1, s. 15. -/
def multiplePublicBodiesMayTenderJointly (numberOfPublicBodies : Nat) : Prop :=
  2 ≤ numberOfPublicBodies

/-- C-65.1, s. 15.1. -/
def centreGroupProcurementConditions
    (qualifyingCentreAcquisition followsCentrePolicy followsActAndRegulations : Prop) : Prop :=
  qualifyingCentreAcquisition ∧ followsCentrePolicy ∧ followsActAndRegulations

/-- C-65.1, s. 16. -/
def jointTenderRegionalImpactGate (regionalImpactConsidered regionalImpactRecorded : Prop) : Prop :=
  regionalImpactConsidered ∧ regionalImpactRecorded

/-- C-65.1, s. 17. -/
def ordinaryContractAmendmentGate (accessoryAmendment changesContractNature : Prop) : Prop :=
  accessoryAmendment ∧ ¬ changesContractNature

/-- C-65.1, s. 18. -/
def partnershipContractComplianceFramework
    (chapterRequirementsMet sectionTwoPrinciplesRespected responsibleProcurementRequirementsMet : Prop) : Prop :=
  chapterRequirementsMet ∧ sectionTwoPrinciplesRespected ∧ responsibleProcurementRequirementsMet

/-- C-65.1, s. 19. -/
def partnershipTenderMayUseStages (partnershipContractPublicCall : Prop) : Prop :=
  partnershipContractPublicCall

/-- C-65.1, s. 20. -/
def partnershipTenderEvaluationCriteriaRequired
    (documentsStateEvaluationCriteriaAndConditions : Prop) : Prop :=
  documentsStateEvaluationCriteriaAndConditions

/-- C-65.1, s. 21. -/
def partnershipTenderAdjustmentGate
    (permittedByTenderConditions followsExpressAmendmentProvisions : Prop) : Prop :=
  permittedByTenderConditions ∧ followsExpressAmendmentProvisions

/-- C-65.1, s. 21.0.0.1. -/
def partnershipDisputeProcedureRequired (partnershipContract : Prop) : Prop :=
  partnershipContract

/-- C-65.1, s. 21.0.1. -/
def complianceMonitorDesignationDuty (chiefExecutiveOfPublicBody : Prop) : Prop :=
  chiefExecutiveOfPublicBody

/-- C-65.1, s. 21.0.2. -/
def complianceMonitorMustSeeToContractRuleMeasures (designatedComplianceMonitor : Prop) : Prop :=
  designatedComplianceMonitor

/-- C-65.1, s. 21.0.3. -/
def equitableComplaintResolutionDuty (complaintDuringPublicTenderOrAward : Prop) : Prop :=
  complaintDuringPublicTenderOrAward

/-- C-65.1, s. 21.0.4. -/
def ongoingTenderComplaintStanding
    (interestedEnterpriseOrEnterpriseGroup itsRepresentative : Prop) : Prop :=
  interestedEnterpriseOrEnterpriseGroup ∨ itsRepresentative

/-- C-65.1, s. 21.1. -/
def enterpriseIntegrityDuty (partyToPublicContractOrSubcontract : Prop) : Prop :=
  partyToPublicContractOrSubcontract

/-- C-65.1, s. 21.2. -/
def enterpriseWrittenDeclarationDueWithBid (respondsToPublicContractTender : Prop) : Prop :=
  respondsToPublicContractTender

/-- C-65.1, s. 21.3. -/
def ineligibilitySourceClassification (ampDecision sectionTwentyOneFourSituation : Prop) : Prop :=
  ampDecision ∨ sectionTwentyOneFourSituation

/-- C-65.1, s. 21.4. -/
def enterpriseStatutoryIneligibilityGate
    (listedGroundEstablished : Prop) (divisionThreeAuthorizationHeld : Bool) : Prop :=
  listedGroundEstablished ∧ divisionThreeAuthorizationHeld = false

/-- C-65.1, s. 21.5. -/
def finalJudgmentExceptionScope
    (judgmentUnderSectionTwentyOneFourOneOrTwo exceptionApplies : Prop) : Prop :=
  judgmentUnderSectionTwentyOneFourOneOrTwo ∧ exceptionApplies

/-- C-65.1, s. 21.5.1. -/
def preRegistrationProcedureScope
    (coveredEnterpriseBeforeSectionTwentyOneSixRegistration : Prop) : Prop :=
  coveredEnterpriseBeforeSectionTwentyOneSixRegistration

/-- C-65.1, s. 21.5.2. -/
def finalListedOffenceFindingDeemingScope
    (listedTaxationActPenalty objectionDeadlineExpired validChallengeFinallySettled : Prop) : Prop :=
  listedTaxationActPenalty ∧ (objectionDeadlineExpired ∨ validChallengeFinallySettled)

/-- C-65.1, s. 21.5.3. -/
def ineligibilityStartsAtRegistration (registrationDate : Nat) (startDate : Nat) : Prop :=
  startDate = registrationDate

/-- C-65.1, s. 21.5.4. -/
def contractPerformanceDefaultDeemed
    (becameIneligibleWhilePerforming sixtyDaysExpired : Prop) (temporaryRegistration treasuryPermission contractGuaranteesMatter : Bool) : Prop :=
  becameIneligibleWhilePerforming ∧
    sixtyDaysExpired ∧ temporaryRegistration = false ∧ treasuryPermission = false ∧ contractGuaranteesMatter = false

/-- C-65.1, s. 21.5.5. -/
def ineligibleEnterpriseCannotBid (enterpriseIsCurrentlyIneligible : Prop) : Prop :=
  enterpriseIsCurrentlyIneligible

/-- C-65.1, s. 21.6. -/
def authorityMustKeepIneligibilityRegister (autoriteDesMarchesPublics : Prop) : Prop :=
  autoriteDesMarchesPublics

/-- C-65.1, s. 21.7. -/
def naturalPersonRegisterIdentityIncluded (entryIsForNaturalPerson : Prop) : Prop :=
  entryIsForNaturalPerson

/-- C-65.1, s. 21.8. -/
def scheduleTwoBodyMustSupplyRegisterInformation
    (designatedInScheduleTwo prescribedCaseAndConditions : Prop) : Prop :=
  designatedInScheduleTwo ∧ prescribedCaseAndConditions

/-- C-65.1, s. 21.10. -/
def registryInformationPublicAndOnline (enteredInIneligibilityRegister : Prop) : Prop :=
  enteredInIneligibilityRegister

/-- C-65.1, s. 21.11. -/
def preContractRegisterCheckRequired (publicBodyBeforeEnteringPublicContract : Prop) : Prop :=
  publicBodyBeforeEnteringPublicContract

/-- C-65.1, s. 21.12. -/
def writtenIneligibilityRegistrationNoticeDue (enterpriseRegistered : Prop) : Prop :=
  enterpriseRegistered

/-- C-65.1, s. 21.15. -/
def enterpriseMayRequestRegisterCorrection
    (mistakenRegistration inaccurateRegisteredInformation : Prop) : Prop :=
  mistakenRegistration ∨ inaccurateRegisteredInformation

/-- C-65.1, s. 21.16. -/
def authorityMayRemoveUnlawfulEntry (registerEntryUnlawful : Prop) : Prop :=
  registerEntryUnlawful

/-- C-65.1, s. 21.17. -/
def contractAuthorizationExpenditureThreshold
    (expenditureIncludingOptions governmentThreshold : Nat) : Prop :=
  governmentThreshold ≤ expenditureIncludingOptions

/-- C-65.1, s. 21.17.1. -/
def governmentMayRequireAuthorizationDespiteThreshold
    (governmentDetermination conditionsFixedByGovernmentMet : Prop) : Prop :=
  governmentDetermination ∧ conditionsFixedByGovernmentMet

/-- C-65.1, s. 21.17.2. -/
def governmentMayRequireAuthorizationDuringContract
    (enterprisePartyToOngoingPublicContractOrSubcontract : Prop) : Prop :=
  enterprisePartyToOngoingPublicContractOrSubcontract

/-- C-65.1, s. 21.17.3. -/
def registeredEnterpriseMayApplyForAuthorization (registeredUnderSectionTwentyOneFour : Prop) : Prop :=
  registeredUnderSectionTwentyOneFour

/-- C-65.1, s. 21.18. -/
def bidAuthorizationTimingScope
    (enterpriseRespondsOrParticipatesThroughConsortium authorizationRequired : Prop) : Prop :=
  enterpriseRespondsOrParticipatesThroughConsortium ∧ authorizationRequired

/-- C-65.1, s. 21.21. -/
def externalEnterpriseAuthorizationException
    (noQuebecEstablishment outsideQuebecPerformance : Prop) : Prop :=
  noQuebecEstablishment ∧ outsideQuebecPerformance

/-- C-65.1, s. 21.22. -/
def authorizationApplicationToAuthorityRequired
    (authorizationRequiredUnderListedProvisions : Prop) : Prop :=
  authorizationRequiredUnderListedProvisions

/-- C-65.1, s. 21.23. -/
def soleProprietorshipApplicationFilerGate (naturalPersonOperator : Prop) : Prop :=
  naturalPersonOperator

/-- C-65.1, s. 21.24. -/
def quebecTaxCertificateIssueWindow (daysBeforeApplication : Nat) : Prop :=
  daysBeforeApplication ≤ 30

end QuebecLaw.PublicContracting.Provisions001To082
