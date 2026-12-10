namespace QuebecLaw.ColonizationRoads.Provisions001To017

/-- The instrument-level archive identifies repeal effective 1 April 1993. -/
def historicalScope (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) : Prop :=
  verifiedApplicableVersion ∧ dateYYYYMMDD < 19930401

/-- C-13, s. 1. -/
def administrationAssignedToTransportMinister (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (transportMinister : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (transportMinister)

/-- C-13, s. 2. -/
def governmentDesignationPower
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (proposedOpeningOrImprovementAtQuebecExpense existingOpenedOrImprovedAtQuebecExpense : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (proposedOpeningOrImprovementAtQuebecExpense ∨ existingOpenedOrImprovedAtQuebecExpense)

/-- C-13, s. 3. -/
def ministerMayAuthorizeRoadWork
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (colonizationRoad constructionRepairImprovementOrMaintenance : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (colonizationRoad ∧ constructionRepairImprovementOrMaintenance)

/-- C-13, s. 4. -/
def governmentMayRemoveRoadDesignation (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (colonizationRoadOrPart : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (colonizationRoadOrPart)

/-- C-13, s. 5. -/
def weatherRestrictionThreshold (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (weatherPeriodForRoadProtection : Prop) (loadedMassKg : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (weatherPeriodForRoadProtection ∧ 1000 < loadedMassKg)

/-- C-13, s. 6. -/
def obstructionOrDepositProhibited
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (obstructsRoadOrBorderingDitch depositsWoodOrRubbishOnRightOfWay : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (obstructsRoadOrBorderingDitch ∨ depositsWoodOrRubbishOnRightOfWay)

/-- C-13, s. 7. -/
def municipalRoadPublicWorkRequiresExpressOrder
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (roadWithinMunicipality expressOrderDeclaresPublicWork : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (roadWithinMunicipality ∧ expressOrderDeclaresPublicWork)

/-- C-13, s. 8. -/
def qualifyingRoadOrderHasForceOfLaw (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (orderWithinStatutoryRoadOrBridgeSubjectMatter : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (orderWithinStatutoryRoadOrBridgeSubjectMatter)

/-- C-13, s. 9. -/
def worksAuthorizedForColonizationDevelopment
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (ministerOrQualifyingEmployee worksDeemedNecessaryForColonizationDevelopment : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (ministerOrQualifyingEmployee ∧ worksDeemedNecessaryForColonizationDevelopment)

/-- C-13, s. 10. -/
def municipalWorksDeemedColonizationWorks
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (roadOrBridgeInMunicipality governmentBuiltAtLeastInPartOrSubsidized : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (roadOrBridgeInMunicipality ∧ governmentBuiltAtLeastInPartOrSubsidized)

/-- C-13, s. 11. -/
def municipalityMayCloseOnlyByMinisterialOrder
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (withinMunicipality governmentBuiltAtLeastInPart transportMinisterOrderedClosure : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (withinMunicipality ∧ governmentBuiltAtLeastInPart ∧ transportMinisterOrderedClosure)

/-- C-13, s. 12. -/
def townshipGroundNoIndemnityGate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (colonizationRoadTracedAndBuiltThroughLand landInTownship : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (colonizationRoadTracedAndBuiltThroughLand ∧ landInTownship)

/-- C-13, s. 13. -/
def nearbyMaterialTakingPower
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (ministerOrAgent neededConstructionMaterials onLotInVicinity : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (ministerOrAgent ∧ neededConstructionMaterials ∧ onLotInVicinity)

/-- C-13, s. 14. -/
def adjacentOwnerCannotExactNeighbourServitude
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (ownerAdjoinsRoad roadUnderMinisterialControl : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (ownerAdjoinsRoad ∧ roadUnderMinisterialControl)

/-- C-13, s. 15. -/
def attorneyGeneralLitigationInCrownName
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (proceedingConcernsExecutionOrRelationToCoveredPublicWorks : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (proceedingConcernsExecutionOrRelationToCoveredPublicWorks)

/-- C-13, s. 16. -/
def roadAssignmentLocationAndDeclassificationGate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (roadDeclaredNoLongerDesignated assigneeMunicipality withinAssigneeMunicipality adjacentToOtherAssigneeLand : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (roadDeclaredNoLongerDesignated ∧
    (assigneeMunicipality → withinAssigneeMunicipality) ∧ (¬ assigneeMunicipality → adjacentToOtherAssigneeLand))

end QuebecLaw.ColonizationRoads.Provisions001To017
