namespace QuebecLaw.EnergyBoard.Provisions047To092

/-- R-6.01, s. 41. -/
def ordinaryReviewOrInjunctionBarApplies
    (verifiedEditionApplicability : Prop) (ordinaryJudicialReviewOrInjunction againstRegieOrCommissionerActingOfficially jurisdictionalQuestion : Prop) : Prop :=
  verifiedEditionApplicability ∧ (ordinaryJudicialReviewOrInjunction ∧
    againstRegieOrCommissionerActingOfficially ∧ ¬ jurisdictionalQuestion)

/-- R-6.01, s. 42. -/
def ministerialEnergyAdviceRequired (verifiedEditionApplicability : Prop) (ministerSubmittedEnergyMatter : Prop) : Prop :=
  verifiedEditionApplicability ∧ (ministerSubmittedEnergyMatter)

/-- R-6.01, s. 43. -/
def inquiryOrInspectionDesignationAuthorized
    (verifiedEditionApplicability : Prop) (chairDesignatedInWriting statutoryPurpose : Prop) : Prop :=
  verifiedEditionApplicability ∧ (chairDesignatedInWriting ∧ statutoryPurpose)

/-- R-6.01, s. 44. -/
def inspectionEntryAuthorized (verifiedEditionApplicability : Prop) (designatedInspector qualifyingProperty reasonableHour : Prop) : Prop :=
  verifiedEditionApplicability ∧ (designatedInspector ∧ qualifyingProperty ∧ reasonableHour)

/-- R-6.01, s. 45. -/
def inspectorGoodFaithProceedingsBar
    (verifiedEditionApplicability : Prop) (designatedPerson officialActInPerformance goodFaith : Prop) : Prop :=
  verifiedEditionApplicability ∧ (designatedPerson ∧ officialActInPerformance ∧ goodFaith)

/-- R-6.01, s. 46. -/
def inspectionInterferenceProhibited (verifiedEditionApplicability : Prop) (designatedPerson performingDuties workHindered : Prop) : Prop :=
  verifiedEditionApplicability ∧ (designatedPerson ∧ performingDuties ∧ workHindered)

/-- R-6.01, s. 47. -/
def informationMisconductProhibited
    (verifiedEditionApplicability : Prop) (refusedStatutorilyRequiredInformationOrDocument madeConcurredOrAuthorizedFalseOrMisleadingStatement inspectionOrRegieOrderOrRequest : Prop) : Prop :=
  verifiedEditionApplicability ∧ (refusedStatutorilyRequiredInformationOrDocument ∨ (madeConcurredOrAuthorizedFalseOrMisleadingStatement ∧
    inspectionOrRegieOrderOrRequest))

/-- R-6.01, s. 48. -/
def ordinaryElectricityReviewCompliant
    (verifiedEditionApplicability : Prop) (yearsInRateReview : Nat) (annualRequiredRevenueEstablished carrierJanuaryAndDistributorAprilApplicableDates : Prop) : Prop :=
  verifiedEditionApplicability ∧ (yearsInRateReview = 3 ∧
    annualRequiredRevenueEstablished ∧ carrierJanuaryAndDistributorAprilApplicableDates)

/-- R-6.01, s. 48.1. -/
def ordinaryGasRatePeriodCompliant (verifiedEditionApplicability : Prop) (months : Nat) (fromFirstDayOfRateYear : Prop) : Prop :=
  verifiedEditionApplicability ∧ (months = 12 ∧ fromFirstDayOfRateYear)

/-- R-6.01, s. 48.2. -/
def lowIncomeImpactDocumentRequired (verifiedEditionApplicability : Prop) (electricityOrGasDistributor coveredRateProcess : Prop) : Prop :=
  verifiedEditionApplicability ∧ (electricityOrGasDistributor ∧ coveredRateProcess)

/-- R-6.01, s. 49. -/
def requiredRevenuesMayBeEstablished
    (verifiedEditionApplicability : Prop) (eligibleElectricRateReview gasFirstRateYearReview gasSpecialCircumstancesReview : Prop) : Prop :=
  verifiedEditionApplicability ∧ (eligibleElectricRateReview ∨ gasFirstRateYearReview ∨ gasSpecialCircumstancesReview)

/-- R-6.01, s. 50. -/
def assetFairValueMatches (verifiedEditionApplicability : Prop) (originalCost depreciation assessedValue : Int) : Prop :=
  verifiedEditionApplicability ∧ (assessedValue = originalCost - depreciation)

/-- R-6.01, s. 51. -/
def renewableGasExpansionValueWithinCeiling
    (verifiedEditionApplicability : Prop) (excludedInjectionAssets consideredPrudentAndUseful : Prop) (includedValue rateBasedAmount maximumAmount : Int) : Prop :=
  verifiedEditionApplicability ∧ (excludedInjectionAssets ∧
    consideredPrudentAndUseful ∧ includedValue ≤ min rateBasedAmount maximumAmount)

/-- R-6.01, s. 52.1. -/
def electricityClassUniformityDuty (verifiedEditionApplicability : Prop) (independentSystemNorthOf53rdParallel : Prop) : Prop :=
  verifiedEditionApplicability ∧ (¬ independentSystemNorthOf53rdParallel)

/-- R-6.01, s. 52.1.1. -/
def independentSupplyDifferenceMatches (verifiedEditionApplicability : Prop) (costs operatingRevenues difference : Int) : Prop :=
  verifiedEditionApplicability ∧ (difference = costs - operatingRevenues)

/-- R-6.01, s. 52.1.2. -/
def fastChargingRevenueFactorsConsidered
    (verifiedEditionApplicability : Prop) (prudentUsefulAssets necessaryExpenditures operatingRevenuesConsidered : Prop) : Prop :=
  verifiedEditionApplicability ∧ (prudentUsefulAssets ∧ necessaryExpenditures ∧ operatingRevenuesConsidered)

/-- R-6.01, s. 52.2. -/
def ordinaryPowerSupplyCostMatches (verifiedEditionApplicability : Prop) (heritagePool excessContract excessOther total : Int) : Prop :=
  verifiedEditionApplicability ∧ (total = heritagePool + excessContract + excessOther)

/-- R-6.01, s. 52.2.1. -/
def specialContractSupplyCostMatches
    (verifiedEditionApplicability : Prop) (contractRate transmissionCost distributionCost supplyCost : Int) : Prop :=
  verifiedEditionApplicability ∧ (supplyCost = contractRate - transmissionCost - distributionCost)

/-- R-6.01, s. 52.3. -/
def priorReviewVarianceNoticeTimely
    (verifiedEditionApplicability : Prop) (daysBeforeFirstRateYear : Nat) (carrierOrDistributorNotifiedRegie : Prop) : Prop :=
  verifiedEditionApplicability ∧ (30 ≤ daysBeforeFirstRateYear ∧ carrierOrDistributorNotifiedRegie)

/-- R-6.01, s. 52.4. -/
def assistanceAndAgreementAmortizationPeriod (verifiedEditionApplicability : Prop) (years : Nat) : Prop :=
  verifiedEditionApplicability ∧ (years = 50)

/-- R-6.01, s. 52.4.1. -/
def domesticRateIncreaseWithinGovernmentCap
    (verifiedEditionApplicability : Prop) (qualifyingGovernmentCapApplies : Prop) (increase maximumIncrease : Int) : Prop :=
  verifiedEditionApplicability ∧ (qualifyingGovernmentCapApplies → increase ≤ maximumIncrease)

/-- R-6.01, s. 52.4.2. -/
def efficiencyServiceRateSettingAvailable
    (verifiedEditionApplicability : Prop) (electricDistributorApplied qualifyingOnsiteEfficiencyOrDemandResponseService : Prop) : Prop :=
  verifiedEditionApplicability ∧ (electricDistributorApplied ∧ qualifyingOnsiteEfficiencyOrDemandResponseService)

/-- R-6.01, s. 52.5. -/
def supplementalGasServiceRateSettingAvailable
    (verifiedEditionApplicability : Prop) (gasDistributorApplied qualifyingSupplementalService : Prop) : Prop :=
  verifiedEditionApplicability ∧ (gasDistributorApplied ∧ qualifyingSupplementalService)

/-- R-6.01, s. 52.6. -/
def renewableGasInjectionRateDuty
    (verifiedEditionApplicability : Prop) (distributorOrRenewableProducerApplied regieOwnInitiative : Prop) : Prop :=
  verifiedEditionApplicability ∧ (distributorOrRenewableProducerApplied ∨ regieOwnInitiative)

/-- R-6.01, s. 52.7. -/
def gasStorageRateDuty (verifiedEditionApplicability : Prop) (storageLicenceHolderApplied regieOwnInitiative : Prop) : Prop :=
  verifiedEditionApplicability ∧ (storageLicenceHolderApplied ∨ regieOwnInitiative)

/-- R-6.01, s. 52.8. -/
def electricDistributionRateDecisionAmendsSchedule
    (verifiedEditionApplicability : Prop) (regieDecisionFixesElectricDistributionRate : Prop) : Prop :=
  verifiedEditionApplicability ∧ (regieDecisionFixesElectricDistributionRate)

/-- R-6.01, s. 53. -/
def nonApprovedClientTariffProhibited
    (verifiedEditionApplicability : Prop) (coveredCarrierDistributorOrStorageLicensee imposedOrAgreedClientTerm prescribedTariffOrCondition : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredCarrierDistributorOrStorageLicensee ∧
    imposedOrAgreedClientTerm ∧ ¬ prescribedTariffOrCondition)

/-- R-6.01, s. 54. -/
def conflictingTariffStipulationWithoutEffect
    (verifiedEditionApplicability : Prop) (agreementStipulation conflictsWithApplicableTariff : Prop) : Prop :=
  verifiedEditionApplicability ∧ (agreementStipulation ∧ conflictsWithApplicableTariff)

/-- R-6.01, s. 55. -/
def governmentRequestedPriceInquiryRequired (verifiedEditionApplicability : Prop) (governmentRequestedCoveredPriceInquiry : Prop) : Prop :=
  verifiedEditionApplicability ∧ (governmentRequestedCoveredPriceInquiry)

/-- R-6.01, s. 56. -/
def priceInformationOrderComplianceRequired (verifiedEditionApplicability : Prop) (regieIssuedCoveredInformationOrder : Prop) : Prop :=
  verifiedEditionApplicability ∧ (regieIssuedCoveredInformationOrder)

/-- R-6.01, s. 57. -/
def steamOrFuelPriceAdviceRequired (verifiedEditionApplicability : Prop) (coveredPrices ownInitiative ministerRequested : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredPrices ∧ (ownInitiative ∨ ministerRequested))

/-- R-6.01, s. 58. -/
def consumerPriceInformationAvailable
    (verifiedEditionApplicability : Prop) (requestMade distributorPriceForSteamOrPetroleumProduct : Prop) : Prop :=
  verifiedEditionApplicability ∧ (requestMade ∧ distributorPriceForSteamOrPetroleumProduct)

/-- R-6.01, s. 58.1. -/
def loadingRampMinimumPricePublicationAvailable
    (verifiedEditionApplicability : Prop) (regiePeriodical gasolineOrDieselLoadingRampMinimumPrice : Prop) : Prop :=
  verifiedEditionApplicability ∧ (regiePeriodical ∧ gasolineOrDieselLoadingRampMinimumPrice)

/-- R-6.01, s. 59. -/
def retailerOperatingCostDeterminationRequired
    (verifiedEditionApplicability : Prop) (section67Purpose regieOwnInitiative ministerRequested : Prop) : Prop :=
  verifiedEditionApplicability ∧ (section67Purpose ∧ (regieOwnInitiative ∨ ministerRequested))

/-- R-6.01, s. 60. -/
def renewableElectricitySingleConsumerException
    (verifiedEditionApplicability : Prop) (renewableElectricity soleConsumer installationNeeds adjacentSite governmentAuthorizedOnConditions : Prop) : Prop :=
  verifiedEditionApplicability ∧ (renewableElectricity ∧
    soleConsumer ∧ installationNeeds ∧ adjacentSite ∧ governmentAuthorizedOnConditions)

/-- R-6.01, s. 61. -/
def consumerElectricityDistributionProhibited
    (verifiedEditionApplicability : Prop) (distributingToConsumer holdsTerritorialExclusiveRights qualifiesSection60ThirdParagraph : Prop) : Prop :=
  verifiedEditionApplicability ∧ (distributingToConsumer ∧ ¬ (holdsTerritorialExclusiveRights ∨ qualifiesSection60ThirdParagraph))

/-- R-6.01, s. 62. -/
def defaultDistributorTerritorialRights
    (verifiedEditionApplicability : Prop) (insideQuebec servedByNamedMunicipalOrCooperativeSystemOn1997May13 : Prop) : Prop :=
  verifiedEditionApplicability ∧ (insideQuebec ∧ ¬ servedByNamedMunicipalOrCooperativeSystemOn1997May13)

/-- R-6.01, s. 63. -/
def naturalGasDistributionExclusiveScope
    (verifiedEditionApplicability : Prop) (holdsTerritorialRight coveredSystemOperationOrPipelineDistribution : Prop) : Prop :=
  verifiedEditionApplicability ∧ (holdsTerritorialRight ∧ coveredSystemOperationOrPipelineDistribution)

/-- R-6.01, s. 64. -/
def governmentNaturalGasFranchiseGrantAvailable
    (verifiedEditionApplicability : Prop) (regieAdviceObtained eligiblePersonOrPartnership : Prop) : Prop :=
  verifiedEditionApplicability ∧ (regieAdviceObtained ∧ eligiblePersonOrPartnership)

/-- R-6.01, s. 65. -/
def exclusiveGasRightsApplicationCompliant
    (verifiedEditionApplicability : Prop) (writtenToRegie prescribedDocumentsIncluded prescribedFeesFiled : Prop) : Prop :=
  verifiedEditionApplicability ∧ (writtenToRegie ∧ prescribedDocumentsIncluded ∧ prescribedFeesFiled)

end QuebecLaw.EnergyBoard.Provisions047To092
