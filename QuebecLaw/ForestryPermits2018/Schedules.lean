import Std.Internal.Rat

namespace QuebecLaw.ForestryPermits2018.Schedules

open Std.Internal (Rat)

/-- Independently verify the original edition at the relevant date.
    Section 60 brought these schedules into force on August 16, 2018. -/
def originalSchedulesApply (verifiedOriginalEdition : Prop) (dateYYYYMMDD : Nat) : Prop :=
  verifiedOriginalEdition ∧ 20180816 ≤ dateYYYYMMDD

/-- A zone established from Schedule 1 and the applicable administrative boundaries. -/
inductive ClassifiedZone where
  | zone1 | zone2 | zone3 | zone4 | zone5 | zone6 | zone7

/-- Schedule 1. Original published unit rates in dollars per hectare. -/
def publishedBaseRate : ClassifiedZone → Nat
  | .zone1 => 121
  | .zone2 | .zone3 => 93
  | .zone4 => 84
  | .zone5 | .zone6 => 65
  | .zone7 => 56

def baseRateMatches (originalEdition : Prop) (zone : ClassifiedZone) (dollarsPerHectare : Nat) :
    Prop :=
  originalEdition ∧ dollarsPerHectare = publishedBaseRate zone

/-- Section 17. The applicable unit rate incorporates any required annual adjustment. -/
def annualDuesMatch (originalEdition : Prop) (hectares applicableUnitRate dues : Rat) : Prop :=
  originalEdition ∧ 0 ≤ hectares ∧ dues = hectares * applicableUnitRate

/-- Schedule 2. Annual inputs are taken from the sources specified in the schedule.
    Net inventory variation is signed, in pounds of syrup. -/
structure AnnualEconomicInputs where
  averageYieldPerTaphole : Rat
  weightedAveragePricePerPound : Rat
  netInventoryVariation : Rat
  harvestVolume : Rat

def annualNetIncomePerTaphole (year : AnnualEconomicInputs) : Rat :=
  year.averageYieldPerTaphole * year.weightedAveragePricePerPound *
    (1 - year.netInventoryVariation / year.harvestVolume)

/-- Schedule 2. Inputs correspond to the five years preceding the year immediately
    before the adjustment year. The caller establishes the years and source data. -/
def fiveYearMeanMatches (originalEdition : Prop)
    (year1 year2 year3 year4 year5 : AnnualEconomicInputs) (mean : Rat) : Prop :=
  originalEdition ∧
    0 < year1.harvestVolume ∧ 0 < year2.harvestVolume ∧ 0 < year3.harvestVolume ∧
    0 < year4.harvestVolume ∧ 0 < year5.harvestVolume ∧
    mean = (annualNetIncomePerTaphole year1 + annualNetIncomePerTaphole year2 +
      annualNetIncomePerTaphole year3 + annualNetIncomePerTaphole year4 +
      annualNetIncomePerTaphole year5) / 5

/-- Schedule 2. A is divided by the result of A for the preceding year.
    The printed formula requires a nonzero denominator. -/
def adjustmentFactorMatches (originalEdition : Prop) (mean previousYearMean factor : Rat) :
    Prop :=
  originalEdition ∧ previousYearMean ≠ 0 ∧ factor = mean / previousYearMean

end QuebecLaw.ForestryPermits2018.Schedules
