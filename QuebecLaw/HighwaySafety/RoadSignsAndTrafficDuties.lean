namespace QuebecLaw.HighwaySafety.RoadSignsAndTrafficDuties

private def inRange (minimum maximum amount : Nat) : Prop :=
  minimum ≤ amount ∧ amount ≤ maximum

/-- Section 315.2, for excess load stated in whole 1,000 kg units. -/
def bridgeLoadFine (excessWholeTonnes : Nat) : Nat :=
  600 + 100 * min 5 excessWholeTonnes +
    150 * min 5 (excessWholeTonnes - 5) + 200 * (excessWholeTonnes - 10)

/-- Section 303.3. Standards obligation for flag persons and responsible parties during covered work or events. -/
def flagPersonStandardsDutySatisfied
    (coveredTrafficDirection responsibleMaintainerContractorOrOrganizer flagPerson standardsMet : Prop) : Prop :=
  (coveredTrafficDirection ∧ (responsibleMaintainerContractorOrOrganizer ∨ flagPerson)) → standardsMet

/-- Section 304. Sign or device on public highway requires maintainer authorization. -/
def highwayInstallationProhibited
    (objectOnPublicHighway maintainerAuthorized : Prop) : Prop :=
  objectOnPublicHighway ∧ ¬ maintainerAuthorized

/-- Section 305. Maintainer may remove unlawfully erected object at contravener’s expense. -/
def unauthorizedObjectRemovalAvailable
    (contraventionOf304 publicHighwayMaintainer : Prop) : Prop :=
  contraventionOf304 ∧ publicHighwayMaintainer

/-- Section 306. Prohibits confusing or imitative displays, obstruction and encroachment. Regulatory exception applies to the first prohibition. -/
def signProhibitionApplies
    (onOrAlongHighway reproducesImitatesOrConfuses regulatoryException obstructsRoadSignal encroachesOnHighway : Prop) : Prop :=
  (onOrAlongHighway ∧ reproducesImitatesOrConfuses ∧ ¬ regulatoryException) ∨ obstructsRoadSignal ∨ encroachesOnHighway

/-- Section 307. Removal on private property after reasonable grounds, notice and 48 hours of noncompliance. -/
def privatePropertyRemovalAvailable
    (maintainer reasonableGroundsContravention ownerNotified failedToComply : Prop) (hoursAfterNotice : Nat) : Prop :=
  maintainer ∧ reasonableGroundsContravention ∧ ownerNotified ∧ 48 ≤ hoursAfterNotice ∧ failedToComply

/-- Section 308. Signs in covered private traffic areas follow public highway specifications. -/
def privateTrafficAreaSignDuty
    (coveredPrivateRoadOrLand meetsMinisterSpecifications : Prop) : Prop :=
  coveredPrivateRoadOrLand → meetsMinisterSpecifications

/-- Section 309. Minister or authorized municipality may remove nonconforming sign after proper notice and noncompliance. -/
def nonconformingPrivateSignRemovalAvailable
    (ministerOrAuthorizedMunicipalRepresentative reasonableGroundsContravention notifiedContravener failedToComply : Prop) (hoursAfterNotice : Nat) : Prop :=
  ministerOrAuthorizedMunicipalRepresentative ∧ reasonableGroundsContravention ∧ notifiedContravener ∧ 48 ≤ hoursAfterNotice ∧ failedToComply

/-- Section 310. Comply with a road or traffic sign or signal under Code. -/
def mustComplyWithErectedSign
    (signOrSignalUnderCode : Prop) : Prop :=
  signOrSignalUnderCode

/-- Section 311. Directions of authorized traffic director override contrary signs or signals. -/
def trafficDirectionOverridesSign
    (authorizedPersonDirectingTraffic : Prop) : Prop :=
  authorizedPersonDirectingTraffic

/-- Section 311.1. Reduce speed and carry out indicated lane or shoulder manoeuvre once safe. -/
def movingArrowDutySatisfied
    (approachingMovingVehicleYellowArrowDirective reducedSpeed manoeuvreSafe followedIndicatedLaneOrShoulder : Prop) : Prop :=
  approachingMovingVehicleYellowArrowDirective → (reducedSpeed ∧ (manoeuvreSafe → followedIndicatedLaneOrShoulder))

/-- Section 312. Prohibits using private property to bypass sign or signal. -/
def privatePropertyBypassProhibited
    (drivesOnPrivateProperty purposeAvoidSignOrSignal : Prop) : Prop :=
  drivesOnPrivateProperty ∧ purposeAvoidSignOrSignal

/-- Section 312.1. Distinct owner and public authority approval gates for changes to detection systems. -/
def systemAlterationProhibited
    (modification removalOrMove ownerAuthorized maintainerOrCompetentPoliceAuthorized : Prop) : Prop :=
  (modification ∧ ¬ ownerAuthorized) ∨ (removalOrMove ∧ ¬ maintainerOrCompetentPoliceAuthorized)

/-- Section 312.2. Prohibits damage or interference with detection systems or recordings. -/
def systemInterferenceProhibited
    (damage interferenceWithOperation interferenceWithRecording : Prop) : Prop :=
  damage ∨ interferenceWithOperation ∨ interferenceWithRecording

/-- Section 312.3. Maintainer may arrange remedial work after notice to contiguous property owner and missed deadline. -/
def maintainerRemedialAuthorityAvailable
    (propertyContiguous couldInterfere writtenNotice ownerFailedByDeadline : Prop) : Prop :=
  propertyContiguous ∧ couldInterfere ∧ writtenNotice ∧ ownerFailedByDeadline

/-- Section 313. Non-driver fine ranges and special cyclist rule including section 312. -/
def nonDriverFineWithinRange
    (isCyclist droveRoadVehicle breached310Or311 breached312 : Prop) (fineDollars : Nat) : Prop :=
  ¬ droveRoadVehicle ∧ ((isCyclist ∧ (breached310Or311 ∨ breached312) ∧ inRange 80 100 fineDollars) ∨ (¬ isCyclist ∧ breached310Or311 ∧ inRange 15 30 fineDollars))

/-- Section 314. Road vehicle driver fine of $60–$100 for covered section 293(2) contravention. -/
def section293FineWithinRange
    (roadVehicleDriver contravenedSecondParagraph293 : Prop) (fineDollars : Nat) : Prop :=
  roadVehicleDriver ∧ contravenedSecondParagraph293 ∧ inRange 60 100 fineDollars

/-- Section 314.1. Ordinary $100–$200 sign, arrow or bypass fine, with special heavy transit range. -/
def driverSignFineWithinRange
    (roadVehicleDriver coveredContravention : Prop) (heavyVehicleTransitSignCase : Bool) (fineDollars : Nat) : Prop :=
  roadVehicleDriver ∧ coveredContravention ∧ (if heavyVehicleTransitSignCase then inRange 175 525 fineDollars else inRange 100 200 fineDollars)

/-- Section 314.2. Road vehicle driver fine of $300–$600 for contravening traffic director duty. -/
def personDirectionFineWithinRange
    (roadVehicleDriver contravened311 : Prop) (fineDollars : Nat) : Prop :=
  roadVehicleDriver ∧ contravened311 ∧ inRange 300 600 fineDollars

/-- Section 315. Fine of $100–$200 for specified subsection 293.2, 304 or 308 contraventions. -/
def installationFineWithinRange
    (coveredContravention : Prop) (fineDollars : Nat) : Prop :=
  coveredContravention ∧ inRange 100 200 fineDollars

/-- Section 315.1. Fine of $350–$1,050 for specified driver contravention. -/
def section292Or293Point1FineWithinRange
    (vehicleDriver coveredContravention : Prop) (fineDollars : Nat) : Prop :=
  vehicleDriver ∧ coveredContravention ∧ inRange 350 1050 fineDollars

/-- Section 315.2. Owner or operator bridge or viaduct overload fine for whole tonne excesses using progressive brackets. -/
def bridgeLoadOwnerFineCorrect
    (ownerOrOperator bridgeOrViaductLoadSignContravened : Prop) (excessWholeTonnes fineDollars : Nat) : Prop :=
  ownerOrOperator ∧ bridgeOrViaductLoadSignContravened ∧ fineDollars = bridgeLoadFine excessWholeTonnes

/-- Section 315.3. Fine of $90–$270 for failing to use mandatory designated lane under section 292.0.1. -/
def mandatoryLaneFineWithinRange
    (roadVehicleDriver failedMandatoryDesignatedLane : Prop) (fineDollars : Nat) : Prop :=
  roadVehicleDriver ∧ failedMandatoryDesignatedLane ∧ inRange 90 270 fineDollars

/-- Section 315.4. Base detection-system fines and doubling on prior conviction under this section. -/
def systemContraventionBaseFineWithinRange
    (contravened312Point1Or312Point2 : Prop) (previousConvictionUnder315Point4 : Bool) (fineDollars : Nat) : Prop :=
  contravened312Point1Or312Point2 ∧ (if previousConvictionUnder315Point4 then inRange 2000 4000 fineDollars else inRange 1000 2000 fineDollars)

/-- Section 316. Fine of $300–$600 for section 301 or 306 contravention. -/
def section301Or306FineWithinRange
    (coveredContravention : Prop) (fineDollars : Nat) : Prop :=
  coveredContravention ∧ inRange 300 600 fineDollars

/-- Section 316.1. Passenger vehicle driver fine of $300–$600 under named section 293.1 paragraph. -/
def passengerVehicleFineWithinRange
    (passengerVehicleDriver contravenedThirdParagraph293Point1 : Prop) (fineDollars : Nat) : Prop :=
  passengerVehicleDriver ∧ contravenedThirdParagraph293Point1 ∧ inRange 300 600 fineDollars

/-- Section 317. Section 303 penalties distinguish nonstandard sign installation from general contravention. -/
def section303FineWithinRange
    (contravened303 : Prop) (nonstandardSignInstallation : Bool) (fineDollars : Nat) : Prop :=
  contravened303 ∧ (if nonstandardSignInstallation then inRange 100 200 fineDollars else inRange 600 2000 fineDollars)

/-- Section 318. Fine of $600–$6,000 under named section 292.1 paragraph. -/
def section292Point1FineWithinRange
    (contravenedThirdParagraph292Point1 : Prop) (fineDollars : Nat) : Prop :=
  contravenedThirdParagraph292Point1 ∧ inRange 600 6000 fineDollars

end QuebecLaw.HighwaySafety.RoadSignsAndTrafficDuties
