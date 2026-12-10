namespace QuebecLaw.WildlifeConservation.HistoricalControlledZoneDesignations

/-- Six controlled-zone instruments whose archived texts have replacement notices. -/
inductive Zone where
  | anseSaintJean
  | baillargeon
  | capChat
  | fremont
  | lievre
  | riviereSaintJeanDuSaguenay
  deriving DecidableEq

/-- Effective dates of replacement reported in the archived bilingual editions. -/
def replacementDate : Zone → Nat
  | .riviereSaintJeanDuSaguenay => 20140226
  | _ => 20221214

/-- The archive's replacement date bounds historical use; the governing historical edition must be verified. -/
def historicalEditionApplies (zone : Zone) (dateYYYYMMDD : Nat)
    (verifiedHistoricallyApplicable : Prop) : Prop :=
  dateYYYYMMDD < replacementDate zone ∧ verifiedHistoricallyApplicable

/-- Historical designation in section 1 of each instrument, conditional on boundary membership in the
legally governing historical text and plan. -/
def historicalControlledZoneDesignation (zone : Zone) (dateYYYYMMDD : Nat)
    (verifiedHistoricallyApplicable withinHistoricalBoundary : Prop) : Prop :=
  historicalEditionApplies zone dateYYYYMMDD verifiedHistoricallyApplicable ∧
    withinHistoricalBoundary

/-- Historical section 2 of rr. 82, 94 and 104 replaces the indicated R.R.Q., 1981, c. C-61 regulation. -/
def predecessorRegulation : Zone → Option Nat
  | .baillargeon => some 152
  | .fremont => some 113
  | .lievre => some 124
  | _ => none

/-- C-61.1, r. 80, s. 1. Archive technical description consists of two component territories. -/
def anseSaintJeanTerritoryInDescription (withinTerritoryA withinTerritoryB : Prop) : Prop :=
  withinTerritoryA ∨ withinTerritoryB

/-- C-61.1, r. 104, Schedule. The ordinary water boundary is the natural high water mark,
subject to an express contrary boundary instruction. -/
def lievreWaterBoundaryUsesNaturalHighWaterMark
    (followsWatercourseOrSkirtsLake contraryInstruction : Prop) : Prop :=
  followsWatercourseOrSkirtsLake ∧ ¬ contraryInstruction

/-- C-61.1, r. 130, Schedule 1. The defined area includes the full-width river bed and State-domain
islands inside the stated limits. -/
def riverScheduleTerritoryIncludes
    (fullWidthRiverBedInLimits stateIslandInLimits : Prop) : Prop :=
  fullWidthRiverBedInLimits ∨ stateIslandInLimits

end QuebecLaw.WildlifeConservation.HistoricalControlledZoneDesignations
