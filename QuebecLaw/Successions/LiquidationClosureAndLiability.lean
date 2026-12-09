import QuebecLaw.Successions.RepresentationAndDescendants

namespace QuebecLaw.Successions

inductive ParticularLegacyPaymentPriority where
  | preferredByWill
  | certainAndDeterminateProperty
  | proportionalRemainder
  deriving Repr, DecidableEq

def article814Priority (preferredByWill legacyOfCertainAndDeterminateProperty : Bool) :
    ParticularLegacyPaymentPriority :=
  if preferredByWill then .preferredByWill
  else if legacyOfCertainAndDeterminateProperty then .certainAndDeterminateProperty
  else .proportionalRemainder

/-- Exact share of the remainder after priority payments, with no monetary rounding. -/
def article814RemainderShare (remainder legacyValue totalValuesOfRemainingLegacies : Nat) :
    Option SuccessionFraction :=
  if totalValuesOfRemainingLegacies == 0 then none
  else some ⟨remainder * legacyValue, totalValuesOfRemainingLegacies⟩

inductive OmittedSuccessionClaimant where
  | creditor
  | particularLegatee
  deriving Repr, DecidableEq

inductive OmittedSuccessionRecourseTarget where
  | liquidator
  | heirWhoReceivedAdvance
  | particularLegateePaidToClaimantsDetriment
  | otherCreditor
  deriving Repr, DecidableEq

def article815RecourseAvailable (knownClaimantOmitted : Bool)
    (claimant : OmittedSuccessionClaimant) (target : OmittedSuccessionRecourseTarget)
    (subsidiaryRecourseApplies : Bool) : Bool :=
  knownClaimantOmitted &&
    match target with
    | .otherCreditor => claimant == .creditor && subsidiaryRecourseApplies
    | _ => true

/-- Tests actions against heirs who received advances and particular legatees paid
to the claimant's detriment. The three years run from discharge of the liquidator. -/
def article816LateUnknownClaimantMayPursueRecipients (previouslyUnknownAndAppearedAfterRegularPayments
    provedSeriousReasonForDelay threeYearWindowNotExpired : Bool) : Bool :=
  previouslyUnknownAndAppearedAfterRegularPayments && provedSeriousReasonForDelay &&
    threeYearWindowNotExpired

def article816LateUnknownClaimantHasPreferenceOverRecipientsPersonalCreditors : Bool :=
  false

/-- Individual recovery cap against a qualifying recipient. -/
def article817ReserveShortfallRecipientCap (reserveInsufficient : Bool)
    (creditorsOutstandingShare amountReceivedByTarget : Nat) : Option Nat :=
  if reserveInsufficient then some (min creditorsOutstandingShare amountReceivedByTarget)
  else none

def article817SubsidiaryClaimAgainstOtherCreditors
    (reserveInsufficient subsidiaryRecourseApplies : Bool) : Bool :=
  reserveInsufficient && subsidiaryRecourseApplies

def article818HypothecaryRightsRetainedAgainstRecipient
    (hypothecaryCreditorHasOutstandingClaim recipientReceivedChargedProperty : Bool) : Bool :=
  hypothecaryCreditorHasOutstandingClaim && recipientReceivedChargedProperty

def article819LiquidationComplete
    (knownClaimsAndParticularLegaciesPaidSettledOrAssumed assetsExhausted : Bool) : Bool :=
  knownClaimsAndParticularLegaciesPaidSettledOrAssumed || assetsExhausted

def article819LiquidationEnded (liquidatorDischarged : Bool) : Bool :=
  liquidatorDischarged

structure SuccessionFinalAccountFacts where
  determinesNetAssetsOrDeficit : Bool
  identifiesUnpaidSecuredAssumedOrOtherwiseSettledDebtsAndLegaciesAndPaymentModes : Bool
  applicableReservesForPotentialJudgmentsEstablished : Bool
  willOrMajorityOfHeirsRequiresPartitionProposal : Bool
  partitionProposalAppended : Bool
  deriving Repr

def SuccessionFinalAccountFacts.article820RequirementsMet (facts : SuccessionFinalAccountFacts) :
    Bool :=
  facts.determinesNetAssetsOrDeficit &&
    facts.identifiesUnpaidSecuredAssumedOrOtherwiseSettledDebtsAndLegaciesAndPaymentModes &&
    facts.applicableReservesForPotentialJudgmentsEstablished &&
    (!facts.willOrMajorityOfHeirsRequiresPartitionProposal || facts.partitionProposalAppended)

inductive SuccessionAccountRoute where
  | amicableAvailable
  | renderInCourt
  deriving Repr, DecidableEq

/-- The succession bears the costs of rendering the account. -/
def article821AccountRoute (allHeirsConcur amicableAccountCanBeRendered : Bool) :
    SuccessionAccountRoute :=
  if allHeirsConcur && amicableAccountCanBeRendered then .amicableAvailable else .renderInCourt

def article822DischargeAndDeliveryFollow (finalAccountAccepted : Bool) : Bool :=
  finalAccountAccepted

def article822ClosurePublicationMeetsRequirements
    (noticeRegisteredInPersonalAndMovableRealRightsRegister identifiesDeceased
      statesWhereAccountCanBeConsulted : Bool) : Bool :=
  noticeRegisteredInPersonalAndMovableRealRightsRegister && identifiesDeceased &&
    statesWhereAccountCanBeConsulted

def article823SoleHeirUnpaidDebtCap (unpaidDebts valueOfPropertyTaken : Nat) : Nat :=
  min unpaidDebts valueOfPropertyTaken

def article823LateClaimHasPreferenceOverPersonalCreditors
    (appearedOnlyAfterRegularPayments : Bool) : Option Bool :=
  if appearedOnlyAfterRegularPayments then some false else none

/-- Article 823 and the joint-legacy rule of article 827 use proportionate liability,
subject to indivisible-debt rules. Inputs are weights on a common scale. -/
def proportionalSuccessionLiability (unpaidAmount beneficiaryShare totalShares : Nat)
    (indivisibleDebtRuleDisplacesProportion : Bool) : Option SuccessionFraction :=
  if indivisibleDebtRuleDisplacesProportion || totalShares == 0 then none
  else some ⟨unpaidAmount * beneficiaryShare, totalShares⟩

/-- Creditor-facing rule includes unpaid capital and hypothecs on property received.
Internal contribution with the bare owner is governed separately by the Book on Property. -/
def article824UsufructGeneralLegateeSolelyLiableTowardCreditors
    (generalTitleUsufruct appliesToProportionateUnpaidDebtOrHypothecOnPropertyReceived : Bool) :
    Bool :=
  generalTitleUsufruct && appliesToProportionateUnpaidDebtOrHypothecOnPropertyReceived

def article825LiableWithoutRecourseToBareOwner
    (generalTitleUsufructCoversEntireSuccession annuityOrSupportEstablishedByTestator : Bool) :
    Bool :=
  generalTitleUsufructCoversEntireSuccession && annuityOrSupportEstablishedByTestator

/-- Pass the heir's assessed debt-style portion of the unpaid legacy before applying the cap. -/
def article826ParticularLegacyRecourseCap
    (legacyImposedOnSpecificHeir targetIsThatHeir : Bool)
    (assessedPortion valueOfPropertyTaken : Nat) : Nat :=
  if legacyImposedOnSpecificHeir && !targetIsThatHeir then 0
  else min assessedPortion valueOfPropertyTaken

def article827ParticularLegateeMayBeLiable
    (unpaidDebtOrLegacy propertyDevolvingToHeirsInsufficient : Bool) : Bool :=
  unpaidDebtOrLegacy && propertyDevolvingToHeirsInsufficient

inductive ParticularLegacyUniversalityRecourse where
  | particularLegateeAlone
  | particularLegateeWithSubsidiaryRecourseAgainstHeirsAndOtherParticularLegatees
  | noRouteEstablishedUnderThisArticle
  deriving Repr, DecidableEq

def article828UniversalityRecourse (legacyIncludesUniversalityAndDebtConnected
    propertyOfUniversalityInsufficient : Bool) : ParticularLegacyUniversalityRecourse :=
  if !legacyIncludesUniversalityAndDebtConnected then .noRouteEstablishedUnderThisArticle
  else if propertyOfUniversalityInsufficient then
    .particularLegateeWithSubsidiaryRecourseAgainstHeirsAndOtherParticularLegatees
  else .particularLegateeAlone

/-- Per coheir or colegatee, including when the claimant is subrogated. -/
def article829ReimbursementCap (claimantPaid claimantOwnShare defendantsIndividualShare : Nat) :
    Nat :=
  min (claimantPaid - claimantOwnShare) defendantsIndividualShare

/-- Returns an exact allocation to one remaining coheir or colegatee.
The total weight includes only participants among whom the insolvent share is reallocated. -/
def article830InsolventShareAllocation (insolvencyEstablished someoneAgreedToBearAll
    participantAgreedToBearAll : Bool)
    (insolventShare participantWeight totalRelevantWeights : Nat) : Option SuccessionFraction :=
  if !insolvencyEstablished then none
  else if someoneAgreedToBearAll then
    some ⟨if participantAgreedToBearAll then insolventShare else 0, 1⟩
  else if totalRelevantWeights == 0 then none
  else some ⟨insolventShare * participantWeight, totalRelevantWeights⟩

end QuebecLaw.Successions
