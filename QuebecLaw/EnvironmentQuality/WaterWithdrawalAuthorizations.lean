namespace QuebecLaw.EnvironmentQuality.WaterWithdrawalAuthorizations

/-- Section 1. Object of regulation covers water withdrawals, facilities and impacts on quality. -/
def WaterWithdrawalPurposeApplies
    (activityConcernsWaterWithdrawalFacilityOrQuality : Prop) : Prop :=
  activityConcernsWaterWithdrawalFacilityOrQuality

/-- Section 2. Application of regulatory definitions subject to context. -/
def DefinedWaterWithdrawalClassApplies
    (applicableRegulatoryDefinitionSatisfied contextRequiresDifferentMeaning : Prop) : Prop :=
  applicableRegulatoryDefinitionSatisfied ∧ ¬ contextRequiresDifferentMeaning

/-- Section 3. Average daily withdrawal assessed over maximum ninety-day period. -/
def WaterWithdrawalVolumeAssessmentBasisSatisfied
    (ninetyConsecutiveDays periodOfMaximumWithdrawal : Prop) : Prop :=
  ninetyConsecutiveDays ∧ periodOfMaximumWithdrawal

/-- Section 11. Groundwater chapter applies to enumerated types of withdrawals. -/
def GroundwaterFacilityChapterScopeApplies
    (groundwaterWithdrawal coveredByEnumeratedChapterClass : Prop) : Prop :=
  groundwaterWithdrawal ∧ coveredByEnumeratedChapterClass

/-- Section 12. Construction includes initial work, substantial modification and replacement. -/
def FacilityActivityCountsAsConstruction
    (initialConstruction substantialModification replacement : Prop) : Prop :=
  initialConstruction ∨ substantialModification ∨ replacement

/-- Section 13. Water facility work must satisfy material and environmental requirements. -/
def WaterFacilityConstructionDutySatisfied
    (coveredConstruction requiredMaterialsAndEnvironmentalProtectionsVerified : Prop) : Prop :=
  coveredConstruction → requiredMaterialsAndEnvironmentalProtectionsVerified

/-- Section 14. Facility must remain accessible for inspection and other prescribed purposes. -/
def WaterFacilityInspectionAccessDutySatisfied
    (waterFacility remainsAccessibleForRequiredPurposes : Prop) : Prop :=
  waterFacility → remainsAccessibleForRequiredPurposes

/-- Section 15. Siting prohibition with limited alternative-location exception. -/
def GroundwaterInstallationInSensitiveZoneProhibited
    (coveredHazardOrMigrationZone alternativeLocationUnavailableDueToLand qualifyingReplacementOrLossOfNeighbourSupply : Prop) : Prop :=
  coveredHazardOrMigrationZone ∧ ¬ (alternativeLocationUnavailableDueToLand ∧ qualifyingReplacementOrLossOfNeighbourSupply)

/-- Section 16. Flood zone conditions include compliant sealing and supervision. -/
def FloodZoneGroundwaterFacilityRequirementsSatisfied
    (facilityConstructedInFloodZone legalSealingComplianceVerified professionalSupervision : Prop) : Prop :=
  facilityConstructedInFloodZone → legalSealingComplianceVerified ∧ professionalSupervision

/-- Section 17. Additional siting or safeguarding requirements for groundwater works. -/
def GroundwaterFacilitySitingRequirementsSatisfied
    (coveredConstruction prescribedLocationAndSafeguardComplianceVerified : Prop) : Prop :=
  coveredConstruction → prescribedLocationAndSafeguardComplianceVerified

/-- Section 18. Continuing operating conditions until compliant plugging. -/
def GroundwaterFacilityOperatingDutySatisfied
    (notPluggedUnderSection20 operatingConditionsVerified : Prop) : Prop :=
  notPluggedUnderSection20 → operatingConditionsVerified

/-- Section 19. Duty to meet legal standards when sealing required. -/
def RequiredGroundwaterFacilitySealingSatisfied
    (sealingRequired sealingStandardsVerified : Prop) : Prop :=
  sealingRequired → sealingStandardsVerified

/-- Section 20. Plugging must satisfy regulatory requirements. -/
def GroundwaterFacilityClosureDutySatisfied
    (facilityPlugged regulatoryPluggingConditionsVerified : Prop) : Prop :=
  facilityPlugged → regulatoryPluggingConditionsVerified

/-- Section 21. Thirty-day report and copies with compliance certification. -/
def GroundwaterConstructionReportDutySatisfied
    (responsibleBuilderOrSupervisingProfessional reportSentToMinister copiesSentToResponsiblePersonAndMunicipality reportCertifiesCompliance : Prop) (daysAfterCompletion : Nat) : Prop :=
  responsibleBuilderOrSupervisingProfessional → reportSentToMinister ∧ copiesSentToResponsiblePersonAndMunicipality ∧ reportCertifiesCompliance ∧ daysAfterCompletion ≤ 30

/-- Section 22. Drinking-water facility material and commissioning obligations. -/
def DrinkingGroundwaterFacilityCommissioningDutySatisfied
    (suppliesWaterForHumanConsumption materialsAndCommissioningComplianceVerified : Prop) : Prop :=
  suppliesWaterForHumanConsumption → materialsAndCommissioningComplianceVerified

/-- Section 23. Drilled facility must meet technical standards and be assessed. -/
def DrilledFacilityRequirementsSatisfied
    (drilledFacility casingStandardsAndAssessmentVerified : Prop) : Prop :=
  drilledFacility → casingStandardsAndAssessmentVerified

/-- Section 24. Construction conformity duty for rock-drilled wells. -/
def RockWellConstructionDutySatisfied
    (coveredRockWell regulatoryConstructionComplianceVerified : Prop) : Prop :=
  coveredRockWell → regulatoryConstructionComplianceVerified

/-- Section 25. Duty to comply with conditions for covered resurgence facilities. -/
def GroundwaterResurgenceFacilityDutySatisfied
    (coveredResurgenceFacility prescribedConditionsVerified : Prop) : Prop :=
  coveredResurgenceFacility → prescribedConditionsVerified

/-- Section 26. Requires lawful flow control and protection of neighboring property. -/
def ArtesianFacilityControlDutySatisfied
    (usesArtesianPressure compliantFlowControlAndNeighbourProtection : Prop) : Prop :=
  usesArtesianPressure → compliantFlowControlAndNeighbourProtection

/-- Section 27.1. Geothermal chapter scope with statutory authorization and withdrawal exclusions. -/
def GeothermalChapterApplies
    (geothermalSystem authorizationUnderQ2Section22 anotherStatutoryExclusion : Prop) : Prop :=
  geothermalSystem ∧ ¬ authorizationUnderQ2Section22 ∧ ¬ anotherStatutoryExclusion

/-- Section 28. Qualifying geothermal construction and protection requirements. -/
def WaterWithdrawingGeothermalConstructionDutySatisfied
    (geothermalWithdrawsWater constructionAndWaterProtectionComplianceVerified : Prop) : Prop :=
  geothermalWithdrawsWater → constructionAndWaterProtectionComplianceVerified

/-- Section 29. Siting and construction conditions for non-withdrawal geothermal systems. -/
def NonWithdrawalGeothermalConstructionDutySatisfied
    (coveredNonWithdrawalGeothermalSystem sitingAndConstructionComplianceVerified : Prop) : Prop :=
  coveredNonWithdrawalGeothermalSystem → sitingAndConstructionComplianceVerified

/-- Section 30. Thirty-day report and copies for covered geothermal installation. -/
def GeothermalConstructionReportDutySatisfied
    (installerOrSupervisingProfessional reportAndRequiredCopiesSent allPrescribedContentIncluded : Prop) (daysAfterCompletion : Nat) : Prop :=
  installerOrSupervisingProfessional → reportAndRequiredCopiesSent ∧ allPrescribedContentIncluded ∧ daysAfterCompletion ≤ 30

/-- Section 31. Public nature of required records and copy to energy minister. -/
def DrillingChapterMaterialsPublicAndCopied
    (coveredFilingOrAnalysis publicInformation copySentToEnergyMinisterByDeadline : Prop) : Prop :=
  coveredFilingOrAnalysis → publicInformation ∧ copySentToEnergyMinisterByDeadline

/-- Section 32. Siting prohibition in regulated zones or within applicable protected proximity. -/
def DrillingSiteLocationProhibited
    (coveredHazardOrMigrationZone restrictedProximityUnderApplicableRule : Prop) : Prop :=
  coveredHazardOrMigrationZone ∨ restrictedProximityUnderApplicableRule

/-- Section 37. Initial study duty and recording refusals where consent is unavailable. -/
def DrillingSiteInitialStudyDutySatisfied
    (responsibleForDrillingSite initialStudyComplete prescribedExtentAndContentsSatisfied lackOfConsentRecordedIfApplicable : Prop) : Prop :=
  responsibleForDrillingSite → initialStudyComplete ∧ prescribedExtentAndContentsSatisfied ∧ lackOfConsentRecordedIfApplicable

end QuebecLaw.EnvironmentQuality.WaterWithdrawalAuthorizations
