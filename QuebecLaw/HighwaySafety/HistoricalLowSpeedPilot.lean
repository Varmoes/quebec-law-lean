namespace QuebecLaw.HighwaySafety.HistoricalLowSpeedPilot

structure HistoricalContext where
  verifiedApplicableVersion : Prop

/-- Section 1. Authorization and statutory pilot objectives. -/
def pilotObjectives (history : HistoricalContext)
    (introducesTechnologyConsistentWithRoadSafety testsUseOnSelectedPublicRoads collectsInformationForSafetyEvaluation : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (introducesTechnologyConsistentWithRoadSafety ∧ testsUseOnSelectedPublicRoads ∧ collectsInformationForSafetyEvaluation)

/-- Section 2. The make and manufacturer declarations appear in the French edition. -/
def listedMakeManufacturerPairs : List (String × String) :=
  [("Canadian Electric Vehicles", "Canadian Electric Vehicles Ltd."),
   ("Gem", "Global Electric Motorcars LLC"),
   ("Goupil", "Goupil Industrie S.A."),
   ("Kargo", "Services Précicad inc."),
   ("Nemo", "Véhicules Nemo inc."),
   ("Nemo", "Véhicules Volt-Age inc."),
   ("Vantage", "Vantage Vehicle International, Inc."),
   ("Zenn", "Zenn Motor Company Ltée.")]

/-- Section 2. Definition of low-speed vehicle. -/
def lowSpeedVehicle (history : HistoricalContext)
    (seats : Nat)
    (electricRoadVehicle : Prop) (make manufacturer : String) : Prop :=
  history.verifiedApplicableVersion ∧ electricRoadVehicle ∧ seats ≤ 4 ∧
    (make, manufacturer) ∈ listedMakeManufacturerPairs

/-- Section 3. Société agreements and publication. -/
def manufacturerAgreement (history : HistoricalContext)
    (societeAgreementWithManufacturerOrDistributor pursuesPilotPurposes publishedOnSocieteSite : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (societeAgreementWithManufacturerOrDistributor ∧ pursuesPilotPurposes ∧ publishedOnSocieteSite)

/-- Section 4. Registration and plate conditions. -/
def vehicleRegistration (history : HistoricalContext)
    (ownerEnrolledInPilot registeredForRestrictedPassengerUse plateHasCPrefix : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (ownerEnrolledInPilot ∧ registeredForRestrictedPassengerUse ∧ plateHasCPrefix)

/-- Section 5. Email or fallback mailing address. -/
def participantContact (history : HistoricalContext)
    (emailGiven emailAvailable postalAddressGiven : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (emailGiven ∨ (¬ emailAvailable ∧ postalAddressGiven))

/-- Section 6. Exclusion of Code sections 65 and 209.1. -/
def licenceSectionsExcluded (history : HistoricalContext)
    (drivingCoveredLowSpeedVehicle : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (drivingCoveredLowSpeedVehicle)

/-- Section 7. Class 5 driver's licence duty. -/
def classFiveRequired (history : HistoricalContext)
    (drivesCoveredLowSpeedVehicle hasClassFiveLicence : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (drivesCoveredLowSpeedVehicle → hasClassFiveLicence)

/-- Section 8. Legal basis and duration for seizure and impoundment. -/
def impoundmentGate (history : HistoricalContext)
    (plannedImpoundmentDays : Nat)
    (reasonableGroundsForDrivingWithoutRequiredLicence : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (reasonableGroundsForDrivingWithoutRequiredLicence ∧ plannedImpoundmentDays = 30)

/-- Section 9. Dealer's explanation and acknowledgment duties. -/
def dealerDisclosure (history : HistoricalContext)
    (explainsRulesToBuyerOrLessee signedAcknowledgmentOfReceiptAndReview : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (explainsRulesToBuyerOrLessee ∧ signedAcknowledgmentOfReceiptAndReview)

/-- Section 10. Common covered transaction and equipment restriction. -/
def nonCompliantOfferingRestriction (history : HistoricalContext)
    (coveredOfferingOrTransferForValue nonCompliantWithLaw lacksRequiredEquipment : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (coveredOfferingOrTransferForValue ∧ nonCompliantWithLaw ∧ lacksRequiredEquipment)

/-- Section 11. Exclusion of Code section 176. -/
def accidentExceptionInapplicable (history : HistoricalContext)
    (accidentInvolvesLowSpeedVehicle : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (accidentInvolvesLowSpeedVehicle)

/-- Section 12. Exclusion of specified provisions on equipment. -/
def equipmentSectionsExcluded (history : HistoricalContext)
    (vehicleCoveredByPilot : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (vehicleCoveredByPilot)

/-- Section 13. Minimum rear red reflector count. -/
def rearReflector (history : HistoricalContext)
    (rearRedReflectors : Nat) : Prop :=
  history.verifiedApplicableVersion ∧ (1 ≤ rearRedReflectors)

/-- Section 14. Pilot equipment categories. -/
def requiredEquipment (history : HistoricalContext)
    (compliantSlowMovingEmblem compliantRearSpeedNotice compliantProximityWarning : Prop)
    (compliantOccupantNotice defrosting heating : Prop)
    (threePointBelt identificationHas17Characters doors : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (compliantSlowMovingEmblem ∧ compliantRearSpeedNotice ∧ compliantProximityWarning ∧ compliantOccupantNotice ∧ defrosting ∧ heating ∧ threePointBelt ∧ identificationHas17Characters ∧ doors)

/-- Section 15. Sign code addressed to low-speed vehicle driver. -/
def pilotSignMessage (history : HistoricalContext)
    (message : String) : Prop :=
  history.verifiedApplicableVersion ∧ (message = "VBV")

/-- Section 16. Required Schedule A sign on a public road with at least 15% grade. -/
def steepRoadSignDuty (history : HistoricalContext)
    (inclinePercent : Nat)
    (prohibitionSignInstalled : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (15 ≤ inclinePercent → prohibitionSignInstalled)

/-- Section 17. Duty to obey pilot signs. -/
def pilotSignCompliance (history : HistoricalContext)
    (signInstalledUnder16 driverComplies : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (signInstalledUnder16 → driverComplies)

/-- Section 18. Prohibition on limited-access highways and ramps. -/
def limitedAccessProhibition (history : HistoricalContext)
    (onLimitedAccessHighwayOrRamp : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (onLimitedAccessHighwayOrRamp)

/-- Section 19. Prohibition above 50 km/h for the six listed non-Gem makes. -/
def nonGemRoadLimit (history : HistoricalContext)
    (postedLimitKmh : Nat)
    (nonGemListedVehicle : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (nonGemListedVehicle ∧ 50 < postedLimitKmh)

/-- Section 19.1. Prohibition above 40 km/h for Gem. -/
def gemRoadLimit (history : HistoricalContext)
    (postedLimitKmh : Nat)
    (gemVehicle : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (gemVehicle ∧ 40 < postedLimitKmh)

/-- Section 20. Crossing threshold and controlled-crossing exception. -/
def permittedCrossing (history : HistoricalContext)
    (postedLimitKmh : Nat)
    (gem : Bool)
    (crossingAtQualifyingSignalStopOrRoundabout : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (postedLimitKmh ≤ (if gem then 40 else 50) ∨ crossingAtQualifyingSignalStopOrRoundabout)

/-- Section 21. Lane rule for multilane one-direction traffic. -/
def requiredLane (history : HistoricalContext)
    (sameDirectionAsTraffic farRightLane makingLeftTurn : Prop)
    (farRightReservedObstructedOrClosed inAdjacentLane : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (sameDirectionAsTraffic ∧ (farRightLane ∨ makingLeftTurn ∨ (farRightReservedObstructedOrClosed ∧ inAdjacentLane)))

/-- Section 22. Headlights and daytime running-light exception. -/
def headlightsDuty (history : HistoricalContext)
    (daytime daytimeRunningLights weatherRequiresHeadlights : Prop)
    (headlightsOn : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (daytime ∧ daytimeRunningLights ∧ ¬ weatherRequiresHeadlights ∨ headlightsOn)

/-- Section 23. Towing prohibition. -/
def towingProhibited (history : HistoricalContext)
    (lowSpeedVehicleTowsTrailerOrSemiTrailer : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (lowSpeedVehicleTowsTrailerOrSemiTrailer)

/-- Section 24. Fine for breach of section 7. -/
def unlicensedDrivingFine (history : HistoricalContext)
    (fineDollars : Nat)
    (contravened7 : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (contravened7 ∧ 300 ≤ fineDollars ∧ fineDollars ≤ 360)

/-- Section 25. Fine for dealer breach of section 9. -/
def dealerDisclosureFine (history : HistoricalContext)
    (fineDollars : Nat)
    (dealerContravened9 : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (dealerContravened9 ∧ fineDollars = 360)

/-- Section 26. Fine for breach of section 10. -/
def nonCompliantOfferingFine (history : HistoricalContext)
    (fineDollars : Nat)
    (contravened10 : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (contravened10 ∧ fineDollars = 360)

/-- Section 27. Owner fine for slow-vehicle emblem or rear speed notice. -/
def warningMarkingFine (history : HistoricalContext)
    (fineDollars : Nat)
    (ownerVehicleFails14Paragraph1Or2 : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (ownerVehicleFails14Paragraph1Or2 ∧ 30 ≤ fineDollars ∧ fineDollars ≤ 60)

/-- Section 28. Owner fine for warning system or occupant notice. -/
def proximityOrOccupantNoticeFine (history : HistoricalContext)
    (fineDollars : Nat)
    (ownerVehicleFails14Paragraph3Or4 : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (ownerVehicleFails14Paragraph3Or4 ∧ 100 ≤ fineDollars ∧ fineDollars ≤ 200)

/-- Section 29. Fine for listed rules of use. -/
def roadUseFine (history : HistoricalContext)
    (fineDollars : Nat)
    (contravened17Through23 : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (contravened17Through23 ∧ 100 ≤ fineDollars ∧ fineDollars ≤ 200)

/-- Section 30. Historical priority rule for conflict with the Code. -/
def pilotPrevails (history : HistoricalContext)
    (irreconcilableWithHighwaySafetyCode : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (irreconcilableWithHighwaySafetyCode)

/-- Section 31. End date following two-year extension. -/
def beforeEffectiveRevocation (history : HistoricalContext)
    (eventDateYYYYMMDD : Nat) : Prop :=
  history.verifiedApplicableVersion ∧ (eventDateYYYYMMDD < 20130717)

inductive PilotSchedule where
  | a
  | b

inductive PilotSignMeaning where
  | prohibited
  | followIndicatedDirection
  deriving DecidableEq

/-- Section 16 identifies the effect of the two embedded signs. -/
def signMeaning (history : HistoricalContext) (schedule : PilotSchedule)
    (meaning : PilotSignMeaning) : Prop :=
  history.verifiedApplicableVersion ∧
    meaning = (match schedule with
      | .a => .prohibited
      | .b => .followIndicatedDirection)

end QuebecLaw.HighwaySafety.HistoricalLowSpeedPilot
