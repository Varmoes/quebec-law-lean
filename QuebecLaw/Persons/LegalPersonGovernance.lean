namespace QuebecLaw.Persons

inductive LegalPersonGovernanceSource where
  | law
  | constitutingAct
  | bylaws
  | unanimousMembersAgreement (lawAllows : Bool)
  deriving Repr, DecidableEq

def article310GoverningSourceApplies : LegalPersonGovernanceSource → Bool
  | .unanimousMembersAgreement allowed => allowed
  | _ => true

def article310ConstitutingActPrevailsOverBylaws (inconsistent : Bool) : Bool :=
  inconsistent

inductive LegalPersonActingBody where
  | boardOfDirectors
  | generalMeetingOfMembers
  | otherEstablishedOrgan
  | other
  deriving Repr, DecidableEq

def article311ActsThroughOrgan (body : LegalPersonActingBody) : Bool :=
  body != .other

def article312OfficerActsBind (actingSeniorOfficer withinPowersUnderLawConstitutingActOrBylaws :
    Bool) : Bool :=
  actingSeniorOfficer && withinPowersUnderLawConstitutingActOrBylaws

def article313BylawsEstablishContractualRelation
    (relationBetweenLegalPersonAndItsMember : Bool) : Bool :=
  relationBetweenLegalPersonAndItsMember

def article314DefaultPerpetualExistence (lawOrConstitutingActProvidesOtherwise : Bool) : Bool :=
  !lawOrConstitutingActProvidesOtherwise

def article315ContributionBinding (memberPromisedContribution lawProvidesOtherwise : Bool) :
    Bool :=
  memberPromisedContribution && !lawProvidesOtherwise

inductive LegalPersonFraudParticipantRole where
  | founder
  | director
  | otherSeniorOfficer
  | member
  | other
  deriving Repr, DecidableEq

structure LegalPersonFraudFacts where
  role : LegalPersonFraudParticipantRole
  fraudRegardingLegalPerson : Bool
  interestedPersonApplied : Bool
  participatedOrPersonallyProfited : Bool
  legalPersonSufferedInjury : Bool
  deriving Repr

/-- Eligibility for discretionary liability, with any extent fixed by the court. -/
def LegalPersonFraudFacts.article316MayHoldLiable (facts : LegalPersonFraudFacts) : Bool :=
  facts.role != .other && facts.fraudRegardingLegalPerson && facts.interestedPersonApplied &&
    facts.participatedOrPersonallyProfited && facts.legalPersonSufferedInjury

def article317InvocationOfPersonalityBarred (againstPersonInGoodFaith
    invokedToMaskFraudAbuseOrPublicOrderContravention : Bool) : Bool :=
  againstPersonInGoodFaith && invokedToMaskFraudAbuseOrPublicOrderContravention

def article318CourtMayBindAsLegalPerson
    (goodFaithThirdPersonBroughtAction defendantLacksLegalPersonStatus
      defendantActedAsLegalPersonTowardThirdPerson : Bool) : Bool :=
  goodFaithThirdPersonBroughtAction && defendantLacksLegalPersonStatus &&
    defendantActedAsLegalPersonTowardThirdPerson

def article319RatificationAvailable (actPerformedForLegalPersonBeforeConstitution : Bool) :
    Bool :=
  actPerformedForLegalPersonBeforeConstitution

inductive PreconstitutionRatificationEffect where
  | substitutionWithMandataryRightsAndObligations
  | noRatificationEstablished
  deriving Repr, DecidableEq

/-- Substitution occurs without novation. -/
def article319RatificationEffect (qualifyingActRatified : Bool) :
    PreconstitutionRatificationEffect :=
  if qualifyingActRatified then .substitutionWithMandataryRightsAndObligations
  else .noRatificationEstablished

/-- The baseline for preconstitution contracting. Subsequent ratification is governed by article 319. -/
def article320ActorBound (contractedForLegalPersonBeforeConstitution
    contractStipulatesOtherwise
    disclosesPossibleNonconstitutionOrNonassumption : Bool) : Bool :=
  contractedForLegalPersonBeforeConstitution &&
    !(contractStipulatesOtherwise && disclosesPossibleNonconstitutionOrNonassumption)

end QuebecLaw.Persons
