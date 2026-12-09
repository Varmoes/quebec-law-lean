namespace QuebecLaw.Obligations

inductive PersonsInsuranceSuccessionSubject where
  | sumPayableToBeneficiary
  | contractTransferredToSubrogatedPolicyholder
  | insuranceStipulatedPayableToSuccessionOrLegalSuccessors
  deriving Repr, DecidableEq

/-- The relevant succession depends on the classified subject. -/
def personsInsuranceFormsPartOfSuccession : PersonsInsuranceSuccessionSubject → Bool
  | .sumPayableToBeneficiary | .contractTransferredToSubrogatedPolicyholder => false
  | .insuranceStipulatedPayableToSuccessionOrLegalSuccessors => true

inductive PersonsInsuranceSuccessionRule where
  | representationOfHeirs
  | accretionAmongCoBeneficiaries
  | accretionAmongSubrogatedCoPolicyholders
  deriving Repr, DecidableEq

def article2456SuccessionRuleApplies : PersonsInsuranceSuccessionRule → Bool
  | .representationOfHeirs => false
  | .accretionAmongCoBeneficiaries | .accretionAmongSubrogatedCoPolicyholders => true

inductive PersonsInsuranceBeneficiaryRelation where
  | marriedOrCivilUnionSpouse
  | descendant
  | ascendant
  | other
  deriving Repr, DecidableEq

/-- The relation is to the policyholder or the participant. -/
def article2457RightsExemptFromSeizure (relation : PersonsInsuranceBeneficiaryRelation)
    (beneficiaryReceivedInsuredSum : Bool) : Bool :=
  relation != .other && !beneficiaryReceivedInsuredSum

def article2458IrrevocabilityBindsPolicyholder (stipulationExists : Bool) : Bool :=
  stipulationExists

/-- Covers the rights of the policyholder, participant and beneficiary. -/
def article2458RightsExemptFromSeizure (designationRemainsIrrevocable : Bool) : Bool :=
  designationRemainsIrrevocable

inductive SpousalInsuranceDesignationEffect where
  | preserved
  | revocable
  | lapsed
  deriving Repr, DecidableEq

inductive SpousalInsuranceRelationshipEvent where
  | separationFromBedAndBoard (courtEffectWhenGranting : Option SpousalInsuranceDesignationEffect)
  | divorceOrMarriageNullity
  | civilUnionDissolutionOrNullity
  deriving Repr, DecidableEq

/-- Applies to a spouse designated as beneficiary or subrogated policyholder. -/
def article2459DesignationEffect :
    SpousalInsuranceRelationshipEvent → SpousalInsuranceDesignationEffect
  | .separationFromBedAndBoard courtEffect => courtEffect.getD .preserved
  | .divorceOrMarriageNullity | .civilUnionDissolutionOrNullity => .lapsed

/-- Applies to the policyholder or participant even if the designation is irrevocable. -/
def article2460DispositionPermitted (subjectToBeneficiaryRights : Bool) : Bool :=
  subjectToBeneficiaryRights

/-- Applies to opposability against the insurer, beneficiary or third persons. -/
def article2461OpposabilityEstablished (insurerReceivedNotice : Bool) : Bool :=
  insurerReceivedNotice

inductive PersonsInsuranceNoticePriority where
  | first
  | second
  | undetermined
  deriving Repr, DecidableEq

/-- Inputs are the insurer's notice receipt dates in a common ordered representation. -/
def article2461Priority (first second : Option Nat) : PersonsInsuranceNoticePriority :=
  match first, second with
  | some firstDate, some secondDate =>
      if firstDate < secondDate then .first
      else if secondDate < firstDate then .second
      else .undetermined
  | some _, none => .first
  | none, some _ => .second
  | none, none => .undetermined

inductive PersonsInsuranceDisposition where
  | assignment
  | hypothec (claimBalance interest accessories : Nat)
  deriving Repr, DecidableEq

inductive PersonsInsuranceDispositionExtent where
  | entire
  | cappedAt (amount : Nat)
  deriving Repr, DecidableEq

/-- Assignment transfers rights and obligations; a hypothec gives rights only up to this cap. -/
def article2462GrantedExtent :
    PersonsInsuranceDisposition → PersonsInsuranceDispositionExtent
  | .assignment => .entire
  | .hypothec balance interest accessories => .cappedAt (balance + interest + accessories)

inductive PersonsInsuranceDesignationKind where
  | revocableBeneficiary
  | irrevocableBeneficiary
  | subrogatedPolicyholder
  deriving Repr, DecidableEq

def article2462RevocationExtent (disposition : PersonsInsuranceDisposition)
    (designation : PersonsInsuranceDesignationKind) : Option PersonsInsuranceDispositionExtent :=
  if designation == .irrevocableBeneficiary then none
  else some (article2462GrantedExtent disposition)

end QuebecLaw.Obligations
