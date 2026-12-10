import Std.Internal.Rat

namespace QuebecLaw.WildlifeConservation.SalmonRiverLeaseRent

open Std.Internal (Rat mkRat)

inductive LicenceClass where
  | resident
  | nonresident

def licenceFactor : LicenceClass → Rat
  | .resident => 1
  | .nonresident => 5

/-- Accepts the averaged values and number of qualifying half-kilogram increments. -/
def annualRent2026 (riverKilometres : Rat) (accessibility : Nat) (licence : LicenceClass)
    (averageAnnualCatch : Rat) (halfKilogramIncrementsAboveTwo : Nat) : Rat :=
  (6662 / 100 : Rat) * ((riverKilometres * mkRat (.ofNat accessibility) 1) / (16 / 10 : Rat)) *
      licenceFactor licence +
    (1776 / 100 : Rat) * averageAnnualCatch * (1 + mkRat (.ofNat halfKilogramIncrementsAboveTwo) 10)

def accessibilityWithinScale (accessibility : Nat) : Prop :=
  1 ≤ accessibility ∧ accessibility ≤ 6

end QuebecLaw.WildlifeConservation.SalmonRiverLeaseRent
