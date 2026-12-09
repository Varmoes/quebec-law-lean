namespace QuebecLaw.Obligations

structure HypothecJudicialSaleOrderFacts where
  courtDesignatedSeller : Bool
  courtFixedTermsAndCharges : Bool
  courtSpecifiedSaleMethod : Bool
  sellerIndependent : Bool
  sellerQualified : Bool
  deriving Repr

/-- Checks the mandatory order and seller conditions modeled from article 2791. -/
def HypothecJudicialSaleOrderFacts.article2791RequirementsMet
    (facts : HypothecJudicialSaleOrderFacts) : Bool :=
  facts.courtDesignatedSeller && facts.courtFixedTermsAndCharges &&
    facts.courtSpecifiedSaleMethod && facts.sellerIndependent && facts.sellerQualified

def article2791UpsetPriceProcessMet (courtFixedUpsetPrice enquiredIntoValueBeforehand : Bool) :
    Bool :=
  !courtFixedUpsetPrice || enquiredIntoValueBeforehand

def article2792CreditorMayRequireSaleSubjectToOwnHypothec : Bool :=
  false

def article2793SellerMustReportSteps (interestedPersonRequested : Bool) : Bool :=
  interestedPersonRequested

def article2793SellerDutiesMet
    (actsInOwnersName declaredCapacityToAcquirer compliesWithApplicableAdaptedProcedure : Bool) :
    Bool :=
  actsInOwnersName && declaredCapacityToAcquirer && compliesWithApplicableAdaptedProcedure

def article2794RightPurged
    (saleUnderJudicialAuthority realRightPurgedUnderCivilProcedure : Bool) : Bool :=
  saleUnderJudicialAuthority && realRightPurgedUnderCivilProcedure

inductive HypothecChargedPropertyEvent where
  | lost
  | changedNature
  | withdrawnFromCommerce
  | expropriated
  | other
  deriving Repr, DecidableEq

/-- A ground for extinction, subject to applicable continuity rules such as article 2796. -/
def article2795PropertyGroundForExtinction
    (event : HypothecChargedPropertyEvent) (eventConcernsEntireChargedProperty : Bool) : Bool :=
  event != .other && eventConcernsEntireChargedProperty

def article2796ContinuesAsImmovableHypothec
    (chargedMovableIncorporatedIntoImmovable hypothecRegisteredInLandRegister : Bool) : Bool :=
  chargedMovableIncorporatedIntoImmovable && hypothecRegisteredInLandRegister

def article2797ExtinguishedByExtinctionOfObligation
    (securedObligationExtinguished hasQualifyingCreditOrReobligation hypothecCancelled : Bool) :
    Bool :=
  securedObligationExtinguished && (!hasQualifyingCreditOrReobligation || hypothecCancelled)

/-- Uses completed years from the applicable registration or effective or renewal notice. -/
def article2798RegistrationLimitReached (completedYears : Nat) : Bool :=
  decide (10 ≤ completedYears)

def article2798PledgeExtinguished (detentionLegallyEnded : Bool) : Bool :=
  detentionLegallyEnded

inductive ImmovableHypothecDurationException where
  | priceOfEmphyteusis
  | rentForPriceOfImmovable
  | lifeAnnuity
  | usufructForLife
  | financiereAgricoleDuQuebec
  | societeDHabitationDuQuebec
  | qualifyingHypothecaryRepresentative
  deriving Repr, DecidableEq

/-- Uses completed years from the applicable registration or a registered notice giving
effect to or renewing the hypothec. -/
def article2799RegistrationLimitReached (completedYears : Nat)
    (exception : Option ImmovableHypothecDurationException) : Bool :=
  exception.isNone && decide (30 ≤ completedYears)

/-- For a syndicate’s legal hypothec on a co-owner’s fraction, measured from registration.
Preservation refers to publication of the action against the
defaulting co-owner or registration of the required prior notice in time. -/
def article2800SyndicateHypothecExtinguished (completedYears : Nat)
    (qualifyingPreservationStepTakenInTime : Bool) : Bool :=
  !qualifyingPreservationStepTakenInTime && decide (3 ≤ completedYears)

inductive HypothecTakingInPaymentRegistration where
  | voluntarilyMadeAndAcceptedAct
  | judgmentOfSurrender
  deriving Repr, DecidableEq

/-- The registration concerns that taking in payment and the same property. -/
def article2801LaterRankingHypothecExtinguished (creditorTookPropertyInPayment : Bool)
    (registered : Option HypothecTakingInPaymentRegistration) : Bool :=
  creditorTookPropertyInPayment && registered.isSome

def article2802OtherGroundForExtinction (otherCauseProvidedByLawApplies : Bool) : Bool :=
  otherCauseProvidedByLawApplies

end QuebecLaw.Obligations
