namespace QuebecLaw.Obligations

structure Article2629GamingFacts where
  expresslyAuthorizedByLaw : Bool
  concernsLawfulActivityOrGame : Bool
  requiresOnlySkillOrBodilyExertionOfParties : Bool
  stakeImmoderateGivenCircumstancesAndPartiesConditionAndMeans : Bool
  deriving Repr

def Article2629GamingFacts.meetsValidityRule (facts : Article2629GamingFacts) : Bool :=
  facts.expresslyAuthorizedByLaw ||
    (facts.concernsLawfulActivityOrGame && facts.requiresOnlySkillOrBodilyExertionOfParties &&
      !facts.stakeImmoderateGivenCircumstancesAndPartiesConditionAndMeans)

inductive Article2630LosingParty where
  | minor
  | adultUnderTutorship
  | adultUnderProtectionMandate
  | notEndowedWithReason
  | other
  deriving Repr, DecidableEq

/-- Article 2630 uses express authorization as its remedial threshold. -/
def article2630WinnerBarredFromExactingPayment (expresslyAuthorizedByLaw : Bool) : Bool :=
  !expresslyAuthorizedByLaw

def article2630LosingPartyMayRecover (expresslyAuthorizedByLaw fraudOrTrickery : Bool)
    (losingParty : Article2630LosingParty) : Bool :=
  !expresslyAuthorizedByLaw && (fraudOrTrickery || losingParty != .other)

def article2630RecoverableSumInCents (expresslyAuthorizedByLaw fraudOrTrickery : Bool)
    (losingParty : Article2630LosingParty) (sumPaidInCents : Nat) : Option Nat :=
  if article2630LosingPartyMayRecover expresslyAuthorizedByLaw fraudOrTrickery losingParty then
    some sumPaidInCents
  else none

inductive Article2631TransactionPurpose where
  | preventFutureContestation
  | endLawsuit
  | settleDifficultyInExecutingJudgment
  | other
  deriving Repr, DecidableEq

/-- A transaction meeting the definition is indivisible as to its subject. -/
def article2631TransactionIndivisibleAsToSubject (contractExists
    usesMutualConcessionsOrReservations : Bool) (purpose : Article2631TransactionPurpose) : Bool :=
  contractExists && usesMutualConcessionsOrReservations && (purpose != .other)

inductive Article2632Subject where
  | statusOfPersons
  | capacityOfPersons
  | otherPublicOrderMatter
  | other
  deriving Repr, DecidableEq

def Article2632Subject.transactionBarred (subject : Article2632Subject) : Bool :=
  subject != .other

structure Article2633TransactionEffect where
  authorityOfResJudicataBetweenParties : Bool
  homologationConditionForForcedExecutionMet : Bool
  deriving Repr, DecidableEq

def article2633TransactionEffect (transactionEstablished homologated : Bool) :
    Article2633TransactionEffect :=
  ⟨transactionEstablished, transactionEstablished && homologated⟩

inductive Article2634NullityGround where
  | errorOfLaw
  | otherEstablishedOrdinaryContractGround
  | noGroundEstablished
  deriving Repr, DecidableEq

def Article2634NullityGround.availableForTransaction (ground : Article2634NullityGround) : Bool :=
  ground == .otherEstablishedOrdinaryContractGround

def article2635TransactionNull (basedOnNullTitle partiesExpresslyDealtWithTitleNullity
    basedOnWritingsLaterFoundFalse : Bool) : Bool :=
  (basedOnNullTitle && !partiesExpresslyDealtWithTitleNullity) || basedOnWritingsLaterFoundFalse

def article2636TransactionNull (transactionUponLawsuit finalJudgmentAlreadyTerminatedLitigation
    atLeastOnePartyUnawareOfFinalJudgment : Bool) : Bool :=
  transactionUponLawsuit && finalJudgmentAlreadyTerminatedLitigation &&
    atLeastOnePartyUnawareOfFinalJudgment

inductive Article2637DiscoveryFacts where
  | unknownDocumentsLaterDiscoveredAfterTransactionOnAllMatters
      (withheldByPartyOrByThirdPersonWithPartyKnowledge : Bool)
  | discoveryAfterSingleSubjectTransaction (provesOnePartyHadNoRightsInSubject : Bool)
  | other
  deriving Repr, DecidableEq

inductive Article2637DiscoveryEffect where
  | noGroundForAnnulmentFromDiscovery
  | withholdingExceptionApplies
  | singleSubjectTransactionNull
  | outsideEstablishedDiscoveryCases
  deriving Repr, DecidableEq

def Article2637DiscoveryFacts.effect (facts : Article2637DiscoveryFacts) :
    Article2637DiscoveryEffect :=
  match facts with
  | .unknownDocumentsLaterDiscoveredAfterTransactionOnAllMatters true =>
    .withholdingExceptionApplies
  | .unknownDocumentsLaterDiscoveredAfterTransactionOnAllMatters false =>
    .noGroundForAnnulmentFromDiscovery
  | .discoveryAfterSingleSubjectTransaction true => .singleSubjectTransactionNull
  | .discoveryAfterSingleSubjectTransaction false | .other => .outsideEstablishedDiscoveryCases

structure Article2638ArbitrationFacts where
  contractExists : Bool
  partiesUndertakeToSubmitPresentOrFutureDispute : Bool
  decisionByOneOrMoreArbitrators : Bool
  courtsExcluded : Bool
  deriving Repr

def Article2638ArbitrationFacts.meetsArbitrationDefinition (facts : Article2638ArbitrationFacts) :
    Bool :=
  facts.contractExists && facts.partiesUndertakeToSubmitPresentOrFutureDispute &&
    facts.decisionByOneOrMoreArbitrators && facts.courtsExcluded

inductive Article2639Subject where
  | statusOfPersons
  | capacityOfPersons
  | familyMatter
  | otherPublicOrderMatter
  | other
  deriving Repr, DecidableEq

def Article2639Subject.arbitrationBarred (subject : Article2639Subject) : Bool :=
  subject != .other

/-- This ground alone does not oppose the arbitration agreement under article 2639. -/
def article2639MayOpposeSolelyBecauseApplicableRulesArePublicOrder : Bool := false

inductive Article2640Evidence where
  | evidencedInWriting
  | exchangedCommunications (attestToAgreement : Bool)
  | exchangedProceedings (onePartyAllegedAgreement otherPartyDidNotContest : Bool)
  | other
  deriving Repr, DecidableEq

def Article2640Evidence.writingRequirementMet (evidence : Article2640Evidence) : Bool :=
  match evidence with
  | .evidencedInWriting => true
  | .exchangedCommunications attest => attest
  | .exchangedProceedings alleged uncontested => alleged && uncontested
  | .other => false

/-- The nullity applies to the stipulation privileging one party in designating arbitrators. -/
def article2641DesignationStipulationNull (givesOnePartyPrivilegedPosition : Bool) : Bool :=
  givesOnePartyPrivilegedPosition

structure Article2642SeparabilityEffect where
  agreementTreatedAsSeparate : Bool
  principalNullityDoesNotItselfRenderAgreementNull : Bool
  deriving Repr, DecidableEq

def article2642SeparabilityEffect (arbitrationAgreementContainedInContract
    arbitratorsFoundPrincipalContractNull : Bool) : Article2642SeparabilityEffect :=
  ⟨arbitrationAgreementContainedInContract,
    arbitrationAgreementContainedInContract && arbitratorsFoundPrincipalContractNull⟩

inductive Article2643ProcedureSource where
  | peremptoryLaw
  | contract
  | codeOfCivilProcedure
  deriving Repr, DecidableEq

/-- Resolves the procedural source for the classified issue. -/
def article2643ProcedureSource (applicablePeremptoryRule contractGovernsIssue : Bool) :
    Article2643ProcedureSource :=
  if applicablePeremptoryRule then .peremptoryLaw
  else if contractGovernsIssue then .contract
  else .codeOfCivilProcedure

theorem article2643_codeOfCivilProcedureFallback_iff (peremptory contractGoverns : Bool) :
    article2643ProcedureSource peremptory contractGoverns = .codeOfCivilProcedure ↔
      peremptory = false ∧ contractGoverns = false := by
  cases peremptory <;> cases contractGoverns <;> decide

end QuebecLaw.Obligations
