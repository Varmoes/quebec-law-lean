namespace QuebecLaw.PharmacyAct.InsuranceFund

/-- The case date is expressed as YYYYMMDD. Verify the controlling historical
version and its commencement separately. -/
structure HistoricalContext where
  verifiedApplicableVersion : Prop
  caseDate : Nat

def historicalRegulationApplies (context : HistoricalContext) : Prop :=
  context.verifiedApplicableVersion ∧ context.caseDate < 20200401

/-- Section 1. Pharmacists on the Order's roll were required to subscribe to
the Order's professional liability insurance fund. -/
def fundSubscriptionRequired (context : HistoricalContext) (pharmacistOnRoll : Prop) : Prop :=
  historicalRegulationApplies context ∧ pharmacistOnRoll

/-- Section 2. This regulation replaced the professional liability insurance
regulation enacted by Order in Council 1317-87 of August 26, 1987. -/
def replacesEarlierInsuranceRegulation (context : HistoricalContext)
    (predecessorOrderNumber : String) : Prop :=
  historicalRegulationApplies context ∧ predecessorOrderNumber = "1317-87"

end QuebecLaw.PharmacyAct.InsuranceFund
