namespace QuebecLaw.Obligations

inductive LesionSettlementOffer where
  | noQualifyingOffer
  | reductionOfDefendantsClaim
  | equitablePecuniarySupplement
  deriving Repr, DecidableEq

/-- Article 1408 confers discretion in an annulment claim based on lesion. -/
def article1408MayMaintainContract (annulmentSoughtForLesion : Bool)
    (offer : LesionSettlementOffer) : Bool :=
  annulmentSoughtForLesion && match offer with
    | .noQualifyingOffer => false
    | .reductionOfDefendantsClaim | .equitablePecuniarySupplement => true

inductive CapacityRulesPrimarySource where
  | bookOnPersons
  deriving Repr, DecidableEq

def article1409PrimarySource : CapacityRulesPrimarySource := .bookOnPersons

/-- The reason that determines a particular party to enter the contract. -/
structure Article1410PartyCause (Reason : Type) where
  determiningReason : Reason
  expressed : Bool

def article1410CauseMustBeExpressed : Bool := false

structure ContractLegalityFacts where
  prohibitedByLaw : Bool
  contraryToPublicOrder : Bool
  deriving Repr, DecidableEq

/-- Apply the legality test to the classified cause under art. 1411. -/
def article1411NullForCause (cause : ContractLegalityFacts) : Bool :=
  cause.prohibitedByLaw || cause.contraryToPublicOrder

/-- The juridical operation is assessed at formation from the rights and obligations created. -/
structure Article1412ContractObject (Operation Right Obligation : Type) where
  operationEnvisagedAtFormation : Operation
  rightsCreated : List Right
  obligationsCreated : List Obligation

/-- Apply the same legality test independently to the object under art. 1413. -/
def article1413NullForObject (object : ContractLegalityFacts) : Bool :=
  object.prohibitedByLaw || object.contraryToPublicOrder

theorem article1413_nullForObject_iff (object : ContractLegalityFacts) :
    article1413NullForObject object = true ↔
      object.prohibitedByLaw = true ∨ object.contraryToPublicOrder = true := by
  simp [article1413NullForObject]

inductive ContractFormStage where
  | formation
  | modifiesOtherThanAccessoryStipulations
  | modifiesOnlyAccessoryStipulations
  | promiseToContract
  deriving Repr, DecidableEq

/--
Whether the particular form required to form the eventual contract applies at
this stage under arts. 1414–1415. Other form requirements remain separate.
-/
def contractFormRequired (formNecessaryForFormation : Bool) (stage : ContractFormStage) :
    Bool :=
  match stage with
  | .formation | .modifiesOtherThanAccessoryStipulations => formNecessaryForFormation
  | .modifiesOnlyAccessoryStipulations | .promiseToContract => false

/-- Failure to meet a necessary formation condition makes annulment possible. -/
def article1416MayBeAnnulled (allNecessaryFormationConditionsMet : Bool) : Bool :=
  !allNecessaryFormationConditionsMet

/--
Classify established nullity under art. 1417 by the failed formation condition
sanctioned by that nullity.
-/
def article1417IsAbsolutelyNull (necessaryFormationConditionFailed
    failedConditionProtectsGeneralInterest : Bool) : Bool :=
  necessaryFormationConditionFailed && failedConditionProtectsGeneralInterest

theorem article1417_absoluteNullity_iff (failed publicInterest : Bool) :
    article1417IsAbsolutelyNull failed publicInterest = true ↔
      failed = true ∧ publicInterest = true := by
  simp [article1417IsAbsolutelyNull]

/-- Any person with a present and actual interest has standing under art. 1418. -/
def article1418PersonMayInvokeAbsoluteNullity (presentAndActualInterest : Bool) : Bool :=
  presentAndActualInterest

def article1418CourtRaisesOfOwnMotion : Bool := true

def article1418AbsoluteNullityMayBeConfirmed : Bool := false

/--
Classify established nullity under art. 1419 where the failed condition protects
a particular interest, as with vitiated consent.
-/
def article1419IsRelativelyNull (necessaryFormationConditionFailed
    failedConditionProtectsParticularInterest : Bool) : Bool :=
  necessaryFormationConditionFailed && failedConditionProtectsParticularInterest

inductive RelativeNullityClaimant where
  | protectedPerson
  | otherContractingParty (goodFaith suffersSeriousInjuryTherefrom : Bool)
  | otherPerson
  | courtOfOwnMotion
  deriving Repr, DecidableEq

def article1420MayInvokeRelativeNullity (claimant : RelativeNullityClaimant) : Bool :=
  match claimant with
  | .protectedPerson => true
  | .otherContractingParty goodFaith seriousInjury => goodFaith && seriousInjury
  | .otherPerson | .courtOfOwnMotion => false

def article1420RelativeNullityMayBeConfirmed : Bool := true

inductive NullityClassification where
  | absolute
  | relative
  deriving Repr, DecidableEq

/-- Apply the art. 1421 presumption to an established formation defect. -/
def article1421Classification (formationConditionFailed : Bool)
    (natureClearlyIndicatedByLaw : Option NullityClassification) : Option NullityClassification :=
  if formationConditionFailed then some (natureClearlyIndicatedByLaw.getD .relative)
  else none

theorem article1421_presumedRelative (failed : Bool) :
    article1421Classification failed none = some .relative ↔ failed = true := by
  cases failed <;> decide

structure Article1422Effects where
  deemedNeverToHaveExisted : Bool
  mutualRestitutionRequired : Bool
  deriving Repr, DecidableEq

/-- Basic effects of nullity. The implementation of restitution is governed by separate rules. -/
def article1422Effects (contractIsNull : Bool) : Article1422Effects :=
  ⟨contractIsNull, contractIsNull⟩

inductive ConfirmationIntent where
  | expressWaiver
  | tacitWaiver
  | noWaiver
  deriving Repr, DecidableEq

/-- The contract's eligibility for confirmation under arts. 1418 and 1420 is separate. -/
def article1423HasConfirmationIntent (intent : ConfirmationIntent)
    (intentCertainAndEvident : Bool) : Bool :=
  match intent with
  | .expressWaiver | .tacitWaiver => intentCertainAndEvident
  | .noWaiver => false

/--
The caller establishes that each party can invoke nullity, or that several
parties can invoke it against a common counterparty. One holder's confirmation
does not bar another holder from invoking it.
-/
def article1424ConfirmationDoesNotBarOtherHolder (sharedRightConfiguration
    oneHolderConfirmed otherHasIndependentRight : Bool) : Bool :=
  sharedRightConfiguration && oneHolderConfirmed && otherHasIndependentRight

end QuebecLaw.Obligations
