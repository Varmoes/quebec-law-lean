namespace QuebecLaw.Obligations

/-- Rights and obligations pass at death when the nature of the contract permits it. -/
def article1441TransmitsToHeirs (contractingPartyDied natureOfContractPermits : Bool) : Bool :=
  contractingPartyDied && natureOfContractPermits

/-- The transfer is to a successor by particular title and concerns contractual rights. -/
def article1442RightsPassWithProperty (propertyTransferred rightAccessory rightCloselyRelated :
    Bool) : Bool :=
  propertyTransferred && (rightAccessory || rightCloselyRelated)

theorem article1442_rightsPass_iff (transferred accessory related : Bool) :
    article1442RightsPassWithProperty transferred accessory related = true ↔
      transferred = true ∧ (accessory = true ∨ related = true) := by
  simp [article1442RightsPassWithProperty]

inductive OwnNameContractPerson where
  | party
  | partyHeir
  | thirdPerson
  deriving Repr, DecidableEq

/--
The personal scope of a contract made in one's own name. Application to an
heir is subject to succession rules, including art. 1441.
-/
def OwnNameContractPerson.withinArticle1443PersonalScope (person : OwnNameContractPerson) :
    Bool :=
  match person with
  | .party | .partyHeir => true
  | .thirdPerson => false

/--
Checks liability predicates for the person promising in their own name to
obtain a third person's undertaking. The counterparty's injury is classified
as resulting from the third person failing to undertake as promised.
-/
def article1443PromisorLiable (promisedThirdPersonUndertaking undertakingFailed
    counterpartySufferedResultingInjury : Bool) : Bool :=
  promisedThirdPersonUndertaking && undertakingFailed && counterpartySufferedResultingInjury

/-- A valid stipulation confers a beneficiary's direct right against the promisor. -/
def article1444BeneficiaryHasDirectRight (validStipulationForThisBeneficiary : Bool) : Bool :=
  validStipulationForThisBeneficiary

/-- Existence or actual determination at the time of stipulation is not required. -/
def article1445BeneficiaryRequirementsMet (determinableAtStipulation
    existsWhenPerformanceDue : Bool) : Bool :=
  determinableAtStipulation && existsWhenPerformanceDue

theorem article1445_beneficiaryRequirements_iff (determinable existsAtPerformance : Bool) :
    article1445BeneficiaryRequirementsMet determinable existsAtPerformance = true ↔
      determinable = true ∧ existsAtPerformance = true := by
  simp [article1445BeneficiaryRequirementsMet]

/-- The art. 1446 cutoff can be reached by informing either party of intent to accept. -/
def article1446AcceptanceDoesNotYetBarRevocation (informedStipulator informedPromisor : Bool) :
    Bool :=
  !(informedStipulator || informedPromisor)

inductive StipulationRevocationActor where
  | stipulator
  | heirOfStipulator
  | creditorOfStipulator
  | other
  deriving Repr, DecidableEq

def StipulationRevocationActor.meetsArticle1447Requirements (actor : StipulationRevocationActor)
    (promisorHasInterestInMaintaining promisorConsented : Bool) : Bool :=
  match actor with
  | .stipulator => !promisorHasInterestInMaintaining || promisorConsented
  | .heirOfStipulator | .creditorOfStipulator | .other => false

inductive StipulationRevocationForm where
  | ordinary (madeKnownToPromisor : Bool)
  | testamentary (successionOpened : Bool)
  deriving Repr, DecidableEq

/-- When an otherwise valid revocation takes effect under art. 1448. -/
def StipulationRevocationForm.effectiveUnderArticle1448 (form : StipulationRevocationForm) :
    Bool :=
  match form with
  | .ordinary madeKnownToPromisor => madeKnownToPromisor
  | .testamentary successionOpened => successionOpened

inductive Article1448ReplacementBenefit where
  | newlyDesignatedBeneficiary
  | stipulatorOrHeirs
  deriving Repr, DecidableEq

def article1448BenefitAfterRevocation (newBeneficiaryDesignated : Bool) :
    Article1448ReplacementBenefit :=
  if newBeneficiaryDesignated then .newlyDesignatedBeneficiary else .stipulatorOrHeirs

inductive StipulationAcceptanceActor where
  | beneficiary
  | beneficiaryHeir
  | other
  deriving Repr, DecidableEq

/--
An eligible actor may accept a subsisting stipulation even after the death
of the stipulator or promisor.
-/
def StipulationAcceptanceActor.mayAcceptUnderArticle1449 (actor : StipulationAcceptanceActor)
    (stipulationSubsists : Bool) : Bool :=
  match actor with
  | .beneficiary | .beneficiaryHeir => stipulationSubsists
  | .other => false

/-- Article 1450 permits a defense already available against the stipulator. -/
def article1450PromisorMayRaiseDefense (defenseAvailableAgainstStipulator : Bool) : Bool :=
  defenseAvailableAgainstStipulator

end QuebecLaw.Obligations
