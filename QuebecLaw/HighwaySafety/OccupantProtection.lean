namespace QuebecLaw.HighwaySafety.OccupantProtection

/-- Shared periods for administrative suspension and vehicle impoundment. -/
def enforcementPeriodDays (priorConvictionWithinTenYears : Bool) : Nat :=
  if priorConvictionWithinTenYears then 30 else 7

inductive OwnerReleaseGround where
  | nonOffender (couldNotReasonablyForesee : Prop)
  | nonDriverAllegedOffender (provesNoContravention : Prop)
  | driver (didNotTolerate : Prop)

/-- Section 430. Opening road vehicle door requires vehicle stopped and assurance of safety. -/
def doorOpeningPermitted
    (vehicleStopped verifiedSafe : Prop) : Prop :=
  vehicleStopped ∧ verifiedSafe

/-- Section 431. Open door may remain open for passengers or loading or unloading property. -/
def doorMayRemainOpen
    (boardingOrDischargingPassengers loadingOrUnloadingProperty : Prop) : Prop :=
  boardingOrDischargingPassengers ∨ loadingOrUnloadingProperty

/-- Section 432. Bus and minibus stops at proper place, only after safety and shoulder checks where applicable. -/
def passengerStopSatisfied
    (busOrMinibusTakingOrDischarging properLocation verifiedSafe usesShoulder shoulderInGoodCondition : Prop) : Prop :=
  busOrMinibusTakingOrDischarging → (properLocation ∧ verifiedSafe ∧ (usesShoulder → shoulderInGoodCondition))

/-- Section 433. Bars exterior or cargo-body riding or tolerance, with designed duty-standing exception. -/
def movingExteriorRideProhibited
    (coveredExteriorOrCargoBodyRide standingOnDesignedExteriorToPerformDuties : Prop) : Prop :=
  coveredExteriorOrCargoBodyRide ∧ ¬ standingOnDesignedExteriorToPerformDuties

/-- Section 434. Moving road vehicle attachment, pulling, pushing and driver tolerance prohibited. -/
def movingVehicleAttachmentProhibited
    (personHangsOnOrIsPulledOrPushed driverTolerates coveredMovingRoadVehicle : Prop) : Prop :=
  coveredMovingRoadVehicle ∧ (personHangsOnOrIsPulledOrPushed ∨ driverTolerates)

/-- Section 434.0.1. Equivalent prohibition for moving power-assisted bicycle and cyclist tolerance. -/
def movingPowerAssistedBicycleAttachmentProhibited
    (personHangsOnOrIsPulledOrPushed cyclistTolerates movingPowerAssistedBicycle : Prop) : Prop :=
  movingPowerAssistedBicycle ∧ (personHangsOnOrIsPulledOrPushed ∨ cyclistTolerates)

/-- Section 434.1. Territorial reach of sections 433 and 434. -/
def exteriorRideAndAttachmentRulesApply
    (publicHighway designatedMinistryRoad privateRoadOpenToPublicVehicles shoppingCentreOrOtherPublicTrafficLand : Prop) : Prop :=
  publicHighway ∨ designatedMinistryRoad ∨ privateRoadOpenToPublicVehicles ∨ shoppingCentreOrOtherPublicTrafficLand

/-- Section 434.2. Immediate suspension for seven days, or 30 after qualifying conviction within ten years. -/
def immediateSuspensionPeriodCorrect
    (coveredContravention : Prop) (priorConvictionWithinTenYears : Bool) (days : Nat) : Prop :=
  coveredContravention ∧ days = enforcementPeriodDays priorConvictionWithinTenYears

/-- Section 434.3. Civil chambers route to lift suspension, with distinct driver and non-driver proof. -/
def suspensionLiftAvailable
    (suspendedUnder434Point2 courtOfQuebecChambers driver provesNoContravention provesNoTolerance : Prop) : Prop :=
  suspendedUnder434Point2 ∧ courtOfQuebecChambers ∧ ((driver ∧ provesNoTolerance) ∨ (¬ driver ∧ provesNoContravention))

/-- Section 434.4. Cross-applies sections 202.6.1, 202.7, 209.11 second paragraph and 209.12. -/
def suspensionRelatedSectionsApply
    (suspensionUnder434Point2 : Prop) : Prop :=
  suspensionUnder434Point2

/-- Section 434.5. Immediate seizure and impound for seven or 30 days at owner expense. -/
def immediateImpoundPeriodCorrect
    (coveredContravention : Prop) (priorConvictionWithinTenYears : Bool) (days : Nat) : Prop :=
  coveredContravention ∧ days = enforcementPeriodDays priorConvictionWithinTenYears

/-- Section 434.6. Three judicial release grounds by owner role. -/
def ownerReleaseAvailable
    (owner judgeAuthorizes : Prop) (ground : OwnerReleaseGround) : Prop :=
  owner ∧ judgeAuthorizes ∧ (match ground with | .nonOffender unforeseen => unforeseen | .nonDriverAllegedOffender disprovesContravention => disprovesContravention | .driver didNotTolerate => didNotTolerate)

/-- Section 435. Prohibits tire squeal except in necessity on named roads and land. -/
def tireNoiseProhibited
    (driverMakesTiresSqueal withinCoveredArea necessary : Prop) : Prop :=
  driverMakesTiresSqueal ∧ withinCoveredArea ∧ ¬ necessary

/-- Section 436. Sudden braking barred unless safety compels it. -/
def suddenBrakingProhibited
    (driverBrakesSuddenly safetyCompels : Prop) : Prop :=
  driverBrakesSuddenly ∧ ¬ safetyCompels

/-- Section 437. Ground-contact tow requires firm bar connection. -/
def onGroundVehicleTowingSatisfied
    (roadVehicleDrawsRoadVehicleWithWheelsOnGround firmlyHeldByBar : Prop) : Prop :=
  roadVehicleDrawsRoadVehicleWithWheelsOnGround → firmlyHeldByBar

/-- Section 437.1. Trailer or semi-trailer coupling, lights, brakes and safety devices required, with narrow tow-truck brake exception. -/
def trailerCouplingDutySatisfied
    (appropriateCoupling workingLightsAndSafetyDevice workingConnectedBrakes qualifyingDamagedBrakeTowException requiredSafetyDeviceConfiguration : Prop) : Prop :=
  appropriateCoupling ∧ workingLightsAndSafetyDevice ∧ (workingConnectedBrakes ∨ qualifyingDamagedBrakeTowException) ∧ requiredSafetyDeviceConfiguration

/-- Section 437.2. Combination towing permitted only to nearest safe area on officer request or for safety. -/
def vehicleCombinationTowAvailable
    (officerRequestsOrSafetyRequires movesToNearestSafeArea : Prop) : Prop :=
  officerRequestsOrSafetyRequires ∧ movesToNearestSafeArea

/-- Section 438. Removal or tow includes objects detached from damaged vehicle. -/
def damagedVehicleRemovalSatisfied
    (removesOrTowsDamagedVehicle detachedObjectsAlsoRemoved : Prop) : Prop :=
  removesOrTowsDamagedVehicle → detachedObjectsAlsoRemoved

/-- Section 440.1. Winter-tire duty for covered owner or rental vehicle from December 1 to March 15, subject to verified exceptions. -/
def winterTireDutySatisfied
    (withinWinterPeriod coveredOwnerOrRentalVehicle operatesVehicle winterTiresComply verifiedException : Prop) : Prop :=
  (withinWinterPeriod ∧ coveredOwnerOrRentalVehicle ∧ operatesVehicle) → (winterTiresComply ∨ verifiedException)

/-- Section 441. Prohibits studs or roadway-damaging tire devices unless authorized by applicable Minister order. -/
def roadDamagingTireDeviceProhibited
    (driverOnRoadVehicle tireStudsOrRoadwayDamagingDevice applicableMinisterOrderAuthority : Prop) : Prop :=
  driverOnRoadVehicle ∧ tireStudsOrRoadwayDamagingDevice ∧ ¬ applicableMinisterOrderAuthority

/-- Section 442. No driving or riding with passenger, animal or object obstructing view or proper handling. -/
def obstructedDrivingProhibited
    (drivingRoadVehicleOrRidingBicycle passengerAnimalOrObject obstructsViewOrHandling : Prop) : Prop :=
  drivingRoadVehicleOrRidingBicycle ∧ passengerAnimalOrObject ∧ obstructsViewOrHandling

/-- Section 443. Occupant consumption restrictions in covered traffic areas, subject to regulation. -/
def occupantConsumptionProhibited
    (occupant coveredTrafficArea consumesAlcoholCannabisOrOtherDrug regulatoryException : Prop) : Prop :=
  occupant ∧ coveredTrafficArea ∧ consumesAlcoholCannabisOrOtherDrug ∧ ¬ regulatoryException

/-- Section 443.1. Driver and cyclist restrictions with driver-only hands-free and qualifying-display routes. -/
def deviceUseRestrictionSatisfied
    (roadVehicleDriver cyclist coveredDeviceUse driverUsesHandsFree allScreenConditionsMet regulatoryException : Prop) : Prop :=
  ((roadVehicleDriver ∨ cyclist) ∧ coveredDeviceUse) → ((roadVehicleDriver ∧ driverUsesHandsFree) ∨ allScreenConditionsMet ∨ regulatoryException)

/-- Section 443.2. Cyclist none and road vehicle driver one counted earphone, subject to exceptions. -/
def earphoneRestrictionSatisfied
    (isCyclist : Bool) (countedEarphones : Nat) (regulatoryException : Prop) : Prop :=
  regulatoryException ∨ countedEarphones ≤ (if isCyclist then 0 else 1)

end QuebecLaw.HighwaySafety.OccupantProtection
