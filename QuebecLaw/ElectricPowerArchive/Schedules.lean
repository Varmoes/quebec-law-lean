namespace QuebecLaw.ElectricPowerArchive

/-- Selected Hydro-Québec Schedule I Rate D components. Values are in
    thousandths of a cent, per day for access and per kWh for energy. -/
inductive RateDComponent
  | dailyAccess | firstFortyKWhPerDay | remainingEnergyPerKWh

def rateDPriceMillicents : RateDComponent → Nat
  | .dailyAccess => 46154
  | .firstFortyKWhPerDay => 7065
  | .remainingEnergyPerKWh => 11142

def rateDPriceMatches (verifiedScheduleApplies verifiedRateDApplies : Prop)
    (component : RateDComponent) (priceMillicents : Nat) : Prop :=
  verifiedScheduleApplies ∧ verifiedRateDApplies ∧
    priceMillicents = rateDPriceMillicents component

/-- H-5 repeal schedule, for R.S. 1964, c. 86 as in force December 31, 1977. -/
def hydroQuebecConsolidationRepeals (verifiedScheduleApplies coveredPredecessorProvision
    revisedChapterInForce : Prop) (sectionNumber : Nat) (suffix : String) : Prop :=
  verifiedScheduleApplies ∧ coveredPredecessorProvision ∧ revisedChapterInForce ∧
    ¬ (sectionNumber = 37 ∧ (suffix = "a" ∨ suffix = "b"))

/-- E-23 repeal schedule, for R.S. 1964, c. 85 as in force December 31, 1977. -/
def powerExportConsolidationRepeals (verifiedScheduleApplies coveredPredecessorProvision
    revisedChapterInForce : Prop) : Prop :=
  verifiedScheduleApplies ∧ coveredPredecessorProvision ∧ revisedChapterInForce

end QuebecLaw.ElectricPowerArchive
