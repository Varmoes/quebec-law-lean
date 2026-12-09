namespace QuebecLaw.Obligations

/-- The two forms of surrender named in article 2763. -/
inductive HypothecSurrenderKind where
  | voluntary
  | forced
  deriving Repr, DecidableEq

structure HypothecVoluntarySurrenderFacts where
  beforePriorNoticePeriodExpires : Bool
  abandonedToCreditorForPossession : Bool
  consentedInWritingToDeliveryAtAgreedTime : Bool
  remedyIsTakingInPayment : Bool
  surrenderActMadeAndAccepted : Bool
  deriving Repr

def HypothecVoluntarySurrenderFacts.article2764MeetsRequirements
    (facts : HypothecVoluntarySurrenderFacts) : Bool :=
  facts.beforePriorNoticePeriodExpires &&
    (facts.abandonedToCreditorForPossession || facts.consentedInWritingToDeliveryAtAgreedTime) &&
    (!facts.remedyIsTakingInPayment || facts.surrenderActMadeAndAccepted)

structure HypothecForcedSurrenderFacts where
  courtAscertainedClaimExists : Bool
  courtAscertainedDebtorDefault : Bool
  courtAscertainedVoluntarySurrenderRefused : Bool
  courtAscertainedNoValidObjection : Bool
  deriving Repr

def HypothecForcedSurrenderFacts.article2765OrdinaryGroundsMet
    (facts : HypothecForcedSurrenderFacts) : Bool :=
  facts.courtAscertainedClaimExists && facts.courtAscertainedDebtorDefault &&
    facts.courtAscertainedVoluntarySurrenderRefused && facts.courtAscertainedNoValidObjection

def article2765JudgmentSpecifiesRequiredTerms (setsPeriod setsManner designatesRecipient : Bool) :
    Bool :=
  setsPeriod && setsManner && designatesRecipient

def article2766CourtMayRequireSecurity
    (creditorGoodFaithChallenged abilityToAdministerChallenged abilityToSellChallenged : Bool) :
    Bool :=
  creditorGoodFaithChallenged || abilityToAdministerChallenged || abilityToSellChallenged

def article2767GroundsForAcceleratedSurrender (creditorApplied priorNoticePeriodUnexpired
    reasonableFearOfEndangeredRecovery rapidDeclineOrDepreciationPossible : Bool) : Bool :=
  creditorApplied && priorNoticePeriodUnexpired &&
    (reasonableFearOfEndangeredRecovery || rapidDeclineOrDepreciationPossible)

/-- Immediate exercise follows a qualifying court order, with mandatory service of the order. -/
def article2767ImmediateExerciseAuthorized (qualifyingCourtOrder : Bool) : Bool :=
  qualifyingCourtOrder

inductive AcceleratedSurrenderProcedureDocument where
  | application
  | order
  deriving Repr, DecidableEq

def article2767ServiceRequired : AcceleratedSurrenderProcedureDocument → Bool
  | .application => false
  | .order => true

inductive RescindedAcceleratedSurrenderDuty where
  | returnProperty
  | repayAlienationPrice
  deriving Repr, DecidableEq

def article2767DutyOnRescission
    (orderRescinded propertyAlienated : Bool) : Option RescindedAcceleratedSurrenderDuty :=
  if !orderRescinded then none
  else if propertyAlienated then some .repayAlienationPrice
  else some .returnProperty

def article2768CreditorHasSimpleAdministration
    (obtainedSurrender intendedHypothecaryRemedyAlreadyExercised : Bool) : Bool :=
  obtainedSurrender && !intendedHypothecaryRemedyAlreadyExercised

def article2769BecomesPersonallyLiable
    (rightExercisedAgainstPerson alreadyLiable failedToSurrenderWithinTimeFixedByJudgment :
      Bool) : Bool :=
  rightExercisedAgainstPerson && !alreadyLiable && failedToSurrenderWithinTimeFixedByJudgment

def article2770MustSurrenderSubjectToPriority (movableRetainerHasPriorClaim : Bool) : Bool :=
  movableRetainerHasPriorClaim

def article2771MayRequireSale (receivedPropertyInPaymentOfEarlierPriorOrHypothecaryClaim
    paidEarlierPriorOrHypothecaryClaims : Bool) : Bool :=
  receivedPropertyInPaymentOfEarlierPriorOrHypothecaryClaim || paidEarlierPriorOrHypothecaryClaims

/-- The security must guarantee sale proceeds sufficient for full payment of earlier claims. -/
def article2771SurrenderRequiredWithSecurity
    (eligiblePersonRequiredSale securityForFullPaymentGiven : Bool) : Bool :=
  eligiblePersonRequiredSale && securityForFullPaymentGiven

def article2772RealRightRevives (surrenderOccurred heldWhenPropertyAcquired
    extinguishedDuringPossession cancelled : Bool) : Bool :=
  surrenderOccurred && (heldWhenPropertyAcquired || extinguishedDuringPossession) && !cancelled

inductive EnterprisePossessionAdministrator where
  | creditorWithFullAdministration
  | delegateWithFullAdministration
  deriving Repr, DecidableEq

def article2773AdministrationAfterTakingPossession
    (holdsHypothecOnEnterpriseProperty administrationGenerallyDelegated : Bool) :
    Option EnterprisePossessionAdministrator :=
  if !holdsHypothecOnEnterpriseProperty then none
  else if administrationGenerallyDelegated then some .delegateWithFullAdministration
  else some .creditorWithFullAdministration

/-- The presence of a possession taking does not impair a lessee's existing rights. -/
def article2774PreservesLesseeRights (propertyHasLessee : Bool) : Bool :=
  propertyHasLessee

structure HypothecPossessionTerminationFacts where
  capitalInterestAndCostsSatisfied : Bool
  exerciseOfRightDefeated : Bool
  priorNoticeOfOtherHypothecaryRightPublished : Bool
  otherGroundEndingAdministrationOfPropertyOfOthers : Bool
  deriving Repr

/-- Bankruptcy by itself is not a terminating event. -/
def HypothecPossessionTerminationFacts.article2775PossessionTerminates
    (facts : HypothecPossessionTerminationFacts) : Bool :=
  facts.capitalInterestAndCostsSatisfied || facts.exerciseOfRightDefeated ||
    facts.priorNoticeOfOtherHypothecaryRightPublished ||
    facts.otherGroundEndingAdministrationOfPropertyOfOthers

def article2776AccountRequired (possessionEnded : Bool) : Bool :=
  possessionEnded

inductive HypothecPossessionReturnLocation where
  | agreedInAdvance
  | currentPropertyLocation
  deriving Repr, DecidableEq

/-- A return to the affected person or successor also calls for registry notice. -/
def article2776ReturnAndRegistrationRequired (possessionEnded
    priorNoticeOfOtherHypothecaryRightPublished locationAgreedInAdvance : Bool) :
    Option HypothecPossessionReturnLocation :=
  if !possessionEnded || priorNoticeOfOtherHypothecaryRightPublished then none
  else if locationAgreedInAdvance then some .agreedInAdvance
  else some .currentPropertyLocation

/-- Amount to remit in addition to the property, after the enumerated deductions. -/
def article2777SurplusToRemit (debtPaidThroughAdministration : Bool)
    (fundsHeldBeforeDeductions debt administrationExpenses possessionCosts : Nat) : Option Nat :=
  if debtPaidThroughAdministration then
    some (fundsHeldBeforeDeductions - (debt + administrationExpenses + possessionCosts))
  else none

end QuebecLaw.Obligations
