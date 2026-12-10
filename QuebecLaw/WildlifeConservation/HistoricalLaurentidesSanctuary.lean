namespace QuebecLaw.WildlifeConservation.HistoricalLaurentidesSanctuary

/-- Replacement date recorded in the paired archives of C-61.1, r. 60. -/
def replacementYYYYMMDD : Nat :=
  20171018

/-- Historical application requires a verified governing edition and a date before replacement. -/
def historicalEditionApplies (dateYYYYMMDD : Nat) (verifiedHistoricalEdition : Prop) : Prop :=
  dateYYYYMMDD < replacementYYYYMMDD ∧ verifiedHistoricalEdition

/-- C-61.1, r. 60, s. 1. The historical designation covers Schedule A less the two withdrawals. -/
def inHistoricalLaurentidesSanctuary (dateYYYYMMDD : Nat)
    (verifiedHistoricalEdition inScheduleA inScheduleB inScheduleC : Prop) : Prop :=
  historicalEditionApplies dateYYYYMMDD verifiedHistoricalEdition ∧
    inScheduleA ∧ ¬ inScheduleB ∧ ¬ inScheduleC

end QuebecLaw.WildlifeConservation.HistoricalLaurentidesSanctuary
