namespace QuebecLaw.HighwaySafety.HistoricalBicycleRacksAndPhotoRadar

inductive BicyclePilotPurpose
  | observeTransportAndLighting
  | testVisibilityRulesAndStandards

def bicyclePilotApplies (verifiedHistoricalVersion : Bool) (dateYYYYMMDD : Nat) : Bool :=
  verifiedHistoricalVersion && dateYYYYMMDD < 20160729

def bicyclePilotPurposes (verifiedHistoricalVersion : Bool) (dateYYYYMMDD : Nat) :
    List BicyclePilotPurpose :=
  if bicyclePilotApplies verifiedHistoricalVersion dateYYYYMMDD then
    [.observeTransportAndLighting, .testVisibilityRulesAndStandards]
  else []

structure BicycleRackFacts where
  frontRackOnBusOrMinibus : Bool
  compensatingAuxiliaryHeadlights : Bool
  namedModelOrEquivalent : Bool
  designedCapacity : Nat
  bicyclesCarried : Nat
  withinSolarTimeWindow : Bool
  lowBeamsAndParkingLightsOn : Bool
  noBlockingLoadsOrAccessories : Bool

def historicalFrontRackTransportPermitted (verifiedHistoricalVersion : Bool) (dateYYYYMMDD : Nat)
    (facts : BicycleRackFacts) : Bool :=
  bicyclePilotApplies verifiedHistoricalVersion dateYYYYMMDD && facts.frontRackOnBusOrMinibus &&
    (facts.compensatingAuxiliaryHeadlights ||
      (facts.namedModelOrEquivalent && facts.designedCapacity ≤ 2 &&
        facts.bicyclesCarried ≤ facts.designedCapacity && facts.withinSolarTimeWindow &&
        facts.lowBeamsAndParkingLightsOn && facts.noBlockingLoadsOrAccessories))

def idleRackMustBeStowed (historicalPilotApplies rackOnBusOrMinibus rackInUse : Bool) : Bool :=
  historicalPilotApplies && rackOnBusOrMinibus && !rackInUse

def rackIncidentNoticeComplies (historicalPilotApplies rackContributed : Bool)
    (daysElapsed : Nat) (correctRecipient : Bool) : Bool :=
  !(historicalPilotApplies && rackContributed) || (daysElapsed ≤ 8 && correctRecipient)

def bicyclePilotRevoked (dateYYYYMMDD : Nat) : Bool := dateYYYYMMDD ≥ 20160729

inductive ApprovedUse
  | mobileSpeed | fixedSpeed | redLight

def approvedIdentifiers : ApprovedUse → List String
  | .mobileSpeed => ["ET002001", "ET002002", "ET002003"]
  | .fixedSpeed => ["ET001001", "ET001002", "ET001003", "ET001004", "ET001005", "ET001006"]
  | .redLight => ["ET001007", "ET001008", "ET001009", "ET001010", "ET001011", "ET001012"]

def photoRadarOrderApplies (verifiedHistoricalVersion : Bool) (dateYYYYMMDD : Nat) : Bool :=
  verifiedHistoricalVersion && dateYYYYMMDD < 20130116

/-- The configuration check covers the archive's make, model and components. -/
def equipmentApprovedUnderFormerOrder (verifiedHistoricalVersion : Bool) (dateYYYYMMDD : Nat)
    (use : ApprovedUse) (identifier : String) (matchesListedConfiguration : Bool) : Bool :=
  photoRadarOrderApplies verifiedHistoricalVersion dateYYYYMMDD &&
    matchesListedConfiguration && (approvedIdentifiers use).contains identifier

def replacedPriorPhotoRadarOrder (formerOrderApplies : Bool) (priorOrder : String) : Bool :=
  formerOrderApplies && priorOrder == "2009-07"

end QuebecLaw.HighwaySafety.HistoricalBicycleRacksAndPhotoRadar
