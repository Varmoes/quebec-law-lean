namespace QuebecLaw.Obligations

structure Article1371ObligationFacts where
  personsBetweenWhomObligationExists : Bool
  hasPrestationAsObject : Bool
  arisesFromJuridicalAct : Bool
  hasJustifyingCause : Bool
  deriving Repr

def Article1371ObligationFacts.meetsEssentials (facts : Article1371ObligationFacts) : Bool :=
  facts.personsBetweenWhomObligationExists && facts.hasPrestationAsObject &&
    (!facts.arisesFromJuridicalAct || facts.hasJustifyingCause)

theorem Article1371ObligationFacts.meetsEssentials_iff (facts : Article1371ObligationFacts) :
    facts.meetsEssentials = true ↔
      facts.personsBetweenWhomObligationExists = true ∧ facts.hasPrestationAsObject = true ∧
        (facts.arisesFromJuridicalAct = false ∨ facts.hasJustifyingCause = true) := by
  simp [meetsEssentials, and_assoc]

inductive Article1372Source where
  | contract
  | otherActOrFact (lawAttachesObligationEffects : Bool)
  deriving Repr, DecidableEq

inductive Article1372Modality where
  | pureAndSimple
  | subjectToModalities
  deriving Repr, DecidableEq

structure Article1372ObligationOrigin where
  source : Article1372Source
  modality : Article1372Modality
  deriving Repr

/-- Both modalities are available. The test concerns the classified source. -/
def Article1372ObligationOrigin.hasRecognizedSource (origin : Article1372ObligationOrigin) :
    Bool :=
  match origin.source with
  | .contract => true
  | .otherActOrFact lawAttachesEffects => lawAttachesEffects

inductive Article1373PrestationKind where
  | doingSomething
  | refrainingFromDoingSomething
  deriving Repr, DecidableEq

structure Article1373PrestationFacts where
  kind : Article1373PrestationKind
  possible : Bool
  determinateOrDeterminable : Bool
  forbiddenByLaw : Bool
  contraryToPublicOrder : Bool
  deriving Repr

/-- Checks the object upon classification of the prestation owed to the creditor. -/
def Article1373PrestationFacts.meetsRequirements (facts : Article1373PrestationFacts) : Bool :=
  facts.possible && facts.determinateOrDeterminable &&
    !facts.forbiddenByLaw && !facts.contraryToPublicOrder

theorem Article1373PrestationFacts.meetsRequirements_iff (facts : Article1373PrestationFacts) :
    facts.meetsRequirements = true ↔ facts.possible = true ∧
      facts.determinateOrDeterminable = true ∧ facts.forbiddenByLaw = false ∧
        facts.contraryToPublicOrder = false := by
  simp [meetsRequirements, and_assoc]

inductive Article1374PropertyTime where
  | existing
  | future
  deriving Repr, DecidableEq

structure Article1374PropertyFacts where
  time : Article1374PropertyTime
  kindDeterminate : Bool
  quantityDeterminable : Bool
  deriving Repr

/-- Existing and future property are subject to the same kind and quantity rule. -/
def Article1374PropertyFacts.meetsRule (facts : Article1374PropertyFacts) : Bool :=
  facts.kindDeterminate && facts.quantityDeterminable

inductive Article1375ObligationPhase where
  | creation
  | performance
  | extinction
  deriving Repr, DecidableEq

/-- Good faith is required at each of the three classified phases. -/
def article1375MeetsGoodFaithDuty (_phase : Article1375ObligationPhase)
    (conductInGoodFaith : Bool) : Bool :=
  conductInGoodFaith

inductive Article1376PublicParty where
  | state
  | stateBody
  | otherPublicLegalPerson
  deriving Repr, DecidableEq

inductive Article1376Scope where
  | obligationsBookApplies
  | obligationsBookAppliesSubjectToOtherRules
  deriving Repr, DecidableEq

/--
The Book applies to the classified public party. The caller supplies the
existence of other rules applicable to that party.
-/
def article1376Scope (_party : Article1376PublicParty)
    (otherRulesApply : Bool) : Article1376Scope :=
  if otherRulesApply then .obligationsBookAppliesSubjectToOtherRules
  else .obligationsBookApplies

inductive Article1377RuleRelation where
  | generalRulesApply
  | titleTwoRuleComplementsGeneralRules
  | titleTwoRuleDepartsFromGeneralRules
  deriving Repr, DecidableEq

/--
The general rules apply to all contracts. For the particular issue, the
relation of a specific Title Two rule to those rules is supplied.
-/
def article1377RuleRelation (specialTitleTwoRuleDeparts : Option Bool) :
    Article1377RuleRelation :=
  match specialTitleTwoRuleDeparts with
  | none => .generalRulesApply
  | some false => .titleTwoRuleComplementsGeneralRules
  | some true => .titleTwoRuleDepartsFromGeneralRules

structure Article1378ContractFacts where
  agreementOfWills : Bool
  personsUndertakePrestationTowardOtherPersons : Bool
  deriving Repr

def Article1378ContractFacts.meetsContractDefinition (facts : Article1378ContractFacts) : Bool :=
  facts.agreementOfWills && facts.personsUndertakePrestationTowardOtherPersons

inductive Article1379ContractType where
  | adhesion
  | mutualAgreement
  deriving Repr, DecidableEq

/--
The essential stipulations are assessed for both their origin and whether
they could be freely negotiated.
-/
def article1379ContractType (essentialStipulationsImposedOrDrawnUpForOneParty
    essentialStipulationsFreelyNegotiable : Bool) : Article1379ContractType :=
  if essentialStipulationsImposedOrDrawnUpForOneParty &&
      !essentialStipulationsFreelyNegotiable then .adhesion
  else .mutualAgreement

theorem article1379_adhesion_iff (oneParty negotiable : Bool) :
    article1379ContractType oneParty negotiable = .adhesion ↔
      oneParty = true ∧ negotiable = false := by
  cases oneParty <;> cases negotiable <;> decide

inductive Article1380Undertakings where
  | reciprocal (obligationsCorrelative : Bool)
  | onePartyObligatedOtherNotObligated
  | notClassified
  deriving Repr, DecidableEq

inductive Article1380ContractType where
  | synallagmatic
  | unilateral
  deriving Repr, DecidableEq

/-- The classification requires correlative reciprocal obligations for a bilateral contract. -/
def article1380ContractType (undertakings : Article1380Undertakings) :
    Option Article1380ContractType :=
  match undertakings with
  | .reciprocal true => some .synallagmatic
  | .onePartyObligatedOtherNotObligated => some .unilateral
  | .reciprocal false | .notClassified => none

end QuebecLaw.Obligations
