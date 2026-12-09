namespace QuebecLaw.Obligations

inductive ContractEffectKind where
  | createObligation
  | modifyObligation
  | extinguishObligation
  | createRealRight
  | transferRealRight
  | modifyRealRight
  | extinguishRealRight
  deriving Repr, DecidableEq

/-- Art. 1433 distinguishes creating obligations from effects arising in particular cases. -/
def ContractEffectKind.mayResultUnderArticle1433 (kind : ContractEffectKind)
    (qualifyingCase : Bool) : Bool :=
  match kind with
  | .createObligation => true
  | _ => qualifyingCase

structure Article1434BindingTermFacts where
  contractValidlyFormed : Bool
  expressedByParties : Bool
  incidentAccordingToContractNature : Bool
  conformsToUsage : Bool
  conformsToEquity : Bool
  conformsToLaw : Bool
  deriving Repr

/-- A validly formed contract can bind the parties as to both express and incident terms. -/
def Article1434BindingTermFacts.bindsParties (facts : Article1434BindingTermFacts) : Bool :=
  facts.contractValidlyFormed &&
    (facts.expressedByParties || (facts.incidentAccordingToContractNature &&
      (facts.conformsToUsage || facts.conformsToEquity || facts.conformsToLaw)))

inductive ExternalClauseEffect where
  | noIncorporationByReference
  | bindingUnderArticle1435
  | nullUnderArticle1435
  deriving Repr, DecidableEq

structure Article1435ExternalClauseFacts where
  referredToInContract : Bool
  consumerOrAdhesionContract : Bool
  expresslyBroughtToProtectedPartysAttentionAtFormation : Bool
  otherPartyProvedProtectedPartyOtherwiseKnew : Bool
  deriving Repr

/-- An external clause in a protected contract requires timely notice or proof of knowledge. -/
def Article1435ExternalClauseFacts.effect (facts : Article1435ExternalClauseFacts) :
    ExternalClauseEffect :=
  if !facts.referredToInContract then .noIncorporationByReference
  else if facts.consumerOrAdhesionContract &&
      !facts.expresslyBroughtToProtectedPartysAttentionAtFormation &&
      !facts.otherPartyProvedProtectedPartyOtherwiseKnew then .nullUnderArticle1435
  else .bindingUnderArticle1435

structure Article1436ClauseFacts where
  consumerOrAdhesionContract : Bool
  illegibleToReasonablePerson : Bool
  incomprehensibleToReasonablePerson : Bool
  injuryToProtectedPartyResulted : Bool
  otherPartyProvedAdequateExplanationOfNatureAndScope : Bool
  deriving Repr

def Article1436ClauseFacts.isNull (facts : Article1436ClauseFacts) : Bool :=
  facts.consumerOrAdhesionContract &&
    (facts.illegibleToReasonablePerson || facts.incomprehensibleToReasonablePerson) &&
    facts.injuryToProtectedPartyResulted &&
    !facts.otherPartyProvedAdequateExplanationOfNatureAndScope

structure Article1437ClauseFacts where
  consumerOrAdhesionContract : Bool
  excessivelyDisadvantagesProtectedParty : Bool
  unreasonablyDisadvantagesProtectedParty : Bool
  departsFromFundamentalObligationsEnoughToChangeContractNature : Bool
  deriving Repr

/-- Abuse under art. 1437 supports nullity or reduction of the resulting obligation. -/
def Article1437ClauseFacts.isAbusive (facts : Article1437ClauseFacts) : Bool :=
  facts.consumerOrAdhesionContract &&
    ((facts.excessivelyDisadvantagesProtectedParty &&
      facts.unreasonablyDisadvantagesProtectedParty) ||
      facts.departsFromFundamentalObligationsEnoughToChangeContractNature)

inductive Article1438ClauseStatus where
  | null
  | withoutEffect
  | deemedUnwritten
  | other
  deriving Repr, DecidableEq

inductive Article1438SeverabilityEffect where
  | seversAffectedClause
  | indivisibleWholeException
  | ruleNotTriggered
  deriving Repr, DecidableEq

/-- The severability rule does not decide the validity of the remainder on other grounds. -/
def article1438SeverabilityEffect (status : Article1438ClauseStatus)
    (contractApparentAsIndivisibleWhole : Bool) : Article1438SeverabilityEffect :=
  match status with
  | .other => .ruleNotTriggered
  | .null | .withoutEffect | .deemedUnwritten =>
    if contractApparentAsIndivisibleWhole then .indivisibleWholeException
    else .seversAffectedClause

/-- Applies to resolution, resiliation, modification or revocation of the contract. -/
def article1439HasRecognizedBasis (groundRecognizedByLaw partiesAgreed : Bool) : Bool :=
  groundRecognizedByLaw || partiesAgreed

/-- Art. 1440 confines contractual effects to the parties unless the law provides otherwise. -/
def article1440CanAffect (personIsContractingParty lawProvidesEffectForThirdPerson : Bool) :
    Bool :=
  personIsContractingParty || lawProvidesEffectForThirdPerson

theorem article1440_thirdPerson_iff (lawProvidesEffect : Bool) :
    article1440CanAffect false lawProvidesEffect = true ↔ lawProvidesEffect = true := by
  simp [article1440CanAffect]

end QuebecLaw.Obligations
