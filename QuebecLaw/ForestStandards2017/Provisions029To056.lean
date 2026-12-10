namespace QuebecLaw.ForestStandards2017.Provisions029To056

/-- O.C. 473-2017, s. 29. -/
def riparianRulesExcluded
    (verifiedOriginalEditionApplicability : Prop) (classifiedMiningPermitCase projectPermit publicUtilityPermit coveredRoadWork : Prop) : Prop :=
  verifiedOriginalEditionApplicability ∧ (classifiedMiningPermitCase ∨ projectPermit ∨ publicUtilityPermit ∨ coveredRoadWork)

/-- O.C. 473-2017, s. 30. -/
def miningAccessOpeningEligible
    (verifiedOriginalEditionApplicability : Prop) (miningRightAndPermit explorationOrEquipment protectedEnvironmentAccess openingCompliant : Prop) : Prop :=
  verifiedOriginalEditionApplicability ∧ (miningRightAndPermit ∧ explorationOrEquipment ∧ protectedEnvironmentAccess ∧ openingCompliant)

/-- O.C. 473-2017, s. 31. -/
def campVisualOpeningsWithinLimit
    (verifiedOriginalEditionApplicability : Prop) (openings : Nat) : Prop :=
  verifiedOriginalEditionApplicability ∧ (openings ≤ 3)

/-- O.C. 473-2017, s. 32. -/
def riparianMachineTravelProhibited
    (verifiedOriginalEditionApplicability : Prop) (inProtectedStripOrEcotone listedException : Prop) : Prop :=
  verifiedOriginalEditionApplicability ∧ (inProtectedStripOrEcotone ∧ ¬ listedException)

/-- O.C. 473-2017, s. 33. -/
def classifiedSwampHarvestProhibited
    (verifiedOriginalEditionApplicability : Prop) (withinLanguageSpecificSwampClass listedEcologicalType permitException : Prop) : Prop :=
  verifiedOriginalEditionApplicability ∧ (withinLanguageSpecificSwampClass ∧ listedEcologicalType ∧ ¬ permitException)

/-- O.C. 473-2017, s. 34. -/
def machineTravelNearIntermittentWaterProhibited
    (verifiedOriginalEditionApplicability : Prop) (withinQualifyingBuffer exceptionFromSection32 : Prop) : Prop :=
  verifiedOriginalEditionApplicability ∧ (withinQualifyingBuffer ∧ ¬ exceptionFromSection32)

/-- O.C. 473-2017, s. 35. -/
def sylviculturalDrainageOpeningAllowed
    (verifiedOriginalEditionApplicability : Prop) (section27Woodland forQualifyingDrainage openingCompliant : Prop) : Prop :=
  verifiedOriginalEditionApplicability ∧ (section27Woodland ∧ forQualifyingDrainage ∧ openingCompliant)

/-- O.C. 473-2017, s. 36. -/
def drainageProtectionSatisfied
    (verifiedOriginalEditionApplicability : Prop) (outletPondPresent protectedEnvironmentsAndBufferFreeOfIntroducedSediment : Prop) : Prop :=
  verifiedOriginalEditionApplicability ∧ (outletPondPresent ∧ protectedEnvironmentsAndBufferFreeOfIntroducedSediment)

/-- O.C. 473-2017, s. 37. -/
def settlingPondMaintenanceRequired
    (verifiedOriginalEditionApplicability : Prop) (coveredPond : Prop) : Prop :=
  verifiedOriginalEditionApplicability ∧ (coveredPond)

/-- O.C. 473-2017, s. 38. -/
def machineWashingProhibited
    (verifiedOriginalEditionApplicability : Prop) (inForest withinPrescribedDistance protectedEnvironment : Prop) : Prop :=
  verifiedOriginalEditionApplicability ∧ (inForest ∧ withinPrescribedDistance ∧ protectedEnvironment)

/-- O.C. 473-2017, s. 39. -/
def washingWaterForestDischargeAllowed
    (verifiedOriginalEditionApplicability : Prop) (classifiedFirstParagraphCompliance classifiedOnSiteTreatmentCompliance : Prop) : Prop :=
  verifiedOriginalEditionApplicability ∧ (classifiedFirstParagraphCompliance ∨ classifiedOnSiteTreatmentCompliance)

/-- O.C. 473-2017, s. 40. -/
def washWaterRecoveryDuty
    (verifiedOriginalEditionApplicability : Prop) (forestDischargeNotAllowed recovered lawfullyTreated : Prop) : Prop :=
  verifiedOriginalEditionApplicability ∧ (forestDischargeNotAllowed → recovered ∧ lawfullyTreated)

/-- O.C. 473-2017, s. 41. -/
def onSiteTreatmentCertificateBeforeDischarge
    (verifiedOriginalEditionApplicability : Prop) (treatedOnSite compliantProviderCertificate obtainedBeforeDischarge : Prop) : Prop :=
  verifiedOriginalEditionApplicability ∧ (treatedOnSite ∧ compliantProviderCertificate ∧ obtainedBeforeDischarge)

/-- O.C. 473-2017, s. 42. -/
def forestContaminantDischargeProhibited
    (verifiedOriginalEditionApplicability : Prop) (duringDevelopment inForest coveredContaminant : Prop) : Prop :=
  verifiedOriginalEditionApplicability ∧ (duringDevelopment ∧ inForest ∧ coveredContaminant)

/-- O.C. 473-2017, s. 43. -/
def earthDischargeProhibited
    (verifiedOriginalEditionApplicability : Prop) (duringDevelopment protectedEnvironment compliantRoadWork snowmobileCrossingLakeOrEcotone : Prop) : Prop :=
  verifiedOriginalEditionApplicability ∧ (duringDevelopment ∧ protectedEnvironment ∧ (¬ compliantRoadWork ∨ snowmobileCrossingLakeOrEcotone))

/-- O.C. 473-2017, s. 44. -/
def fallenTreeRemovalRequired
    (verifiedOriginalEditionApplicability : Prop) (treePartFellDuringCoveredActivity protectedEnvironment qualifiedUtilityVegetationControl eligibleWetland : Prop) : Prop :=
  verifiedOriginalEditionApplicability ∧ (treePartFellDuringCoveredActivity ∧ protectedEnvironment ∧ ¬ (qualifiedUtilityVegetationControl ∧ eligibleWetland))

/-- O.C. 473-2017, s. 45. -/
def rutShareCompliant
    (verifiedOriginalEditionApplicability : Prop) (ruttedLength totalTrailLength : Nat) : Prop :=
  verifiedOriginalEditionApplicability ∧ (ruttedLength ≤ totalTrailLength ∧ 4 * ruttedLength ≤ totalTrailLength)

/-- O.C. 473-2017, s. 46. -/
def branchRetentionRequired
    (verifiedOriginalEditionApplicability : Prop) (schedule3SubregionAndEcologicalType : Prop) : Prop :=
  verifiedOriginalEditionApplicability ∧ (schedule3SubregionAndEcologicalType)

/-- O.C. 473-2017, s. 47. -/
def forestDevelopmentHabitatBar
    (verifiedOriginalEditionApplicability : Prop) (classifiedListedHabitat forestDevelopment : Prop) : Prop :=
  verifiedOriginalEditionApplicability ∧ (classifiedListedHabitat ∧ forestDevelopment)

/-- O.C. 473-2017, s. 48. -/
def waterfowlFloodplainHarvestException
    (verifiedOriginalEditionApplicability : Prop) (inStatutorySeason : Prop) (cutStems totalMerchantableStems : Nat) : Prop :=
  verifiedOriginalEditionApplicability ∧ (inStatutorySeason ∧ 100 * cutStems ≤ 30 * totalMerchantableStems)

/-- O.C. 473-2017, s. 49. -/
def utilityHabitatPermitConsultationRequired
    (verifiedOriginalEditionApplicability : Prop) (publicUtilityWorks otherwiseUnauthorizedSections47Or48 protectedHabitat : Prop) : Prop :=
  verifiedOriginalEditionApplicability ∧ (publicUtilityWorks ∧ otherwiseUnauthorizedSections47Or48 ∧ protectedHabitat)

/-- O.C. 473-2017, s. 50. -/
def deerYardDevelopmentProhibited
    (verifiedOriginalEditionApplicability : Prop) (inDeerYard insideFirstTwentyMetres qualifyingEnvironment : Prop) : Prop :=
  verifiedOriginalEditionApplicability ∧ (inDeerYard ∧ insideFirstTwentyMetres ∧ qualifyingEnvironment)

/-- O.C. 473-2017, s. 51. -/
def widenedDeerStripHarvestCompliant
    (verifiedOriginalEditionApplicability : Prop) (inWidenedPart partialHarvest applicableHarvestLevelMet uniformRetention : Prop) : Prop :=
  verifiedOriginalEditionApplicability ∧ (inWidenedPart ∧ partialHarvest ∧ applicableHarvestLevelMet ∧ uniformRetention)

/-- O.C. 473-2017, s. 52. -/
def deerYardLinkPreservationRequired
    (verifiedOriginalEditionApplicability : Prop) (deerYardToResidualForestLink adjacentStandsAtRequiredHeight : Prop) : Prop :=
  verifiedOriginalEditionApplicability ∧ (deerYardToResidualForestLink ∧ ¬ adjacentStandsAtRequiredHeight)

/-- O.C. 473-2017, s. 53. -/
def deerYardUtilityConsultationRequired
    (verifiedOriginalEditionApplicability : Prop) (publicUtilityWork otherwiseUnauthorized protectedDeerArea : Prop) : Prop :=
  verifiedOriginalEditionApplicability ∧ (publicUtilityWork ∧ otherwiseUnauthorized ∧ protectedDeerArea)

/-- O.C. 473-2017, s. 54. -/
def heronryOrdinaryDevelopmentAllowed
    (verifiedOriginalEditionApplicability : Prop) (beyondInnerProtectedStrip duringAllowedSeason : Prop) : Prop :=
  verifiedOriginalEditionApplicability ∧ (beyondInnerProtectedStrip ∧ duringAllowedSeason)

/-- O.C. 473-2017, s. 55. -/
def salmonRiverStripActivityCompliant
    (verifiedOriginalEditionApplicability : Prop) (designatedRiver insideProtectedStrip priorSection39Authorization : Prop) : Prop :=
  verifiedOriginalEditionApplicability ∧ (designatedRiver ∧ insideProtectedStrip → priorSection39Authorization)

/-- O.C. 473-2017, s. 56. -/
def bearDenBufferPreservationRequired
    (verifiedOriginalEditionApplicability : Prop) (aroundBearDen closedSeason publicUtilityPermitException : Prop) : Prop :=
  verifiedOriginalEditionApplicability ∧ (aroundBearDen ∧ closedSeason ∧ ¬ publicUtilityPermitException)

end QuebecLaw.ForestStandards2017.Provisions029To056
