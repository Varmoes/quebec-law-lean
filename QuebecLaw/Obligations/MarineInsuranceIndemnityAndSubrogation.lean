import QuebecLaw.Obligations.MarineInsuranceAverageAndIndemnity

namespace QuebecLaw.Obligations

/-- Both values must use the same basis. A group in a single valuation and an
element within a group follow the same proportional allocation. -/
def article2611ApportionedInsuredValue
    (totalInsuredValue partInsurableValue wholeInsurableValue : Nat) :
    Option MarineIndemnityFraction :=
  if wholeInsurableValue == 0 || wholeInsurableValue < partInsurableValue then none
  else some ⟨totalInsuredValue * partInsurableValue, wholeInsurableValue⟩

/-- The net arrived sound value basis is available where separate invoice value,
quality or description cannot be ascertained. -/
def article2611MayUseNetArrivedSoundValues
    (distinctKindsOfGoods separateInvoiceValueQualityOrDescriptionUnascertainable : Bool) :
    Bool :=
  distinctKindsOfGoods && separateInvoiceValueQualityOrDescriptionUnascertainable

/-- For general average contribution paid or due, or salvage charges owed.
The supplied contributory value incorporates any applicable deduction from that
value. The particular-average amount deducted here must be covered and must
also be deductible from the contributory value. -/
def article2612ContributionIndemnity (charge contributoryValue insuredValue
    qualifyingParticularAverageCompensation : Nat) : Option MarineIndemnityFraction :=
  if contributoryValue == 0 then none
  else
    let netInsuredValue := insuredValue - qualifyingParticularAverageCompensation
    some ⟨charge * min netInsuredValue contributoryValue, contributoryValue⟩

def article2613CivilLiabilityIndemnity (amountPaidOrPayableToThirdPersons coverageAmount : Nat) :
    Nat :=
  min amountPaidOrPayableToThirdPersons coverageAmount

/-- Loss not expressly addressed is measured under the subsection as far as possible. -/
def article2614UseSubsectionByAnalogy (lossNotExpresslyAddressed : Bool) : Bool :=
  lossNotExpresslyAddressed

inductive Article2615LossOfPart where
  | generalAverageSacrifice
  | totalLossOfApportionablePart
  | other
  deriving Repr, DecidableEq

/-- Assumes a warranty free from particular average and otherwise applicable insurance. -/
def article2615MayRecoverForLossOfPart : Article2615LossOfPart → Bool
  | .generalAverageSacrifice | .totalLossOfApportionablePart => true
  | .other => false

inductive Article2616MarineExpense where
  | salvage
  | properlyIncurredToAvertCoveredLoss
  | other
  deriving Repr, DecidableEq

/-- These otherwise qualifying charges are recoverable despite the particular-average warranty. -/
def article2616ExpenseRecoverableDespiteWarranty : Article2616MarineExpense → Bool
  | .salvage | .properlyIncurredToAvertCoveredLoss => true
  | .other => false

inductive Article2616PercentageComponent where
  | particularAverageLoss
  | generalAverageLoss
  | particularCharges
  | lossAscertainmentExpense
  deriving Repr, DecidableEq

def article2616CountsTowardParticularAveragePercentage : Article2616PercentageComponent → Bool
  | .particularAverageLoss => true
  | .generalAverageLoss | .particularCharges | .lossAscertainmentExpense => false

/-- Amounts are otherwise recoverable under the subsection. The unchanged
suing and labouring liability is assessed separately. -/
def article2617SuccessiveLossIndemnity (firstLossIndemnity subsequentLossIndemnity : Nat)
    (unrepairedAndUnreplacedPartialLossFollowedByTotalUnderSameContract : Bool) : Nat :=
  if unrepairedAndUnreplacedPartialLossFollowedByTotalUnderSameContract then subsequentLossIndemnity
  else firstLossIndemnity + subsequentLossIndemnity

inductive Article2618SuingAndLabouringExpense where
  | properlyIncurredUnderClauseForCoveredLoss
  | generalAverageLossOrContribution
  | salvage
  | relatesToUncoveredLoss
  deriving Repr, DecidableEq

/-- Total loss payment or a particular-average warranty does not displace the
supplementary suing and labouring clause. -/
def article2618ExpenseRecoverableUnderClause : Article2618SuingAndLabouringExpense → Bool
  | .properlyIncurredUnderClauseForCoveredLoss => true
  | .generalAverageLossOrContribution | .salvage | .relatesToUncoveredLoss => false

def article2619MitigationDutyMet (reasonableMeasuresTakenToAvertOrMinimizeLoss : Bool) : Bool :=
  reasonableMeasuresTakenToAvertOrMinimizeLoss

inductive MarineLossIndemnified where
  | totalWhole
  | totalApportionablePartOfGoods
  | particularAverage (indemnityPaid : Nat)
  deriving Repr, DecidableEq

inductive MarineSubrogationEffect where
  | acquiresInterestInRemainderAndSubrogated
  | subrogatedToAmountPaidWithoutInterestInProperty (indemnityPaid : Nat)
  deriving Repr, DecidableEq

/-- Both forms of subrogation run from the event causing the loss. Total loss
may involve the whole property or an apportionable part of goods. -/
def article2620SubrogationEffect : MarineLossIndemnified → MarineSubrogationEffect
  | .totalWhole | .totalApportionablePartOfGoods => .acquiresInterestInRemainderAndSubrogated
  | .particularAverage paid => .subrogatedToAmountPaidWithoutInterestInProperty paid

end QuebecLaw.Obligations
