import Std.Internal.Rat

namespace QuebecLaw.PrescriptionDrugInsurance.GenericProcurement

open Std.Internal (Rat)

/-- Monetary values expressed in one common unit. The numerator is listed
    generic purchases from the manufacturer. The denominator is all generic
    purchases by the owner pharmacist in the calendar year. -/
structure Purchases where
  listedFromManufacturer : Rat
  allGenerics : Rat

inductive Carryover where
  | ordinary
  | reduced (excessShare : Rat)
  | noExcessAfterReduction

/-- Establish the applicable edition and the legally relevant purchase ledger
    and carryover facts before applying the thresholds. -/
structure Context where
  sectionApplies : Prop
  ownerPharmacist : Prop

def withinShare (p : Purchases) (limit : Rat) : Prop :=
  0 ≤ p.listedFromManufacturer ∧ 0 ≤ p.allGenerics ∧
    p.listedFromManufacturer ≤ p.allGenerics ∧
    p.listedFromManufacturer ≤ p.allGenerics * limit

/-- A covered year and its carryover to the next calendar year. The excess
    is a share of the total, so 0.05 represents five percentage points. -/
inductive AnnualRule : Carryover → Purchases → Carryover → Prop
  | ordinaryWithin {p} (within : withinShare p (1 / 2)) :
      AnnualRule .ordinary p .ordinary
  | ordinaryExcess {p} {excess : Rat}
      (validLedger : withinShare p (1 / 2 + excess))
      (positiveTotal : 0 < p.allGenerics)
      (positiveExcess : 0 < excess) (atMostFivePoints : excess ≤ 5 / 100)
      (exactExcess : p.listedFromManufacturer = p.allGenerics * (1 / 2 + excess)) :
      AnnualRule .ordinary p (.reduced excess)
  | followingExcess {p} {excess : Rat}
      (positiveExcess : 0 < excess) (atMostFivePoints : excess ≤ 5 / 100)
      (withinReducedCap : withinShare p (1 / 2 - excess)) :
      AnnualRule (.reduced excess) p .noExcessAfterReduction
  | followingReduction {p} (within : withinShare p (1 / 2)) :
      AnnualRule .noExcessAfterReduction p .ordinary

def coveredAnnualRule (c : Context) (state : Carryover) (p : Purchases)
    (next : Carryover) : Prop :=
  c.sectionApplies ∧ c.ownerPharmacist ∧ AnnualRule state p next

end QuebecLaw.PrescriptionDrugInsurance.GenericProcurement
