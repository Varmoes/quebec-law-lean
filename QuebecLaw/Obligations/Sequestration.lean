namespace QuebecLaw.Obligations

structure Article2305SequestrationFacts where
  partiesDisputeProperty : Bool
  entrustedToChosenDepositary : Bool
  depositaryUndertakingToReturnAfterDisputeToEntitledPerson : Bool
  deriving Repr

def Article2305SequestrationFacts.isSequestration (facts : Article2305SequestrationFacts) : Bool :=
  facts.partiesDisputeProperty && facts.entrustedToChosenDepositary &&
    facts.depositaryUndertakingToReturnAfterDisputeToEntitledPerson

inductive Article2306SequestrationDelivery where
  | movable (handedOver : Bool)
  | immovable (detentionAbandonedToSequestrator : Bool)
  deriving Repr

def Article2306SequestrationDelivery.deliveryEstablished
    (delivery : Article2306SequestrationDelivery) : Bool :=
  match delivery with
  | .movable delivered | .immovable delivered => delivered

/-- A party can be selected as sequestrator, provided all parties agree on the selection. -/
def article2307SelectionEffective (partiesAgreedOnChoice : Bool) : Bool :=
  partiesAgreedOnChoice

def article2307MayAskCourtToDecide (disagreedOnChoiceOrTerms : Bool) : Bool :=
  disagreedOnChoiceOrTerms

inductive Article2308AdministrationAct where
  | simpleAdministrationWithoutDisbursement
  | disbursementOrOtherAct
  deriving Repr, DecidableEq

def Article2308AdministrationAct.authorized (act : Article2308AdministrationAct)
    (contraryStipulationPermits courtAuthorized : Bool) : Bool :=
  match act with
  | .simpleAdministrationWithoutDisbursement => true
  | .disbursementOrOtherAct => contraryStipulationPermits || courtAuthorized

/-- The result permits alienation without delay or formalities under article 2308. -/
def article2308MayAlienate (custodyOrMaintenanceCostsDisproportionateToValue
    partiesConsented courtAuthorized : Bool) : Bool :=
  custodyOrMaintenanceCostsDisproportionateToValue && (partiesConsented || courtAuthorized)

/-- An ended dispute discharges the sequestrator upon restitution to the entitled person. -/
def article2309DischargedAfterDispute (disputeEnded restoredToEntitledPerson : Bool) : Bool :=
  disputeEnded && restoredToEntitledPerson

/-- This is permission for discharge and restitution before the dispute ends. -/
def article2309MayDischargeAndRestoreEarly (allPartiesConsented sufficientCause
    courtAuthorized : Bool) : Bool :=
  allPartiesConsented || (sufficientCause && courtAuthorized)

theorem article2309_noConsentRequiresCauseAndAuthorization (cause authorized : Bool) :
    article2309MayDischargeAndRestoreEarly false cause authorized = true ↔
      cause = true ∧ authorized = true := by
  simp [article2309MayDischargeAndRestoreEarly]

def article2310AccountingDue (administrationEnded partiesRequestedAccount courtOrderedAccount :
    Bool) : Bool :=
  administrationEnded || partiesRequestedAccount || courtOrderedAccount

def article2311CivilProcedureApplies (appointedUnderJudicialAuthority : Bool) : Bool :=
  appointedUnderJudicialAuthority

/-- The deposit chapter applies to a judicial sequestrator insofar as consistent. -/
def article2311DepositChapterRuleAppliesToJudicialSequestrator
    (consistentWithCivilProcedure : Bool) : Bool :=
  consistentWithCivilProcedure

end QuebecLaw.Obligations
