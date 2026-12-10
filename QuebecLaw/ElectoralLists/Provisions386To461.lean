namespace QuebecLaw.ElectoralLists.Provisions386To461

/-- The version, relevant time and electoral context must be verified independently. -/
structure HistoricalApplicability where
  verified : Prop

/-- L-4.1, s. 443. An effective late act is performed as soon as possible.
    Any penalty for delay or omission remains independently assessable. -/
def lateListOperationDuty (scope : HistoricalApplicability)
    (coveredActMissedDeadline canStillBeEffective performedAsSoonAsPossible : Prop) : Prop :=
  scope.verified ∧ (coveredActMissedDeadline ∧ canStillBeEffective → performedAsSoonAsPossible)

/-- L-4.1, s. 453. Apply to one relevant year, with historically established
    division membership and eligibility and a statutory time-and-manner check. -/
def annualEnumeration {Division Person : Type} (scope : HistoricalApplicability)
    (electoralDivision statutoryTimeAndManner : Division → Prop)
    (entitledToEntry enumerated : Division → Person → Prop) : Prop :=
  scope.verified ∧
    ∀ division, electoralDivision division →
      statutoryTimeAndManner division ∧
      ∀ person, entitledToEntry division person → enumerated division person

/-- L-4.1, s. 454. The controlling boundaries are those at actual enumeration. -/
def enumerationBoundaryVersion {BoundaryVersion : Type} (scope : HistoricalApplicability)
    (versionAtEnumeration usedVersion : BoundaryVersion) : Prop :=
  scope.verified ∧ usedVersion = versionAtEnumeration

/-- L-4.1, s. 455. The Chief Electoral Officer has a discretionary gate
    once circumstances permit in the affected division. -/
def delayedEnumerationAuthority (scope : HistoricalApplicability)
    (cancelledUnderRepresentationAct omittedUnderElectoralListsAct circumstancesPermit : Prop) :
    Prop :=
  scope.verified ∧ (cancelledUnderRepresentationAct ∨ omittedUnderElectoralListsAct) ∧
    circumstancesPermit

/-- L-4.1, s. 456. Textual scope of the historical override.
    The guard covers actual constitutional and temporal applicability. -/
def historicalCharterOverrideScope (scope : HistoricalApplicability) (charterSection : Nat) :
    Prop :=
  scope.verified ∧ (charterSection = 2 ∨ (7 ≤ charterSection ∧ charterSection ≤ 15))

end QuebecLaw.ElectoralLists.Provisions386To461
