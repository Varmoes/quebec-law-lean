namespace QuebecLaw.Obligations

/-- Procedural grounds for proceeding without judicial action; substantive grounds are separate. -/
def article1605MayProceedWithoutAction (defaultByOperationOfLawForNonperformance
    failedToPerformWithinDemandPeriod : Bool) : Bool :=
  defaultByOperationOfLawForNonperformance || failedToPerformWithinDemandPeriod

inductive ContractEndRemedy where
  | resolution
  | resiliation
  deriving Repr, DecidableEq

inductive Article1606Effect where
  | deemedNeverExistedAndReciprocalRestitution
  | endsForFutureOnly
  deriving Repr, DecidableEq

def ContractEndRemedy.effectUnderArticle1606 (remedy : ContractEndRemedy) : Article1606Effect :=
  match remedy with
  | .resolution => .deemedNeverExistedAndReciprocalRestitution
  | .resiliation => .endsForFutureOnly

inductive CompensatoryInjuryKind where
  | bodily
  | moral
  | material
  deriving Repr, DecidableEq

def article1607DamagesGround (injury : Option CompensatoryInjuryKind)
    (immediateAndDirectConsequenceOfDebtorDefault : Bool) : Bool :=
  injury.isSome && immediateAndDirectConsequenceOfDebtorDefault

/-- The ordinary no-alteration rule is subject to the proven extent of subrogation. -/
def article1608ThirdPartyBenefitDoesNotAlter (thirdPersonSubrogatedAsToBenefit : Bool) : Bool :=
  !thirdPersonSubrogatedAsToBenefit

inductive Article1609Instrument where
  | acquittance
  | transaction
  | statement
  | other
  deriving Repr, DecidableEq

inductive Article1609ObtainingPerson where
  | debtor
  | insurer
  | representativeOfDebtorOrInsurer
  | other
  deriving Repr, DecidableEq

/--
The instrument relates to the specified injury. Elapsed days are a
preclassified count from the injury-causing event.
-/
def article1609InstrumentWithoutEffect (instrument : Article1609Instrument)
    (obtainedFromCreditorBy : Article1609ObtainingPerson)
    (relatedInjury : CompensatoryInjuryKind) (prejudicialToCreditor : Bool) (elapsedDays : Nat) : Bool :=
  instrument != .other && obtainedFromCreditorBy != .other && relatedInjury != .material &&
    prejudicialToCreditor && decide (elapsedDays ≤ 30)

def article1610DamagesRightAssignable (arisesFromInfringementOfPersonalityRight : Bool) : Bool :=
  !arisesFromInfringementOfPersonalityRight

/-- This rule covers punitive as well as compensatory damages. -/
def article1610DamagesRightTransmissible (arisesFromInfringementOfPersonalityRight
    recipientIsHeir : Bool) : Bool :=
  !arisesFromInfringementOfPersonalityRight || recipientIsHeir

structure FutureCompensatoryInjury where
  amount : Nat
  certain : Bool
  assessable : Bool
  deriving Repr

/-- The loss, deprived profit, and separately stated future injury are disjoint assessed amounts. -/
def article1611CompensatoryAmount (loss deprivedProfit : Nat)
    (future : FutureCompensatoryInjury) : Nat :=
  loss + deprivedProfit + if future.certain && future.assessable then future.amount else 0

theorem article1611_excludesUncertainFutureInjury (loss profit : Nat)
    (future : FutureCompensatoryInjury) (uncertain : future.certain = false) :
    article1611CompensatoryAmount loss profit future = loss + profit := by
  simp [article1611CompensatoryAmount, uncertain]

/-- The trade secret owner's compensable loss includes these recognized investment costs. -/
def article1612TradeSecretInvestmentLoss (acquisition perfection use : Nat) : Nat :=
  acquisition + perfection + use

/-- Royalties may be used to compensate deprived trade secret profit. -/
def article1612RoyaltiesMayCompensate (compensatesDeprivedTradeSecretProfit : Bool) : Bool :=
  compensatesDeprivedTradeSecretProfit

/--
Contractual damages must remain immediate and direct even where the
nonperformance is due to intentional or gross fault.
-/
def article1613ContractualDamagesWithinLimit (immediateAndDirect foreseenOrForeseeableAtFormation
    intentionalOrGrossFaultCausedNonperformance : Bool) : Bool :=
  immediateAndDirect && (foreseenOrForeseeableAtFormation || intentionalOrGrossFaultCausedNonperformance)

theorem article1613_excludesIndirectLoss (foreseeable seriousFault : Bool) :
    article1613ContractualDamagesWithinLimit false foreseeable seriousFault = false := rfl

/-- Refers future bodily injury to rates set by regulation when those rates exist. -/
def article1614RegulatoryDiscountRatesApply (futureAspectOfBodilyInjury
    applicableRatesSet : Bool) : Bool :=
  futureAspectOfBodilyInjury && applicableRatesSet

def article1615CourtMayReserveAdditionalDamages (awardsBodilyDamages
    physicalCourseCannotBeDeterminedPreciselyAtJudgment : Bool)
    (reservationWholeMonths : Nat) : Bool :=
  awardsBodilyDamages && physicalCourseCannotBeDeterminedPreciselyAtJudgment &&
    decide (0 < reservationWholeMonths ∧ reservationWholeMonths ≤ 36)

def article1616DefaultLumpSumApplies (partiesAgreedOtherwise : Bool) : Bool :=
  !partiesAgreedOtherwise

/-- A court order may provide periodic payment in whole or part, with possible fixed indexation. -/
def article1616CourtMayOrderPeriodicPayments (bodilyInjury creditorIsMinor : Bool) : Bool :=
  bodilyInjury && creditorIsMinor

/-- The remaining amount is payable immediately at a discounted value if demanded in time. -/
def article1616MayDemandDiscountedBalance (courtOrderedPeriodicPayments
    hasAmountStillReceivable demandWithinThreeMonthsAfterAttainingFullAge : Bool) : Bool :=
  courtOrderedPeriodicPayments && hasAmountStillReceivable &&
    demandWithinThreeMonthsAfterAttainingFullAge

end QuebecLaw.Obligations
