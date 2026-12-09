namespace QuebecLaw.Obligations

structure Article2130MandateFacts where
  contractExists : Bool
  mandatorConferredPowerToRepresentInJuridicalActWithThirdPerson : Bool
  mandataryAcceptedAndUndertakesToExercisePower : Bool
  deriving Repr

def Article2130MandateFacts.meetsMandateDefinition (facts : Article2130MandateFacts) : Bool :=
  facts.contractExists && facts.mandatorConferredPowerToRepresentInJuridicalActWithThirdPerson &&
    facts.mandataryAcceptedAndUndertakesToExercisePower

inductive Article2130PowerOfAttorneyObject where
  | representationPower
  | writingEvidencingRepresentationPower
  | other
  deriving Repr, DecidableEq

def Article2130PowerOfAttorneyObject.bearsDesignation (object : Article2130PowerOfAttorneyObject) :
    Bool :=
  match object with
  | .representationPower | .writingEvidencingRepresentationPower => true
  | .other => false

inductive Article2131ProtectionObject where
  | personalProtection
  | administerAllOrPartOfPatrimony
  | moralOrMaterialWellBeing
  | other
  deriving Repr, DecidableEq

/-- Identifies a permitted object in anticipation of incapacity. -/
def article2131ObjectAllowed (anticipatesInabilityToCareForSelfOrAdministerProperty : Bool)
    (object : Article2131ProtectionObject) : Bool :=
  anticipatesInabilityToCareForSelfOrAdministerProperty &&
    match object with
    | .personalProtection | .administerAllOrPartOfPatrimony | .moralOrMaterialWellBeing => true
    | .other => false

inductive Article2132Acceptance where
  | express
  | tacitInferredFromActs
  | tacitInferredFromSilence
  | notEstablished
  deriving Repr, DecidableEq

/-- Acts or silence are sources for a classified inference, not conclusive acceptance by themselves. -/
def Article2132Acceptance.established (acceptance : Article2132Acceptance) : Bool :=
  match acceptance with
  | .express | .tacitInferredFromActs | .tacitInferredFromSilence => true
  | .notEstablished => false

inductive Article2133Presumption where
  | presumedGratuitous
  | presumedOnerous
  | noPresumptionUnderArticle2133
  deriving Repr, DecidableEq

/-- The professional-mandate presumption takes precedence when both facts apply. -/
def article2133Presumption (betweenTwoNaturalPersons professionalMandate : Bool) :
    Article2133Presumption :=
  if professionalMandate then .presumedOnerous
  else if betweenTwoNaturalPersons then .presumedGratuitous
  else .noPresumptionUnderArticle2133

inductive Article2134RemunerationBasis where
  | contract
  | usage
  | law
  | valueOfServicesRendered
  deriving Repr, DecidableEq

/-- Treats remuneration entitlement and the applicable basis as supplied facts. -/
def article2134RemunerationBasis (remunerationOwed : Bool)
    (classifiedBasis : Option Article2134RemunerationBasis) :
    Option Article2134RemunerationBasis :=
  if remunerationOwed then classifiedBasis else none

inductive Article2135MandateScope where
  | particularMatter (actConcernsMatter : Bool)
  | allMandatorsAffairs
  deriving Repr, DecidableEq

structure Article2135PowerFacts where
  scope : Article2135MandateScope
  actOfSimpleAdministration : Bool
  actExpresslyAuthorized : Bool
  actWithinFullAdministrationInProtectionMandate : Bool
  deriving Repr

/--
General terms alone allow simple administration. Other acts require express
authority unless within full administration under a protection mandate.
-/
def Article2135PowerFacts.actWithinPower (facts : Article2135PowerFacts) : Bool :=
  let withinScope := match facts.scope with
    | .particularMatter concernsMatter => concernsMatter
    | .allMandatorsAffairs => true
  withinScope && (facts.actOfSimpleAdministration || facts.actExpresslyAuthorized ||
    facts.actWithinFullAdministrationInProtectionMandate)

structure Article2136PowerFacts where
  powerExpressedForAct : Bool
  powerForActInferableFromMandate : Bool
  actIncidentalToExistingPower : Bool
  actNecessaryToPerformMandate : Bool
  otherApplicableRequirementsForActMet : Bool
  deriving Repr

def Article2136PowerFacts.actWithinPower (facts : Article2136PowerFacts) : Bool :=
  facts.otherApplicableRequirementsForActMet &&
    (facts.powerExpressedForAct || facts.powerForActInferableFromMandate ||
      (facts.actIncidentalToExistingPower && facts.actNecessaryToPerformMandate))

theorem Article2136PowerFacts.noPowerEstablishedWithoutApplicableRequirements
    (facts : Article2136PowerFacts) (unmet : facts.otherApplicableRequirementsForActMet = false) :
    facts.actWithinPower = false := by
  simp [actWithinPower, unmet]

/-- Article 2137 dispenses with express mention, while the granted power remains a prerequisite. -/
def article2137ExpressMentionUnnecessary (powerGrantedForAct actWithinProfessionOrDuties
    powerInferableFromNatureOfProfessionOrDuties : Bool) : Bool :=
  powerGrantedForAct && actWithinProfessionOrDuties &&
    powerInferableFromNatureOfProfessionOrDuties

end QuebecLaw.Obligations
