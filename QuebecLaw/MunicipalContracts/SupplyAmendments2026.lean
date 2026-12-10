namespace QuebecLaw.MunicipalContracts.SupplyAmendments2026

inductive AmendmentClause where
  | removeDefinition
  | replaceAwardRules
  | changeEndYear
  | commencement

/-- O.C. 211-2026, s. 4. Dates are encoded as YYYYMMDD. -/
def commencementDate : AmendmentClause → Nat
  | .removeDefinition | .replaceAwardRules => 20260401
  | .changeEndYear | .commencement => 20260304

def started (clause : AmendmentClause) (dateYYYYMMDD : Nat) : Prop :=
  commencementDate clause ≤ dateYYYYMMDD

/-- O.C. 211-2026, s. 1 deletes the base section 1 definition of intergovernmental agreement. -/
def deletesIntergovernmentalAgreementDefinition (dateYYYYMMDD : Nat) : Prop :=
  started .removeDefinition dateYYYYMMDD

/-- O.C. 211-2026, s. 3 substitutes the year in base section 8. -/
def section8Year (dateYYYYMMDD : Nat) : Nat :=
  if commencementDate .changeEndYear ≤ dateYYYYMMDD then 2027 else 2026

structure Establishments where
  inUnitedStates : Prop
  inQuebec : Prop
  inTerritoryCoveredByApplicableAgreement : Prop

/-- The contract is covered only when verified under base section 2. -/
def openTenderIncreaseRequired (dateYYYYMMDD : Nat)
    (coveredByBaseSection2 openProcedure : Prop) (places : Establishments) : Prop :=
  started .replaceAwardRules dateYYYYMMDD ∧ coveredByBaseSection2 ∧ openProcedure ∧
    places.inUnitedStates ∧ ¬ places.inQuebec ∧ ¬ places.inTerritoryCoveredByApplicableAgreement

/-- Replacement sections 3 and 4. A basis point is one hundredth of a percentage point. -/
def increaseTermsComply (increaseBasisPoints : Nat)
    (specifiedInTenderDocuments usedSolelyToDetermineSuccessfulTenderer : Prop) : Prop :=
  1000 ≤ increaseBasisPoints ∧ increaseBasisPoints ≤ 2500 ∧
    specifiedInTenderDocuments ∧ usedSolelyToDetermineSuccessfulTenderer

/-- The exact scaled comparison price has units of 1/10000 of a cent. -/
def scaledComparisonPrice (submittedCents increaseBasisPoints : Nat) : Nat :=
  submittedCents * (10000 + increaseBasisPoints)

/-- Replacement section 5 restricts the recipients of written invitations in covered procedures. -/
def writtenInvitationRecipientEligible (places : Establishments) : Prop :=
  places.inQuebec ∨ places.inTerritoryCoveredByApplicableAgreement

def writtenInvitationRestrictionApplies (dateYYYYMMDD : Nat)
    (coveredByBaseSection2 writtenInvitationProcedure : Prop) : Prop :=
  started .replaceAwardRules dateYYYYMMDD ∧ coveredByBaseSection2 ∧ writtenInvitationProcedure

end QuebecLaw.MunicipalContracts.SupplyAmendments2026
