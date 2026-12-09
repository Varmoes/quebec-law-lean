namespace QuebecLaw.Obligations

def article2596ParticularAverageLoss
    (partialLossOfInsuredProperty causedByInsuredPeril generalAverageLoss : Bool) : Bool :=
  partialLossOfInsuredProperty && causedByInsuredPeril && !generalAverageLoss

def article2597ParticularCharges (incurredByOrForInsured forPreservationOrSafety
    generalAverageCharges salvageCharges : Bool) : Bool :=
  incurredByOrForInsured && forPreservationOrSafety && !generalAverageCharges && !salvageCharges

inductive MarineSalvageExpense where
  | salvorIndependentOfContract (recoverableUnderMaritimeLaw : Bool)
  | byInsuredOrMandataryOrHiredPersonSolelyToAvertPeril (properlyIncurred inGeneralAverageCircumstances : Bool)
  | other
  deriving Repr, DecidableEq

inductive MarineSalvageRecovery where
  | insuredPerilLoss
  | particularCharges
  | generalAverageLoss
  deriving Repr, DecidableEq

def article2598SalvageRecovery (preventsLossByInsuredPeril : Bool)
    (expense : MarineSalvageExpense) : Option MarineSalvageRecovery :=
  if !preventsLossByInsuredPeril then none
  else
    match expense with
    | .salvorIndependentOfContract true => some .insuredPerilLoss
    | .byInsuredOrMandataryOrHiredPersonSolelyToAvertPeril true generalAverage =>
        if generalAverage then some .generalAverageLoss else some .particularCharges
    | _ => none

structure MarineGeneralAverageActFacts where
  extraordinarySacrificeOrExpense : Bool
  voluntarilyMade : Bool
  reasonablyMade : Bool
  inTimeOfPeril : Bool
  aimsToPreserveImperilledProperty : Bool
  deriving Repr

def MarineGeneralAverageActFacts.article2599IsGeneralAverageAct
    (facts : MarineGeneralAverageActFacts) : Bool :=
  facts.extraordinarySacrificeOrExpense && facts.voluntarilyMade && facts.reasonablyMade &&
    facts.inTimeOfPeril && facts.aimsToPreserveImperilledProperty

def article2599IsGeneralAverageLoss (lossCausedByGeneralAverageAct : Bool) : Bool :=
  lossCausedByGeneralAverageAct

def article2600RateableContributionAvailable
    (partyBoreGeneralAverageLoss maritimeLawConditionsMet : Bool) : Bool :=
  partyBoreGeneralAverageLoss && maritimeLawConditionsMet

inductive MarineGeneralAverageInsuredLoss where
  | expenditure (shareFallingOnInsured : Nat)
  | sacrifice (wholeLossSuffered : Nat)
  deriving Repr, DecidableEq

/-- A sacrifice need not await enforcement of the right of contribution. -/
def article2601InsurerRecoveryBasis : MarineGeneralAverageInsuredLoss → Nat
  | .expenditure share => share
  | .sacrifice loss => loss

/-- The insured-peril avoidance nexus is assessed under the governing text. -/
def article2602NoDutyOnAvoidanceGround (qualifyingAvoidanceNexus : Bool) : Bool :=
  !qualifyingAvoidanceNexus

def article2603TreatAsSeparatelyOwned (qualifyingAssetCategoriesOfSameInsured : Nat) : Bool :=
  decide (2 ≤ qualifyingAssetCategoriesOfSameInsured)

inductive MarineIndemnityValuation where
  | valued (agreedValue : Nat)
  | unvalued (insurableValue : Nat)
  deriving Repr, DecidableEq

def MarineIndemnityValuation.article2604FullValuationBasis : MarineIndemnityValuation → Nat
  | .valued agreedValue => agreedValue
  | .unvalued insurableValue => insurableValue

structure MarineIndemnityFraction where
  numerator : Nat
  denominator : Nat
  deriving Repr, DecidableEq

/-- A zero denominator leaves the statutory proportion uncomputed. -/
private def marineProportionalAmount (base portion whole : Nat) : Option MarineIndemnityFraction :=
  if whole == 0 then none else some ⟨base * portion, whole⟩

def article2605SubscriberLiability (valuation : MarineIndemnityValuation)
    (measureOfRecoverableIndemnity subscription : Nat) : Option MarineIndemnityFraction :=
  marineProportionalAmount measureOfRecoverableIndemnity subscription
    valuation.article2604FullValuationBasis

def article2606TotalLossIndemnity (valuation : MarineIndemnityValuation) : Nat :=
  valuation.article2604FullValuationBasis

def article2607LostFreightIndemnity (valuation : MarineIndemnityValuation)
    (freightLost wholeInsuredFreight : Nat) : Option MarineIndemnityFraction :=
  marineProportionalAmount valuation.article2604FullValuationBasis freightLost wholeInsuredFreight

structure MarineReasonableRepairAssessment where
  reasonableRepairCost : Nat
  customaryDeductions : Nat
  casualtySumInsured : Nat
  deriving Repr, DecidableEq

def MarineReasonableRepairAssessment.netRepairIndemnity
    (assessment : MarineReasonableRepairAssessment) : Nat :=
  min assessment.casualtySumInsured (assessment.reasonableRepairCost - assessment.customaryDeductions)

inductive MarinePartialShipDamage where
  | repaired (assessment : MarineReasonableRepairAssessment)
  | partiallyRepaired (assessment : MarineReasonableRepairAssessment)
      (reasonableUnrepairedDepreciation costToRepairEntireDamage : Nat)
  | unrepaired (soldInDamagedStateDuringRisk : Bool)
      (assessment : MarineReasonableRepairAssessment) (reasonableUnrepairedDepreciation : Nat)
  deriving Repr, DecidableEq

def article2608ShipDamageIndemnity : MarinePartialShipDamage → Option Nat
  | .repaired assessment => some assessment.netRepairIndemnity
  | .partiallyRepaired assessment depreciation wholeRepairCost =>
      some (min wholeRepairCost (assessment.netRepairIndemnity + depreciation))
  | .unrepaired true _ _ => none
  | .unrepaired false assessment depreciation =>
      some (min assessment.netRepairIndemnity depreciation)

def article2609PartOfGoodsTotallyLost (valuation : MarineIndemnityValuation)
    (insurableValueOfPartLost insurableValueOfWhole : Nat) : Option MarineIndemnityFraction :=
  match valuation with
  | .valued agreedValue =>
      marineProportionalAmount agreedValue insurableValueOfPartLost insurableValueOfWhole
  | .unvalued _ => some ⟨insurableValueOfPartLost, 1⟩

inductive MarineGrossDestinationValue where
  | destinationPrice (wholesaleOrEstimatedValue freight landingCharges dutyPaidInAdvance : Nat)
  | bondedPrice (price : Nat)
  deriving Repr, DecidableEq

def MarineGrossDestinationValue.article2610GrossValue : MarineGrossDestinationValue → Nat
  | .destinationPrice value freight landingCharges duty => value + freight + landingCharges + duty
  | .bondedPrice price => price

/-- Applies where all or part of the insured movable property arrives damaged. -/
def article2610GoodsDeliveredDamaged (valuation : MarineIndemnityValuation)
    (grossSoundValue grossDamagedValue : Nat) : Option MarineIndemnityFraction :=
  marineProportionalAmount valuation.article2604FullValuationBasis
    (grossSoundValue - grossDamagedValue) grossSoundValue

end QuebecLaw.Obligations
