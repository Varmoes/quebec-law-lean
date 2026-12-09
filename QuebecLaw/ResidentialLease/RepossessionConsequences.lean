namespace QuebecLaw.ResidentialLease

structure ConversionEvictionOfferFacts where
  offeredAtLeastOneMonthBeforeEvictionNotice : Bool
  offersResiliationAndReplacementWithoutInterruption : Bool
  replacementRentCompliesWithArticle1955_1 : Bool
  identifiesDiscontinuedBenefitsAndEachCost : Bool
  reproducesArticles1955_1And1959_2 : Bool
  deriving Repr

inductive TimelyConversionOfferResponse where
  | accepted
  | refused
  | none
  deriving Repr, DecidableEq

/-- Under art. 1959.2, silence counts as refusal only after the response period. -/
def conversionOfferRefused (response : TimelyConversionOfferResponse)
    (monthFromReceiptExpired : Bool) : Bool :=
  match response with
  | .accepted => false
  | .refused => true
  | .none => monthFromReceiptExpired

/-- The requirements specific to eviction solely on a qualifying conversion ground. -/
def ConversionEvictionOfferFacts.checkArticle1959_2 (offer : ConversionEvictionOfferFacts)
    (response : TimelyConversionOfferResponse) (monthFromReceiptExpired : Bool) : Bool :=
  offer.offeredAtLeastOneMonthBeforeEvictionNotice &&
    offer.offersResiliationAndReplacementWithoutInterruption &&
    offer.replacementRentCompliesWithArticle1955_1 &&
    offer.identifiesDiscontinuedBenefitsAndEachCost &&
    offer.reproducesArticles1955_1And1959_2 &&
    conversionOfferRefused response monthFromReceiptExpired

/-- An accepting lessee may challenge rent or another modification within one month of conclusion. -/
def article1959_2MayChallengeReplacementLease (accepted withinMonthOfConclusion : Bool) :
    Bool :=
  accepted && withinMonthOfConclusion

/-- The default art. 1965 indemnity, measured in months of rent. -/
def article1965IndemnityMonths (uninterruptedYears : Nat) : Nat :=
  min 24 (max 3 uninterruptedYears)

theorem article1965_indemnityBounds (years : Nat) :
    3 ≤ article1965IndemnityMonths years ∧ article1965IndemnityMonths years ≤ 24 := by
  unfold article1965IndemnityMonths
  omega

def article1965IndemnityInCents (monthlyRentInCents uninterruptedYears : Nat) : Nat :=
  monthlyRentInCents * article1965IndemnityMonths uninterruptedYears

inductive EvictionIndemnityPaymentTime where
  | leaseExpiry
  | asOrderedByCourt
  deriving Repr, DecidableEq

def article1965IndemnityPaymentTime (courtDecidedOtherwise : Bool) :
    EvictionIndemnityPaymentTime :=
  if courtDecidedOtherwise then .asOrderedByCourt else .leaseExpiry

/-- The default moving-expenses rule, upon presentation of vouchers. -/
def article1965ReasonableMovingExpensesPayable (vouchersPresented : Bool) : Bool :=
  vouchersPresented

/-- The court may impose just and reasonable conditions when authorizing either action. -/
def article1967MayImposeConditions (courtAuthorizedAction : Bool) : Bool :=
  courtAuthorizedAction

/-- Art. 1967 expressly includes a moving-expenses indemnity for repossession. -/
def article1967MayAwardRepossessionMovingExpenses (courtAuthorizedRepossession : Bool) :
    Bool :=
  courtAuthorizedRepossession

/-- The rule in art. 1968 applies regardless of whether the lessee consented. -/
def article1968MayRecoverDamages (resultingDamage lessorProvedGoodFaith : Bool) : Bool :=
  resultingDamage && !lessorProvedGoodFaith

def article1968MaySeekPunitiveDamages (lesseeProvedBadFaith : Bool) : Bool :=
  lesseeProvedBadFaith

inductive Article1969RenewalFacts where
  | missedActionDate (continuedOccupancy lessorConsented : Bool)
  | courtRefused (decisionAfterApplicableRenewalOrModificationWindow : Bool)
  deriving Repr

inductive Article1969RentApplicationAnchor where
  | dateFixedForRepossessionOrEviction
  | finalDecision
  deriving Repr, DecidableEq

/-- The anchor of the one-month rent-fixing period when art. 1969 renews the lease. -/
def Article1969RenewalFacts.rentApplicationAnchor (facts : Article1969RenewalFacts) :
    Option Article1969RentApplicationAnchor :=
  match facts with
  | .missedActionDate continued consented =>
    if continued && consented then some .dateFixedForRepossessionOrEviction else none
  | .courtRefused late =>
    if late then some .finalDecision else none

/-- A different use following repossession or eviction requires court authorization. -/
def article1970MayUseForDifferentPurpose (courtAuthorized : Bool) : Bool :=
  courtAuthorized

/-- If the court authorizes letting the dwelling, it must fix the rent. -/
abbrev article1970RentDutySatisfied (courtAuthorizedLetting courtFixedRent : Bool) : Prop :=
  courtAuthorizedLetting = true → courtFixedRent = true

end QuebecLaw.ResidentialLease
