namespace QuebecLaw.WildlifeConservation.HistoricalMatapediaPatapediaSanctuary

/-- Replacement date reported in the archived editions of C-61.1, r. 71.1. -/
def replacementYYYYMMDD : Nat :=
  20210317

/-- C-61.1, r. 71.1, s. 1. The named sanctuary is the territory designated by the historical
schedule when the governing edition and the location's inclusion in its plans are verified. -/
def inHistoricalSanctuary (dateYYYYMMDD : Nat)
    (verifiedHistoricalEdition withinTerritoryShownOnPlans : Prop) : Prop :=
  dateYYYYMMDD < replacementYYYYMMDD ∧ verifiedHistoricalEdition ∧ withinTerritoryShownOnPlans

end QuebecLaw.WildlifeConservation.HistoricalMatapediaPatapediaSanctuary
