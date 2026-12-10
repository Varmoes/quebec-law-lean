namespace QuebecLaw.EnvironmentQuality.WaterWithdrawalProtection

/-- Section 38. Legal contents gate for hydrogeological study. -/
def hydrogeologicalStudyCompliant
    (providedAllApplicableTerritoryAndWaterContext requiredWithdrawalsAndReservoirInfrastructureDocumented assessedGroundwaterVulnerabilityAndFlow assessedStatutoryContaminationImpacts : Prop) : Prop :=
  providedAllApplicableTerritoryAndWaterContext ∧ requiredWithdrawalsAndReservoirInfrastructureDocumented ∧ assessedGroundwaterVulnerabilityAndFlow ∧ assessedStatutoryContaminationImpacts

/-- Section 39. Operator’s observation well and sample suitability duties. -/
def observationWellRequirementsMet
    (responsibleForDrillingSite compliesWithPrescribedNumberDistanceAndPlacement samplesSuitableForStatutoryQualityAssessment : Prop) : Prop :=
  responsibleForDrillingSite → compliesWithPrescribedNumberDistanceAndPlacement ∧ samplesSuitableForStatutoryQualityAssessment

/-- Section 39.1. Initial sampling, analysis and ongoing monitoring obligations. -/
def initialMonitoringCompliant
    (sampledEachWell timelyBeforeOperationsOrNextPhase scheduleIIAnalysisComplete continuedStatutoryMonitoring : Prop) : Prop :=
  sampledEachWell ∧ timelyBeforeOperationsOrNextPhase ∧ scheduleIIAnalysisComplete ∧ continuedStatutoryMonitoring

/-- Section 39.2. Accredited laboratory or conditional equivalent, transmission and retention. -/
def laboratoryAnalysisCompliant
    (section118SixAccreditedForAnalysis noneAccreditedForSubstance alternativeLabMeetsISO17025 resultsSentToResponsiblePerson retainedUnder49 : Prop) : Prop :=
   (section118SixAccreditedForAnalysis ∨ (noneAccreditedForSubstance ∧ alternativeLabMeetsISO17025)) ∧ resultsSentToResponsiblePerson ∧ retainedUnder49

/-- Section 47. Monitoring recurrence, repair and closure obligations and prescribed analysis. -/
def continuingMonitoringCompliant
    (periodicMonitoringMeetsStatutorySchedule postRepairMonitoringWhereRequired closureAndPostClosureMonitoringWhereRequired intervalsCompliant scheduleIIIAnalysisByQualifiedLab : Prop) : Prop :=
  periodicMonitoringMeetsStatutorySchedule ∧ postRepairMonitoringWhereRequired ∧ closureAndPostClosureMonitoringWhereRequired ∧ intervalsCompliant ∧ scheduleIIIAnalysisByQualifiedLab

/-- Section 48. Fifteen-day professional opinion, immediate escalation on contamination, and thirty-day statement. -/
def professionalOpinionCompliant
    (daysAfterResults : Nat) (professionalOpinionObtained considersHistoricalAndCurrentAnalysis concludesContamination immediatelySentToMinister remedialMeasuresCertifiedWithinThirtyDays : Prop) : Prop :=
  daysAfterResults ≤ 15 ∧ professionalOpinionObtained ∧ considersHistoricalAndCurrentAnalysis ∧ (concludesContamination → immediatelySentToMinister) ∧ remedialMeasuresCertifiedWithinThirtyDays

/-- Section 49. Register contents, ten-year post-closure retention and access. Subparagraphs 2 and 4 revoked. -/
def drillingSiteRegisterCompliant
    (completeHydrogeologicalStudyAnalysisResultsOpinionAndMinisterialDocuments keptUpdated bothMinistersGivenInformationOnRequest : Prop) (retentionYearsAfterClosure : Nat) : Prop :=
  completeHydrogeologicalStudyAnalysisResultsOpinionAndMinisterialDocuments ∧ keptUpdated ∧ bothMinistersGivenInformationOnRequest ∧ 10 ≤ retentionYearsAfterClosure

/-- Section 50. Protection chapter limited to specified human consumption or food-processing withdrawals. -/
def waterWithdrawalProtectionChapterApplies
    (withdrawalForHumanConsumption withdrawalForFoodProcessing : Prop) : Prop :=
  withdrawalForHumanConsumption ∨ withdrawalForFoodProcessing

/-- Section 51. Category 1 municipal system over 500 with at least one residence. -/
def withdrawalCategoryOne
    (municipalWaterworks suppliesResidence : Prop) (population : Nat) : Prop :=
  municipalWaterworks ∧ suppliesResidence ∧ 500 < population

/-- Section 52. Public site location and zone delineations available on request. -/
def withdrawalLocationDisclosureRequired
    (request concernsSiteLocationOrProfessionallyDelimitedZone : Prop) : Prop :=
  request ∧ concernsSiteLocationOrProfessionallyDelimitedZone

/-- Section 53. Category 1 professional vulnerability assessment under prescribed methodology. -/
def groundwaterVulnerabilityAssessmentCompliant
    (categoryOne assessedEachProtectionZone byProfessional prescribedRatingMethodUsed : Prop) : Prop :=
  categoryOne → assessedEachProtectionZone ∧ byProfessional ∧ prescribedRatingMethodUsed

/-- Section 54. Inner zone for all groundwater withdrawals and category 1/2 professional alternative. -/
def innerGroundwaterZoneCompliant
    (zoneDelimited categoryOneOrTwo categoryThree prescribedDefaultLimitUsed qualifyingCertifiedProfessionalAlternative : Prop) : Prop :=
  zoneDelimited ∧ (categoryOneOrTwo → prescribedDefaultLimitUsed ∨ qualifyingCertifiedProfessionalAlternative) ∧ (categoryThree → prescribedDefaultLimitUsed)

/-- Section 55. Visible identification of category 1 or 2 inner zone. -/
def groundwaterInnerZoneMarkingCompliant
    (categoryOneOrTwoGroundwater markedAtSite visibleAlwaysFromAllAccessPoints : Prop) : Prop :=
  categoryOneOrTwoGroundwater → markedAtSite ∧ visibleAlwaysFromAllAccessPoints

/-- Section 56. Bars contaminating-risk activity except qualifying facility activity. -/
def innerGroundwaterActivityProhibited
    (withinInnerGroundwaterZone contaminationRisk facilityOperationMaintenanceRebuildingOrReplacement : Prop) : Prop :=
  withinInnerGroundwaterZone ∧ contaminationRisk ∧ ¬ facilityOperationMaintenanceRebuildingOrReplacement

/-- Section 57. Two intermediate zones, default or professional routes by category. -/
def intermediateGroundwaterZonesCompliant
    (bacteriologicalAndVirologicalZonesDelimited categoryOne prescribedProfessionalDelineation categoryTwoOrThree prescribedDefaultLimitsApplied : Prop) : Prop :=
  bacteriologicalAndVirologicalZonesDelimited ∧ (categoryOne → prescribedProfessionalDelineation) ∧ (categoryTwoOrThree → prescribedDefaultLimitsApplied ∨ prescribedProfessionalDelineation)

/-- Section 58. Prohibition for listed materials, with landscaping and qualifying certification exceptions. -/
def restrictedMaterialUseProhibited
    (groundStorageOrSpreading listedMaterial inIntermediateGroundwaterZone mediumOrHighVulnerability domesticLandscaping certifiedRegulatoryException : Prop) : Prop :=
  groundStorageOrSpreading ∧ listedMaterial ∧ inIntermediateGroundwaterZone ∧ mediumOrHighVulnerability ∧ ¬ (domesticLandscaping ∨ certifiedRegulatoryException)

/-- Section 59. Three regulated location or risk routes, with limited third-route exception. -/
def restrictedAgriculturalStorageProhibited
    (coveredConstructionCompostingOrGroundStorage coveredBacteriologicalZoneOrNitrateCondition neighbouringCategoryThreeVirologicalZoneCondition specificNeighbouringZoneException : Prop) : Prop :=
  coveredConstructionCompostingOrGroundStorage ∧ (coveredBacteriologicalZoneOrNitrateCondition ∨ (neighbouringCategoryThreeVirologicalZoneCondition ∧ ¬ specificNeighbouringZoneException))

/-- Section 60. Composting construction prohibitions in qualifying zones. -/
def compostingConstructionProhibited
    (constructsCompostingArea prescribedCategoryOneOrTwoProximityOrCategoryThreeZone prescribedNeighbouringCategoryThreeVirologicalLocation mediumOrHighVulnerability : Prop) : Prop :=
  constructsCompostingArea ∧ mediumOrHighVulnerability ∧ (prescribedCategoryOneOrTwoProximityOrCategoryThreeZone ∨ prescribedNeighbouringCategoryThreeVirologicalLocation)

/-- Section 61. Facility construction prohibition and narrow alternative rule for exempt-sized raising building. -/
def livestockConstructionProhibited
    (coveredFacilityConstruction ordinaryProtectedZoneRestriction raisingBuildingMeetsReducedPhosphorusException firstTenMetresOfCategoryThreeBacteriologicalZone : Prop) : Prop :=
  coveredFacilityConstruction ∧ ((ordinaryProtectedZoneRestriction ∧ ¬ raisingBuildingMeetsReducedPhosphorusException) ∨ (raisingBuildingMeetsReducedPhosphorusException ∧ firstTenMetresOfCategoryThreeBacteriologicalZone))

/-- Section 62. Permitted facilities require statutory design and supervision, subject to exemptions. -/
def allowedFacilityConstructionCompliant
    (qualifyingFacilityInIntermediateZone constructionPermitted statutoryExemption watertightDesign professionalSupervision : Prop) : Prop :=
   (qualifyingFacilityInIntermediateZone ∧ constructionPermitted ∧ ¬ statutoryExemption) → watertightDesign ∧ professionalSupervision

/-- Section 63. Listed activities barred at protected location or risk thresholds subject to landscaping and qualifying grazing exceptions. -/
def grazingOrSpreadingProhibited
    (coveredGrazingOrSpreading ordinaryRiskOrLocationTrigger nitrogenFertilizerSpreading repeatedHighNitrateTrigger domesticLandscapingException lowPhosphorusGrazingException : Prop) : Prop :=
   ((coveredGrazingOrSpreading ∧ ordinaryRiskOrLocationTrigger) ∨ (nitrogenFertilizerSpreading ∧ repeatedHighNitrateTrigger)) ∧ ¬ (domesticLandscapingException ∨ lowPhosphorusGrazingException)

/-- Section 64. Professional recommended measures required where listed allowed activities meet risk gates. -/
def professionalRecommendationRequired
    (notProhibitedUnder63 coveredGrazingOrSpreading mediumBacteriologicalVulnerabilityOrRepeatedNitrateTrigger nitrogenFertilizerSpreading repeatedNitrateTrigger : Prop) : Prop :=
  notProhibitedUnder63 ∧ ((coveredGrazingOrSpreading ∧ mediumBacteriologicalVulnerabilityOrRepeatedNitrateTrigger) ∨ (nitrogenFertilizerSpreading ∧ repeatedNitrateTrigger))

/-- Section 65. Outer zone for categories 1 and 2, professional or prescribed category 2 route. -/
def outerGroundwaterZoneCompliant
    (categoryOneOrTwo zoneDelimited categoryOne professionalDelineation categoryTwo prescribedDefaultLimit : Prop) : Prop :=
  categoryOneOrTwo → (zoneDelimited ∧ (categoryOne → professionalDelineation) ∧ (categoryTwo → prescribedDefaultLimit ∨ professionalDelineation))

/-- Section 66. Bars qualifying underground-reservoir construction in outer protection zone. -/
def outerGroundwaterReservoirConstructionProhibited
    (categoryOneOrTwoGroundwater withinOuterZone buildsDrillingSiteToOperateUndergroundReservoir : Prop) : Prop :=
  categoryOneOrTwoGroundwater ∧ withinOuterZone ∧ buildsDrillingSiteToOperateUndergroundReservoir

/-- Section 67. Thirty-day disclosure of affected properties after qualifying notice. -/
def groundwaterPropertiesNoticeCompliant
    (regulatedNoticeOfRepeatedNitrateExceedance listOfAffectedPropertiesSentToMinister : Prop) (daysAfterNotice : Nat) : Prop :=
  regulatedNoticeOfRepeatedNitrateExceedance → listOfAffectedPropertiesSentToMinister ∧ daysAfterNotice ≤ 30

/-- Section 68. Category 1 report, qualified signature and recurring submission. -/
def categoryOneGroundwaterReportCompliant
    (categoryOneGroundwater reportContainsAllApplicableContents signedByQualifiedMandatedPerson filedOnApplicableSchedule : Prop) : Prop :=
  categoryOneGroundwater → reportContainsAllApplicableContents ∧ signedByQualifiedMandatedPerson ∧ filedOnApplicableSchedule

/-- Section 69. Six Schedule IV indicators assessed on prescribed rating scale. -/
def categoryOneSurfaceVulnerabilityAssessmentCompliant
    (categoryOneSurface eachScheduleIVIndicatorRatedOnPrescribedScale : Prop) : Prop :=
  categoryOneSurface → eachScheduleIVIndicatorRatedOnPrescribedScale

/-- Section 70. Inner surface zone with prescribed waterbody and flood/shoreline rules and written notices. -/
def surfaceInnerZoneCompliant
    (categoryOneOrTwoSurface innerZoneDelimitedUsingApplicableWaterbodyAndShorelineRules writtenOwnerOrOccupantNoticeSent : Prop) : Prop :=
  categoryOneOrTwoSurface → innerZoneDelimitedUsingApplicableWaterbodyAndShorelineRules ∧ writtenOwnerOrOccupantNoticeSent

/-- Section 71. Inner-zone prohibitions and exclusions. Subparagraph 3 revoked. -/
def innerSurfaceActivityProhibited
    (categoryOneOrTwoSurface withinInnerZone prohibitedGrazingSpreadingStorageOrComposting newDischarge lacksCertifiedDischargeException domesticLandscaping qualifyingLowPhosphorusGrazingOrStorage : Prop) : Prop :=
  categoryOneOrTwoSurface ∧ withinInnerZone ∧ (prohibitedGrazingSpreadingStorageOrComposting ∨ (newDischarge ∧ lacksCertifiedDischargeException)) ∧ ¬ (domesticLandscaping ∨ qualifyingLowPhosphorusGrazingOrStorage)

/-- Section 72. Intermediate zones and waterbody/flood/shoreline-specific delineation. -/
def surfaceIntermediateZoneCompliant
    (categoryOneOrTwoSurface intermediateZoneDelimitedUnderApplicableWaterbodyAndShorelineRules : Prop) : Prop :=
  categoryOneOrTwoSurface → intermediateZoneDelimitedUnderApplicableWaterbodyAndShorelineRules

/-- Section 73. Bars qualified underground-reservoir construction in intermediate surface zone. -/
def surfaceIntermediateReservoirConstructionProhibited
    (categoryOneOrTwoSurface withinIntermediateZone buildsDrillingSiteToOperateUndergroundReservoir : Prop) : Prop :=
  categoryOneOrTwoSurface ∧ withinIntermediateZone ∧ buildsDrillingSiteToOperateUndergroundReservoir

/-- Section 51. Distinct supply classes for categories 2 and 3. -/
def withdrawalCategoryTwo (municipalWithResidence otherSystemWithResidence
    independentEligibleInstitutionalSystem : Prop) (population : Nat) : Prop :=
  (municipalWithResidence ∧ 21 ≤ population ∧ population ≤ 500) ∨
    ((otherSystemWithResidence ∨ independentEligibleInstitutionalSystem) ∧ 21 ≤ population)

def withdrawalCategoryThree (independentFoodProcessingOnly independentCommercialOrTouristOnly :
    Prop) (population : Nat) : Prop :=
  independentFoodProcessingOnly ∨ independentCommercialOrTouristOnly ∨ population ≤ 20

/-- Section 57. Written notices go to the relevant properties for category 1 or 2. -/
def groundwaterIntermediateNoticeCompliant (categoryOneOrTwo allAffectedPropertyNoticesSent :
    Prop) : Prop :=
  categoryOneOrTwo → allAffectedPropertyNoticesSent

/-- Section 62. Qualified professional evaluates watertightness periodically and directs corrections. -/
def periodicFacilityAssessmentCompliant (coveredNonexemptFacility professionalAssessment
    withinTenYearCycle certificateOrRecommendationsSentToRequiredRecipients : Prop) : Prop :=
  coveredNonexemptFacility →
    professionalAssessment ∧ withinTenYearCycle ∧ certificateOrRecommendationsSentToRequiredRecipients

def facilityCorrectionCompliant (deficiencyFound requiredCorrectionsCompletedWithinYear
    professionalSupervised certificateSentToAllRequiredRecipients : Prop) : Prop :=
  deficiencyFound → requiredCorrectionsCompletedWithinYear ∧ professionalSupervised ∧
    certificateSentToAllRequiredRecipients

/-- Section 71. Non-exempt other activities meet erosion and drainage requirements. -/
def innerSurfaceOtherActivityCompliant (coveredOtherActivity hydroelectricOperation
    domesticLandscaping erosionConditionsMet drainageConditionsMet : Prop) : Prop :=
  (coveredOtherActivity ∧ ¬ hydroelectricOperation ∧ ¬ domesticLandscaping) →
    erosionConditionsMet ∧ drainageConditionsMet

end QuebecLaw.EnvironmentQuality.WaterWithdrawalProtection
