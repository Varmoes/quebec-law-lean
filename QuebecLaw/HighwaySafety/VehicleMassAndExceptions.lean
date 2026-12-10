namespace QuebecLaw.HighwaySafety.VehicleMassAndExceptions

inductive Edition where
  | french
  | english

/-- Section 41. Eligible axle groups receive the increment in the listed adverse periods. -/
def adversePeriodIncreaseKg (adversePeriod eligibleE6OrE9Group : Bool) : Nat :=
  if adversePeriod && eligibleE6OrE9Group then 1000 else 0

/-- Section 42. A qualifying self-steering E.13 or E.14 axle is excepted. -/
def singleWheelAxleReductionKg (category tireWidthMm : Nat)
    (twoSingleNonWideTreadTires selfSteering : Bool) : Nat :=
  let exempt := selfSteering &&
    ((category == 13 && 365 ≤ tireWidthMm) || (category == 14 && 385 ≤ tireWidthMm))
  if category == 4 || (5 ≤ category && category ≤ 20 && twoSingleNonWideTreadTires && !exempt)
  then 1000 else 0

/-- Section 43. Read the category of the 18,000 kg value from the selected edition. -/
def publicSnowOrIceRemovalAxleLimitKg (edition : Edition) (category : Nat)
    (eligibleUse : Bool) : Option Nat :=
  if !eligibleUse then none else
    match edition, category with
    | _, 1 => some 10500
    | _, 4 => some 10000
    | .french, 6 | .english, 5 => some 18000
    | _, _ => none

/-- Section 44. The French identifies E.7. The English archive prints “class 7”. -/
def rearBusOrMotorHomeAxleLimitKg (categoryLabel : String)
    (rearCityBus rearIntercityBusOrMotorHome : Bool) (edition : Edition) : Option Nat :=
  let intercityClass := match edition with
    | .french => "E.7"
    | .english => "7"
  if rearCityBus && categoryLabel == "E.4" then some 13500
  else if rearIntercityBusOrMotorHome && categoryLabel == intercityClass then some 15500
  else none

/-- Section 45. The axle sum is supplied after the statutory caps and exclusion
of the section 41 increase. -/
def maximumLoadedMassKg (adjustedScheduleIVLimit axleSumUnderSection45 : Nat) : Nat :=
  min adjustedScheduleIVLimit axleSumUnderSection45

/-- Section 46. One of the special total loaded mass limits applies to an
eligible snow removal or de-icing vehicle, or to a V.1 city bus. -/
def specialVehicleMassLimitKg (category : Nat) (eligibleSnowOrIceRemoval cityBus : Bool) :
    Option Nat :=
  if category == 1 && (eligibleSnowOrIceRemoval || cityBus) then some 20500
  else if category == 3 && eligibleSnowOrIceRemoval then some 28500
  else none

/-- Section 47. Fixed limit for the specified axle and equipment combinations. -/
def specifiedCombinationLimitKg (specifiedConfiguration : Bool) : Option Nat :=
  if specifiedConfiguration then some 41500 else none

/-- Section 48. The identified Highway 101 portion is outside Chapter III. -/
def highway101ChapterIIIException (onIdentifiedBoundarySegment : Prop) : Prop :=
  onIdentifiedBoundarySegment

/-- Section 49, paragraph 1. The special Highway 109 maximum length in millimetres. -/
def matagamiLengthLimitMm (onSpecifiedSegment : Bool) : Option Nat :=
  if onSpecifiedSegment then some 36500 else none

/-- Section 50. Cargo may be omitted for the listed configurations during the transition. -/
def kingpinCargoOmission (eventDateYYYYMMDD : Nat) (eligibleConfiguration : Prop) : Prop :=
  eventDateYYYYMMDD ≤ 20291231 ∧ eligibleConfiguration

/-- Section 51. Transitional exception for the two specified towing vehicle characteristics. -/
def towingVehicleTransition (eventDateYYYYMMDD : Nat) (coveredTowingCharacteristic : Prop) :
    Prop :=
  eventDateYYYYMMDD ≤ 20291231 ∧ coveredTowingCharacteristic

/-- Section 52. Textual axle spacing thresholds for the 59,000 kg tier. -/
def typeBMassTierKg (spreadAmm spreadBmm spacingCmm spacingDmm : Nat) : Nat :=
  if spreadAmm ≤ 1850 ∧ spreadBmm ≤ 3100 ∧ 4000 ≤ spacingCmm ∧ 5000 ≤ spacingDmm
  then 59000 else 53000

/-- Section 52. Applicable only to the identified nonconforming double train
when the other listed criteria are met. -/
def transitionalTypeBMaximum
    (eventDateYYYYMMDD lengthMm : Nat)
    (nonconformingTypeBUnderSection24 otherSizeAndAxleConditionsMet : Prop) : Prop :=
  eventDateYYYYMMDD ≤ 20291231 ∧ lengthMm ≤ 25000 ∧
    nonconformingTypeBUnderSection24 ∧ otherSizeAndAxleConditionsMet

/-- Section 53. The reduction counts only complete 500 mm intervals below
the relevant axle spacing. -/
def transitionalScheduleIVLimitKg (eventDateYYYYMMDD category spacingMm : Nat) : Option Nat :=
  if 20291231 < eventDateYYYYMMDD then none
  else if category ∈ [13, 14, 39] then
    some (if 15000 ≤ spacingMm then 50000 else 49000 - 1000 * ((15000 - spacingMm) / 500))
  else if category ∈ [16, 17, 18, 40] then
    some (if 16500 ≤ spacingMm then 53500 else 52500 - 1000 * ((16500 - spacingMm) / 500))
  else none

/-- Section 54. Compliance deadline for covered A or C double-train characteristics. -/
def doubleTrainComplianceRequired (eventDateYYYYMMDD : Nat)
    (coveredTypeAndCharacteristic : Prop) : Prop :=
  20300101 ≤ eventDateYYYYMMDD ∧ coveredTypeAndCharacteristic

/-- Section 55. Date-based requirement for fifth-wheel positioning on older vehicles. -/
def olderVehicleFifthWheelCompliance (builtDateYYYYMMDD eventDateYYYYMMDD : Nat) : Prop :=
  builtDateYYYYMMDD < 20260101 ∧ 20300101 ≤ eventDateYYYYMMDD

/-- Section 56. Transitional tridem treatment requires the specified reduction. -/
def tridemTreatment (eventDateYYYYMMDD : Nat)
    (onlyFirstOfThreeAxlesUnloadable reducedLoadLimitBy1000Kg : Prop) : Prop :=
  eventDateYYYYMMDD ≤ 20351231 ∧ onlyFirstOfThreeAxlesUnloadable ∧ reducedLoadLimitBy1000Kg

/-- Section 57. The two editions print different adverse-period limits. -/
def transitionalE7LimitKg (edition : Edition)
    (eventDateYYYYMMDD assembledDateYYYYMMDD axleSpacingMm : Nat) (adversePeriod : Bool) :
    Option Nat :=
  if eventDateYYYYMMDD ≤ 20351231 ∧ assembledDateYYYYMMDD < 20260101 ∧ 2400 ≤ axleSpacingMm then
    some (if !adversePeriod then 18000 else
      match edition with
      | .french => 15500
      | .english => 15000)
  else none

/-- Section 58. Chapter identifier of the regulation revoked by this instrument. -/
def revokedPredecessor : String := "C-24.2, r. 31"

end QuebecLaw.HighwaySafety.VehicleMassAndExceptions
