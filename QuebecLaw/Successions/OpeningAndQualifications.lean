namespace QuebecLaw.Successions

def article613OpeningPlace (personDied : Bool) (lastDomicile : Place) : Option Place :=
  if personDied then some lastDomicile else none

inductive SuccessionDevolutionProvision where
  | none
  | testamentaryDisposition
  | giftMortisCausa
  deriving Repr, DecidableEq

inductive SuccessionDevolutionBasis where
  | accordingToLaw
  | accordingToTestamentaryProvision
  deriving Repr, DecidableEq

/-- Applies to the property governed by the classified disposition. -/
def article613DevolutionBasis : SuccessionDevolutionProvision → SuccessionDevolutionBasis
  | .none => .accordingToLaw
  | .testamentaryDisposition | .giftMortisCausa => .accordingToTestamentaryProvision

/-- Assets constitute one succession patrimony regardless of origin or nature. -/
def article614SinglePatrimony (assets : List Asset) : List (List Asset) :=
  [assets]

def article615LettersOfVerificationAvailable
    (personDied leftPropertyOutsideQuebec leftClaimsAgainstPersonsNotResidingInQuebec : Bool) :
    Bool :=
  personDied && (leftPropertyOutsideQuebec || leftClaimsAgainstPersonsNotResidingInQuebec)

inductive DeceasedPersonsSuccessionTreatment where
  | deemedSimultaneousAndEachSuccessionDevolvesToNextCalled
  | noSimultaneityRuleEstablished
  deriving Repr, DecidableEq

def article616SuccessionTreatment (personsDied survivalOrderCannotBeDetermined
    atLeastOneCalledToOthersSuccession : Bool) : DeceasedPersonsSuccessionTreatment :=
  if personsDied && survivalOrderCannotBeDetermined && atLeastOneCalledToOthersSuccession then
    .deemedSimultaneousAndEachSuccessionDevolvesToNextCalled
  else .noSimultaneityRuleEstablished

inductive NaturalPersonSuccessionQualification where
  | existedAtOpening
  | absentee (presumedAliveAtOpening : Bool)
  | conceivedButUnbornAtOpening (laterBornAlive laterBornViable : Bool)
  | substitutionOrTrust (requiredQualitiesWhenProvisionTakesEffect : Bool)
  | other
  deriving Repr, DecidableEq

def article617MayInherit : NaturalPersonSuccessionQualification → Bool
  | .existedAtOpening => true
  | .absentee presumedAlive => presumedAlive
  | .conceivedButUnbornAtOpening alive viable => alive && viable
  | .substitutionOrTrust qualified => qualified
  | .other => false

inductive TestamentaryRecipientQualification where
  | state
  | legalPerson (mayLegallyHoldProperty : Bool)
  | trustee (legacyIntendedForTrust legacyServesTrustObject : Bool)
  | other
  deriving Repr, DecidableEq

def article618MayReceiveByWill : TestamentaryRecipientQualification → Bool
  | .state => true
  | .legalPerson mayHold => mayHold
  | .trustee forTrust servesObject => forTrust || servesObject
  | .other => false

inductive HeirshipCalling where
  | intestateSuccessor
  | universalLegatee
  | legateeByGeneralTitle
  | legateeByParticularTitle
  | other
  deriving Repr, DecidableEq

def article619HeirFromOpening (calling : HeirshipCalling) (accepted : Bool) : Bool :=
  accepted &&
    match calling with
    | .intestateSuccessor | .universalLegatee | .legateeByGeneralTitle => true
    | .legateeByParticularTitle | .other => false

inductive AutomaticSuccessionUnworthinessGround where
  | convictedOfAttemptOnDeceasedsLife
  | deprivedOfParentalAuthority (childExemptedFromSupport concernsThatChildsSuccession : Bool)
  | other
  deriving Repr, DecidableEq

/-- Subject to the exception under article 622. -/
def article620AutomaticGroundMet : AutomaticSuccessionUnworthinessGround → Bool
  | .convictedOfAttemptOnDeceasedsLife => true
  | .deprivedOfParentalAuthority exempt childSuccession => exempt && childSuccession
  | .other => false

inductive JudicialSuccessionUnworthinessGround where
  | illTreatmentOrSeriouslyReprehensibleBehaviourTowardDeceased
  | concealedAlteredOrDestroyedWillInBadFaith
  | hinderedMakingChangingOrRevokingWill
  | other
  deriving Repr, DecidableEq

/-- Identifies a declaration ground, with adjudication and article 622 assessed separately. -/
def article621JudicialGroundMet (ground : JudicialSuccessionUnworthinessGround) : Bool :=
  ground != .other

def article622UnworthinessPrecluded (deceasedKnewGround conferredBenefitDespiteKnowledge
    couldModifyLiberalityButDidNot : Bool) : Bool :=
  deceasedKnewGround && (conferredBenefitDespiteKnowledge || couldModifyLiberalityButDidNot)

def article623SuccessorMayApply (applicantIsSuccessor heirUnworthyByOperationOfLaw
    withinYearAfterOpeningOrKnowledgeOfCause : Bool) : Bool :=
  applicantIsSuccessor && !heirUnworthyByOperationOfLaw && withinYearAfterOpeningOrKnowledgeOfCause

def article624GoodFaithSpouseInherits (marriedOrCivilUnionSpouse actedInGoodFaith
    unionDeclaredNullAfterDeath : Bool) : Bool :=
  marriedOrCivilUnionSpouse && actedInGoodFaith && unionDeclaredNullAfterDeath

end QuebecLaw.Successions
