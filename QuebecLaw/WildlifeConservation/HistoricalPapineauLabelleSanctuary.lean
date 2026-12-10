namespace QuebecLaw.WildlifeConservation.HistoricalPapineauLabelleSanctuary

/-- The date is a validated civil date written as YYYYMMDD. -/
def withinArchivedOrderInterval (date : Nat) : Prop :=
  20190522 ≤ date ∧ date < 20210317

def designatedAsPapineauLabelle (date : Nat)
    (historicalOrderApplies landWithinAnnexPlan : Prop) : Prop :=
  withinArchivedOrderInterval date ∧ historicalOrderApplies ∧ landWithinAnnexPlan

def orderReplacedPredecessor (order2019_002Commenced : Prop) : Prop :=
  order2019_002Commenced

end QuebecLaw.WildlifeConservation.HistoricalPapineauLabelleSanctuary
