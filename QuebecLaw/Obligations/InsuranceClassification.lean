namespace QuebecLaw.Obligations

inductive NonMarineInsuranceKind where
  | persons
  | damage
  deriving Repr, DecidableEq

/-- Division in article 2389 and subdivision in article 2391. -/
inductive CivilCodeInsuranceKind where
  | marine
  | nonMarine (kind : NonMarineInsuranceKind)
  deriving Repr, DecidableEq

structure InsuranceContractClassificationFacts where
  premiumOrAssessment : Bool
  insurerUndertakesPaymentToClientOrThirdPerson : Bool
  paymentConditionalOnCoveredRisk : Bool
  deriving Repr

def InsuranceContractClassificationFacts.article2389MeetsDefinition
    (facts : InsuranceContractClassificationFacts) : Bool :=
  facts.premiumOrAssessment && facts.insurerUndertakesPaymentToClientOrThirdPerson &&
    facts.paymentConditionalOnCoveredRisk

def article2390MarineInsuranceObject (indemnifiesInsuredForLossIncidentToMarineAdventure : Bool) :
    Bool :=
  indemnifiesInsuredForLossIncidentToMarineAdventure

inductive PersonsInsuranceSubject where
  | life
  | physicalIntegrity
  | health
  deriving Repr, DecidableEq

inductive PersonsInsuranceKind where
  | individual
  | group
  deriving Repr, DecidableEq

inductive GroupInsurancePerson where
  | specifiedGroupParticipant
  | familyMemberOrDependant (coveredByMasterPolicy : Bool)
  | other
  deriving Repr, DecidableEq

def article2392GroupPersonCovered (hasMasterPolicy : Bool) (person : GroupInsurancePerson) :
    Bool :=
  hasMasterPolicy &&
    match person with
    | .specifiedGroupParticipant => true
    | .familyMemberOrDependant covered => covered
    | .other => false

inductive LifeInsurancePaymentTrigger where
  | death
  | survivesSpecifiedPeriod
  | eventRelatedToInsuredExistence
  deriving Repr, DecidableEq

/-- Identifies guarantee types in article 2393. Lifetime triggers depend on the actual guarantee. -/
def article2393AgreedAmountGuaranteed : LifeInsurancePaymentTrigger → Bool → Bool
  | .death, _ => true
  | .survivesSpecifiedPeriod, lifetimeTriggerGuaranteed
  | .eventRelatedToInsuredExistence, lifetimeTriggerGuaranteed => lifetimeTriggerGuaranteed

inductive InsuranceAnnuityKind where
  | life
  | fixedTerm
  | other
  deriving Repr, DecidableEq

inductive InsuranceAnnuityTreatment where
  | noAssimilationEstablished
  | lifeInsuranceAndAnnuityRulesWithInsuranceUnseizabilityPriority
  deriving Repr, DecidableEq

def article2393AnnuityTreatment (providedByInsurer : Bool) (kind : InsuranceAnnuityKind) :
    InsuranceAnnuityTreatment :=
  if providedByInsurer && kind != .other then
    .lifeInsuranceAndAnnuityRulesWithInsuranceUnseizabilityPriority
  else
    .noAssimilationEstablished

inductive PersonsInsurancePrincipalContract where
  | life
  | accidentOrSickness
  deriving Repr, DecidableEq

inductive PersonsInsuranceAccessoryClause where
  | life
  | accidentOrSickness
  | other
  deriving Repr, DecidableEq

def article2394RulesForAccessory : PersonsInsurancePrincipalContract →
    PersonsInsuranceAccessoryClause → Option PersonsInsurancePrincipalContract
  | .life, .accidentOrSickness => some .life
  | .accidentOrSickness, .life => some .accidentOrSickness
  | _, _ => none

def article2395DamageInsuranceObject
    (protectsInsuredFromConsequencesOfEventPotentiallyHarmingPatrimony : Bool) : Bool :=
  protectsInsuredFromConsequencesOfEventPotentiallyHarmingPatrimony

inductive DamageInsuranceObject where
  | indemnityForMaterialLoss
  /-- Reparation owed for injury caused to another by an injurious act or omission. -/
  | protectionFromPecuniaryConsequencesOfReparationToAnother
  deriving Repr, DecidableEq

inductive DamageInsuranceKind where
  | property
  | liability
  deriving Repr, DecidableEq

def article2396DamageInsuranceKind : DamageInsuranceObject → DamageInsuranceKind
  | .indemnityForMaterialLoss => .property
  | .protectionFromPecuniaryConsequencesOfReparationToAnother => .liability

inductive ReinsuranceContractRole where
  | insurer
  | reinsurer
  | other
  deriving Repr, DecidableEq

def article2397ReinsuranceContractHasEffectFor (role : ReinsuranceContractRole) : Bool :=
  role != .other

end QuebecLaw.Obligations
