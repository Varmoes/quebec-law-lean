namespace QuebecLaw.Obligations

/-- Assumes the actor is a partner. -/
def article2219PartnerActBinds (thirdPersonInGoodFaith actInPartnershipName
    actInOrdinaryActivities : Bool) : Bool :=
  thirdPersonInGoodFaith && actInPartnershipName && actInOrdinaryActivities

def article2219ContraryStipulationNotOpposable (thirdPersonInGoodFaith : Bool) : Bool :=
  thirdPersonInGoodFaith

/-- Applies to a partner's obligation contracted in the partner's own name. -/
def article2220OwnNameObligationBinds (withinPartnershipActivities
    concernsPropertyForPartnershipUse : Bool) : Bool :=
  withinPartnershipActivities || concernsPropertyForPartnershipUse

inductive Article2220DefenseBasis where
  | defenseAgainstPartner
  | defenseAgainstPartnership
  | wouldNotContractIfKnownPartnerActedForPartnership
  | other
  deriving Repr, DecidableEq

/-- The covered defenses are cumulative, subject to proving their individual predicates. -/
def Article2220DefenseBasis.available (basis : Article2220DefenseBasis) : Bool :=
  basis != .other

inductive Article2221PartnersLiability where
  | joint
  | solidary
  deriving Repr, DecidableEq

def article2221PartnersLiability (obligationForServiceOrOperationOfPartnershipEnterprise : Bool) :
    Article2221PartnersLiability :=
  if obligationForServiceOrOperationOfPartnershipEnterprise then .solidary else .joint

/-- Applies to an action for payment of a partnership obligation against a partner. -/
def article2221MaySuePartner (partnershipPropertyAlreadyDiscussed : Bool) : Bool :=
  partnershipPropertyAlreadyDiscussed

def article2221PartnerPropertyAvailableToPartnershipCreditors (partnershipPropertyAlreadyDiscussed
    partnersOwnCreditorsPaid : Bool) : Bool :=
  partnershipPropertyAlreadyDiscussed && partnersOwnCreditorsPaid

def article2222ApparentPartnerMayBeLiable (nonpartnerGaveReasonToBelievePartner
    goodFaithThirdPersonActedInBelief : Bool) : Bool :=
  nonpartnerGaveReasonToBelievePartner && goodFaithThirdPersonActedInBelief

def article2222PartnershipMayBeLiable (partnershipGaveReasonToBelievePartner
    goodFaithThirdPersonActedInBelief thirdPersonsErrorForeseeable
    partnershipFailedToPreventError : Bool) : Bool :=
  partnershipGaveReasonToBelievePartner && goodFaithThirdPersonActedInBelief &&
    thirdPersonsErrorForeseeable && partnershipFailedToPreventError

inductive Article2223PartnerDisclosure where
  | declared
  | silent
  deriving Repr, DecidableEq

def Article2223PartnerDisclosure.subjectToOrdinaryThirdPersonObligations
    (disclosure : Article2223PartnerDisclosure) : Bool :=
  match disclosure with
  | .declared | .silent => true

/-- The prohibited public offering or issue triggers nullity and partner solidarity. -/
def article2224ProhibitedOfferingOrIssue (publicOfferingOfSecurities
    issuedNegotiableInstruments : Bool) : Bool :=
  publicOfferingOfSecurities || issuedNegotiableInstruments

inductive Article2224Effect where
  | contractsOrInstrumentsNullAndPartnersSolidarilyLiable
  | noEffectUnderThisArticle
  deriving Repr, DecidableEq

def article2224Effect (publicOfferingOfSecurities issuedNegotiableInstruments : Bool) :
    Article2224Effect :=
  if article2224ProhibitedOfferingOrIssue publicOfferingOfSecurities issuedNegotiableInstruments
  then .contractsOrInstrumentsNullAndPartnersSolidarilyLiable
  else .noEffectUnderThisArticle

def article2224GoodFaithThirdPersonReparationDue (prohibitedOfferingOrIssue
    causedInjuryToGoodFaithThirdPerson : Bool) : Bool :=
  prohibitedOfferingOrIssue && causedInjuryToGoodFaithThirdPerson

/-- Applies to proceedings brought by or against the partnership. -/
def article2225ProceedingNameAllowed (nameIsDeclaredPartnershipName : Bool) : Bool :=
  nameIsDeclaredPartnershipName

inductive Article2226MembershipEndCause where
  | transferOfShare
  | redemptionOfShare
  | death
  | institutionOfAdultTutorship
  | homologationOfProtectionMandate
  | bankruptcy
  | exerciseOfWithdrawalRight
  | ownVolition
  | expulsion
  | judgmentAuthorizingWithdrawal
  | judgmentOrderingSeizureOfShare
  deriving Repr, DecidableEq

/-- The cause must already be legally effective. -/
def article2226MembershipCeases (establishedCause : Option Article2226MembershipEndCause) :
    Bool :=
  establishedCause.isSome

def Article2226MembershipEndCause.createsArticle2227ShareValueEntitlement
    (cause : Article2226MembershipEndCause) : Bool :=
  match cause with
  | .transferOfShare | .judgmentOrderingSeizureOfShare => false
  | _ => true

inductive Article2227ValuationMethod where
  | valueUnderStipulationOrAgreement
  | expertDesignatedByInterestedPersons
  | court
  deriving Repr, DecidableEq

def article2227ValuationMethod (stipulationOrAgreementDeterminesValue
    interestedPersonsDesignatedExpert : Bool) : Article2227ValuationMethod :=
  if stipulationOrAgreementDeterminesValue then .valueUnderStipulationOrAgreement
  else if interestedPersonsDesignatedExpert then .expertDesignatedByInterestedPersons
  else .court

def article2227ExpertOrCourtMayDefer (contingentAssetOrLiability : Bool) : Bool :=
  contingentAssetOrLiability

/--
The other partners owe the share's value at the cessation of membership, as
soon as the amount is determined, with interest running from cessation.
-/
def article2227ShareValuePaymentDue (cause : Article2226MembershipEndCause)
    (amountDetermined : Bool) : Bool :=
  cause.createsArticle2227ShareValueEntitlement && amountDetermined

inductive Article2228WithdrawalRegime where
  | indefiniteTermOrContractuallyReservedRight
      (gaveNoticeInGoodFaithAtOpportuneMoment : Bool)
  | fixedTermDefault (majorityOfOtherPartnersAgreed : Bool)
  | fixedTermAlternativeUnderContract (contractualConditionsMet : Bool)
  deriving Repr, DecidableEq

def Article2228WithdrawalRegime.withdrawalAllowed (regime : Article2228WithdrawalRegime) :
    Bool :=
  match regime with
  | .indefiniteTermOrContractuallyReservedRight qualifyingNotice => qualifyingNotice
  | .fixedTermDefault majorityAgreed => majorityAgreed
  | .fixedTermAlternativeUnderContract conditionsMet => conditionsMet

def article2229MajorityMayExpel (majorityAgreed partnerBreachedObligations
    partnerHindersPartnershipActivities : Bool) : Bool :=
  majorityAgreed && (partnerBreachedObligations || partnerHindersPartnershipActivities)

inductive Article2229CourtWithdrawalResult where
  | noStatutoryGround
  | authorizeWithdrawal
  | expelPartnerAtFaultInstead
  deriving Repr, DecidableEq

/-- Assumes an application by a partner and classified judicial findings. -/
def article2229CourtWithdrawalResult (partnerBreachedObligations
    partnerHindersPartnershipActivities courtPrefersExpulsion : Bool) :
    Article2229CourtWithdrawalResult :=
  if partnerBreachedObligations || partnerHindersPartnershipActivities then
    if courtPrefersExpulsion then .expelPartnerAtFaultInstead else .authorizeWithdrawal
  else .noStatutoryGround

inductive Article2230DissolutionCause where
  | providedByContract
  | objectAchieved
  | objectImpossible
  | unanimousPartnerConsent
  | courtDissolvedForLegitimateCause
  deriving Repr, DecidableEq

/-- Once a qualifying cause dissolves the partnership, it proceeds to liquidation. -/
def article2230DissolvedAndProceedsToLiquidation (cause : Option Article2230DissolutionCause) :
    Bool :=
  cause.isSome

end QuebecLaw.Obligations
