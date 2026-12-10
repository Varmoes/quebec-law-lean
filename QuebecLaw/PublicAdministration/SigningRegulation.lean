namespace QuebecLaw.PublicAdministration.SigningRegulation

/-- Sections 1 and 2. The document must fall within the listed office's authority,
    subject to other applicable statutory conditions. -/
def maySignAlone (historicalVersionApplies otherLegalConditionsSatisfied
    documentWithinListedOfficeAuthority holdsListedOffice
    authorizedInWritingAsActingOfficer isHierarchicalSuperior : Prop) : Prop :=
  historicalVersionApplies ∧ otherLegalConditionsSatisfied ∧ documentWithinListedOfficeAuthority ∧
    (holdsListedOffice ∨ authorizedInWritingAsActingOfficer ∨ isHierarchicalSuperior)

/-- Section 3. Inputs are the components before adding the applicable sales taxes. -/
def amountForThreshold (pretaxComponents : List Nat) : Nat :=
  pretaxComponents.sum

/-- Section 4. The rider's own amount is tested, in the same units as the ceiling. -/
def riderWithinCeiling (riderAmount ceiling : Nat) : Prop :=
  riderAmount ≤ ceiling

inductive ArchivedWording
  | french
  | english

/-- Section 5(1). The French text includes the $25,000 boundary and the English
    text excludes it. A qualifying catalogue acquisition has no ceiling. -/
def associateSupplyAmountAuthorized (wording : ArchivedWording) (qualifyingCatalogue : Prop)
    (pretaxDollars : Nat) : Prop :=
  qualifyingCatalogue ∨ match wording with
  | .french => pretaxDollars ≤ 25000
  | .english => pretaxDollars < 25000

/-- Sections 9(1) and 10(1). These ceilings concern supply contracts only. -/
def materialResourcesSupplyCeiling (qualifyingCatalogue : Bool) : Nat :=
  if qualifyingCatalogue then 250000 else 25000

def financialResourcesSupplyCeiling (qualifyingCatalogue : Bool) : Nat :=
  if qualifyingCatalogue then 25000 else 20000

end QuebecLaw.PublicAdministration.SigningRegulation
