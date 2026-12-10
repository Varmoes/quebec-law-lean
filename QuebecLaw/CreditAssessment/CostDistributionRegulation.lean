import Std.Internal.Rat
import Std

open Std.Internal

namespace QuebecLaw.CreditAssessment.CostDistributionRegulation

/-- Calendar years starting at 1. The snapshot uses the year before the
allocation year (O.C. 1404-2022, s. 1, para. 3). -/
def precedingRecordDate (allocationYear : Nat) : Option Nat :=
  if allocationYear > 1 then some ((allocationYear - 1) * 10000 + 1231) else none

/-- Section 2 commences fifteen days following the July 20, 2022 publication.
Dates are valid Gregorian dates encoded as YYYYMMDD. -/
def originalCommencementDate : Nat := 20220804

/-- The original text has commenced by the given date. -/
def originalTextCommenced (date : Nat) : Bool :=
  decide (originalCommencementDate ≤ date)

/-- Section 1 applies the Government-determined costs to the agent's share of
records of persons concerned. Supply all covered agents and their counts on the
prescribed snapshot date. The amount is exact and in the caller's monetary unit.
An absent agent, duplicate agent keys, or zero total yield no calculation. -/
def allocatedCost {Agent : Type} [DecidableEq Agent]
    (governmentCost : Nat) (snapshot : List (Agent × Nat)) (agent : Agent) : Option Rat := do
  if !(snapshot.map Prod.fst).Nodup then
    none
  else
    let total := (snapshot.map Prod.snd).sum
    if total = 0 then
      none
    else
      let (_, recordCount) ← snapshot.find? (fun entry => decide (entry.1 = agent))
      some (mkRat (Int.ofNat (governmentCost * recordCount)) total)

end QuebecLaw.CreditAssessment.CostDistributionRegulation
