namespace QuebecLaw.Family

inductive AdoptionRecordRequester where
  | adoptee (age : Nat) (requisiteApproval : Bool)
  | descendant (age : Nat) (firstDegree adopteeDeceased : Bool)
  | parentOfOrigin (adopteeOfFullAge : Bool)

inductive AdoptionRecordKind where
  | adopteesOriginalName
  | parentOfOriginName
  | parentOfOriginContact
  | originalBirthActOrAdoptionJudgmentCopy
  | adopteesGivenName
  | adopteeContact

/-- Articles 583 and 583.0.1. Scope is checked apart from disclosure restrictions. -/
def AdoptionRecordRequester.inScope
    (requester : AdoptionRecordRequester) (kind : AdoptionRecordKind) : Bool :=
  match requester, kind with
  | .parentOfOrigin fullAge, .adopteesGivenName
  | .parentOfOrigin fullAge, .adopteeContact => fullAge
  | .parentOfOrigin _, _ | _, .adopteesGivenName | _, .adopteeContact => false
  | .adoptee age approval, _ => decide (14 ≤ age) || approval
  | .descendant age firstDegree deceased, _ => decide (14 ≤ age) && firstDegree && deceased

inductive AdoptionContactRestriction where
  | unrestricted
  | barred
  | conditioned
  deriving DecidableEq

inductive AdoptionRecordDisclosure where
  | unavailable
  | disclose
  | discloseNameSubjectToContactTerms
  | copyWithContactDetailsRedacted
  deriving DecidableEq

structure AdoptionRecordDisclosureFacts where
  requester : AdoptionRecordRequester
  responsibleAuthorityAndApplicableRequirementsMet : Bool
  effectiveIdentityVeto : Bool
  originalNameWouldRevealProtectedParent : Bool
  contactRestriction : AdoptionContactRestriction

/-- Articles 583, 583.1 and 583.2. The veto inputs refer to the person concerned.
    Document copies remain subject to applicable regulatory and confidentiality requirements. -/
def AdoptionRecordDisclosureFacts.disposition
    (facts : AdoptionRecordDisclosureFacts) (kind : AdoptionRecordKind) :
    AdoptionRecordDisclosure :=
  if !(facts.requester.inScope kind && facts.responsibleAuthorityAndApplicableRequirementsMet) then
    .unavailable
  else
    let conditionalName :=
      if facts.contactRestriction == .unrestricted then AdoptionRecordDisclosure.disclose
      else .discloseNameSubjectToContactTerms
    match kind with
    | .adopteesOriginalName =>
      if facts.effectiveIdentityVeto && facts.originalNameWouldRevealProtectedParent then
        .unavailable
      else conditionalName
    | .parentOfOriginName | .adopteesGivenName =>
      if facts.effectiveIdentityVeto then .unavailable else conditionalName
    | .parentOfOriginContact | .adopteeContact =>
      if facts.effectiveIdentityVeto || facts.contactRestriction == .barred then .unavailable
      else .disclose
    | .originalBirthActOrAdoptionJudgmentCopy =>
      if facts.contactRestriction == .barred then .copyWithContactDetailsRedacted else .disclose

def authorityProtectedFromIdentificationErrorLiability
    (authorityDisclosedParentInformation filiationEnteredInOriginalAct
      identificationErrorNotAttributableToAuthority : Bool) : Bool :=
  authorityDisclosedParentInformation && !filiationEnteredInOriginalAct &&
    identificationErrorNotAttributableToAuthority

def adoptionContactTermBreachEngagesLiabilityAndMayLeadToPunitiveDamages
    (adopteeOrParentObtainedConditionalInformation violatedCondition : Bool) : Bool :=
  adopteeOrParentObtainedConditionalInformation && violatedCondition

/-- Article 583.4. Elapsed days are counted from birth. -/
def parentMayRegisterPostBirthIdentityVeto (daysAfterBirth : Nat) : Bool :=
  decide (daysAfterBirth ≤ 30)

def postBirthIdentityVetoAndReciprocalProtectionInForce
    (vetoRegisteredWithinPeriod withdrawn adopteeReachedEighteen : Bool) : Bool :=
  vetoRegisteredWithinPeriod && !withdrawn && !adopteeReachedEighteen

def parentMustBeInformedOfFirstRequestToReviewPostBirthVeto
    (firstRequest registeredPostBirthIdentityVeto : Bool) : Bool :=
  firstRequest && registeredPostBirthIdentityVeto

/-- Article 583.5. -/
def adopteeIdentityProtectedByLawForEarlierAdoption
    (adoptionBeforeJune16_2018 wishesAlreadyExpressedToAuthority : Bool) : Bool :=
  adoptionBeforeJune16_2018 && !wishesAlreadyExpressedToAuthority

inductive AdoptionContactPreferenceActor where
  | adoptee
  | parentOfOrigin
  | other

inductive AdoptionContactPreferenceTarget where
  | otherOfAdopteeAndParent
  | adopteesFirstDegreeDescendant

/-- Article 583.6. A valid preference may bar contact or set conditions. -/
def mayRegisterAdoptionContactPreference
    (actor : AdoptionContactPreferenceActor) (target : AdoptionContactPreferenceTarget)
    (identityAlreadyDisclosed : Bool) : Bool :=
  !identityAlreadyDisclosed && match actor, target with
    | .adoptee, .otherOfAdopteeAndParent | .parentOfOrigin, _ => true
    | _, _ => false

/-- Article 583.7. Notice covers the person sought and a parent identifiably linked by the
    adoptee's original name. -/
def mustOfferAdoptionContactVetoChoiceBeforeDisclosure
    (identityWouldBeDisclosedDirectlyOrThroughOriginalName : Bool) : Bool :=
  identityWouldBeDisclosedDirectlyOrThroughOriginalName

def adoptionIdentityDisclosureCreatesContactVeto
    (identityDisclosed personUntraceable unableToExpressWill : Bool) : Bool :=
  identityDisclosed && (personUntraceable || unableToExpressWill)

/-- Article 583.8. -/
def mustNotifyBeneficiaryAndOfferChoiceOnFirstRequest
    (automaticVeto firstRequest : Bool) : Bool :=
  automaticVeto && firstRequest

def automaticAdoptionVetoMaintainedForUnavailablePerson
    (automaticVeto personUntraceable unableToExpressWill : Bool) : Bool :=
  automaticVeto && (personUntraceable || unableToExpressWill)

def mustOfferChoiceWhenAutomaticVetoBeneficiaryAvailable
    (automaticVeto foundOrRegainedCapacity : Bool) : Bool :=
  automaticVeto && foundOrRegainedCapacity

/-- Article 583.9. Other grounds of expiry are checked separately. -/
def adoptionVetoMayBeWithdrawnAtAnyTime : Bool := true

def identityVetoCeasesOnFirstDeathAnniversary (firstDeathAnniversaryReached : Bool) : Bool :=
  firstDeathAnniversaryReached

inductive AdoptionOriginRelative where
  | sibling (age : Nat) (requisiteApproval : Bool)
  | grandparent

/-- Article 583.10. An adult sibling's own adoption status does not affect this rule. -/
def adopteeMayObtainOriginRelativeName
    (adopteeAge : Nat) (requisiteApproval parentIdentityVeto : Bool)
    (relative : AdoptionOriginRelative) : Bool :=
  (decide (14 ≤ adopteeAge) || requisiteApproval) && !parentIdentityVeto &&
    match relative with
    | .sibling age _ => decide (18 ≤ age)
    | .grandparent => true

def adopteeMayObtainOriginRelativeContact
    (mayObtainName relativeConsents : Bool) : Bool :=
  mayObtainName && relativeConsents

def originRelativeMayObtainAdopteeNameAndContact
    (relative : AdoptionOriginRelative) (adopteeOfFullAge adopteeConsents : Bool) : Bool :=
  adopteeOfFullAge && adopteeConsents && match relative with
    | .sibling age approval => decide (14 ≤ age) || approval
    | .grandparent => true

/-- Article 583.11. -/
def adopterMustExplainAdoptionIdentityDisclosureAndContactRules : Bool := true

/-- Article 583.12. The ordinary route applies to the parent identity and entitled records
    when the child's State of origin has no different rules. -/
def ordinaryAdoptionParentIdentityAndDocumentRulesApply
    (childDomiciledOutsideQuebec stateProvidesDifferentRules : Bool) : Bool :=
  childDomiciledOutsideQuebec && !stateProvidesDifferentRules

inductive ForeignAdoptionDisclosureRule where
  | consentRequired
  | permitsWithoutConsent
  | barsDisclosure

def foreignAdoptionConsentRulePermitsOtherIdentityOrContact
    (law : ForeignAdoptionDisclosureRule) (personConsents : Bool) : Bool :=
  match law with
  | .consentRequired => personConsents
  | .permitsWithoutConsent => true
  | .barsDisclosure => false

/-- Article 584. Health grounds and necessity are physician determinations supplied as facts. -/
def physicianMayObtainAdoptionMedicalInformation
    (healthOfCoveredPersonWarrantsRequest requestedInformationNecessary anonymityPreserved
      informationSubjectsConsent courtAuthorization : Bool) : Bool :=
  healthOfCoveredPersonWarrantsRequest && requestedInformationNecessary && anonymityPreserved &&
    (informationSubjectsConsent || courtAuthorization)

/-- Article 584.1. Consent or a judicial declaration extends this division even before adoption. -/
def adoptionDisclosureDivisionExtendsToEligibleChildAndParents
    (eligibleByConsent eligibleByJudicialDeclaration : Bool) : Bool :=
  eligibleByConsent || eligibleByJudicialDeclaration

end QuebecLaw.Family
