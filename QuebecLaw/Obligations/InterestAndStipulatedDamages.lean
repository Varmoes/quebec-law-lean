import Std.Time
import QuebecLaw.Obligations.GeneralPayment

namespace QuebecLaw.Obligations

open Std.Time

structure DamagesInterestTerms (Rate : Type) where
  rate : Rate
  startDate : PlainDate
  deriving Repr, DecidableEq

/-- Interest damages for delayed payment of money accrue from default without proof of injury. -/
def article1617DelayedMoneyInterest {Rate : Type} (agreedRate : Option Rate)
    (legalRate : Rate) (defaultDate : PlainDate) : DamagesInterestTerms Rate :=
  ⟨article1565InterestRate agreedRate legalRate, defaultDate⟩

def article1617MayRecoverAdditionalDamages (additionalDamagesStipulated
    additionalDamagesJustified : Bool) : Bool :=
  additionalDamagesStipulated && additionalDamagesJustified

/-- The optional court-selected date is assessed as later than default and appropriate. -/
def article1618OtherDamagesInterest {Rate : Type} (agreedRate : Option Rate)
    (legalRate : Rate) (defaultDate : PlainDate) (courtSelectedLaterDate : Option PlainDate) :
    DamagesInterestTerms Rate :=
  ⟨article1565InterestRate agreedRate legalRate, courtSelectedLaterDate.getD defaultDate⟩

/--
The rate differential for an additional indemnity under art. 1619, using rates
in the same nonnegative unit. It applies to awarded damages from a date used
to compute interest, where the indemnity is awarded.
-/
def article1619AdditionalIndemnityRate (stateClaimRate underlyingInterestRate : Nat) : Nat :=
  stateClaimRate - underlyingInterestRate

theorem article1619_noExcessIfStateRateAtMostUnderlying (stateRate underlyingRate : Nat)
    (noExcess : stateRate ≤ underlyingRate) :
    article1619AdditionalIndemnityRate stateRate underlyingRate = 0 :=
  Nat.sub_eq_zero_of_le noExcess

def article1620InterestMayBearInterest (authorizedByAgreement authorizedByLaw
    furtherInterestExpresslyDemandedInSuit : Bool) : Bool :=
  authorizedByAgreement || authorizedByLaw || furtherInterestExpresslyDemandedInSuit

/--
The assessed prevention ceiling considers the circumstances, including the
gravity of fault, the debtor's patrimonial situation, reparatory liability
already incurred, and any payment of reparatory damages assumed by a third party.
-/
def article1621PunitiveAwardWithinLimits (awardAuthorizedByLaw : Bool)
    (proposedAward sufficientForPrevention : Nat) : Bool :=
  awardAuthorizedByLaw && decide (proposedAward ≤ sufficientForPrevention)

inductive PenalClauseRemedy where
  | penalty
  | specificPerformance
  | both
  deriving Repr, DecidableEq

/--
The penalty in art. 1622 is a classified advance assessment of damages for
nonperformance. The two remedies can be combined only for a mere-delay penalty.
-/
def article1622PermitsRemedy (remedy : PenalClauseRemedy) (penalClauseTriggered
    specificPerformanceAvailable penaltyStipulatedForMereDelay : Bool) : Bool :=
  match remedy with
  | .penalty => penalClauseTriggered
  | .specificPerformance => specificPerformanceAvailable
  | .both => penalClauseTriggered && specificPerformanceAvailable &&
      penaltyStipulatedForMereDelay

theorem article1622_combiningRemediesRequiresMereDelay
    (triggered performanceAvailable mereDelay : Bool) :
    article1622PermitsRemedy .both triggered performanceAvailable mereDelay = true ↔
      triggered = true ∧ performanceAvailable = true ∧ mereDelay = true := by
  simp [article1622PermitsRemedy, and_assoc]

/-- The creditor may claim the stipulated amount without proving the injury. -/
def article1623StipulatedPenalty (creditorInvokesTriggeredClause : Bool) (amount : Nat) :
    Option Nat :=
  if creditorInvokesTriggeredClause then some amount else none

def article1623PenaltyMayBeReduced (creditorBenefitedFromPartialPerformance
    clauseAbusive : Bool) : Bool :=
  creditorBenefitedFromPartialPerformance || clauseAbusive

inductive Article1624PenaltyOption where
  | wholeAgainstResponsibleDebtor
  | sharesAgainstEachWithRecourseAgainstResponsibleDebtor
  deriving Repr, DecidableEq

/-- Alternative enforcement routes for the classified indivisible, non-solidary case. -/
def article1624AvailablePenaltyOptions (obligationWithPenaltyIsIndivisible obligationSolidary
    nonperformanceCausedByOnlyOneCoDebtor : Bool) : List Article1624PenaltyOption :=
  if obligationWithPenaltyIsIndivisible && !obligationSolidary &&
      nonperformanceCausedByOnlyOneCoDebtor then
    [.wholeAgainstResponsibleDebtor, .sharesAgainstEachWithRecourseAgainstResponsibleDebtor]
  else []

structure Article1625PenaltyRoutes where
  ordinarySharesOfNonperformingDebtorsOnly : Bool
  referToSolidarityRules : Bool
  wholeFromObstructingDebtorOthersSharesWithRecourse : Bool
  deriving Repr, DecidableEq

/--
Classify the ordinary route and each exception for a divisible obligation with
a penal clause. When both exceptions are present, their interaction is left open.
-/
def article1625PenaltyRoutes (solidary penaltyWasStipulatedToPreventPartialPayment
    oneCoDebtorPreventedWholePerformance : Bool) : Article1625PenaltyRoutes :=
  let obstructionException :=
    penaltyWasStipulatedToPreventPartialPayment && oneCoDebtorPreventedWholePerformance
  ⟨!solidary && !obstructionException, solidary, obstructionException⟩

def article1626MayPreserveRight (measureNecessary measureUseful : Bool) : Bool :=
  measureNecessary || measureUseful

inductive ObliqueActionStage where
  | institution
  | judgment
  deriving Repr, DecidableEq

structure Article1627ObliqueActionFacts where
  claimCertain : Bool
  claimLiquid : Bool
  claimExigible : Bool
  debtorRefusesOrNeglectsToExerciseRight : Bool
  creditorPrejudicedByRefusalOrNeglect : Bool
  rightStrictlyPersonalToDebtor : Bool
  deriving Repr

/-- In art. 1628, liquidity and exigibility are required at judgment but can be absent at filing. -/
def Article1627ObliqueActionFacts.meetsClaimTimingRequirements
    (facts : Article1627ObliqueActionFacts) (stage : ObliqueActionStage) : Bool :=
  facts.claimCertain && match stage with
  | .institution => true
  | .judgment => facts.claimLiquid && facts.claimExigible

/-- The creditor exercises the right or action in the debtor's name. -/
def Article1627ObliqueActionFacts.mayProceedInDebtorsName
    (facts : Article1627ObliqueActionFacts) (stage : ObliqueActionStage) : Bool :=
  facts.meetsClaimTimingRequirements stage && facts.debtorRefusesOrNeglectsToExerciseRight &&
    facts.creditorPrejudicedByRefusalOrNeglect && !facts.rightStrictlyPersonalToDebtor

theorem Article1627ObliqueActionFacts.meetsClaimTimingAtJudgment_iff
    (facts : Article1627ObliqueActionFacts) :
    facts.meetsClaimTimingRequirements .judgment = true ↔
      facts.claimCertain = true ∧ facts.claimLiquid = true ∧ facts.claimExigible = true := by
  simp [meetsClaimTimingRequirements]

end QuebecLaw.Obligations
