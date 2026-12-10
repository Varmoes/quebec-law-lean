namespace QuebecLaw.HistoricalOffHighwayVehicles.Provisions001To056

/-- The instrument-level archive identifies partial replacement effective 30 December 2020. -/
def historicalScope (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) : Prop :=
  verifiedApplicableVersion ∧ dateYYYYMMDD < 20201230

/-- Retained provisions require verification that the transitional rule remained operative on the date. -/
def retainedScope (verifiedApplicableVersion verifiedRetentionInForce : Prop) (dateYYYYMMDD : Nat) : Prop :=
  verifiedApplicableVersion ∧ (dateYYYYMMDD < 20201230 ∨ verifiedRetentionInForce)

/-- V-1.2, s. 1. -/
def snowmobileDefinitionDimensionGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (netMassKg widthMillimetres : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (netMassKg ≤ 450 ∧ widthMillimetres ≤ 1280)

/-- V-1.2, s. 1.1. -/
def selectedOffHighwayRulesApplyOnHighway (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (placeCoveredByHighwaySafetyCode : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (placeCoveredByHighwaySafetyCode)

/-- V-1.2, s. 2. -/
def requiredOffHighwayVehicleLights (verifiedApplicableVersion : Prop) (verifiedRetentionInForce : Prop) (dateYYYYMMDD : Nat) (whiteHeadlight redTailLight redRearStopLight : Prop) : Prop :=
  retainedScope verifiedApplicableVersion verifiedRetentionInForce dateYYYYMMDD ∧ (whiteHeadlight ∧ redTailLight ∧ redRearStopLight)

/-- V-1.2, s. 2.0.1. -/
def recreationalVehicleHeadlightsGate (verifiedApplicableVersion : Prop) (verifiedRetentionInForce : Prop) (dateYYYYMMDD : Nat) (twoWhiteHeadlights atSameHeight : Prop) : Prop :=
  retainedScope verifiedApplicableVersion verifiedRetentionInForce dateYYYYMMDD ∧ (twoWhiteHeadlights ∧ atSameHeight)

/-- V-1.2, s. 2.1. -/
def shortRentalEngineLimitApplies (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (rentalDays : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (rentalDays < 30)

/-- V-1.2, s. 3. -/
def towedSleighOrTrailerRearLightingRequirement (verifiedApplicableVersion : Prop) (verifiedRetentionInForce : Prop) (dateYYYYMMDD : Nat) (redTailLight redRearStopLight : Prop) : Prop :=
  retainedScope verifiedApplicableVersion verifiedRetentionInForce dateYYYYMMDD ∧ (redTailLight ∧ redRearStopLight)

/-- V-1.2, s. 4. -/
def sleighOrTrailerWidthWithinLimit (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (widthMillimetresIncludingEquipment : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (widthMillimetresIncludingEquipment ≤ 1500)

/-- V-1.2, s. 5. -/
def sleighOrTrailerPassengerTransportGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (manufacturedAccordingToRegulatoryStandards : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (manufacturedAccordingToRegulatoryStandards)

/-- V-1.2, s. 5.1. -/
def traditionalNativeSleighExempt (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (traditionalNativeSleigh towedByOffHighwayVehicle : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (traditionalNativeSleigh ∧ towedByOffHighwayVehicle)

/-- V-1.2, s. 6. -/
def protectedEquipmentCannotBeRemovedOrModified
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (requiredByListedSections manufacturerInstalledAndNecessary : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (requiredByListedSections ∨ manufacturerInstalledAndNecessary)

/-- V-1.2, s. 6.1. -/
def exhaustSupplyProhibited
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (increasesNoiseComparedToFactory increasesHydrocarbonsComparedToFactory : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (increasesNoiseComparedToFactory ∨ increasesHydrocarbonsComparedToFactory)

/-- V-1.2, s. 7. -/
def prescribedEquipmentMustWork (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (equipmentPrescribedByActOrRegulations : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (equipmentPrescribedByActOrRegulations)

/-- V-1.2, s. 7.1. -/
def seatbeltAlterationProhibitionScope
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (recreationalVehicleSeatbelt removedModifiedOrMadeInoperative : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (recreationalVehicleSeatbelt ∧ removedModifiedOrMadeInoperative)

/-- V-1.2, s. 7.2. -/
def seatbeltInstallationOrSupplyScope
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (recreationalOffHighwayVehicleSeatbelt installedOrSuppliedForInstallation : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (recreationalOffHighwayVehicleSeatbelt ∧ installedOrSuppliedForInstallation)

/-- V-1.2, s. 8. -/
def stateLandOperationGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (stateLand compliesWithAllApplicableLandUseConditions : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (stateLand ∧ compliesWithAllApplicableLandUseConditions)

/-- V-1.2, s. 8.1. -/
def ministerTrailAuthorizationScope
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (ministerResponsibleForStateLandRoad offHighwayVehicleClubTrail : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (ministerResponsibleForStateLandRoad ∧ offHighwayVehicleClubTrail)

/-- V-1.2, s. 9. -/
def privateRoadOperationDefaultGate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (privateRoadOpenToPublicVehicularTraffic : Prop) (postedRestriction : Bool) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (privateRoadOpenToPublicVehicularTraffic ∧ postedRestriction = false)

/-- V-1.2, s. 10. -/
def clubTrailOperationDefaultGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (trailOfSectionFifteenClub : Prop) (clubRestriction : Bool) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (trailOfSectionFifteenClub ∧ clubRestriction = false)

/-- V-1.2, s. 11. -/
def publicHighwayOperationOrdinarilyBarred
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (highwaySafetyCodePublicHighway : Prop) (statutoryException : Bool) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (highwaySafetyCodePublicHighway ∧ statutoryException = false)

/-- V-1.2, s. 12. -/
def defaultProtectedSiteDistanceMinimum (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (distanceMetres : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (30 ≤ distanceMetres)

/-- V-1.2, s. 12.1. -/
def modifiedVehiclePassengerUseLocationGate (verifiedApplicableVersion : Prop) (verifiedRetentionInForce : Prop) (dateYYYYMMDD : Nat) (withinStatutorilyListedLocation : Prop) : Prop :=
  retainedScope verifiedApplicableVersion verifiedRetentionInForce dateYYYYMMDD ∧ (withinStatutorilyListedLocation)

/-- V-1.2, s. 12.1.1. -/
def wideRecreationalVehicleTrailUseBar
    (verifiedApplicableVersion : Prop) (verifiedRetentionInForce : Prop) (dateYYYYMMDD : Nat) (clubTrail : Prop) (widthMillimetresExcludingSideMirror : Nat) (signsPermit : Bool) : Prop :=
  retainedScope verifiedApplicableVersion verifiedRetentionInForce dateYYYYMMDD ∧ (clubTrail ∧ 1524 < widthMillimetresExcludingSideMirror ∧ signsPermit = false)

/-- V-1.2, s. 12.1.2. -/
def modifiedQuadSeasonTest (verifiedApplicableVersion : Prop) (verifiedRetentionInForce : Prop) (dateYYYYMMDD : Nat) (monthDay : Nat) : Prop :=
  retainedScope verifiedApplicableVersion verifiedRetentionInForce dateYYYYMMDD ∧ (1115 ≤ monthDay ∨ monthDay ≤ 401)

/-- V-1.2, s. 12.1.3. -/
def modifiedQuadPrivateLandRestrictionScope
    (verifiedApplicableVersion : Prop) (verifiedRetentionInForce : Prop) (dateYYYYMMDD : Nat) (sectionTwentyOneTenVehicle privateLandOutsideListedPlaces : Prop) : Prop :=
  retainedScope verifiedApplicableVersion verifiedRetentionInForce dateYYYYMMDD ∧ (sectionTwentyOneTenVehicle ∧ privateLandOutsideListedPlaces)

/-- V-1.2, s. 12.2. -/
def ordinaryOperatingHours (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (minutesAfterMidnight : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (360 ≤ minutesAfterMidnight ∧ minutesAfterMidnight < 1440)

/-- V-1.2, s. 13. -/
def otherStatutoryObligationsStillApply (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (offHighwayVehicleOperationAuthorized : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (offHighwayVehicleOperationAuthorized)

/-- V-1.2, s. 13.1. -/
def clubBylawMustBePosted (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (clubBylawImposesFeesConditionsRestrictionsOrProhibitions : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (clubBylawImposesFeesConditionsRestrictionsOrProhibitions)

/-- V-1.2, s. 14. -/
def civilActionBarForStateLandDefect
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (coveredVehicleOperatedOnStateLandOffQualifyingTrail damageFromSpecifiedDefectOrFaultyMaintenance : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (coveredVehicleOperatedOnStateLandOffQualifyingTrail ∧
    damageFromSpecifiedDefectOrFaultyMaintenance)

/-- V-1.2, s. 14.1. -/
def ministerialSignMeaningControls (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (signOrSignalInCoveredArea : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (signOrSignalInCoveredArea)

/-- V-1.2, s. 14.2. -/
def trailSignStandardsAuthority (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (ministerEstablishedAndPublishedStandards : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (ministerEstablishedAndPublishedStandards)

/-- V-1.2, s. 14.3. -/
def clubMaySignStopOrYieldLocations (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (appropriateSignsAndSignals identifiesStopOrYield : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (appropriateSignsAndSignals ∧ identifiesStopOrYield)

/-- V-1.2, s. 14.4. -/
def trailSignErectionAuthority (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (clubResponsibleForTrail : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (clubResponsibleForTrail)

/-- V-1.2, s. 14.5. -/
def trailDeviceInstallationAuthorizationGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (authorizedByMaintainingClub : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (authorizedByMaintainingClub)

/-- V-1.2, s. 14.6. -/
def publicUsePrivateTrailSignStandardsScope
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (privateTrailOpenToTraffic otherLandWithAuthorizedPublicTraffic : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (privateTrailOpenToTraffic ∨ otherLandWithAuthorizedPublicTraffic)

/-- V-1.2, s. 14.7. -/
def personMustComplyWithStatutorySigns (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (signOrSignalErectedUnderAct : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (signOrSignalErectedUnderAct)

/-- V-1.2, s. 15. -/
def privateLandClubTrailAuthorizationGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (privateLand ownerExpresslyAuthorized : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (privateLand ∧ ownerExpresslyAuthorized)

/-- V-1.2, s. 16. -/
def clubTrailDuties (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (laysOut installsSigns maintainsOperatedTrails : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (laysOut ∧ installsSigns ∧ maintainsOperatedTrails)

/-- V-1.2, s. 17. -/
def annualClubLiabilityInsuranceSufficient (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (policyDollars : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (2000000 ≤ policyDollars)

/-- V-1.2, s. 17.1. -/
def privateTrailLandownerCivilActionBar
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (ownerOrLesseeAuthorizedClub damageRelatedToTrailVehicleOperation : Prop) (intentionalOrGrossFault : Bool) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (ownerOrLesseeAuthorizedClub ∧
    damageRelatedToTrailVehicleOperation ∧ intentionalOrGrossFault = false)

/-- V-1.2, s. 18. -/
def operatorMeetsOrdinaryAgeRequirement (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (ageYears : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (16 ≤ ageYears)

/-- V-1.2, s. 18.1. -/
def adultOnlyOperationScope (verifiedApplicableVersion : Prop) (verifiedRetentionInForce : Prop) (dateYYYYMMDD : Nat) (recreationalOffHighwayVehicle modifiedQuadWithPassenger : Prop) : Prop :=
  retainedScope verifiedApplicableVersion verifiedRetentionInForce dateYYYYMMDD ∧ (recreationalOffHighwayVehicle ∨ modifiedQuadWithPassenger)

/-- V-1.2, s. 19. -/
def ownerInsuranceAmountSufficient (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (policyDollars : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (500000 ≤ policyDollars)

/-- V-1.2, s. 20. -/
def operatorCoreDocumentDuty (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (carriesRegistration carriesInsuranceCertificate : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (carriesRegistration ∧ carriesInsuranceCertificate)

/-- V-1.2, s. 21. -/
def passengersWithinManufacturerCapacity (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (passengers manufacturerCapacity : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (passengers ≤ manufacturerCapacity)

/-- V-1.2, s. 21.1. -/
def quadPassengerSeatModificationScope
    (verifiedApplicableVersion : Prop) (verifiedRetentionInForce : Prop) (dateYYYYMMDD : Nat) (manufacturerDidNotInstallPassengerSeat installationMeetsStatutoryRequirements : Prop) : Prop :=
  retainedScope verifiedApplicableVersion verifiedRetentionInForce dateYYYYMMDD ∧ (manufacturerDidNotInstallPassengerSeat ∧ installationMeetsStatutoryRequirements)

/-- V-1.2, s. 21.2. -/
def snowmobilePassengerSeatScope (verifiedApplicableVersion : Prop) (verifiedRetentionInForce : Prop) (dateYYYYMMDD : Nat) (singleSeatSnowmobile qualifyingAddOnSeat : Prop) : Prop :=
  retainedScope verifiedApplicableVersion verifiedRetentionInForce dateYYYYMMDD ∧ (singleSeatSnowmobile ∧ qualifyingAddOnSeat)

/-- V-1.2, s. 21.3. -/
def snowmobileAddOnAttachmentGate
    (verifiedApplicableVersion : Prop) (verifiedRetentionInForce : Prop) (dateYYYYMMDD : Nat) (firmlyAttached underManufacturerInstructions designedForSnowmobile : Prop) : Prop :=
  retainedScope verifiedApplicableVersion verifiedRetentionInForce dateYYYYMMDD ∧ (firmlyAttached ∧ underManufacturerInstructions ∧ designedForSnowmobile)

/-- V-1.2, s. 21.4. -/
def modifiedVehiclePassengerLoadLimit (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (actualLoad manufacturerLimit : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (actualLoad ≤ manufacturerLimit)

/-- V-1.2, s. 21.5. -/
def recreationalOperationBeltRestriction
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (driverOrOccupiedPassengerSeatBeltRemovedOrInoperative : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (driverOrOccupiedPassengerSeatBeltRemovedOrInoperative)

/-- V-1.2, s. 21.6. -/
def properlyFastenedBeltRequired (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (inMovingRecreationalVehicle : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (inMovingRecreationalVehicle)

/-- V-1.2, s. 21.7. -/
def recreationalPassengerReachGate
    (verifiedApplicableVersion : Prop) (verifiedRetentionInForce : Prop) (dateYYYYMMDD : Nat) (canReachAndFirmlyHoldAssistHandle : Prop) (compensatingBoosterOrRestraint : Bool) : Prop :=
  retainedScope verifiedApplicableVersion verifiedRetentionInForce dateYYYYMMDD ∧ (canReachAndFirmlyHoldAssistHandle ∧ compensatingBoosterOrRestraint = false)

/-- V-1.2, s. 21.8. -/
def operatorCannotCarryNoncompliantChild
    (verifiedApplicableVersion : Prop) (verifiedRetentionInForce : Prop) (dateYYYYMMDD : Nat) (beltAndReachRequirementsMet : Bool) (passengerAge : Nat) : Prop :=
  retainedScope verifiedApplicableVersion verifiedRetentionInForce dateYYYYMMDD ∧ (passengerAge < 16 ∧ beltAndReachRequirementsMet = false)

end QuebecLaw.HistoricalOffHighwayVehicles.Provisions001To056
