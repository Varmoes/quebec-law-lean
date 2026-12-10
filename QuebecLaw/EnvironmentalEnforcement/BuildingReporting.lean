namespace QuebecLaw.EnvironmentalEnforcement.BuildingReporting

inductive Holding
  | soleOwner
  | dividedCoOwnership
  | undividedCoOwnership
  | emphyteusis

/-- Section 2 identifies the class responsible for reporting. In the undivided
    case, an effective designation can narrow the duty to one co-owner. -/
inductive ReportingParty
  | owner | syndicate | undividedCoOwner (isDesignated : Bool) | emphyteuticLessee

def mustReport (applicabilityVerified designationInForce : Prop)
    (holding : Holding) (party : ReportingParty) : Prop :=
  applicabilityVerified ∧ match holding, party with
  | .soleOwner, .owner | .dividedCoOwnership, .syndicate
  | .emphyteusis, .emphyteuticLessee => True
  | .undividedCoOwnership, .undividedCoOwner designated =>
      ¬ designationInForce ∨ designated = true
  | _, _ => False

/-- Section 6 authorizes the undivided co-owners to select one of their number. -/
def mayDesignateCoOwner (undividedCoOwnership designeeIsCoOwner : Prop) : Prop :=
  undividedCoOwnership ∧ designeeIsCoOwner

/-- Section 7 permits one return for multiple buildings in either specified case. -/
def mayFileCombinedDeclaration (sameOwner builtConnections cannotSeparateByEnergyMeters : Prop) :
    Prop :=
  sameOwner ∧ (builtConnections ∨ cannotSeparateByEnergyMeters)

/-- Section 8. Years run from the declaration date under the applicable calendar rules. -/
def retentionDurationYears : Nat := 7

def supportingDocumentsDueOnRequest (ministerRequested subjectToReportingRule : Prop) : Prop :=
  ministerRequested ∧ subjectToReportingRule

end QuebecLaw.EnvironmentalEnforcement.BuildingReporting
