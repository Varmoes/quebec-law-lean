namespace QuebecLaw.Family

structure QuebecSurrogacyInformationFacts where
  meetingsBeforePregnancy : Bool
  birthPersonAndProjectPartyMeetingsHeldSeparately : Bool
  qualifiedProfessionalFromDesignatedOrder : Bool
  psychosocialAndEthicalInformationProvided : Bool
  signedAttendanceAttestationGivenToEachAttendee : Bool
  applicableMeetingStandardsMet : Bool
  deriving Repr

def QuebecSurrogacyInformationFacts.article541_11RequirementsMet
    (facts : QuebecSurrogacyInformationFacts) : Bool :=
  facts.meetingsBeforePregnancy && facts.birthPersonAndProjectPartyMeetingsHeldSeparately &&
    facts.qualifiedProfessionalFromDesignatedOrder && facts.psychosocialAndEthicalInformationProvided &&
    facts.signedAttendanceAttestationGivenToEachAttendee && facts.applicableMeetingStandardsMet

structure QuebecSurrogacyNotarialAgreementFacts where
  followsInformationMeeting : Bool
  notarialActEnMinute : Bool
  frenchVersionDrawnUp : Bool
  onlyNonFrenchVersionToBind : Bool
  partiesExpresslyChoseAfterExaminingFrenchVersion : Bool
  notaryObtainedAllAttestationsAndMadeMention : Bool
  deriving Repr

def QuebecSurrogacyNotarialAgreementFacts.article541_12RequirementsMet
    (facts : QuebecSurrogacyNotarialAgreementFacts) : Bool :=
  facts.followsInformationMeeting && facts.notarialActEnMinute && facts.frenchVersionDrawnUp &&
    (!facts.onlyNonFrenchVersionToBind || facts.partiesExpresslyChoseAfterExaminingFrenchVersion) &&
    facts.notaryObtainedAllAttestationsAndMadeMention

structure QuebecSurrogacyAgreementContentFacts where
  eligibleExpensesAndIncomeCompensationStatusStated : Bool
  trustDepositProvidedFor : Bool
  regulatoryDepositExemptionApplies : Bool
  prescribedProfileInformationIncluded : Bool
  otherApplicableContentAndDepositStandardsMet : Bool
  deriving Repr

def QuebecSurrogacyAgreementContentFacts.article541_13RequirementsMet
    (facts : QuebecSurrogacyAgreementContentFacts) : Bool :=
  facts.eligibleExpensesAndIncomeCompensationStatusStated &&
    (facts.trustDepositProvidedFor || facts.regulatoryDepositExemptionApplies) &&
    facts.prescribedProfileInformationIncluded && facts.otherApplicableContentAndDepositStandardsMet

inductive QuebecSurrogacyEntrustmentRecipient where
  | parentalProjectPersonOrSpouses
  | directorOfYouthProtection
  deriving Repr, DecidableEq

/-- Models the statutory entrustment routes after birth. An objection blocks the route
to the parental-project person or spouses. -/
def article541_14EntrustmentRecipient (childBorn projectPersonOrSpousesDeceasedOrUnableToAct
    givingBirthPersonObjects : Bool) : Option QuebecSurrogacyEntrustmentRecipient :=
  if !childBorn then none
  else if projectPersonOrSpousesDeceasedOrUnableToAct then some .directorOfYouthProtection
  else if givingBirthPersonObjects then none
  else some .parentalProjectPersonOrSpouses

/-- Entrustment itself effects delegation of parental authority and tutorship. -/
def article541_14LegalDelegation
    (entrustedTo : Option QuebecSurrogacyEntrustmentRecipient) :
    Option QuebecSurrogacyEntrustmentRecipient :=
  entrustedTo

inductive QuebecSurrogacyDelegationRecord where
  | notRecordedInWriting
  | notarialActEnMinute
  | privateWriting (twoDisinterestedWitnesses authorAndWitnessesSigned statedDateAndPlace : Bool)
  | otherWriting
  deriving Repr, DecidableEq

def article541_14DelegationRecordMeetsForm : QuebecSurrogacyDelegationRecord → Bool
  | .notRecordedInWriting | .notarialActEnMinute => true
  | .privateWriting qualifiedWitnesses signed datedAndLocated =>
      qualifiedWitnesses && signed && datedAndLocated
  | .otherWriting => false

/-- Uses elapsed days from the child's birth. -/
def article541_15ConsentWithinWindow (daysElapsed : Nat) : Bool :=
  decide (7 ≤ daysElapsed ∧ daysElapsed ≤ 30)

inductive QuebecSurrogacyFiliationRoute where
  | exclusivelyParentalProjectPartiesFromBirth
  | exclusivelyParentalProjectParties
  | acknowledgementOrBloodWithoutSpousalPresumptionOrThirdPersonProviderFiliation
  | noRouteEstablishedUnderThisRule
  deriving Repr, DecidableEq

def article541_16FiliationRoute (conditionsForLegalEstablishmentMet : Bool) :
    QuebecSurrogacyFiliationRoute :=
  if conditionsForLegalEstablishmentMet then .exclusivelyParentalProjectPartiesFromBirth
  else .noRouteEstablishedUnderThisRule

def article541_17FiliationRoute
    (givingBirthPersonDisappearedWithChildBeforeExpressingWill refusedRequiredFiliationChange :
      Bool) : QuebecSurrogacyFiliationRoute :=
  if givingBirthPersonDisappearedWithChildBeforeExpressingWill || refusedRequiredFiliationChange then
    .acknowledgementOrBloodWithoutSpousalPresumptionOrThirdPersonProviderFiliation
  else .noRouteEstablishedUnderThisRule

inductive QuebecSurrogacyPresumedConsentEvent where
  | deathBeforeExpressingWill
  | incapacityBeforeExpressingWill (certifiedByDesignatedOrderMember : Bool)
  | other
  deriving Repr, DecidableEq

def article541_18ConsentDeemed (event : QuebecSurrogacyPresumedConsentEvent)
    (daysElapsedSinceBirth : Nat) : Bool :=
  decide (30 ≤ daysElapsedSinceBirth) &&
    match event with
    | .deathBeforeExpressingWill => true
    | .incapacityBeforeExpressingWill certified => certified
    | .other => false

def article541_18FiliationRoute (event : QuebecSurrogacyPresumedConsentEvent)
    (daysElapsedSinceBirth : Nat) : QuebecSurrogacyFiliationRoute :=
  if article541_18ConsentDeemed event daysElapsedSinceBirth then
    .exclusivelyParentalProjectPartiesFromBirth
  else .noRouteEstablishedUnderThisRule

/-- The qualifying certification may be shared with the parental-project party or spouses. -/
def article541_18CertificationDisclosurePermitted
    (qualifyingCertification recipientIsParentalProjectPersonOrSpouses : Bool) : Bool :=
  qualifyingCertification && recipientIsParentalProjectPersonOrSpouses

def article541_19FiliationRoute (anyParentalProjectPartyDiedCouldNotActOrDisappeared
    givingBirthPersonConsented : Bool) : QuebecSurrogacyFiliationRoute :=
  if anyParentalProjectPartyDiedCouldNotActOrDisappeared && givingBirthPersonConsented then
    .exclusivelyParentalProjectParties
  else .noRouteEstablishedUnderThisRule

/-- The exclusive-filiation branches of articles 541.16, 541.18 and 541.19
require a birth declaration to the registrar under the Code's rules. -/
def QuebecSurrogacyFiliationRoute.isExclusiveFiliationRouteWithExpressBirthDeclaration :
    QuebecSurrogacyFiliationRoute → Bool
  | .exclusivelyParentalProjectPartiesFromBirth | .exclusivelyParentalProjectParties => true
  | _ => false

end QuebecLaw.Family
