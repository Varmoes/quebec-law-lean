namespace QuebecLaw.Family

inductive Article585Relationship where
  | marriedSpouses
  | civilUnionSpouses
  | firstDegreeDirectLineRelatives
  | other
  deriving Repr, DecidableEq

def article585MutualDuty (relationship : Article585Relationship) : Bool :=
  relationship != .other

inductive Article586MinorClaimant where
  | holderOfParentalAuthority
  | tutor
  | custodian
  | other
  deriving Repr, DecidableEq

def article586MayClaimForMinor (claimant : Article586MinorClaimant)
    (circumstancesSupportThisClaimant : Bool) : Bool :=
  claimant != .other && circumstancesSupportThisClaimant

def article586ParentMayClaimForAdultChild (partlyProvidesForNeeds adultChildCannotSupportSelf
    adultChildObjects : Bool) : Bool :=
  partlyProvidesForNeeds && adultChildCannotSupportSelf && !adultChildObjects

inductive Article586PaymentRecipient where
  | childCustodian
  | parentWhoInstitutedProceedingForAdultChild
  | other
  deriving Repr, DecidableEq

def article586CourtMayDirectPayment (recipient : Article586PaymentRecipient) : Bool :=
  recipient != .other

structure Article587Assessment where
  partiesNeedsConsidered : Bool
  partiesMeansConsidered : Bool
  circumstancesConsidered : Bool
  applicableAutonomyTimeConsidered : Bool
  deriving Repr

def article587RequiredFactorsConsidered (assessment : Article587Assessment) : Bool :=
  assessment.partiesNeedsConsidered && assessment.partiesMeansConsidered &&
    assessment.circumstancesConsidered && assessment.applicableAutonomyTimeConsidered

def article587_1BasicContributionPresumedAdequateAndProportionate
    (determinedUnderApplicableChildSupportRules : Bool) : Bool :=
  determinedUnderApplicableChildSupportRules

def article587_1EligibleExpenseIncrease (expenseSpecifiedByRules
    reasonableGivenChildAndParentsNeedsAndMeans : Bool) : Bool :=
  expenseSpecifiedByRules && reasonableGivenChildAndParentsNeedsAndMeans

def article587_2OrdinarySupport (parentsShare qualifyingExpenseAdjustment : Nat) : Nat :=
  parentsShare + qualifyingExpenseAdjustment

inductive Article587_2VariationGround where
  | parentalAssetsWarrantAdjustment
  | childsResourcesWarrantAdjustment
  | hardshipFromSupportForChildrenOutsideApplication
  | undueHardshipInSpecialCircumstances
  | none
  deriving Repr, DecidableEq

def article587_2CourtMayVary (ground : Article587_2VariationGround) : Bool :=
  ground != .none

def article587_3DepartingAgreementCondition (parentsAgreed
    courtSatisfiedChildsNeedsAdequatelyMet : Bool) : Bool :=
  parentsAgreed && courtSatisfiedChildsNeedsAdequatelyMet

inductive Article588InterimMeasure where
  | provisionalSupportDuringProceeding
  | provisionForCosts
  deriving Repr, DecidableEq

def article588CourtMayAward (_measure : Article588InterimMeasure)
    (recipientIsSupportCreditor : Bool) : Bool :=
  recipientIsSupportCreditor

inductive Article589SupportForm where
  | pension
  | lumpSum (replacesOrCompletesPension : Bool)
  deriving Repr, DecidableEq

def article589SupportFormAvailable (form : Article589SupportForm)
    (courtMakesExceptionalOrder : Bool) : Bool :=
  match form with
  | .pension => true
  | .lumpSum replacesOrCompletes => replacesOrCompletes && courtMakesExceptionalOrder

inductive Article589LumpSumPayment where
  | allAtOnce
  | instalments
  deriving Repr, DecidableEq

def article589LumpSumPaymentModes : List Article589LumpSumPayment :=
  [.allAtOnce, .instalments]

inductive Article590CourtIndexationOrder (Index : Type) where
  | alternate (index : Index)
  | noIndexation
  deriving Repr, DecidableEq

/-- A court order may alter the statutory rule where use of the statutory
Pension Index would produce a serious imbalance. -/
def article590JanuaryIndexation (pension : Bool) (statutoryAnnualPensionIndex : Index)
    (seriousImbalance : Bool) (courtOrder : Option (Article590CourtIndexationOrder Index)) :
    Option Index :=
  if !pension then none
  else
    match seriousImbalance, courtOrder with
    | true, some (.alternate index) => some index
    | true, some .noIndexation => none
    | _, _ => some statutoryAnnualPensionIndex

inductive Article591Assurance where
  | sufficientAdditionalSecurity
  | trustForPayment
  deriving Repr, DecidableEq

def article591CourtMayOrderAssurance (_assurance : Article591Assurance)
    (courtConsidersItNecessary : Bool) : Bool :=
  courtConsidersItNecessary

def article592FullOrPartialDispensationAvailable (debtorOfferedToHouseCreditor
    circumstancesPermit : Bool) : Bool :=
  debtorOfferedToHouseCreditor && circumstancesPermit

def article593MayPursueDebtors (numberOfDebtorsPursued : Nat) : Bool :=
  decide (0 < numberOfDebtorsPursued)

def article593CourtFixesAmountFor (debtorSuedOrImpleaded : Bool) : Bool :=
  debtorSuedOrImpleaded

def article594ReviewAvailable (circumstancesWarrant lumpSumAward awardExecuted : Bool) : Bool :=
  circumstancesWarrant && (!lumpSumAward || !awardExecuted)

def article595ChildPastNeedsClaimAvailable (needsBeforeApplication moreThanThreeYearsBefore
    debtorParentBehavedReprehensiblyTowardOtherParentOrChild : Bool) : Bool :=
  needsBeforeApplication && (!moreThanThreeYearsBefore ||
    debtorParentBehavedReprehensiblyTowardOtherParentOrChild)

inductive Article595NonChildReach where
  | unavailable
  | provenPastNeedsWithinYear
  | fromDateOfDefault
  deriving Repr, DecidableEq

def article595NonChildPastNeedsReach (needsBeforeApplication withinYearBeforeApplication
    inFactImpossibleToActSooner debtorPutInDefaultWithinYear : Bool) :
    Article595NonChildReach :=
  if !needsBeforeApplication || !withinYearBeforeApplication then .unavailable
  else if debtorPutInDefaultWithinYear then .fromDateOfDefault
  else if inFactImpossibleToActSooner then .provenPastNeedsWithinYear
  else .unavailable

def article596ArrearsReliefAvailable (arrearsClaimed changeInDebtorOrCreditorSinceJudgment
    dueForOverSixMonths impossibleToSeekReview : Bool) : Bool :=
  arrearsClaimed && changeInDebtorOrCreditorSinceJudgment &&
    (!dueForOverSixMonths || impossibleToSeekReview)

def article596_1DisclosureRequired (parentRequests withinOncePerYearLimit
    courtRequiresDisclosure : Bool) : Bool :=
  courtRequiresDisclosure || (parentRequests && withinOncePerYearLimit)

def article596_1DisclosureCompliant (mutualIncomeInformationProvided
    documentsPrescribedByChildSupportRulesProvided : Bool) : Bool :=
  mutualIncomeInformationProvided && documentsPrescribedByChildSupportRulesProvided

inductive Article596_1Remedy where
  | specificPerformance
  | legalCosts
  | damagesForInjuryIncludingProfessionalFeesAndDisbursements
  deriving Repr, DecidableEq

def article596_1OtherParentMayDemand (remedy : Article596_1Remedy) (parentFailedToComply
    resultingInjury : Bool) : Bool :=
  parentFailedToComply &&
    match remedy with
    | .specificPerformance | .legalCosts => true
    | .damagesForInjuryIncludingProfessionalFeesAndDisbursements => resultingInjury

end QuebecLaw.Family
