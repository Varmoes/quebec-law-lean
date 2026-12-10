namespace QuebecLaw.EnergyBoard.Provisions093To138

/-- R-6.01 s. 66. Dual publication, required particulars and minimum 30 days from later publication. -/
def energyBoardGasApplicationHearingNoticeComplies (daysAfterLaterPublication : Nat) (publishedInGazette
    publishedInRelevantDailyNewspaper containsRequiredParticulars : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (publishedInGazette ∧ publishedInRelevantDailyNewspaper ∧
    containsRequiredParticulars ∧ 30 ≤ daysAfterLaterPublication)

/-- R-6.01 s. 67. Post-hearing advice. -/
def energyBoardGasApplicationAdviceDutyComplies (hearingHeld
    advisedGovernmentOnExclusiveDistributionApplication : Prop) (verifiedArchivedVersionApplies : Prop)
    : Prop :=
  verifiedArchivedVersionApplies ∧ (hearingHeld → advisedGovernmentOnExclusiveDistributionApplication)

/-- R-6.01 s. 68. Thirty-year original term limit in whole years. -/
def exclusiveGasDistributionTermWithinCap (initialTermYears : Nat) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (initialTermYears ≤ 30)

/-- R-6.01 s. 69. Public interest and advice gates. -/
def exclusiveGasDistributionModificationOrRevocationAvailable (publicInterestRequires
    governmentObtainedRegieAdvice : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (publicInterestRequires ∧ governmentObtainedRegieAdvice)

/-- R-6.01 s. 70. Publication of title decisions. -/
def exclusiveGasDistributionGazetteNoticeDutyComplies (grantRenewalModificationOrRevocation
    ministerPublishedGazetteNotice : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (grantRenewalModificationOrRevocation →
    ministerPublishedGazetteNotice)

/-- R-6.01 s. 71. Exclusive operation rule. -/
def gasDistributionSystemOperationProhibited (operatesNaturalGasDistributionSystem
    holdsExclusiveDistributionRights : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (operatesNaturalGasDistributionSystem ∧ ¬
    holdsExclusiveDistributionRights)

/-- R-6.01 s. 72. Fifteen-year plan and regulatory exemption gate. -/
def exclusivePowerSupplyPlanSubmissionCore (planYears : Nat) (coveredRightsHolder exemptionApplies
    alignedIntegratedEnergyPlan submittedForRegieApprovalAsPrescribed : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ ((coveredRightsHolder ∧ ¬ exemptionApplies) → planYears = 15 ∧
    alignedIntegratedEnergyPlan ∧ submittedForRegieApprovalAsPrescribed)

/-- R-6.01 s. 72.1. Ten-year plan and 10% excess capacity ceiling in consistent units. -/
def exclusiveGasSupplyPlanSubmissionCore (planYears annualDistribution expectedExcessCapacity : Nat)
    (alignedIntegratedEnergyPlan submittedForRegieApprovalAsPrescribed : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (planYears = 10 ∧ alignedIntegratedEnergyPlan ∧
    submittedForRegieApprovalAsPrescribed ∧ 10 * expectedExcessCapacity ≤ annualDistribution)

/-- R-6.01 s. 73. Authorization gate and preliminary-investment exception. -/
def utilityOperationRequiresRegieAuthorization (coveredCarrierOrGasDistributor listedOperation
    prescribedCase directlyRelatedPreparatoryInvestmentOnly : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredCarrierOrGasDistributor ∧ listedOperation ∧ prescribedCase ∧
    ¬ directlyRelatedPreparatoryInvestmentOnly)

/-- R-6.01 s. 73.1. Regulatory submission. -/
def powerCarrierConnectionRequirementsSubmissionComplies (powerCarrier
    submittedTechnicalRequirementsForRegieApproval : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (powerCarrier → submittedTechnicalRequirementsForRegieApproval)

/-- R-6.01 s. 74. Approval requirement. -/
def gasDistributorCommercialProgramApprovalRequired (naturalGasDistributorCommercialProgram : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (naturalGasDistributorCommercialProgram)

/-- R-6.01 s. 74.1. Three exceptions to authorization requirement. -/
def aboveHeritagePowerContractRegieAuthorizationRequired (coveredSupplyContract prescribedCase
    fairRenewablePublicTender emergencyOrAtMostThreeMonths governmentAuthorized : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredSupplyContract ∧ prescribedCase ∧ ¬
    (fairRenewablePublicTender ∨ emergencyOrAtMostThreeMonths ∨ governmentAuthorized))

/-- R-6.01 s. 74.2. Power to require public tender. -/
def governmentPowerSupplyTenderDirectionPermitted (electricDistributorSupplyContract
    volumeSpecifiedByGovernment : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (electricDistributorSupplyContract ∧ volumeSpecifiedByGovernment)

/-- R-6.01 s. 75. Annual report duty. -/
def utilityAnnualRegieReportComplies (coveredCarrierOrGasDistributor filedAtRegieSpecifiedTime
    reportIncludesRequiredMatter : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredCarrierOrGasDistributor → filedAtRegieSpecifiedTime ∧
    reportIncludesRequiredMatter)

/-- R-6.01 s. 75.0.1. Ninety-day filing. -/
def renewableGasDistributionReportTimely (daysSinceRateYearEnd : Nat) (coveredRateYear reportSentToRegie
    statesDistributedRenewableGasQuantity : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredRateYear ∧ reportSentToRegie ∧
    statesDistributedRenewableGasQuantity ∧ daysSinceRateYearEnd ≤ 90)

/-- R-6.01 s. 75.1. Information and public sessions, with underlying exclusions supplied externally. -/
def powerDistributorAnnualInformationDutyCore (filedScheduleIIInformationWithinRegieTime
    presentedRequiredInformationInPublicSessions : Prop) (verifiedArchivedVersionApplies : Prop) : Prop
    :=
  verifiedArchivedVersionApplies ∧ (filedScheduleIIInformationWithinRegieTime ∧
    presentedRequiredInformationInPublicSessions)

/-- R-6.01 s. 76. Default statutory application thresholds only. -/
def powerDistributionRequestMeetsDefaultMinisterialGateThreshold (requestedKilowatts : Nat)
    (cryptoMiningRequest : Bool) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (requestedKilowatts ≥ (if cryptoMiningRequest then 50 else 5000))

/-- R-6.01 s. 76.2. Winter restriction for specified homes and grounds. -/
def winterPowerDisconnectionProhibitedForNonpayment (withinDecemberToMarch occupiesMainResidence
    electricDependentHeat latePaymentOrBreachOfPaymentAgreementGround : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (withinDecemberToMarch ∧ occupiesMainResidence ∧
    electricDependentHeat ∧ latePaymentOrBreachOfPaymentAgreementGround)

/-- R-6.01 s. 77. Ordinary customer-request duty. -/
def gasSupplyAndDistributionDutyApplies (qualifyingRequest withinServedTerritory applicableDispensation
    : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (qualifyingRequest ∧ withinServedTerritory ∧ ¬
    applicableDispensation)

/-- R-6.01 s. 78. Application for distribution order. -/
def gasDistributionRefusalApplicationAvailable (personRefusedDistributionByDistributor : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (personRefusedDistributionByDistributor)

/-- R-6.01 s. 79. First paragraph discretionary grounds. -/
def gasDistributionDispensationAtRequestCore (consumerOrDistributorRequested
    regieFindsPublicInterestRequires regieFindsCostWouldNotBeBorneByApplicant : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (consumerOrDistributorRequested ∧ (regieFindsPublicInterestRequires ∨
    regieFindsCostWouldNotBeBorneByApplicant))

/-- R-6.01 s. 79.1. Ministerial exemption prerequisites. -/
def renewableAlternativeGasDistributionExemptionCore (consultedRegie eligibleAlternativeSupply
    demonstratedEquivalentSafeReasonablyPricedSupply integratedEnergyPlanComplies : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (consultedRegie ∧ eligibleAlternativeSupply ∧
    demonstratedEquivalentSafeReasonablyPricedSupply ∧ integratedEnergyPlanComplies)

/-- R-6.01 s. 79.2. Application, maximum and no-increase bound. -/
def renewableAlternativeGasRateBaseNoIncreaseCore (exemptDistributorApplied regieDeterminedMaximum
    allowedCostsDoNotIncreaseGasDistributionRate : Prop) (verifiedArchivedVersionApplies : Prop) : Prop
    :=
  verifiedArchivedVersionApplies ∧ (exemptDistributorApplied ∧ regieDeterminedMaximum ∧
    allowedCostsDoNotIncreaseGasDistributionRate)

/-- R-6.01 s. 79.3. Ministerial authorization gate. -/
def renewableAlternativeDistributionCostAuthorizationCore (distributorApplied
    demonstratedEligibleSupplyInServedTerritory integratedEnergyPlanComplies : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (distributorApplied ∧ demonstratedEligibleSupplyInServedTerritory ∧
    integratedEnergyPlanComplies)

/-- R-6.01 s. 79.4. Publication duty. -/
def renewableAlternativeGasMinisterialOrderPublicationComplies (orderUnder79Point1Or79Point3
    publishedOnDepartmentWebsite : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (orderUnder79Point1Or79Point3 → publishedOnDepartmentWebsite)

/-- R-6.01 s. 80. Transfer and amalgamation gate. -/
def exclusiveGasEnterpriseTransferRequiresGovernmentAuthorization
    (enterpriseOperatesUnderExclusiveRights transfersEnterpriseOrAmalgamatesCoveredLegalPerson : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (enterpriseOperatesUnderExclusiveRights ∧
    transfersEnterpriseOrAmalgamatesCoveredLegalPerson)

/-- R-6.01 s. 81. Approval for direct or indirect cross-interest. -/
def relatedGasSupplyContractRegieApprovalRequired (gasSupplyContract supplierHasInterestInDistributor
    distributorHasInterestInSupplier : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (gasSupplyContract ∧ (supplierHasInterestInDistributor ∨
    distributorHasInterestInSupplier))

/-- R-6.01 s. 82. Imported powers for qualifying pipelines irrespective of crossing territory. -/
def gasDistributorImportedPipelinePowersCore (pipelineSuppliesConsumersInExclusiveTerritory
    compliesWithApplicableImportedC44Conditions : Prop) (verifiedArchivedVersionApplies : Prop) : Prop
    :=
  verifiedArchivedVersionApplies ∧ (pipelineSuppliesConsumersInExclusiveTerritory ∧
    compliesWithApplicableImportedC44Conditions)

/-- R-6.01 s. 83. Acquisition by agreement or expropriation. -/
def gasDistributorPropertyAcquisitionPowerCore (rightOfWayServitudeOrImmovable
    requiredForRightsInExclusiveTerritory : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (rightOfWayServitudeOrImmovable ∧
    requiredForRightsInExclusiveTerritory)

/-- R-6.01 s. 84. Agreement or Régie conditions. -/
def gasDistributorMunicipalPublicInstallationConditionsCore (municipalPublicSite agreedConditionsMet
    absentAgreement regieConditionsMet : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (municipalPublicSite ∧ (agreedConditionsMet ∨ (absentAgreement ∧
    regieConditionsMet)))

/-- R-6.01 s. 85. Cross-reference for illegal connections, meter damage and equipment seizure exemption.
    -/
def gasDistributorBenefitsFromC44SpecifiedRules (naturalGasDistributor issueCoveredByC44Sections87_89_94
    : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (naturalGasDistributor ∧ issueCoveredByC44Sections87_89_94)

/-- R-6.01 s. 85.1. Annual filing and locations. -/
def coveredDistributorRegistrationComplies (coveredBySection2Point1 filedWithRegieByMarch31
    listedEachEstablishmentLocation : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredBySection2Point1 → filedWithRegieByMarch31 ∧
    listedEachEstablishmentLocation)

/-- R-6.01 s. 85.1.1. Six-month filing and publication, 15-year horizon. -/
def powerTransmissionDevelopmentPlanFilingComplies (monthsFromSupplyPlanApproval planYears : Nat)
    (filedWithRegie availableOnline alignedWithIntegratedPlan supplyPlanTakenIntoAccount : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (monthsFromSupplyPlanApproval ≤ 6 ∧ planYears = 15 ∧ filedWithRegie ∧
    availableOnline ∧ alignedWithIntegratedPlan ∧ supplyPlanTakenIntoAccount)

/-- R-6.01 s. 85.1.2. Online reporting duty. -/
def powerTransmissionCapabilityPublicationComplies
    (onlineIndustrialConsumptionAndConnectionCapabilityInformation : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (onlineIndustrialConsumptionAndConnectionCapabilityInformation)

/-- R-6.01 s. 85.1.3. Submission and postapproval publication. -/
def powerTransmissionConductCodePublicationComplies (submittedFairAccessCode approvedByRegie
    publishedByCarrier : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (submittedFairAccessCode ∧ (approvedByRegie → publishedByCarrier))

/-- R-6.01 s. 85.2. Reliability mandate. -/
def energyBoardTransmissionReliabilityMandate
    (ensuresQuebecPowerTransmissionFollowsAdoptedReliabilityStandards : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (ensuresQuebecPowerTransmissionFollowsAdoptedReliabilityStandards)

/-- R-6.01 s. 85.3. Five coverage categories. -/
def energyBoardReliabilityDivisionApplies (qualifyingConnectedFacility
    ownerOrOperatorOfTransmissionSystem qualifyingConnectedProductionFacility
    qualifyingConnectedDistributor qualifyingTransmissionAgreementUser : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (qualifyingConnectedFacility ∨ ownerOrOperatorOfTransmissionSystem ∨
    qualifyingConnectedProductionFacility ∨ qualifyingConnectedDistributor ∨
    qualifyingTransmissionAgreementUser)

/-- R-6.01 s. 85.4. Expert agreement gate and fee terms. -/
def energyBoardReliabilityExpertAgreementCore (demonstratedExpertise coveredPurpose lawfulAgreement
    remunerationCalculationAndPaymentTerms : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (demonstratedExpertise ∧ coveredPurpose ∧ lawfulAgreement ∧
    remunerationCalculationAndPaymentTerms)

/-- R-6.01 s. 85.5. Mandatory designation and conditions. -/
def quebecReliabilityCoordinatorDesignationComplies (regieDesignatedCoordinator determinedConditions :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (regieDesignatedCoordinator ∧ determinedConditions)

/-- R-6.01 s. 85.6. Required filing contents. -/
def quebecReliabilityCoordinatorFilingComplies (filedStandardsAndApplicableVariants
    relevanceAndImpactEvaluation coveredEntityIdentifyingParticulars : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (filedStandardsAndApplicableVariants ∧ relevanceAndImpactEvaluation ∧
    coveredEntityIdentifyingParticulars)

/-- R-6.01 s. 85.7. Adoption and commencement. -/
def energyBoardReliabilityStandardAdoptionComplies (regieAdoptedStandards setCommencementDate : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (regieAdoptedStandards ∧ setCommencementDate)

end QuebecLaw.EnergyBoard.Provisions093To138
