namespace QuebecLaw.HighwaySafety.TrafficPenalties

/-- Section 496.2. Shared street and bicycle boulevard layout. -/
def municipalLayoutComplies (safeLayout ministerGuideConsidered properSigns layoutCompletedBeforeBylawCommenced : Prop) : Prop :=
  safeLayout ∧ ministerGuideConsidered ∧ properSigns ∧ layoutCompletedBeforeBylawCommenced

/-- Section 496.3. Section 341 and reasonable-distance exception. -/
def ordinaryPassingDistanceRequired (roadVehicleOnSharedStreetOrBicycleBoulevard safePassageSpaceAvailable : Prop) : Prop :=
  roadVehicleOnSharedStreetOrBicycleBoulevard ∧ ¬ safePassageSpaceAvailable

/-- Section 496.4. 20 km/h shared street limit. -/
def sharedStreetSpeedComplies (roadVehicleOnSharedStreet : Prop) (speedKph : Nat) : Prop :=
  roadVehicleOnSharedStreet → speedKph ≤ 20

/-- Section 496.5. Pedestrian choice of direction and crossing. -/
def pedestrianMayChooseRoute (pedestrianOnSharedStreet : Prop) : Prop :=
  pedestrianOnSharedStreet

/-- Section 496.6. Pedestrian priority on shared streets. -/
def sharedStreetYieldRequired (driverOrCyclist pedestrianUsingSharedStreet : Prop) : Prop :=
  driverOrCyclist ∧ pedestrianUsingSharedStreet

/-- Section 496.7. 30 km/h bicycle boulevard limit. -/
def bicycleBoulevardSpeedComplies (roadVehicleOnBicycleBoulevard : Prop) (speedKph : Nat) : Prop :=
  roadVehicleOnBicycleBoulevard → speedKph ≤ 30

/-- Section 496.8. Full lane use on one-way and two-way bicycle boulevards. -/
def fullLaneCyclingAllowed (cyclistOnBicycleBoulevard travellingWithTraffic : Prop) : Prop :=
  cyclistOnBicycleBoulevard ∧ travellingWithTraffic

/-- Section 496.9. Authorized contraflow placement. -/
def contraflowCyclingComplies (authorizedContraflowOnBicycleBoulevard asCloseAsPossibleToEdgeOrRightSide : Prop) : Prop :=
  authorizedContraflowOnBicycleBoulevard → asCloseAsPossibleToEdgeOrRightSide

/-- Section 496.10. Two cyclists riding abreast. -/
def twoCyclistsMayRideAbreast (bicycleBoulevard ridingAgainstTraffic : Prop) : Prop :=
  bicycleBoulevard ∧ ¬ ridingAgainstTraffic

/-- Section 497. Supervision of heavy snowblower. -/
def snowRemovalSupervisionRequired (residentialPublicHighway snowblowerUsed municipalBylawProvidesOtherwise : Prop) (postedKph netMassKg : Nat) : Prop :=
  residentialPublicHighway ∧ snowblowerUsed ∧ postedKph ≤ 50 ∧ 900 < netMassKg ∧ ¬ municipalBylawProvidesOtherwise

/-- Section 498. Depositing objects or substances. -/
def highwayDepositProhibited (publicHighway discardedDepositedOrAbandoned authorizedByMaintenanceAuthority : Prop) : Prop :=
  publicHighway ∧ discardedDepositedOrAbandoned ∧ ¬ authorizedByMaintenanceAuthority

/-- Section 498.1. Hazardous matter on moving vehicle. -/
def detachableMatterDrivingProhibited (driving vehicleCovered matterMayDetach hazardToRoadUsers : Prop) : Prop :=
  driving ∧ vehicleCovered ∧ matterMayDetach ∧ hazardToRoadUsers

/-- Section 499. Restricted roadway recreational devices. -/
def roadwayRecreationalDeviceUseProhibited (roadway usesSkatesSkisSkateboardOrToyVehicle authorizedFreePlayBylaw : Prop) : Prop :=
  roadway ∧ usesSkatesSkisSkateboardOrToyVehicle ∧ ¬ authorizedFreePlayBylaw

/-- Section 500. Obstruction prohibition and statutory exceptions. -/
def publicHighwayObstructionProhibited (coveredRoadOrApproach occupationOrPlacement obstructsVehicularTrafficOrAccess authorizedByLaw : Prop) : Prop :=
  coveredRoadOrApproach ∧ occupationOrPlacement ∧ obstructsVehicularTrafficOrAccess ∧ ¬ authorizedByLaw

/-- Section 500.1. Concerted obstruction and event exception. -/
def concertedObstructionProhibited (coveredRoadOrApproach concertedActionIntendedToObstruct actualObstructionByOccupationOrPlacement qualifyingAuthorizedEvent : Prop) : Prop :=
  coveredRoadOrApproach ∧ concertedActionIntendedToObstruct ∧ actualObstructionByOccupationOrPlacement ∧ ¬ qualifyingAuthorizedEvent

/-- Section 500.2. Municipal free-play by-law, signage and fines. -/
def freePlayBylawComplies (municipalityManagesHighway zonesDesignated trafficAndSafetyRulesIncluded applicableProhibitionsIncluded otherApplicableConditionsIncluded : Prop) : Prop :=
  municipalityManagesHighway ∧ zonesDesignated ∧ trafficAndSafetyRulesIncluded ∧ applicableProhibitionsIncluded ∧ otherApplicableConditionsIncluded

/-- Section 502. Light hazard on private property. -/
def privateLightingProhibited (privateProperty lightingMayObscureVisionOrDistract statutoryException : Prop) : Prop :=
  privateProperty ∧ lightingMayObscureVisionOrDistract ∧ ¬ statutoryException

/-- Section 503. Private lighting notice and removal. -/
def privateLightingMayBeRemoved (maintenanceAuthority reasonableGrounds properNoticeIssued noncompliance : Prop) (elapsedHours : Nat) : Prop :=
  maintenanceAuthority ∧ reasonableGrounds ∧ properNoticeIssued ∧ noncompliance ∧ 48 ≤ elapsedHours

/-- Section 504. Cyclist offences. -/
def cyclistTrafficOffence (cyclist infringedSection504ListedProvision : Prop) : Prop :=
  cyclist ∧ infringedSection504ListedProvision

/-- Section 504.1. Scooter and recreational device offences. -/
def scooterOrRecreationalDeviceOffence (nonMotorizedScooterRider contravened492point3 recreationalDeviceUser contravened499 : Prop) : Prop :=
  (nonMotorizedScooterRider ∧ contravened492point3) ∨ (recreationalDeviceUser ∧ contravened499)

/-- Section 505. Pedestrian offences. -/
def pedestrianOffence (pedestrian contravenedSections444Through453point2 : Prop) : Prop :=
  pedestrian ∧ contravenedSections444Through453point2

/-- Section 506. Listed traffic offences under section 506. -/
def trafficOffenceUnder506 (infringedSection506ListedProvision : Prop) : Prop :=
  infringedSection506ListedProvision

/-- Section 507. Listed traffic offences under section 507. -/
def trafficOffenceUnder507 (infringedSection507ListedProvision : Prop) : Prop :=
  infringedSection507ListedProvision

/-- Section 508. Offences under s. 401 or s. 484 second paragraph. -/
def occupantOffenceUnder508 (contravened401 contravened484SecondParagraph : Prop) : Prop :=
  contravened401 ∨ contravened484SecondParagraph

/-- Section 508.1. Offence under section 480.1. -/
def trafficOffenceUnder508point1 (contravened480point1 : Prop) : Prop :=
  contravened480point1

/-- Section 509. General and non-cyclist offence routes. -/
def trafficOffenceUnder509 (infringedGenerallyApplicableListedProvision infringedNonCyclistListedProvision cyclist : Prop) : Prop :=
  infringedGenerallyApplicableListedProvision ∨ (infringedNonCyclistListedProvision ∧ ¬ cyclist)


/-- Section 500.2, third paragraph. Verify applicability after the temporary suspension. -/
def freePlaySignageDutyComplies (signageParagraphApplies freePlayZone properSigns : Prop) : Prop :=
  signageParagraphApplies ∧ freePlayZone → properSigns

/-- Section 500.2, fourth paragraph. The municipal fine ceiling is $120. -/
def freePlayFineWithinMaximum (wholeDollars : Nat) : Prop :=
  wholeDollars ≤ 120

/-- Fine ranges for the offence sections in this implementation, in dollars. -/
def fineBoundsBySection : String → Option (Nat × Nat)
  | "504" | "504.1" | "508" => some (80, 100)
  | "505" => some (15, 30)
  | "506" => some (60, 120)
  | "507" => some (60, 100)
  | "508.1" => some (100, 100)
  | "509" => some (100, 200)
  | _ => none

end QuebecLaw.HighwaySafety.TrafficPenalties
