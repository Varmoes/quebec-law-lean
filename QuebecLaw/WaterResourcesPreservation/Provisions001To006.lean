namespace QuebecLaw.WaterResourcesPreservation.Provisions001To006

/-- The chapter was repealed. Historical use requires independent verification
    that this archived version applies to the event. -/
structure ArchivedContext where
  applicableVersionVerified : Prop

inductive WaterSource
  | surfaceWater
  | groundwater

/-- Section 1. Both statutory water-source categories are within the scope. -/
def waterSourceCovered (context : ArchivedContext) (_source : WaterSource) : Prop :=
  context.applicableVersionVerified

inductive TransferPurpose
  | electricPower
  | humanConsumptionMarketing (packagedInQuebec : Bool) (containerCapacityMillilitres : Nat)
  | supplyPotableWaterToBorderingZoneEstablishmentsOrDwellings
  | supplyVehiclesForTransportedPersonsAnimalsOrOperations
  | other

/-- Section 2. Apply the capacity predicate using millilitres without rounding. -/
def section2PurposeExempt : TransferPurpose → Prop
  | .electricPower | .supplyPotableWaterToBorderingZoneEstablishmentsOrDwellings
  | .supplyVehiclesForTransportedPersonsAnimalsOrOperations => True
  | .humanConsumptionMarketing packaged capacity => packaged = true ∧ capacity ≤ 20000
  | .other => False

/-- The date input is a verified calendar date encoded as YYYYMMDD. The caller
    identifies one claimed exempt purpose, or supplies .other in its absence. -/
def section2ProhibitionApplies (context : ArchivedContext) (date : Nat)
    (takenInQuebec transferredOutsideQuebec coveredByGovernmentDecision : Prop)
    (purpose : TransferPurpose) : Prop :=
  context.applicableVersionVerified ∧ 19991021 ≤ date ∧ takenInQuebec ∧
    transferredOutsideQuebec ∧ ¬ section2PurposeExempt purpose ∧
    ¬ coveredByGovernmentDecision

/-- Section 3. A decision may cover one case or several. -/
def governmentLiftingRequirements (context : ArchivedContext)
    (governmentDecision urgency humanitarianReason otherPublicInterestReason
      decisionDescribesWarrantingSituation compliesWithEnvironmentQualityAct : Prop) : Prop :=
  context.applicableVersionVerified ∧ governmentDecision ∧
    (urgency ∨ humanitarianReason ∨ otherPublicInterestReason) ∧
    decisionDescribesWarrantingSituation ∧ compliesWithEnvironmentQualityAct

/-- Section 4. Penalties depend on the applicable version of Q-2, s. 106.1. -/
def penaltyCrossReferenceApplies (context : ArchivedContext) (section2Contravention : Prop) :
    Prop :=
  context.applicableVersionVerified ∧ section2Contravention

def accompanyingEnvironmentQualityRules : List String :=
  ["109.1.1 paragraph 1", "109.1.2", "109.2", "110", "110.1", "112", "114", "115"]

/-- Section 4.1. The first scheduled deadline was December 18, 2006.
    The reporting cycle applies only while the historical duty governs. -/
def scheduledReportDeadline (cycle : Nat) : Nat :=
  (2006 + 5 * cycle) * 10000 + 1218

def governmentReportTimely (context : ArchivedContext) (cycle filingDate : Nat) : Prop :=
  context.applicableVersionVerified ∧ filingDate ≤ scheduledReportDeadline cycle

def assemblyTablingTimely (context : ArchivedContext)
    (daysAfterReportOrAssemblyResumption : Nat) : Prop :=
  context.applicableVersionVerified ∧ daysAfterReportOrAssemblyResumption ≤ 15

end QuebecLaw.WaterResourcesPreservation.Provisions001To006
