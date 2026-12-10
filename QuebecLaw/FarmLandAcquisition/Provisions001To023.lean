namespace QuebecLaw.FarmLandAcquisition.Provisions001To023

/-- Section 1. Classification of covered conveyance subject to transfer exclusions and context. -/
def FarmLandAcquisitionClassified
    (coveredConveyance excludedModeOfTransfer contextRequiresDifferentMeaning : Prop) : Prop :=
  coveredConveyance ∧ ¬ excludedModeOfTransfer ∧ ¬ contextRequiresDifferentMeaning

/-- Section 2. Citizenship or permanent residence plus 1,095 days over preceding 48 months. -/
def NaturalPersonResidentInQuebec
    (citizenOrPermanentResident : Prop) (daysInQuebecInPriorFortyEightMonths : Nat) : Prop :=
  citizenOrPermanentResident ∧ 1095 ≤ daysInQuebecInPriorFortyEightMonths

/-- Section 3. Deemed residence based on covered reasons or family relationship and predeparture residence. -/
def NaturalPersonDeemedResident
    (coveredServiceStudyTrainingOrFamilyRelationship : Prop) (daysInQuebecInFortyEightMonthsBeforeLeaving : Nat) : Prop :=
  coveredServiceStudyTrainingOrFamilyRelationship ∧ 1095 ≤ daysInQuebecInFortyEightMonthsBeforeLeaving

/-- Section 4. Strict resident majorities by share capital classification and no nonresident control. -/
def LegalPersonResidentInQuebec
    (validlyConstituted nonResidentControlled : Prop) (hasShareCapital : Bool) (residentVotes allVotes residentDirectors allDirectors residentMembers allMembers : Nat) : Prop :=
  validlyConstituted ∧ ¬ nonResidentControlled ∧ (if hasShareCapital then allVotes < 2 * residentVotes ∧ allDirectors < 2 * residentDirectors else allMembers < 2 * residentMembers)

/-- Section 5. General Québec geographic scope south of fiftieth parallel. -/
def GeographicScopeApplies
    (territoryInQuebec southOfFiftiethParallel : Prop) : Prop :=
  territoryInQuebec ∧ southOfFiftiethParallel

/-- Section 6. Reserved area or agricultural zone scope and lawful non-agricultural use exception. -/
def DesignatedRegionAcquisitionSubjectToAct
    (coveredDesignatedRegion farmLandInReservedAreaOrAgriculturalZone preexistingNonAgriculturalUseException : Prop) : Prop :=
  coveredDesignatedRegion ∧ farmLandInReservedAreaOrAgriculturalZone ∧ ¬ preexistingNonAgriculturalUseException

/-- Section 7. Public utility, prior municipal industrial acquisition and roadside services exceptions. -/
def OutsideDesignatedRegionExceptionApplies
    (outsideDesignatedRegion qualifyingPublicUtilityAuthorization formerMunicipalIndustrialAcquisition qualifyingRoadsidePublicServices : Prop) : Prop :=
  outsideDesignatedRegion ∧ (qualifyingPublicUtilityAuthorization ∨ formerMunicipalIndustrialAcquisition ∨ qualifyingRoadsidePublicServices)

/-- Section 8. Commission authorization required even for indirect nonresident acquisition. -/
def NonresidentAcquisitionProhibited
    (nonresident directOrIndirectFarmLandAcquisition authorizedByCommission : Prop) : Prop :=
  nonresident ∧ directOrIndirectFarmLandAcquisition ∧ ¬ authorizedByCommission

/-- Section 9. Ownership resulting from lot acquisition is deemed farm land acquisition. -/
def LotAcquisitionDeemedFarmLandAcquisition
    (lotAcquired causesNonresidentToOwnFarmLand : Prop) : Prop :=
  lotAcquired ∧ causesNonresidentToOwnFarmLand

/-- Section 10. Share transfer bringing farm-owning corporation into nonresident status treated as acquisition. -/
def ShareTransferDeemedFarmLandAcquisition
    (acquirerNonresident sharesAcquired corporationOwnsFarmLand transactionMakesCorporationNonresident : Prop) : Prop :=
  acquirerNonresident ∧ sharesAcquired ∧ corporationOwnsFarmLand ∧ transactionMakesCorporationNonresident

/-- Section 11. Proxy acquisitions by residents also require authorization. -/
def ResidentProxyAcquisitionProhibited
    (quebecResident acquiresFarmLandForOrInNameOfNonresident authorizedByCommission : Prop) : Prop :=
  quebecResident ∧ acquiresFarmLandForOrInNameOfNonresident ∧ ¬ authorizedByCommission

/-- Section 12. Application, required supporting material and applicable duties. -/
def NonresidentAuthorizationApplicationSatisfied
    (nonresidentSeekingAuthorization applicationSubmitted prescribedDocumentsAndInformationIncluded applicableDutiesPaid : Prop) : Prop :=
  nonresidentSeekingAuthorization → applicationSubmitted ∧ prescribedDocumentsAndInformationIncluded ∧ applicableDutiesPaid

/-- Section 13. Affidavit with reasons, intended use and applicable settlement declaration. -/
def FarmLandApplicationAffidavitSatisfied
    (affidavitSubmitted reasonsAndIntendedUseDeclared settlementIntended settlementIntentionDeclared : Prop) : Prop :=
  affidavitSubmitted ∧ reasonsAndIntendedUseDeclared ∧ (settlementIntended → settlementIntentionDeclared)

/-- Section 14. Written prior notice and ten-day opportunity before unfavourable decision. -/
def UnfavourableDecisionPreNoticeSatisfied
    (contemplatedUnfavourableDecision writtenPriorNotice : Prop) (observationDaysAllowed : Nat) : Prop :=
  contemplatedUnfavourableDecision → writtenPriorNotice ∧ 10 ≤ observationDaysAllowed

/-- Section 15. Commission assesses suitability for cultivation, pasture or maple production. -/
def AgriculturalSuitabilityAssessmentSatisfied
    (biophysicalSoilAndEnvironmentConsidered suitabilityForSpecifiedActivitiesDetermined : Prop) : Prop :=
  biophysicalSoilAndEnvironmentConsidered ∧ suitabilityForSpecifiedActivitiesDetermined

/-- Section 15.1. Authorization to be granted for land unsuitable for all three listed activities. -/
def UnsuitableFarmLandAuthorizationRequired
    (unsuitableForAllSpecifiedActivities : Prop) : Prop :=
  unsuitableForAllSpecifiedActivities

/-- Section 15.2. Post-acquisition residence and end-of-period status conditions for settlers. -/
def SettlementAuthorizationConditionFulfilled
    (naturalPerson intendedQuebecSettlement citizenOrPermanentResidentAtEnd : Prop) (quebecDaysInFortyEightMonthsAfterAcquisition : Nat) : Prop :=
  naturalPerson ∧ intendedQuebecSettlement ∧ citizenOrPermanentResidentAtEnd ∧ 1095 ≤ quebecDaysInFortyEightMonthsAfterAcquisition

/-- Section 15.3. One-thousand-hectare annual cap with settler exception. -/
def AnnualSuitableFarmLandCapSatisfied
    (qualifyingSettlerException : Prop) (alreadyAuthorizedArea proposedArea : Nat) : Prop :=
  qualifyingSettlerException ∨ alreadyAuthorizedArea + proposedArea ≤ 1000

/-- Section 16. The eight statutory considerations for examining applications. -/
def FarmLandApplicationFactorsConsidered
    (intendedUse soilCapability agricultureUses priceEffects economicDevelopment productAndUnderusedLandDevelopment concentrationAndNextGenerationAccess landOccupancy : Prop) : Prop :=
  intendedUse ∧ soilCapability ∧ agricultureUses ∧ priceEffects ∧ economicDevelopment ∧ productAndUnderusedLandDevelopment ∧ concentrationAndNextGenerationAccess ∧ landOccupancy

/-- Section 16.1. Certificate request after proof of prescribed conditions. -/
def SettlerMayRequestResidenceCertificate
    (naturalPersonCoveredBy15Point2 prescribedConditionsProven : Prop) : Prop :=
  naturalPersonCoveredBy15Point2 ∧ prescribedConditionsProven

/-- Section 17. Reasoned decision sent to all statutory recipients by registered mail. -/
def AcquisitionDecisionCommunicationSatisfied
    (substantiatedDecision registeredMailToNonresidentToOwnerAndToInterestedPersons : Prop) : Prop :=
  substantiatedDecision ∧ registeredMailToNonresidentToOwnerAndToInterestedPersons

/-- Section 18. Finality subject to section 34. -/
def AcquisitionDecisionFinalityApplies
    (commissionDecision coveredSection34ReviewOrProceeding : Prop) : Prop :=
  commissionDecision ∧ ¬ coveredSection34ReviewOrProceeding

/-- Section 19. Head-office filing under referenced statute. -/
def AcquisitionDecisionFilingSatisfied
    (filedAtCommissionHeadOffice conformsToP411Section15 : Prop) : Prop :=
  filedAtCommissionHeadOffice ∧ conformsToP411Section15

end QuebecLaw.FarmLandAcquisition.Provisions001To023
