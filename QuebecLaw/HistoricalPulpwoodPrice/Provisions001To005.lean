namespace QuebecLaw.HistoricalPulpwoodPrice.Provisions001To005

/-- Independently verified applicability of this archived legislation to the facts. -/
structure HistoricalContext where
  applicableVersionVerified : Prop

/-- P-25, s. 1. Farmer definition by ownership, permanent residence and principal occupation. -/
def farmerDefinitionSatisfied (historical : HistoricalContext) (farmOwner permanentlyResidesOnFarm cultivationIsMainOccupation : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (farmOwner ∧ permanentlyResidesOnFarm ∧ cultivationIsMainOccupation)

/-- P-25, s. 2. Farmer or trader supplies requested information under oath for statutory study. -/
def requiredPulpwoodStudyDisclosureGate (historical : HistoricalContext) (farmerOrTrader informationDemandedForStatutoryStudy : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (farmerOrTrader ∧ informationDemandedForStatutoryStudy)

/-- P-25, s. 3. Joint plan exclusion for regulation except measurement. -/
def jointPlanGenerallyExcludesPulpwoodPurchaseRegulation (historical : HistoricalContext) (jointMarketingPlanInForce regulationConcernsMeasurement : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (jointMarketingPlanInForce ∧ ¬ regulationConcernsMeasurement)

/-- P-25, s. 4. Historical fine range varies by trader status. -/
def pulpwoodOffenceFineWithinBounds (historical : HistoricalContext) (trader : Bool) (dollars : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (if trader then 500 ≤ dollars ∧ dollars ≤ 1000 else 25 ≤ dollars ∧ dollars ≤ 100)

end QuebecLaw.HistoricalPulpwoodPrice.Provisions001To005
