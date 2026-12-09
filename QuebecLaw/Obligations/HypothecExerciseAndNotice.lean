namespace QuebecLaw.Obligations

inductive Article2748HypothecaryRemedy where
  | possessionForAdministration
  | takingInPayment
  | saleUnderJudicialAuthority
  | saleByCreditor
  deriving Repr, DecidableEq

/--
The listed remedies share these threshold conditions. Personal actions,
provisional measures, and remedy-specific requirements are separate.
-/
def article2748ExerciseThresholdMet (debtorInDefault claimLiquid claimDue : Bool) : Bool :=
  debtorInDefault && claimLiquid && claimDue

/-- The statutory remedy classes at the common threshold, before remedy-specific conditions. -/
def article2748RemedyClasses (debtorInDefault claimLiquid claimDue : Bool) :
    List Article2748HypothecaryRemedy :=
  if article2748ExerciseThresholdMet debtorInDefault claimLiquid claimDue then
    [.possessionForAdministration, .takingInPayment, .saleUnderJudicialAuthority, .saleByCreditor]
  else []

/-- The ordinary restriction, excluding provisions which expressly waive these delays. -/
def article2749SurrenderPeriodSatisfied (applicableArticle2758PeriodExpired : Bool) : Bool :=
  applicableArticle2758PeriodExpired

def article2750HasExercisePriority (rankEarlierThanOtherCreditor : Bool) : Bool :=
  rankEarlierThanOtherCreditor

def article2750EarlierCreditorMayOweCosts (earlierRank notifiedOfLaterExercise
    failedToAssertPriorityWithinReasonableTime : Bool) : Bool :=
  earlierRank && notifiedOfLaterExercise && failedToAssertPriorityWithinReasonableTime

/-- Holding by another person is not a bar under this article alone. -/
def article2751MayFollowChargedProperty (propertyStillSubjectToHypothec : Bool) : Bool :=
  propertyStillSubjectToHypothec

/-- Checks the notice or simultaneous exercise requirement where usufruct arose subsequently. -/
def article2752SubsequentUsufructRequirementMet (exercisedSimultaneouslyAgainstBoth
    notifiedPartyNotFirstProceedingAgainst : Bool) : Bool :=
  exercisedSimultaneouslyAgainstBoth || notifiedPartyNotFirstProceedingAgainst

inductive Article2753ExerciseOrder where
  | simultaneous
  | successive
  deriving Repr, DecidableEq

/-- Either order is available for selected assets already charged under a multi-property hypothec. -/
def Article2753ExerciseOrder.allowed (_order : Article2753ExerciseOrder) : Bool :=
  true

structure Article2754DistributionFraction where
  numerator : Nat
  denominator : Nat
  deriving Repr, DecidableEq

/--
Takes respective amounts remaining for distribution from qualifying properties
sold under judicial authority. Returns the exact share of the senior claim
allocated to the first property, without rounding.
-/
def article2754ProportionalShare (eligibleLaterCreditorSecuredOnlyOnOneProperty : Bool)
    (seniorClaim firstResidualProceeds : Nat) (otherResidualProceeds : List Nat) :
    Option Article2754DistributionFraction :=
  let distributable := firstResidualProceeds + otherResidualProceeds.sum
  if eligibleLaterCreditorSecuredOnlyOnOneProperty && !otherResidualProceeds.isEmpty &&
      decide (0 < distributable ∧ seniorClaim ≤ distributable) then
    some ⟨seniorClaim * firstResidualProceeds, distributable⟩
  else none

def article2755FloatingHypothecRegistrationSatisfied (crystallizationNoticeRegistered : Bool) :
    Bool :=
  crystallizationNoticeRegistered

structure Article2757FilingFacts where
  priorNoticeFiledAtRegistry : Bool
  evidenceOfServiceOnDebtorFiled : Bool
  evidenceOfServiceOnGrantorWhereRequiredFiled : Bool
  evidenceOfServiceOnAllOtherTargetsFiled : Bool
  publicationNotificationRequirementsMet : Bool
  deriving Repr

def Article2757FilingFacts.complies (facts : Article2757FilingFacts) : Bool :=
  facts.priorNoticeFiledAtRegistry && facts.evidenceOfServiceOnDebtorFiled &&
    facts.evidenceOfServiceOnGrantorWhereRequiredFiled && facts.evidenceOfServiceOnAllOtherTargetsFiled &&
    facts.publicationNotificationRequirementsMet

structure Article2758NoticeContents where
  disclosesDebtorsDefault : Bool
  remindsOfCureRightWhereApplicable : Bool
  statesPrincipalAndInterestIfAny : Bool
  statesProposedHypothecaryRight : Bool
  describesChargedProperty : Bool
  demandsSurrenderBeforeApplicableDeadline : Bool
  deriving Repr

def Article2758NoticeContents.complies (contents : Article2758NoticeContents) : Bool :=
  contents.disclosesDebtorsDefault && contents.remindsOfCureRightWhereApplicable &&
    contents.statesPrincipalAndInterestIfAny && contents.statesProposedHypothecaryRight &&
    contents.describesChargedProperty && contents.demandsSurrenderBeforeApplicableDeadline

inductive Article2758AssetClass where
  | movable
  | immovable
  | movableHypothecAccessoryToConsumerContract
  deriving Repr, DecidableEq

/-- Relative period measured from registration. The special consumer-movable branch takes precedence. -/
def article2758SurrenderPeriodDays (asset : Article2758AssetClass)
    (intendsTakingPossession : Bool) : Nat :=
  match asset with
  | .movableHypothecAccessoryToConsumerContract => 30
  | .movable => if intendsTakingPossession then 10 else 20
  | .immovable => if intendsTakingPossession then 10 else 60

/--
For securities or security entitlements covered by the referenced statute,
the qualifying disposal can proceed without prior notice, surrender, or the
ordinary delays. The marketability fact is relevant only without control.
-/
def article2759MayDisposeWithoutOrdinarySteps (coveredSecuritiesOrEntitlements
    agreementWithGrantorPermits creditorHasControl satisfiesMarketTradingCondition : Bool) : Bool :=
  coveredSecuritiesOrEntitlements && agreementWithGrantorPermits &&
    (creditorHasControl || satisfiesMarketTradingCondition)

structure Article2759DisposalAllocation where
  dispositionCostsPaid : Nat
  higherRankingClaimsPaid : Nat
  enforcingClaimPaid : Nat
  surplusForGrantor : Nat
  deriving Repr, DecidableEq

/--
For a qualifying disposal, proceeds, eligible costs and claims use one unit.
Higher-ranking claims are aggregated after their priority over this creditor
is established; their internal allocation is separate.
-/
def article2759AllocateDisposalProceeds (proceeds costs higherRankingClaims creditorClaim : Nat) :
    Article2759DisposalAllocation :=
  let costsPaid := min proceeds costs
  let remainingAfterCosts := proceeds - costsPaid
  let higherPaid := min remainingAfterCosts higherRankingClaims
  let remainingAfterHigher := remainingAfterCosts - higherPaid
  let creditorPaid := min remainingAfterHigher creditorClaim
  ⟨costsPaid, higherPaid, creditorPaid, remainingAfterHigher - creditorPaid⟩

/-- The disposing creditor acts on the grantor's behalf without having to disclose this capacity. -/
def article2759DisposalDoesNotRequireDisclosureOfCapacity (qualifyingDisposal : Bool) : Bool :=
  qualifyingDisposal

/-- Applies specifically to the statutory bar for voluntary post-registration alienation. -/
def article2760AlienationBarredAgainstCreditor (voluntaryPostNoticeRegistrationAlienation
    acquirerPersonallyAssumedDebtWithConsent sufficientDepositForDebtInterestAndCosts : Bool) :
    Bool :=
  voluntaryPostNoticeRegistrationAlienation &&
    !(acquirerPersonallyAssumedDebtWithConsent || sufficientDepositForDebtInterestAndCosts)

inductive Article2761CureStage where
  | takingPossession
  | beforeTakingInPaymentOrSale
  | propertyAlreadyTakenInPaymentOrSold
  deriving Repr, DecidableEq

def article2761MayDefeatExercise (stage : Article2761CureStage)
    (eligibleInterestedPerson paidAmountOwing curedAllNoticedAndSubsequentBreaches
     paidRecoverableCosts : Bool) : Bool :=
  stage != .propertyAlreadyTakenInPaymentOrSold && eligibleInterestedPerson &&
    (paidAmountOwing || curedAllNoticedAndSubsequentBreaches) && paidRecoverableCosts

inductive Article2762NoticeIndemnityCategory where
  | interestOwing
  | eligibleIncurredCost
  | creditorsExcludedProfessionalFeeForRecoveryOrPreservation
  | otherIndemnity
  deriving Repr, DecidableEq

/-- Only the indemnity categories permitted after prior notice; the principal claim is separate. -/
def Article2762NoticeIndemnityCategory.recoverable (category : Article2762NoticeIndemnityCategory) :
    Bool :=
  match category with
  | .interestOwing | .eligibleIncurredCost => true
  | .creditorsExcludedProfessionalFeeForRecoveryOrPreservation | .otherIndemnity => false

end QuebecLaw.Obligations
