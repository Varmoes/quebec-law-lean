namespace QuebecLaw.EnvironmentQuality.ForestOffsetEligibility

/-- Q-2, r. 35.3.1, s. 1. Regulatory objects concerning forest offset projects. -/
def forestOffsetPurposeWithinScope (eligibility conditionsAndMethods informationAndRecords : Prop) : Prop :=
  eligibility ∨ conditionsAndMethods ∨ informationAndRecords

/-- Q-2, r. 35.3.1, s. 2. Afforestation definition for qualifying land. -/
def afforestationDefinitionMet (forestCoverCreatedArtificially landAssignedToNonforestryPurposes : Prop) : Prop :=
  forestCoverCreatedArtificially ∧ landAssignedToNonforestryPurposes

/-- Q-2, r. 35.3.1, s. 3. Eligible activity, promoter, location nexus, additionality and time period. -/
def forestProjectEligibilityGate (qualifyingActivity singleLotOrPart registeredPromoter quebecNexus voluntaryAtFiling withinEligibilityPeriod : Prop) : Prop :=
  qualifyingActivity ∧ singleLotOrPart ∧ registeredPromoter ∧ quebecNexus ∧ voluntaryAtFiling ∧ withinEligibilityPeriod

/-- Q-2, r. 35.3.1, s. 4. Site, species verification, characterization and land use gates. -/
def forestProjectSiteGate (quebec privatelyOwned verifiedSpeciesRequirement noOtherProgramCredits initialCharacterizationComplete applicableLandUseConditions : Prop) : Prop :=
  quebec ∧ privatelyOwned ∧ verifiedSpeciesRequirement ∧ noOtherProgramCredits ∧ initialCharacterizationComplete ∧ applicableLandUseConditions

/-- Q-2, r. 35.3.1, s. 5. Two filing deadlines depending on early-project status. -/
def projectFilingTimely (earlyProject withinSixtyMonthsOfCommencement withinTwoYearsFollowingStartYear : Prop) : Prop :=
  (earlyProject ∧ withinSixtyMonthsOfCommencement) ∨ (¬ earlyProject ∧ withinTwoYearsFollowingStartYear)

/-- Q-2, r. 35.3.1, s. 6. Early-project eligibility limited to afforestation. -/
def earlyActivityEligible (earlyProject afforestation : Prop) : Prop :=
  earlyProject ∧ afforestation

/-- Q-2, r. 35.3.1, s. 7. Eligibility tied to conditions in force on filing. -/
def eligibilityConditionsMet (withinProjectPeriod meetsConditionsAtFiling : Prop) : Prop :=
  withinProjectPeriod ∧ meetsConditionsAtFiling

/-- Q-2, r. 35.3.1, s. 8. Exclusive cutoff for early-project commencement. -/
def earlyProjectStartWithinCutoff (dateYYYYMMDD : Nat) : Prop :=
  dateYYYYMMDD < 20221229

/-- Q-2, r. 35.3.1, s. 9. Professional membership and demonstrable relevant expertise. -/
def forestEngineerQualificationsMet (orderMember relevantExpertise canDemonstrateExpertise : Prop) : Prop :=
  orderMember ∧ relevantExpertise ∧ canDemonstrateExpertise

/-- Q-2, r. 35.3.1, s. 10. Thirty-day notice and applicable content. -/
def forestTransferOrTerminationNoticeComplies (daysAfterEvent : Nat) (sentToMinister eventSpecificContents : Prop) : Prop :=
  daysAfterEvent ≤ 30 ∧ sentToMinister ∧ eventSpecificContents

/-- Q-2, r. 35.3.1, s. 11. Mandatory use of the applicable department form or template. -/
def departmentTemplatesUsed (usedApplicablePublishedForm : Prop) : Prop :=
  usedApplicablePublishedForm

/-- Q-2, r. 35.3.1, s. 12. Project duration and seven-year minimum retention. -/
def forestRecordsRetentionApplies (duringProject withinSevenYearsAfterEnd : Prop) : Prop :=
  duringProject ∨ withinSevenYearsAfterEnd

/-- Q-2, r. 35.3.1, s. 13. Use of specified reservoirs and activities for initial, issuance and other inventories. -/
def inventoryUsesCoveredReservoirs (verifiedTables1And2Scope : Prop) : Prop :=
  verifiedTables1And2Scope

/-- Q-2, r. 35.3.1, s. 14. Hundred-year stock accounting ceiling and ordinary double-credit exclusion. -/
def stockAttributionGate (yearsSinceSequestration : Nat) (alreadyCoveredByCredits : Prop) : Prop :=
  yearsSinceSequestration ≤ 100 ∧ ¬ alreadyCoveredByCredits

/-- Q-2, r. 35.3.1, s. 15. Initial characterization and core historical and stock inputs. -/
def initialCharacterizationScopeMet (beforeFiling requiredLandHistory activityHistoryIfApplicable initialStockInputs : Prop) : Prop :=
  beforeFiling ∧ requiredLandHistory ∧ activityHistoryIfApplicable ∧ initialStockInputs

/-- Q-2, r. 35.3.1, s. 16. Issuance inventory and reservoir-stock update. -/
def issuanceCharacterizationUpdateComplies (issuanceInventoryCompleted projectReservoirStockDetermined : Prop) : Prop :=
  issuanceInventoryCompleted ∧ projectReservoirStockDetermined

/-- Q-2, r. 35.3.1, s. 17. Method and inventory data required for both scenarios. -/
def inventoryMethodGate (verifiedChapterIIIMethod verifiedRequiredInventoryData : Prop) : Prop :=
  verifiedChapterIIIMethod ∧ verifiedRequiredInventoryData

/-- Q-2, r. 35.3.1, s. 18. Inventory report and professional signature. -/
def inventoryReportComplies (resultsCompiled reportRecorded signedByOrderMember : Prop) : Prop :=
  resultsCompiled ∧ reportRecorded ∧ signedByOrderMember

/-- Q-2, r. 35.3.1, s. 19. Coverage of survey units and cartographic strata. -/
def allSurveyStrataSampled (eachSurveyUnitContainsSamplingUnit everyProjectStratumRepresented : Prop) : Prop :=
  eachSurveyUnitContainsSamplingUnit ∧ everyProjectStratumRepresented

/-- Q-2, r. 35.3.1, s. 20. Ordinary method or documented and approved statutory alternative. -/
def samplingMethodComplies (prescribedMethod qualifyingAlternative verifiedDocumentation approvedByOrderMember : Prop) : Prop :=
  prescribedMethod ∨ (qualifyingAlternative ∧ verifiedDocumentation ∧ approvedByOrderMember)

/-- Q-2, r. 35.3.1, s. 21. Early and ordinary data timing for initial stocks. -/
def inventoryCollectionTimingComplies (earlyProject coincidesWithEarlyFilingActivities collectedBeforeQualifyingSiteWork : Prop) : Prop :=
  (earlyProject ∧ coincidesWithEarlyFilingActivities) ∨ (¬ earlyProject ∧ collectedBeforeQualifyingSiteWork)

/-- Q-2, r. 35.3.1, s. 22. Professional signatures on planned and revised survey plans. -/
def surveyPlanSignaturesComply (plannedSignedByOrderMember revisedSignedByOrderMember : Prop) : Prop :=
  plannedSignedByOrderMember ∧ revisedSignedByOrderMember

/-- Q-2, r. 35.3.1, s. 23. Biophysical variation, documented survey method and professional approval. -/
def sampleCountSelectionComplies (basedOnBiophysicalVariation documentedMethod approvedByOrderMember : Prop) : Prop :=
  basedOnBiophysicalVariation ∧ documentedMethod ∧ approvedByOrderMember

/-- Q-2, r. 35.3.1, s. 24. Precision minimum and reservoir-specific confidence thresholds. -/
def inventoryPrecisionComplies (precisionPercent confidencePercent : Nat) (soilReservoir : Bool) : Prop :=
  90 ≤ precisionPercent ∧ (if soilReservoir then 75 ≤ confidencePercent else 90 ≤ confidencePercent)

/-- Q-2, r. 35.3.1, s. 25. Network verification keyed to type and stage of inventory. -/
def samplePlotNetworkComplies (verifiedNetworkForInventoryType : Prop) : Prop :=
  verifiedNetworkForInventoryType

/-- Q-2, r. 35.3.1, s. 26. Verified ordinary layout or professionally approved documented alternative. -/
def samplingUnitLayoutComplies (verifiedDefaultUnits verifiedAlternativeArrangement documentedAndApproved : Prop) : Prop :=
  verifiedDefaultUnits ∨ (verifiedAlternativeArrangement ∧ documentedAndApproved)

/-- Q-2, r. 35.3.1, s. 27. Verified labels and identifiers across network classes. -/
def plotIdentificationComplies (verifiedMarkersForNetworkType verifiedLabelContents verifiedSoilSampleIdentificationWhenApplicable : Prop) : Prop :=
  verifiedMarkersForNetworkType ∧ verifiedLabelContents ∧ verifiedSoilSampleIdentificationWhenApplicable

/-- Q-2, r. 35.3.1, s. 28. Optional measurement limit for initial early-project inventories. -/
def earlyInventoryMeasurementLimitAvailable (earlyProject initialInventory limitedToAuthorizedMeasurements : Prop) : Prop :=
  earlyProject ∧ initialInventory ∧ limitedToAuthorizedMeasurements

/-- Q-2, r. 35.3.1, s. 29. Verified data requirements for biomass inventory. -/
def biomassInventoryDataComplies (verifiedTables4To6 : Prop) : Prop :=
  verifiedTables4To6

/-- Q-2, r. 35.3.1, s. 30. Required input inventory, estimation and software entry. -/
def belowGroundEstimateComplies (usesVerifiedAerialInventory verifiedTable7Calculation enteredIntoRequiredSoftware : Prop) : Prop :=
  usesVerifiedAerialInventory ∧ verifiedTable7Calculation ∧ enteredIntoRequiredSoftware

/-- Q-2, r. 35.3.1, s. 31. Strict soil-coverage threshold and agroforestry exception. -/
def soilCarbonInventoryRequired (disturbedPercent : Nat) (agroforestryAfforestation : Prop) : Prop :=
  25 < disturbedPercent ∧ ¬ agroforestryAfforestation

/-- Q-2, r. 35.3.1, s. 32. Verified field procedure and record requirements. -/
def soilSamplingMeetsRequirements (verifiedStatutorySamplingProcedure verifiedIdentificationAndRecords : Prop) : Prop :=
  verifiedStatutorySamplingProcedure ∧ verifiedIdentificationAndRecords

/-- Q-2, r. 35.3.1, s. 33. Schedule C Division I supplies the process and laboratory variables. -/
def soilInventoryProcessIdentified (usesScheduleCDivisionI : Prop) : Prop :=
  usesScheduleCDivisionI

/-- Q-2, r. 35.3.1, s. 34. Permitted analysis and accredited laboratory or contingent ISO route. -/
def laboratoryAnalysisComplies (acceptedAnalysisMethod accreditedLaboratory accreditedLaboratoryAvailable iso17025Compliant : Prop) : Prop :=
  acceptedAnalysisMethod ∧ (accreditedLaboratory ∨ (¬ accreditedLaboratoryAvailable ∧ iso17025Compliant))

/-- Q-2, r. 35.3.1, s. 35. Verified compliance with both sets of laboratory steps. -/
def labScheduleStepsComply (verifiedDivisionIISteps verifiedDivisionIIISteps : Prop) : Prop :=
  verifiedDivisionIISteps ∧ verifiedDivisionIIISteps

/-- Q-2, r. 35.3.1, s. 36. Required scenarios, tools and traceability to data. -/
def forestSimulationInputsComply (bothScenarios currentRequiredSoftware calculationTool consistentWithVerifiedProjectData : Prop) : Prop :=
  bothScenarios ∧ currentRequiredSoftware ∧ calculationTool ∧ consistentWithVerifiedProjectData

/-- Q-2, r. 35.3.1, s. 37. Comparison and data outputs for credit calculations. -/
def forestSimulationProducesRequiredOutputs (comparesAnnualStockChanges supportsNetRadiativeEffectAndCreditCalculation : Prop) : Prop :=
  comparesAnnualStockChanges ∧ supportsNetRadiativeEffectAndCreditCalculation

/-- Q-2, r. 35.3.1, s. 38. Minimum simulation horizon for both filing and later updates. -/
def simulationPeriodComplies (years : Nat) : Prop :=
  100 ≤ years

/-- Q-2, r. 35.3.1, s. 39. Counterfactual gate for baseline treatment of disturbance. -/
def includeDisturbanceInBaseline (disturbanceOccurred couldHaveOccurredAbsentProject : Prop) : Prop :=
  disturbanceOccurred ∧ couldHaveOccurredAbsentProject

/-- Q-2, r. 35.3.1, s. 40. Post-confirmation exceptions for natural disturbance or specified agroforestry knowledge update. -/
def baselineAmendmentAllowed (eligibilityConfirmed naturalDisturbanceUpdate qualifyingAgroforestryKnowledgeUpdate : Prop) : Prop :=
  ¬ eligibilityConfirmed ∨ naturalDisturbanceUpdate ∨ qualifyingAgroforestryKnowledgeUpdate

end QuebecLaw.EnvironmentQuality.ForestOffsetEligibility
