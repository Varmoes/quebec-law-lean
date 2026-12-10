namespace QuebecLaw.Railways.TransportationFees

/-- C-14.1, r. 1, section 10, April 1, 2026 indexed edition. -/
def certificateIssueFee (editionApplies : Prop) (dollars : Nat) : Prop :=
  editionApplies ∧ dollars = 6511

/-- C-14.1, r. 1, section 11, April 1, 2026 indexed edition.
    Rounding, if needed, remains outside this whole-hour calculation. -/
def wholeHourMediationFee (editionApplies : Prop) (wholeHours dollars : Nat) : Prop :=
  editionApplies ∧ dollars = 132 * wholeHours

end QuebecLaw.Railways.TransportationFees
