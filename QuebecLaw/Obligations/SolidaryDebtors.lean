namespace QuebecLaw.Obligations

/-- A solidarity stipulation is not counted as a ground of indivisibility under article 1521. -/
def article1521IndivisibilityEstablished (independentGroundOfIndivisibility : Bool) : Bool :=
  independentGroundOfIndivisibility

inductive Article1522PerformanceRule where
  | performedAsIndivisibleBetweenPartiesButDivisibleAmongHeirs
  | specialRuleDoesNotApply
  deriving Repr, DecidableEq

def article1522PerformanceRule (obligationDivisible : Bool) (debtors creditors : Nat) :
    Article1522PerformanceRule :=
  if obligationDivisible && decide (debtors = 1 ∧ creditors = 1) then
    .performedAsIndivisibleBetweenPartiesButDivisibleAmongHeirs
  else
    .specialRuleDoesNotApply

/--
Identifies the scope of each debtor's obligation rather than its present
enforceability. A condition or term may affect enforceability.
-/
structure Article1523CoDebtFacts where
  severalDebtorsOweSameThingToCreditor : Bool
  eachSeparatelyCompellableToPerformWholeObligation : Bool
  fullPerformanceByOneReleasesOthersTowardCreditor : Bool
  deriving Repr

def Article1523CoDebtFacts.meetsSolidaryDefinition (facts : Article1523CoDebtFacts) : Bool :=
  facts.severalDebtorsOweSameThingToCreditor &&
    facts.eachSeparatelyCompellableToPerformWholeObligation &&
    facts.fullPerformanceByOneReleasesOthersTowardCreditor

theorem Article1523CoDebtFacts.meetsSolidaryDefinition_iff (facts : Article1523CoDebtFacts) :
    facts.meetsSolidaryDefinition = true ↔
      facts.severalDebtorsOweSameThingToCreditor = true ∧
        facts.eachSeparatelyCompellableToPerformWholeObligation = true ∧
        facts.fullPerformanceByOneReleasesOthersTowardCreditor = true := by
  simp [meetsSolidaryDefinition, and_assoc]

inductive Article1524Difference where
  | conditionAppliesToOne
  | termAllowedToOne
  | otherDifferenceInObligationToPerformSameThing
  deriving Repr, DecidableEq

/-- Different modalities do not in themselves prevent solidarity when its requirements are met. -/
def article1524SolidaryDespiteDifference (facts : Article1523CoDebtFacts)
    (_difference : Article1524Difference) : Bool :=
  facts.meetsSolidaryDefinition

inductive Article1525EconomicActivity where
  | producingOrRealizingProperty
  | administeringProperty
  | alienatingProperty
  | providingService
  | other
  deriving Repr, DecidableEq

/-- The activity may be carried on by one or more persons and need not be commercial. -/
def article1525OperationOfEnterprise (organizedEconomicActivity : Bool)
    (activity : Article1525EconomicActivity) : Bool :=
  organizedEconomicActivity &&
    match activity with
    | .producingOrRealizingProperty | .administeringProperty | .alienatingProperty |
      .providingService => true
    | .other => false

inductive Article1525SolidarityBasis where
  | expressStipulationOrLaw
  | presumedEnterpriseObligation
  | notEstablishedUnderArticle1525
  deriving Repr, DecidableEq

def article1525SolidarityBasis (expressStipulation providedByLaw
    contractedForServiceOrOperationOfEnterprise : Bool) : Article1525SolidarityBasis :=
  if expressStipulation || providedByLaw then .expressStipulationOrLaw
  else if contractedForServiceOrOperationOfEnterprise then .presumedEnterpriseObligation
  else .notEstablishedUnderArticle1525

/-- The count is the number of persons whose faults caused the injury at issue. -/
def article1526ReparationObligationSolidary (obligationExtraContractual : Bool)
    (personsAtFaultCausingInjury : Nat) : Bool :=
  obligationExtraContractual && decide (2 ≤ personsAtFaultCausingInjury)

theorem article1526_reparationSolidary_iff (extraContractual : Bool) (personsAtFault : Nat) :
    article1526ReparationObligationSolidary extraContractual personsAtFault = true ↔
      extraContractual = true ∧ 2 ≤ personsAtFault := by
  simp [article1526ReparationObligationSolidary]

structure Article1527DebtorConduct where
  faultCausedImpossibility : Bool
  inDefaultWhenPerformanceBecameImpossible : Bool
  deriving Repr

def Article1527DebtorConduct.triggersRule (conduct : Article1527DebtorConduct) : Bool :=
  conduct.faultCausedImpossibility || conduct.inDefaultWhenPerformanceBecameImpossible

inductive Article1527PaymentEffect where
  | equivalentAndExposureToAdditionalDamages
  | equivalentOnly
  | outsideRule
  deriving Repr, DecidableEq

/--
For a solidary debtor when specific performance has become impossible. The
other-debtor flag concerns another debtor's fault causing impossibility or
default at that time. The exposure branch does not establish an award.
-/
def article1527PaymentEffect (specificPerformanceBecameImpossible : Bool)
    (debtor : Article1527DebtorConduct) (anotherDebtorTriggersRule : Bool) :
    Article1527PaymentEffect :=
  if !specificPerformanceBecameImpossible then .outsideRule
  else if debtor.triggersRule then .equivalentAndExposureToAdditionalDamages
  else if anotherDebtorTriggersRule then .equivalentOnly
  else .outsideRule

theorem article1527_exposureToAdditionalDamages_iff (impossible : Bool)
    (debtor : Article1527DebtorConduct) (anotherTriggersRule : Bool) :
    article1527PaymentEffect impossible debtor anotherTriggersRule =
      .equivalentAndExposureToAdditionalDamages ↔
      impossible = true ∧ debtor.triggersRule = true := by
  cases impossible <;> cases anotherTriggersRule <;>
    simp [article1527PaymentEffect]

inductive Article1528DemandRule where
  | paymentMayBeSoughtWithoutBenefitOfDivision
  | outsideSolidaryDebtorRule
  deriving Repr, DecidableEq

def article1528DemandRule (chosenDebtorSolidarilyLiable : Bool) : Article1528DemandRule :=
  if chosenDebtorSolidarilyLiable then .paymentMayBeSoughtWithoutBenefitOfDivision
  else .outsideSolidaryDebtorRule

inductive Article1529ActionEffect where
  | retainsRemedyAgainstOthersAndDefendantMayImplead
  | outsideSolidaryDebtorRule
  deriving Repr, DecidableEq

/-- The action itself does not eliminate the remedy against other solidary debtors. -/
def article1529ActionEffect (actionInstitutedAgainstSolidaryDebtor : Bool) :
    Article1529ActionEffect :=
  if actionInstitutedAgainstSolidaryDebtor then .retainsRemedyAgainstOthersAndDefendantMayImplead
  else .outsideSolidaryDebtorRule

inductive Article1530Defense where
  | personalToDebtorSued
  | commonToAllCoDebtors
  | purelyPersonalToOtherCoDebtors
  deriving Repr, DecidableEq

def Article1530Defense.availableToDebtorSued (defense : Article1530Defense) : Bool :=
  match defense with
  | .personalToDebtorSued | .commonToAllCoDebtors => true
  | .purelyPersonalToOtherCoDebtors => false

/-- The classified loss was caused by the creditor and concerns a subrogable security or right. -/
def article1531ReleaseInCents (creditorCausedLossOfSubrogableSecurityOrRight : Bool)
    (outstandingObligationInCents lostValueInCents : Nat) : Nat :=
  if creditorCausedLossOfSubrogableSecurityOrRight then
    min outstandingObligationInCents lostValueInCents
  else
    0

theorem article1531_releaseNoMoreThanLostValue (qualifiedLoss : Bool)
    (outstanding lostValue : Nat) :
    article1531ReleaseInCents qualifiedLoss outstanding lostValue ≤ lostValue := by
  cases qualifiedLoss <;> simp [article1531ReleaseInCents, Nat.min_le_right]

/--
After renunciation with respect to one debtor, returns the whole outstanding
debt for a different debtor who remains solidarily liable.
-/
def article1532RetainedSolidaryClaimInCents (renunciationAsToAnotherDebtor
    chosenDebtorRemainsSolidarilyLiable : Bool) (outstandingDebtInCents : Nat) :
    Option Nat :=
  if renunciationAsToAnotherDebtor && chosenDebtorRemainsSolidarilyLiable then
    some outstandingDebtInCents
  else
    none

end QuebecLaw.Obligations
