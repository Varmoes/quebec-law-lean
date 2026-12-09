namespace QuebecLaw.Obligations

inductive InsuranceDeclarant where
  | client
  | insured (insurerRequiresDisclosure : Bool)
  deriving Repr, DecidableEq

structure InsuranceDisclosureFacts where
  declarant : InsuranceDeclarant
  factKnownToDeclarant : Bool
  likelyMaterialToPremiumRiskOrAcceptance : Bool
  insurerKnowsOrPresumedToKnowDueToNotoriety : Bool
  insurerAskedAboutFact : Bool
  deriving Repr

def InsuranceDisclosureFacts.article2408DisclosureRequired (facts : InsuranceDisclosureFacts) :
    Bool :=
  let obligated := match facts.declarant with
    | .client => true
    | .insured required => required
  obligated && facts.factKnownToDeclarant && facts.likelyMaterialToPremiumRiskOrAcceptance &&
    (!facts.insurerKnowsOrPresumedToKnowDueToNotoriety || facts.insurerAskedAboutFact)

def article2409DeemedProperPerformance
    (normallyProvidentRepresentations noMaterialConcealment factsSubstantiallyAsRepresented :
      Bool) : Bool :=
  normallyProvidentRepresentations && noMaterialConcealment && factsSubstantiallyAsRepresented

/-- General ground for nullity at the insurer's instance. The exception input includes
applicable special rules on age and risk and article 2411's preserved damage-insurance liability. -/
def article2410NullityGround
    (misrepresentedOrConcealed insurerSeeksNullity
      applicableExceptionDisplacesGeneralRule : Bool) : Bool :=
  misrepresentedOrConcealed && insurerSeeksNullity && !applicableExceptionDisplacesGeneralRule

/-- For a qualifying disclosure defect in damage insurance. -/
def article2411PreservesProportionalLiability
    (clientBadFaithEstablished insurerWouldHaveDeclinedEstablished : Bool) : Bool :=
  !clientBadFaithEstablished && !insurerWouldHaveDeclinedEstablished

structure DamageInsuranceIndemnityFraction where
  numerator : Nat
  denominator : Nat
  deriving Repr, DecidableEq

/-- An exact, unreduced amount in the indemnity's unit. A missing result means
the proportional rule is unavailable or the required premium input is zero. -/
def article2411ProportionalIndemnity
    (clientBadFaithEstablished insurerWouldHaveDeclinedEstablished : Bool)
    (fullIndemnity premiumCollected premiumThatShouldHaveBeenCollected : Nat) :
    Option DamageInsuranceIndemnityFraction :=
  if !article2411PreservesProportionalLiability clientBadFaithEstablished
      insurerWouldHaveDeclinedEstablished || premiumThatShouldHaveBeenCollected == 0 then none
  else some ⟨fullIndemnity * premiumCollected, premiumThatShouldHaveBeenCollected⟩

def article2412CoverageSuspended
    (breachOfWarrantyAggravatesRisk insurerAcquiesced insuredRemediedBreach : Bool) : Bool :=
  breachOfWarrantyAggravatesRisk && !insurerAcquiesced && !insuredRemediedBreach

inductive InsuranceApplicationRepresentationSource where
  | insurerRepresentativeEnteredOrSuggested
  | insuranceBrokerEnteredOrSuggested
  | other
  deriving Repr, DecidableEq

def article2413TestimonyMayShowDiscrepancy
    (source : InsuranceApplicationRepresentationSource) : Bool :=
  source != .other

def article2414ClauseNull
    (nonMarineContract givesProtectedPartyFewerRightsThanChapter
      derogatesFromInsurableInterest liabilityInsuranceDerogatesFromInjuredThirdPersonsRights :
      Bool) : Bool :=
  (nonMarineContract && givesProtectedPartyFewerRightsThanChapter) || derogatesFromInsurableInterest ||
    liabilityInsuranceDerogatesFromInjuredThirdPersonsRights

end QuebecLaw.Obligations
