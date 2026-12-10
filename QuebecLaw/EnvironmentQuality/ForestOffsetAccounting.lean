namespace QuebecLaw.EnvironmentQuality.ForestOffsetAccounting

def inputAmendmentBar41
    (inputUsedForIssuance laterDisturbanceOrReportingUpdate coveredScenario : Prop) : Prop :=
  inputUsedForIssuance ∧ laterDisturbanceOrReportingUpdate ∧ coveredScenario

def modificationRegister42
    (keptForProjectDuration coversBothScenarios describesMainModifications : Prop) : Prop :=
  keptForProjectDuration ∧ coversBothScenarios ∧ describesMainModifications

def baselineCurve43
    (eachStratumUsesApplicableBaselineMethod : Prop) : Prop :=
  eachStratumUsesApplicableBaselineMethod

def projectGrowthCurve44
    (eachStratumHasModelCurve representsLandManagementAndBiophysicalEffects : Prop) : Prop :=
  eachStratumHasModelCurve ∧ representsLandManagementAndBiophysicalEffects

def agroforestryGrowthEvidence45
    (agroforestry coversAllPlantGroups supportingDataOrMethodsDocumented : Prop) : Prop :=
  agroforestry → coversAllPlantGroups ∧ supportingDataOrMethodsDocumented

def biomassVolumeConversion46
    (eachApplicablePlantStratumConvertedUsingScheduleE : Prop) : Prop :=
  eachApplicablePlantStratumConvertedUsingScheduleE

def stratumAgeBasis47
    (applicableBaselineBasis projectPlantingOrSowingYearBasis : Prop) : Prop :=
  applicableBaselineBasis ∧ projectPlantingOrSowingYearBasis

def growthCurveConsistency48
    (measuresConsistentModel observedInconsistency curveAdjusted adjustmentDocumented : Prop) : Prop :=
  measuresConsistentModel ∧ (observedInconsistency → curveAdjusted ∧ adjustmentDocumented)

def harvestedVolumeInput49
    (actualPercentageAvailable usesActual usesEstimate includedInventoryAndScalingData : Prop) : Prop :=
  includedInventoryAndScalingData ∧ (actualPercentageAvailable → usesActual) ∧ (¬ actualPercentageAvailable → usesEstimate)

def merchantableReservoirInput50
    (generatedSoftwoodAndHardwoodData enteredInCalculationTool : Prop) : Prop :=
  generatedSoftwoodAndHardwoodData ∧ enteredInCalculationTool

def forestProductAccounting51
    (usesSoftwareOutput applicableMatrixAndHalfLifeUsed : Prop) : Prop :=
  usesSoftwareOutput ∧ applicableMatrixAndHalfLifeUsed

def forestProductStock52
    (computedUsingEquation6 : Prop) : Prop :=
  computedUsingEquation6

def earlyRulesApply53
    (earlyProject : Prop) : Prop :=
  earlyProject

def earlySimulation54
    (usesBothInitialInventories reconstitutesStartToFiling simulatesFollowingCentury : Prop) : Prop :=
  usesBothInitialInventories ∧ reconstitutesStartToFiling ∧ simulatesFollowingCentury

def earlyReferenceReservoirs55
    (usesEquivalentLotInventory excludingSoil linkedToSelectedCurve adjustedIfInconsistent : Prop) : Prop :=
  usesEquivalentLotInventory ∧ excludingSoil ∧ linkedToSelectedCurve ∧ adjustedIfInconsistent

def equivalentLotGate56
    (projectAndEquivalentImageryTimely categoriesAndCharacteristicsDefined absenceOfSignificantDifference : Prop) : Prop :=
  projectAndEquivalentImageryTimely ∧ categoriesAndCharacteristicsDefined ∧ absenceOfSignificantDifference

def earlySoilStockRecorded57
    (stockComputedUsingEquation7 enteredForBothScenarios : Prop) : Prop :=
  stockComputedUsingEquation7 ∧ enteredForBothScenarios

def earlyProjectInitialReservoir58
    (projectLotInitialInventoryUsed : Prop) : Prop :=
  projectLotInitialInventoryUsed

def reconstitutedGrowthCurve59
    (allReservoirsSimulatedFromInitialInventory ageVolumeConsistent adjustedIfInconsistent : Prop) : Prop :=
  allReservoirsSimulatedFromInitialInventory ∧ ageVolumeConsistent ∧ adjustedIfInconsistent

def fertilizerFluxReporting60
    (periodEndBothScenarios calculationEnteredInLatestTool includedInOutcome : Prop) : Prop :=
  periodEndBothScenarios ∧ calculationEnteredInLatestTool ∧ includedInOutcome

def fertilizerBaseline61
    (activeAgriculturalAfforestation fivePriorYearsAverageUsed : Prop) : Prop :=
  activeAgriculturalAfforestation → fivePriorYearsAverageUsed

def nitrousOxideAccounting62
    (usesEquation8 enteredInLatestCalculationTool atEndOfReportingPeriod : Prop) : Prop :=
  usesEquation8 ∧ enteredInLatestCalculationTool ∧ atEndOfReportingPeriod

def fossilFuelFluxReporting63
    (periodEndBothScenarios calculationEnteredInLatestTool includedInOutcome : Prop) : Prop :=
  periodEndBothScenarios ∧ calculationEnteredInLatestTool ∧ includedInOutcome

def fossilFuelEmissions64
    (computedWithPrescribedEquations : Prop) : Prop :=
  computedWithPrescribedEquations

def fuelConsumption65
    (computedWithEquation101 applicableScheduleHFactors : Prop) : Prop :=
  computedWithEquation101 ∧ applicableScheduleHFactors

def leakageDetermination66
    (assessmentAtEndOfReportingPeriod : Prop) : Prop :=
  assessmentAtEndOfReportingPeriod

def leakageFromRates67
    (ratesVerified : Prop) (ownerRate municipalityRate : Int) : Prop :=
  ratesVerified ∧ municipalityRate < ownerRate

def municipalForestArea68
    (areaAtStart areaAtEnd recordedInPlanAndReportAsApplicable statesSourcesAndApproach : Prop) : Prop :=
  areaAtStart ∧ areaAtEnd ∧ recordedInPlanAndReportAsApplicable ∧ statesSourcesAndApproach

def defaultRateApplies69
    (municipalRateCannotBeEstablishedUsingEquation12 : Prop) : Prop :=
  municipalRateCannotBeEstablishedUsingEquation12

def leakageQuantification70
    (projectLeakage quantifiedAllRelevantDeforestedAreasInSoftware : Prop) : Prop :=
  projectLeakage → quantifiedAllRelevantDeforestedAreasInSoftware

def projectOutcomeInputs71
    (titleIIIData enteredInLatestCalculationTool : Prop) : Prop :=
  titleIIIData ∧ enteredInLatestCalculationTool

def issuanceDataPreservation72
    (coveredRequestData retained subsequentlyModified : Prop) : Prop :=
  coveredRequestData ∧ retained ∧ ¬ subsequentlyModified

def harvestRadiativeEffect73
    (issuanceRequest entireReportingPeriodProcessingEffectCounted : Prop) : Prop :=
  issuanceRequest → entireReportingPeriodProcessingEffectCounted

def earlyReportingPeriod74
    (earlyProjectBeforeDecember312006 startsAtProjectStart endsIn2006 : Prop) : Prop :=
  earlyProjectBeforeDecember312006 → startsAtProjectStart ∧ endsIn2006

def outcomeUsesRequiredScenarios75
    (baselineAndProjectUseEquations13To18 baselineMinusProject : Prop) : Prop :=
  baselineAndProjectUseEquations13To18 ∧ baselineMinusProject

def projectFiling76
    (prerequisiteStagesComplete withinSection5Deadline noticePlanAndVerificationSentTogether : Prop) : Prop :=
  prerequisiteStagesComplete ∧ withinSection5Deadline ∧ noticePlanAndVerificationSentTogether

def ministerProjectDecision77
    (completeProject writtenEligibilityAndValidityDecision confirmedEligibility codeForwarded : Prop) (daysFromReceipt : Nat) : Prop :=
  completeProject ∧ writtenEligibilityAndValidityDecision ∧ daysFromReceipt ≤ 90 ∧ (confirmedEligibility → codeForwarded)

def noticeContents78
    (identityAndAccount dateAndLocation projectDescription ownership accuracyDeclaration : Prop) : Prop :=
  identityAndAccount ∧ dateAndLocation ∧ projectDescription ∧ ownership ∧ accuracyDeclaration

def planCorrection79
    (verifiedDefectsInBaselineOrReferenceSimulation correctedBeforeFiling : Prop) : Prop :=
  verifiedDefectsInBaselineOrReferenceSimulation → correctedBeforeFiling

def planContents80
    (allApplicablePlanInformationAndDocuments : Prop) : Prop :=
  allApplicablePlanInformationAndDocuments


/-- Supplied statistical result is represented in millionths. -/
def statisticallySignificant56 (testResultMillionths : Nat) : Prop :=
  testResultMillionths < 50000

/-- Scaled numerator of Equation 7. Divide by 10,000 in the units of the supplied stock. -/
def initialSoilStockScaled57 (inventoryYear carbonStockPerHectare : Int) : Int :=
  (10000 + (inventoryYear - 1990) * 167) * carbonStockPerHectare

def minimumFallbackRatePercent69 : Nat := 2

def outcome75 (baselineResult projectResult : Int) : Int :=
  baselineResult - projectResult

end QuebecLaw.EnvironmentQuality.ForestOffsetAccounting
