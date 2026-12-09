import Std.Internal.Rat

namespace QuebecLaw.IndustrialAccidents.BodilyInjuryAndDeathBenefits

open Std.Internal

private def lesser (left right : Rat) : Rat := if left ≤ right then left else right

private def greater (left right : Rat) : Rat := if left ≤ right then right else left

/-- Section 83. Each accident or occupational disease requires a claim. -/
def bodilyInjuryCompensationAvailable (employmentInjury permanentImpairment filedClaim :
    Bool) : Bool :=
  employmentInjury && permanentImpairment && filedClaim

/-- Section 84. Percentages use the scale where 100 represents full impairment.
The Schedule II amount is the value at manifestation for the worker’s age then. -/
def baseBodilyInjuryAmount (scheduledAmount deficit disfigurement consequentialHarm : Rat) :
    Rat :=
  scheduledAmount * lesser 100 (deficit + disfigurement + consequentialHarm) / 100

/-- Section 85. The prescribed table determines the additional percentage. -/
def symmetricalOrganSupplementApplies (causedByAccidentOrOccupationalDisease
    bothSymmetricalOrgansAffected newDeficitSymmetricalToExistingDeficit : Bool) : Bool :=
  causedByAccidentOrOccupationalDisease &&
    (bothSymmetricalOrgansAffected || newDeficitSymmetricalToExistingDeficit)

/-- Section 86. This floor is conditional on an anatomicophysiological deficit. -/
def bodilyInjuryMinimum (hasAnatomicophysiologicalDeficit : Bool) (amount : Rat) : Rat :=
  if hasAnatomicophysiologicalDeficit then greater 500 amount else amount

/-- Section 87. Use the combined percentages for the same accident or disease. -/
def excessImpairmentSupplement (scheduledAmount combinedPercentage : Rat) : Rat :=
  scheduledAmount * greater 0 (combinedPercentage - 100) / 400

inductive SequelaeAssessment where
  | determineAmount | estimateMinimum | awaitDetermination
  deriving DecidableEq

/-- Section 88. Elapsed years refer to completed anniversaries after manifestation. -/
def sequelaeAssessment (allMedicallyDetermined : Bool) (yearsSinceManifestation : Nat) :
    SequelaeAssessment :=
  if allMedicallyDetermined then .determineAmount
  else if yearsSinceManifestation ≥ 2 then .estimateMinimum else .awaitDetermination

/-- Section 89. Supply the Schedule II amount for the recurrence, relapse or
aggravation date and the worker's age at that date. -/
def recurrenceBodilyInjuryAmount (scheduledAmount previousPercentage newPercentage : Rat) : Rat :=
  scheduledAmount * lesser newPercentage (greater 0 (100 - previousPercentage)) / 100 +
    excessImpairmentSupplement scheduledAmount (previousPercentage + newPercentage)

def recurrenceCompensationAvailable (newPermanentImpairment dueToRecurrenceRelapseOrAggravation
    priorAmountEstablished : Bool) : Bool :=
  newPermanentImpairment && dueToRecurrenceRelapseOrAggravation && priorAmountEstablished

/-- Section 90. Use the prescribed rate for each day as a decimal fraction.
The caller supplies the days beginning on the claim date. -/
def capitalizeDaily (principal : Rat) (dailyRates : List Rat) : Rat :=
  dailyRates.foldl (fun balance rate => balance * (1 + rate)) principal

/-- Section 91. Returns the spouse's share and the amount per dependent child.
The Commission's estimated award is provided as an input. -/
def postDeathBodilyInjuryShares (deathUnrelated medicallyDeterminableSequela hasSpouse : Bool)
    (dependentChildren : Nat) (estimatedAmount : Rat) : Rat × Rat :=
  if deathUnrelated && medicallyDeterminableSequela then
    if dependentChildren = 0 then
      (if hasSpouse then estimatedAmount else 0, 0)
    else if hasSpouse then
      (estimatedAmount / 3, estimatedAmount * 2 / 3 / (Int.ofNat dependentChildren : Rat))
    else (0, estimatedAmount / (Int.ofNat dependentChildren : Rat))
  else (0, 0)

/-- Section 91.1. Calendar calculation and interruption of prescription are external. -/
def deathBenefitPrescriptionYears : Nat := 7

/-- Section 92. The parental relationship includes standing in place of a parent. -/
def deathBenefitParentRelationship (parentByStatus stoodInPlaceOfParentAtDeath : Bool) : Bool :=
  parentByStatus || stoodInPlaceOfParentAtDeath

/-- Section 93. Both severity and long duration are required. -/
def invalidForDeathBenefits (regularlyUnableToHoldTrulyRemunerativeOccupation
    likelyToEndInDeath likelyToLastIndefinitely : Bool) : Bool :=
  regularlyUnableToHoldTrulyRemunerativeOccupation && (likelyToEndInDeath || likelyToLastIndefinitely)

/-- Section 94. A qualifying contribution counts in proportion to its magnitude. -/
def familyEnterpriseProvision (contributesIndirectlyThroughWorkInFamilyEnterprise : Bool)
    (contributionProportion : Rat) : Rat :=
  if contributesIndirectlyThroughWorkInFamilyEnterprise then contributionProportion else 0

/-- Section 95. The possibility of autopsy is a condition of the presumption. -/
def deathFromOccupationalDiseasePresumed (receivesReplacementForDisease diseaseMayCauseDeath
    commissionHadAutopsyOpportunity : Bool) : Bool :=
  receivesReplacementForDisease && diseaseMayCauseDeath && commissionHadAutopsyOpportunity

/-- Section 96. The Commission may take the event date as the date of death. -/
def missingWorkerDeathDate (workRelatedEvent circumstancesSuggestDeath : Bool)
    (eventDate : Nat) : Option Nat :=
  if workRelatedEvent && circumstancesSuggestDeath then some eventDate else none

/-- Section 97. The death must result from an employment injury. -/
def deathBenefitsTriggered (deathDueToEmploymentInjury : Bool) : Bool :=
  deathDueToEmploymentInjury

/-- Sections 98–100. Employ the spouse's age on the death date for the schedule
inputs. The floor is supplied for the applicable version and revalorization. -/
def spouseLumpSum (spouseInvalidAtDeath : Bool)
    (adjustedAnnualGross spouseScheduleIIIFactor spouseScheduleIIAmount applicableFloor : Rat) :
    Rat :=
  let incomeBased := adjustedAnnualGross * spouseScheduleIIIFactor
  greater applicableFloor (if spouseInvalidAtDeath then greater incomeBased (2 * spouseScheduleIIAmount)
    else incomeBased)

/-- Section 101. This applies to the actual or statutory hypothetical replacement indemnity. -/
def spousePensionAmount (replacementIndemnityAtDeath : Rat) : Rat :=
  replacementIndemnityAtDeath * 55 / 100

/-- Section 101.1. Dependency in the full-age branch means provision of more than half
of the child's needs. Full-time educational attendance is evaluated on the death date. -/
def childEligibleWithoutSpouse (workerHasSpouse childIsMinor moreThanHalfNeedsProvided
    childUnder25 attendingEducationFullTime : Bool) : Bool :=
  !workerHasSpouse && (childIsMinor || moreThanHalfNeedsProvided ||
    (childUnder25 && attendingEducationFullTime))

def qualifyingChildShare (adjustedAnnualGross workerScheduleIIIFactor applicableFloor : Rat)
    (eligibleChildren : Nat) : Option Rat :=
  if eligibleChildren = 0 then none
  else some (greater applicableFloor (adjustedAnnualGross * workerScheduleIIIFactor) /
    (Int.ofNat eligibleChildren : Rat))

end QuebecLaw.IndustrialAccidents.BodilyInjuryAndDeathBenefits
