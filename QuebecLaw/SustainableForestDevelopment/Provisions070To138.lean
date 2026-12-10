namespace QuebecLaw.SustainableForestDevelopment.Provisions070To138

/-- A-18.1, s. 62. -/
def plannedDevelopmentCoreAuthorized
    (ministerPerforms qualifiedEnterprisePerforms underQualifiedEnterpriseSupervision : Prop) : Prop :=
  ministerPerforms ∨ qualifiedEnterprisePerforms ∨ underQualifiedEnterpriseSupervision

/-- A-18.1, s. 63. -/
def unallocatedPlannedTimberDispositionAllowed
    (plannedHarvest unallocated auctionOrMinisterPricedPlantSale : Prop) : Prop :=
  plannedHarvest ∧ unallocated ∧ auctionOrMinisterPricedPlantSale

/-- A-18.1, s. 65. -/
def supervisionMandate (ministerSupervisesForestOperations : Prop) : Prop :=
  ministerSupervisesForestOperations

/-- A-18.1, s. 66. -/
def forestActivityReportMayBeRequired
    (personOrBody carriesOutDevelopmentInStateForests : Prop) : Prop :=
  personOrBody ∧ carriesOutDevelopmentInStateForests

/-- A-18.1, s. 67. -/
def inspectionIdentityCompliant
    (requested identified producedMinisterSignedCertificate : Prop) : Prop :=
  requested → identified ∧ producedMinisterSignedCertificate

/-- A-18.1, s. 68. -/
def forestActivityOrderEffective
    (unlawfulOrNoncompliant reasonsIncluded servedOnOffender : Prop) : Prop :=
  unlawfulOrNoncompliant ∧ reasonsIncluded ∧ servedOnOffender

/-- A-18.1, s. 69. -/
def increasedProductionListDutySatisfied (upToDate public : Prop) : Prop :=
  upToDate ∧ public

/-- A-18.1, s. 70. -/
def timberScalingMayBeRequired (authorizedStateForestHarvester : Prop) : Prop :=
  authorizedStateForestHarvester

/-- A-18.1, s. 71. -/
def scalingStandardsVerificationAuthority
    (ministerAuthorized coveredStateForestTimber : Prop) : Prop :=
  ministerAuthorized ∧ coveredStateForestTimber

/-- A-18.1, s. 72. -/
def scalingStandardRegulationAvailable
    (governmentRegulation addressesScalingStateForestTimber : Prop) : Prop :=
  governmentRegulation ∧ addressesScalingStateForestTimber

/-- A-18.1, s. 73. -/
def forestryPermitRequired (stateForestDevelopment listedActivity : Prop) : Prop :=
  stateForestDevelopment ∧ listedActivity

/-- A-18.1, s. 74. -/
def permitIssuanceBarred (outstandingDuesPayableUnderAct : Prop) : Prop :=
  outstandingDuesPayableUnderAct

/-- A-18.1, s. 75. -/
def permitHolderCoreCompliance
    (duesPaid permitConditionsSatisfied prescribedConditionsSatisfied : Prop) : Prop :=
  duesPaid ∧ permitConditionsSatisfied ∧ prescribedConditionsSatisfied

/-- A-18.1, s. 76. -/
def fallbackPermitDuesRatesApply (regulationOtherwiseSetsDues : Prop) : Prop :=
  ¬ regulationOtherwiseSetsDues

/-- A-18.1, s. 77. -/
def ordinaryPermitTermAllowed (ordinaryPermit : Prop) (months : Nat) : Prop :=
  ordinaryPermit ∧ months ≤ 12

/-- A-18.1, s. 78. -/
def forestryPermitTransferPermitted (regulationListsCase satisfiesRegulatoryTerms : Prop) : Prop :=
  regulationListsCase ∧ satisfiesRegulatoryTerms

/-- A-18.1, s. 79. -/
def permitSuspensionOrCancellationAvailable
    (unpaidDues noLongerEligible classifiedOtherGround : Prop) : Prop :=
  unpaidDues ∨ noLongerEligible ∨ classifiedOtherGround

/-- A-18.1, s. 80. -/
def sugarBushSpecialRulesApply (sugarBushManagementPermit : Prop) : Prop :=
  sugarBushManagementPermit

/-- A-18.1, s. 81. -/
def sugarBushPermitExpiry (issueYear : Nat) : Nat × Nat × Nat :=
  (issueYear + 5, 12, 31)

/-- A-18.1, s. 82. -/
def sugarBushPermitProtectionChangeAvailable
    (qualifyingDisturbance protectsAffectedBushOrResources : Prop) : Prop :=
  qualifyingDisturbance ∧ protectsAffectedBushOrResources

/-- A-18.1, s. 83. -/
def sugarBushAreaIncreaseAvailable
    (application requiredRoadsAndBuildingsBuilt : Prop) (operatingPercent qualifyingYears : Nat) : Prop :=
  application ∧ requiredRoadsAndBuildingsBuilt ∧ 90 ≤ operatingPercent ∧ 2 ≤ qualifyingYears

/-- A-18.1, s. 83.1. -/
def partialSugarBushTransferChangeAllowed
    (regulationListsCase regulatoryConditionsMet : Prop) : Prop :=
  regulationListsCase ∧ regulatoryConditionsMet

/-- A-18.1, s. 84. -/
def exceptionalEcosystemExclusionAvailable
    (classifiedExceptional ministerFindsAdverseBiodiversityRisk : Prop) : Prop :=
  classifiedExceptional ∧ ministerFindsAdverseBiodiversityRisk

/-- A-18.1, s. 85. -/
def sugarBushRenewalCore
    (duesAndFeesPaid compliant reportSatisfiedIfRequired : Prop) (averageOperatingPercent : Nat) : Prop :=
  duesAndFeesPaid ∧ compliant ∧ reportSatisfiedIfRequired ∧ 50 ≤ averageOperatingPercent

/-- A-18.1, s. 86. -/
def specialSugarBushSuspensionGate (classifiedSection86Ground section79ConditionsMet : Prop) : Prop :=
  classifiedSection86Ground ∧ section79ConditionsMet

/-- A-18.1, s. 86.1. -/
def processingPlantHarvestSpecialRulesApply (harvestPermitToSupplyProcessingPlant : Prop) : Prop :=
  harvestPermitToSupplyProcessingPlant

/-- A-18.1, s. 86.2. -/
def ordinaryHarvestPermitApplicantEligible
    (legalPersonOrBody holdsOperatingPermit relatedToPermitHolder : Prop) : Prop :=
  legalPersonOrBody ∧ ¬ holdsOperatingPermit ∧ ¬ relatedToPermitHolder

/-- A-18.1, s. 86.3. -/
def processingPlantHarvestPermitIssuance
    (allowableCutSufficient ministerFindsPublicInterest consistentWithSustainableDevelopment : Prop) : Prop :=
  allowableCutSufficient ∧ ministerFindsPublicInterest ∧ consistentWithSustainableDevelopment

/-- A-18.1, s. 86.4. -/
def processingPlantHarvestPermitTermAllowed
    (years : Nat) (shorterNeededForForestPlanning : Prop) : Prop :=
  years = 5 ∨ (years < 5 ∧ shorterNeededForForestPlanning)

/-- A-18.1, s. 86.5. -/
def processingPlantHarvestRegistrationSatisfied
    (enteredInPublicRegister noticePublishedInGazette : Prop) : Prop :=
  enteredInPublicRegister ∧ noticePublishedInGazette

/-- A-18.1, s. 86.6. -/
def processingPlantHarvestPermitTransferBarred
    (qualifyingProcessingPlantHarvestPermit : Prop) : Prop :=
  qualifyingProcessingPlantHarvestPermit

/-- A-18.1, s. 87. -/
def permitTransferRegulationPower
    (ministerRegulation determinesCasesOrConditionsForTransfer : Prop) : Prop :=
  ministerRegulation ∧ determinesCasesOrConditionsForTransfer

/-- A-18.1, s. 88. -/
def timberSupplyGuaranteeOrdinaryGrantAvailable
    (operatesOrPlansPlant sufficientAllowableCut publicInterest sustainableDevelopment : Prop) : Prop :=
  operatesOrPlansPlant ∧ sufficientAllowableCut ∧ publicInterest ∧ sustainableDevelopment

/-- A-18.1, s. 89. -/
def guaranteeRegistrationSatisfied (enteredInPublicRegister gazetteNoticePublished : Prop) : Prop :=
  enteredInPublicRegister ∧ gazetteNoticePublished

/-- A-18.1, s. 90. -/
def guaranteeAnnualPurchaseEntitlement
    (guaranteeHolder coveredStateForestRegion suppliesDesignatedPlant : Prop) : Prop :=
  guaranteeHolder ∧ coveredStateForestRegion ∧ suppliesDesignatedPlant

/-- A-18.1, s. 91. -/
def residualVolumesAssessmentCore
    (consideredPlantRequirements consideredSection119IfApplicable consideredOtherSources : Prop) : Prop :=
  consideredPlantRequirements ∧ consideredSection119IfApplicable ∧ consideredOtherSources

/-- A-18.1, s. 92. -/
def annualOutboundTransferCompliant
    (ministerInformed prescribedManner receivingPlantHasGuarantee : Prop) (annualCountedVolume cap : Nat) : Prop :=
  ministerInformed ∧ prescribedManner ∧ receivingPlantHasGuarantee ∧ annualCountedVolume ≤ cap

/-- A-18.1, s. 93. -/
def exceptionalTransferImpactAssessment
    (regionalAndLocalEconomy consideredPrivateForestMarketing : Prop) : Prop :=
  regionalAndLocalEconomy ∧ consideredPrivateForestMarketing

/-- A-18.1, s. 94. -/
def timberSupplyGuaranteeTransferBarred (timberSupplyGuarantee : Prop) : Prop :=
  timberSupplyGuarantee

/-- A-18.1, s. 95. -/
def guaranteeDuesPaymentCompliant
    (paidByHolder timberTariffRate termsAndScheduleFollowed : Prop) : Prop :=
  paidByHolder ∧ timberTariffRate ∧ termsAndScheduleFollowed

/-- A-18.1, s. 97. -/
def guaranteeOverdueInterestAccrues (daysSinceBilling : Nat) (unpaidBalance : Prop) : Prop :=
  30 ≤ daysSinceBilling ∧ unpaidBalance

/-- A-18.1, s. 98. -/
def annualGuaranteeVolumeWaiverAvailable (currentYearsAnnualVolume holderWaives : Prop) : Prop :=
  currentYearsAnnualVolume ∧ holderWaives

/-- A-18.1, s. 99. -/
def affectedTimberRejectionBarred (affectedByDisturbanceOrInterference waiver : Prop) : Prop :=
  affectedByDisturbanceOrInterference ∧ ¬ waiver

/-- A-18.1, s. 100. -/
def purchaseDecisionCalendarDuty (ministerEstablishesCalendar sendsToHolder : Prop) : Prop :=
  ministerEstablishesCalendar ∧ sendsToHolder

/-- A-18.1, s. 101. -/
def waivedTimberLaterClaimsBarred (actualOrDeemedWaiver subsequentYear : Prop) : Prop :=
  actualOrDeemedWaiver ∧ subsequentYear

/-- A-18.1, s. 102. -/
def waivedTimberDispositionAvailable
    (actualOrDeemedWaiver ministerDetermines standingAuctionOrQualifiedSale : Prop) : Prop :=
  actualOrDeemedWaiver ∧ ministerDetermines ∧ standingAuctionOrQualifiedSale

/-- A-18.1, s. 103. -/
def volumeShortfallCompensationBarred (qualifyingAnnualShortfall statutoryCause : Prop) : Prop :=
  qualifyingAnnualShortfall ∧ statutoryCause

/-- A-18.1, s. 103.1. -/
def guaranteeTimberContractContents
    (volumesBySpeciesOrGroup areasOfOrigin standingOrHarvested : Prop) : Prop :=
  volumesBySpeciesOrGroup ∧ areasOfOrigin ∧ standingOrHarvested

/-- A-18.1, s. 103.2. -/
def partialDeliveryLiabilityExcluded
    (holderDamageDueToPartialDelivery statutoryNonDeliveryGround : Prop) : Prop :=
  holderDamageDueToPartialDelivery ∧ statutoryNonDeliveryGround

/-- A-18.1, s. 103.3. -/
def holderResponsibleForHarvest (purchasedStandingTimber statutoryException : Prop) : Prop :=
  purchasedStandingTimber ∧ ¬ statutoryException

/-- A-18.1, s. 103.4. -/
def harvestAgreementDisclosureDuty (agreementInformationPubliclyAvailable : Prop) : Prop :=
  agreementInformationPubliclyAvailable

/-- A-18.1, s. 103.5. -/
def harvestRefusalAvailable (responsibleGuaranteeHolder priorQualifyingFailure : Prop) : Prop :=
  responsibleGuaranteeHolder ∧ priorQualifyingFailure

/-- A-18.1, s. 103.6. -/
def multiHolderAgreementSignaturesCompliant (allResponsibleGuaranteeHoldersSigned : Prop) : Prop :=
  allResponsibleGuaranteeHoldersSigned

/-- A-18.1, s. 103.7. -/
def ordinaryMultipleHolderHarvestAgreementAllowed
    (multipleHolders integrationAgreementSignedByAllConcerned : Prop) : Prop :=
  multipleHolders ∧ integrationAgreementSignedByAllConcerned

/-- A-18.1, s. 103.8. -/
def agreedDisputeMechanismAvailable
    (alreadyAgreed ministerConsents filedUnderAgreedTerms : Prop) : Prop :=
  alreadyAgreed ∧ ministerConsents ∧ filedUnderAgreedTerms

/-- A-18.1, s. 104. -/
def timberSupplyGuaranteeTermAllowed (years : Nat) (shorterNeededForPlanning : Prop) : Prop :=
  years = 5 ∨ (years < 5 ∧ shorterNeededForPlanning)

/-- A-18.1, s. 105. -/
def fiveYearRevisionAvailable
    (reviewComplete ministerFindsExpedient holderHeardOrGivenOpportunity : Prop) : Prop :=
  reviewComplete ∧ ministerFindsExpedient ∧ holderHeardOrGivenOpportunity

/-- A-18.1, s. 106. -/
def inYearRevisionCutChangeAvailable
    (holderGivenOpportunity changedCutInCoveredUnit newCutInForce : Prop) : Prop :=
  holderGivenOpportunity ∧ changedCutInCoveredUnit ∧ newCutInForce

/-- A-18.1, s. 107. -/
def regionalApportionmentAvailable (allowableCutReduced regionalOrAdjacentHolders : Prop) : Prop :=
  allowableCutReduced ∧ regionalOrAdjacentHolders

/-- A-18.1, s. 108. -/
def consensualGuaranteeModificationAllowed (ministerActs holderConsents : Prop) : Prop :=
  ministerActs ∧ holderConsents

/-- A-18.1, s. 109. -/
def cancellationBlockedAfterTimelyPlan (timelyResumptionPlan : Prop) (daysSincePlan : Nat) : Prop :=
  timelyResumptionPlan ∧ daysSincePlan < 30

/-- A-18.1, s. 110. -/
def guaranteeSuspensionAvailable
    (section109GroundOneToThree failedToJoinOrganizations unpaidOrganizationAssessment : Prop) : Prop :=
  section109GroundOneToThree ∨ failedToJoinOrganizations ∨ unpaidOrganizationAssessment

/-- A-18.1, s. 111. -/
def guaranteeActionRecorded (noticeUnder109Or110 enteredInPublicRegister : Prop) : Prop :=
  noticeUnder109Or110 ∧ enteredInPublicRegister

/-- A-18.1, s. 112. -/
def guaranteeTerminatesWithoutNotice
    (permanentPlantClosure assignmentOrBankruptcy legalPersonDissolvedOrWoundUp : Prop) : Prop :=
  permanentPlantClosure ∨ assignmentOrBankruptcy ∨ legalPersonDissolvedOrWoundUp

/-- A-18.1, s. 113. -/
def guaranteeTerminatesOnRequest (requestFromGuaranteeHolder : Prop) : Prop :=
  requestFromGuaranteeHolder

/-- A-18.1, s. 114. -/
def terminatedGuaranteeTimberDispositionAvailable
    (guaranteeTerminated beforeNextFiveYearReview ministerChoosesListedDisposition : Prop) : Prop :=
  guaranteeTerminated ∧ beforeNextFiveYearReview ∧ ministerChoosesListedDisposition

/-- A-18.1, s. 115. -/
def transferVolumeRegulationAvailable
    (governmentRegulation concernsInboundOrOutboundSection92 : Prop) : Prop :=
  governmentRegulation ∧ concernsInboundOrOutboundSection92

end QuebecLaw.SustainableForestDevelopment.Provisions070To138
