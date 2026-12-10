namespace QuebecLaw.HighwaySafety.EquipmentOrders

/-- C-24.2, r. 3.01, s. 1, December 19, 2024 archived approval list. -/
def approvedBreathScreeners : List (String × String) :=
  [("Alco-Sensor IV DWF", "Intoximeters inc."), ("Alcotest® 7410 GLC", "Draeger Safety AG & CO. KGaA"),
   ("Intoxilyzer 400D", "CMI inc."), ("Alco-Sensor FST", "Intoximeters inc."),
   ("Dräger Alcotest 6810", "Draeger Safety AG & CO. KGaA"),
   ("Dräger Alcotest 7000", "Draeger Safety AG & CO. KGaA"),
   ("Dräger Alcotest 6000", "Draeger Safety AG & CO. KGaA")]

def breathScreenerApproved (verifiedVersion : Bool) (model manufacturer : String) : Bool :=
  verifiedVersion && approvedBreathScreeners.contains (model, manufacturer)

def priorBreathScreeningOrderReplaced (appliesRegulation3_01 : Bool) (priorOrder : String) : Bool :=
  appliesRegulation3_01 && priorOrder == "C-24.2, r. 3"

/-- Former C-24.2, r. 25, s. 1. -/
def historicalReferenceIncludesAmendments (verifiedHistoricalVersion contraryIndication : Bool) :
    Bool :=
  verifiedHistoricalVersion && !contraryIndication

inductive PreDepartureExemption
  | emergencyOrDisaster
  | privateNaturalPerson
  | producerTruck (axles : Nat) (mainUseIsRawProduction operatorIsProducer eligibleTrip : Bool)
  | combination (componentRatingsKg : List Nat) (requiresDangerousGoodsMarks : Bool)
  | toolVehicle
  | lightDangerousGoodsVehicle (ratingKg : Nat) (requiresMarks minibus towTruck : Bool)
  | farmEquipment

def historicalPreDepartureExempt (verifiedHistoricalVersion : Bool) (dateYYYYMMDD : Nat)
    (category : PreDepartureExemption) : Bool :=
  verifiedHistoricalVersion && dateYYYYMMDD < 20161120 &&
    (match category with
     | .emergencyOrDisaster | .privateNaturalPerson | .toolVehicle | .farmEquipment => true
     | .producerTruck axles rawProduction producer trip =>
       (axles == 2 || axles == 3) && rawProduction && producer && trip
     | .combination ratings marks =>
       !ratings.isEmpty && ratings.all (fun rating => decide (rating < 4500)) && !marks
     | .lightDangerousGoodsVehicle rating marks minibus towTruck =>
       rating < 4500 && !marks && !minibus && !towTruck)

structure AppearanceFeatures where
  wheelCount : Nat
  appearsMotorcycleOrMoped : Bool
  nationalSafetyMark : Bool
  complianceLabel : Bool
  footrestsOrPlatform : Bool
  wheelsAndTyresLookSimilar : Bool
  coveringBody : Bool
  heightAdjustableSaddle : Bool
  speedKph : Nat
  powerWatts : Nat

inductive AppearanceException
  | pre1971MotorcycleOrMoped
  | usOrMexicoCertifiedMotorcycleOrMoped
  | otherCountryCertifiedMotorcycleOrMoped (yearsSinceManufacture : Nat)
  | handcraftedMotorcycleWithSection214Certificate
  | offHighwayVehicle
  | authorizedUnderSection633

def coveredAppearanceException : AppearanceException → Bool
  | .otherCountryCertifiedMotorcycleOrMoped years => years ≥ 15
  | _ => true

def formerAppearanceOrderApplies (verifiedHistoricalVersion : Bool) (dateYYYYMMDD : Nat) :
    Bool :=
  verifiedHistoricalVersion && 20240730 ≤ dateYYYYMMDD && dateYYYYMMDD < 20250126

def formerAppearanceOrderProhibitsUse (verifiedHistoricalVersion publicHighway : Bool)
    (dateYYYYMMDD : Nat) (features : AppearanceFeatures) (exception : Option AppearanceException) :
    Bool :=
  formerAppearanceOrderApplies verifiedHistoricalVersion dateYYYYMMDD && publicHighway &&
    (features.wheelCount == 2 || features.wheelCount == 3) &&
    features.appearsMotorcycleOrMoped && !features.nationalSafetyMark && !features.complianceLabel &&
    (features.footrestsOrPlatform || features.wheelsAndTyresLookSimilar ||
      (features.coveringBody && !features.heightAdjustableSaddle) ||
      features.speedKph > 32 || features.powerWatts > 500) &&
    !exception.any coveredAppearanceException

def appearanceOrderCommentWithinDeadline (written : Bool) (dateYYYYMMDD : Nat) : Bool :=
  written && dateYYYYMMDD < 20241028

def appearanceOrderRevoked (dateYYYYMMDD : Nat) : Bool := dateYYYYMMDD ≥ 20250126

end QuebecLaw.HighwaySafety.EquipmentOrders
