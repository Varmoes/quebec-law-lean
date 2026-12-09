namespace QuebecLaw.Obligations

/-- Warranty in favour of the lessor for third-person claims arising from operation. -/
def article2011ChartererWarrantsAgainstClaim (thirdPersonClaimArisesFromShipOperation : Bool) : Bool :=
  thirdPersonClaimArisesFromShipOperation

inductive BareboatRepairResponsibility where
  | charterer
  | lessor
  deriving Repr, DecidableEq

/-- For necessary repair or replacement under the bareboat charter. -/
def article2012RepairResponsibility (inherentDefectEffectsAppearedWithinYearAfterDelivery : Bool) :
    BareboatRepairResponsibility :=
  if inherentDefectEffectsAppearedWithinYearAfterDelivery then .lessor else .charterer

/-- A qualifying immobilization lasting over 24 hours suspends freight for its duration. -/
def article2012FreightSuspended (immobilizedByQualifyingInherentDefect : Bool)
    (immobilizationNanoseconds : Nat) : Bool :=
  immobilizedByQualifyingInherentDefect && decide (24 * 60 * 60 * 1000000000 < immobilizationNanoseconds)

theorem article2012_noSuspensionAtExactlyTwentyFourHours (qualifying : Bool) :
    article2012FreightSuspended qualifying (24 * 60 * 60 * 1000000000) = false := by
  simp [article2012FreightSuspended]

structure Article2013RedeliveryFacts where
  atOriginalDeliveryPlace : Bool
  conditionMatchesApartFromFairWearAndTear : Bool
  storesProvisionsAndEquipmentMatchQuantityAndQuality : Bool
  deriving Repr

def Article2013RedeliveryFacts.checkRequirements (facts : Article2013RedeliveryFacts) : Bool :=
  facts.atOriginalDeliveryPlace && facts.conditionMatchesApartFromFairWearAndTear &&
    facts.storesProvisionsAndEquipmentMatchQuantityAndQuality

structure Article2014TimeCharterFacts where
  shipMannedAndEquipped : Bool
  providedForFixedTime : Bool
  lessorRetainsNauticalManagement : Bool
  chartererReceivesCommercialManagement : Bool
  deriving Repr

def Article2014TimeCharterFacts.meetsDefinition (facts : Article2014TimeCharterFacts) :
    Bool :=
  facts.shipMannedAndEquipped && facts.providedForFixedTime &&
    facts.lessorRetainsNauticalManagement && facts.chartererReceivesCommercialManagement

structure Article2015DeliveryFacts where
  agreedPlaceAndTime : Bool
  seaworthy : Bool
  mannedAndEquippedForIntendedService : Bool
  deriving Repr

def Article2015DeliveryFacts.checkRequirements (facts : Article2015DeliveryFacts) : Bool :=
  facts.agreedPlaceAndTime && facts.seaworthy && facts.mannedAndEquippedForIntendedService

structure Article2016ExpensesFacts where
  chartererBearsCommercialOperatingCosts : Bool
  chartererAcquiresAndPaysForFuelOnBoardAtDelivery : Bool
  suppliesAndPaysForSuitableFuel : Bool
  deriving Repr

def Article2016ExpensesFacts.checkRequirements (facts : Article2016ExpensesFacts) : Bool :=
  facts.chartererBearsCommercialOperatingCosts && facts.chartererAcquiresAndPaysForFuelOnBoardAtDelivery &&
    facts.suppliesAndPaysForSuitableFuel

inductive Article2017InstructionRule where
  | masterMustFollow
  | masterMayRefuseLessorRecoursePreservedIfFollowed
  | noDutyEstablishedUnderThisRule
  deriving Repr, DecidableEq

def article2017InstructionRule (concernsCommercialManagement withinContractLimits
    conflictsWithLessorsContractRights : Bool) : Article2017InstructionRule :=
  if concernsCommercialManagement then
    if conflictsWithLessorsContractRights then .masterMayRefuseLessorRecoursePreservedIfFollowed
    else if withinContractLimits then .masterMustFollow else .noDutyEstablishedUnderThisRule
  else .noDutyEstablishedUnderThisRule

def article2018ChartererMustIndemnify (shipLossOrDamageFromCommercialOperation
    fairWearAndTear : Bool) : Bool :=
  shipLossOrDamageFromCommercialOperation && !fairWearAndTear

inductive Article2019Impediment where
  | superiorForce
  | attributableToThirdPerson
  | attributableToLessor
  | other
  | none
  deriving Repr, DecidableEq

/-- The freight period is classified from qualifying delivery through redelivery. -/
def article2019FreightPayable (withinFreightPeriod : Bool)
    (impediment : Article2019Impediment) : Bool :=
  withinFreightPeriod && match impediment with
    | .superiorForce | .attributableToThirdPerson | .attributableToLessor => false
    | .other | .none => true

inductive Article2020RedeliveryPlace where
  | agreedPlace
  | originalDeliveryPlace
  deriving Repr, DecidableEq

def article2020RedeliveryPlace (placeAgreed : Bool) : Article2020RedeliveryPlace :=
  if placeAgreed then .agreedPlace else .originalDeliveryPlace

def article2020ChecksRedelivery (atApplicablePlace withinAgreedTime
    reasonableAdvanceNotice : Bool) : Bool :=
  atApplicablePlace && withinAgreedTime && reasonableAdvanceNotice

end QuebecLaw.Obligations
