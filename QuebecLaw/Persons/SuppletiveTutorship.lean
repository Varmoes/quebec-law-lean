namespace QuebecLaw.Persons

inductive Article199_1Relationship where
  | spouseOfParent
  | ascendantOfChild
  | collateralRelativeOfChild (degree : Nat)
  | spouseOfAscendant
  | spouseOfCollateralRelative (degree : Nat)
  | memberOfChildsFosterFamily
  | other
  deriving Repr, DecidableEq

def Article199_1Relationship.eligible : Article199_1Relationship → Bool
  | .spouseOfParent | .ascendantOfChild | .spouseOfAscendant | .memberOfChildsFosterFamily => true
  | .collateralRelativeOfChild degree | .spouseOfCollateralRelative degree => decide (degree ≤ 3)
  | .other => false

def article199_1ParentMayDesignate (minorChild parentUnableToFullyAssumeOffices
    disengagementTowardChild : Bool) (relationship : Article199_1Relationship) : Bool :=
  minorChild && (parentUnableToFullyAssumeOffices || disengagementTowardChild) &&
    relationship.eligible

inductive Article199_2Applicant where
  | parent
  | prospectiveTutor (parentsPreventedFromExpressingWishes hasActualOrLegalCustody : Bool)
    (relationship : Article199_1Relationship)
  | other
  deriving Repr, DecidableEq

def article199_2ApplicationRoute : Article199_2Applicant → Bool
  | .parent => true
  | .prospectiveTutor prevented hasCustody relationship =>
      prevented && hasCustody && relationship.eligible
  | .other => false

def article199_2DesignationAuthorized (applicant : Article199_2Applicant)
    (courtAuthorized : Bool) : Bool :=
  article199_2ApplicationRoute applicant && courtAuthorized

inductive Article199_3ParentConsent where
  | obtained
  | unableToObtain
  | refused (justifiedByChildsInterest : Bool)
  deriving Repr, DecidableEq

inductive Article199_3ConsentEffect where
  | authorizationOnConsent
  | discretionaryAuthorization
  | barredByJustifiedRefusal
  deriving Repr, DecidableEq

def article199_3EffectOfConsent : Article199_3ParentConsent → Article199_3ConsentEffect
  | .obtained => .authorizationOnConsent
  | .unableToObtain | .refused false => .discretionaryAuthorization
  | .refused true => .barredByJustifiedRefusal

inductive Article199_4ChildResponse where
  | consents
  | unableToExpressWill
  | refuses
  | otherAbsenceOfConsent
  deriving Repr, DecidableEq

def article199_4ChildConsentCondition (age : Nat) (response : Article199_4ChildResponse)
    (courtOverridesRefusal : Bool) : Bool :=
  decide (age < 10) ||
    match response with
    | .consents | .unableToExpressWill => true
    | .refuses => decide (age < 14) && courtOverridesRefusal
    | .otherAbsenceOfConsent => false

inductive Article199_5ContestedMatter where
  | delegation
  | sharing
  | designation
  deriving Repr, DecidableEq

def article199_5MayContest (_matter : Article199_5ContestedMatter) (interestedPerson : Bool) :
    Bool :=
  interestedPerson

def article199_5ParentalSubstitutionCondition (originalTutorDesignatedByParents
    parentConsentToSubstitution parentsPreventedFromExpressingWill : Bool) : Bool :=
  !originalTutorDesignatedByParents || parentConsentToSubstitution ||
    parentsPreventedFromExpressingWill

def article199_6ParentsOfficesSuspended (suppletiveTutorDesignated
    particularParentUnableToFullyAssumeOffices : Bool) : Bool :=
  suppletiveTutorDesignated && particularParentUnableToFullyAssumeOffices

inductive Article199_7ProvisionKind where
  | ordinaryTutorshipOrParentalAuthority
  | dativeTutorAppointment
  | deprivationOfParentalAuthority
  | unrelated
  deriving Repr, DecidableEq

def article199_7ExtendsWithNecessaryModifications (kind : Article199_7ProvisionKind)
    (appliesToParent : Bool) : Bool :=
  match kind with
  | .ordinaryTutorshipOrParentalAuthority => appliesToParent
  | _ => false

inductive Article199_8ReinstatementApplicant where
  | parent
  | tutor
  | child (age : Nat)
  | other
  deriving Repr, DecidableEq

def article199_8CourtMayReinstate (applicant : Article199_8ReinstatementApplicant)
    (newFactsArise : Bool) : Bool :=
  newFactsArise &&
    match applicant with
    | .parent | .tutor => true
    | .child age => decide (10 ≤ age)
    | .other => false

def article199_9OfficeCeases (dativeTutorshipRulesBeginToApply chapterExceptionApplies : Bool) :
    Bool :=
  dativeTutorshipRulesBeginToApply && !chapterExceptionApplies

def article199_9TutorMayApplyForRelief (noticeToOneOrBothParents : Bool) (childAge : Nat)
    (noticeToChild : Bool) : Bool :=
  noticeToOneOrBothParents && (decide (childAge < 10) || noticeToChild)

def article199_10CustomMaySubstitute (quebecIndigenousCustom consistentWithChildsInterest
    respectsChildsRights consistentWithConsentOfPersonsConcerned : Bool) : Bool :=
  quebecIndigenousCustom && consistentWithChildsInterest && respectsChildsRights &&
    consistentWithConsentOfPersonsConcerned

inductive Article199_10OrdinaryRule where
  | suspensionUnder199_6
  | extensionUnder199_7
  | otherOrdinaryRuleOfDivision
  deriving Repr, DecidableEq

def article199_10OrdinaryRuleApplies (customSubstituted : Bool)
    (rule : Article199_10OrdinaryRule) : Bool :=
  !customSubstituted || rule != .otherOrdinaryRuleOfDivision

inductive Article199_10AttestationApplicant where
  | child | tutor | other
  deriving Repr, DecidableEq

structure Article199_10AuthorityFacts where
  competentForChildCommunityOrNation : Bool
  competentForTutorCommunityOrNation : Bool
  childAndTutorOfDifferentNations : Bool
  designatedByCommunityOrNation : Bool
  domiciledInQuebec : Bool
  partyToTutorship : Bool
  deriving Repr

def article199_10AuthorityQualified (facts : Article199_10AuthorityFacts) : Bool :=
  facts.designatedByCommunityOrNation && facts.domiciledInQuebec && !facts.partyToTutorship &&
    (facts.competentForChildCommunityOrNation ||
      (!facts.childAndTutorOfDifferentNations && facts.competentForTutorCommunityOrNation))

/-- The authority verifies classified findings about the actual customary
tutorship, including the consents required by that custom. -/
def article199_10CertificateConditions (applicant : Article199_10AttestationApplicant)
    (authority : Article199_10AuthorityFacts)
    (followedCustom requiredConsentsValid childInTutorsCare inChildsInterest : Bool) : Bool :=
  applicant != .other && article199_10AuthorityQualified authority &&
    followedCustom && requiredConsentsValid && childInTutorsCare && inChildsInterest

end QuebecLaw.Persons
