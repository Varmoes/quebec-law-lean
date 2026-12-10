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
private def annualRent (territorialConstant resourceConstant riverKilometres : Rat)
    (accessibility : Nat) (licence : LicenceClass)
    (averageAnnualCatch : Rat) (halfKilogramIncrementsAboveTwo : Nat) : Rat :=
  territorialConstant * ((riverKilometres * mkRat (.ofNat accessibility) 1) / (16 / 10 : Rat)) *
      licenceFactor licence +
    resourceConstant * averageAnnualCatch * (1 + mkRat (.ofNat halfKilogramIncrementsAboveTwo) 10)

def annualRent2025 := annualRent (6538 / 100) (1743 / 100)

def annualRent2026 := annualRent (6662 / 100) (1776 / 100)

/-- The date is a validated civil date expressed as YYYYMMDD. -/
def originalCommencementApplies (sectionNumber date : Nat) : Prop :=
  if sectionNumber = 30 then 20270401 ≤ date else 20250401 ≤ date

def accessibilityWithinScale (accessibility : Nat) : Prop :=
  1 ≤ accessibility ∧ accessibility ≤ 6

end QuebecLaw.WildlifeConservation.SalmonRiverLeaseRent
