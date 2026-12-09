import Std.Internal.Rat

namespace QuebecLaw.CourtsOfJustice.JudicialPensionPartition

open Std.Internal (Rat)

/-- Sections 1–2. Applications for an assessment statement and delivery deadline. -/
def assessmentApplicationComplies (identificationComplete civilStatusEvidence proceedingEvidence
    certifiedEmploymentInformation : Prop) : Prop :=
  identificationComplete ∧ civilStatusEvidence ∧ proceedingEvidence ∧ certifiedEmploymentInformation

def cohabitationStatementApplicationComplies (bothSigned identificationComplete civilStatusAttested
    cohabitationAttested extraAttestationWhenRequired certifiedEmploymentInformation : Prop) :
    Prop :=
  bothSigned ∧ identificationComplete ∧ civilStatusAttested ∧ cohabitationAttested ∧
    extraAttestationWhenRequired ∧ certifiedEmploymentInformation

def withinDaysAfter (startDay eventDay limit : Nat) : Prop :=
  startDay ≤ eventDay ∧ eventDay ≤ startDay + limit

def statementTimely (completeApplicationReceipt statementDelivery : Nat) : Prop :=
  withinDaysAfter completeApplicationReceipt statementDelivery 90

def statementPresumedAccurate (valuesAtAssessment basedOnInformationKnownByStatementDate : Prop) :
    Prop :=
  valuesAtAssessment ∧ basedOnInformationKnownByStatementDate

/-- Section 3. The older Part VI rule can also lead to the age-70 route. -/
def deemedDeferredPensionAge (partVI1OrHistoricalPartVIAge70 : Bool) : Nat :=
  if partVI1OrHistoricalPartVIAge70 then 70 else 65

/-- Sections 4–6 and 16. Use the corresponding service duration, calendar-day,
pension or total benefits numerator and denominator. -/
def proportionalAllocation (base numerator denominator : Rat) : Option Rat :=
  if denominator = 0 then none else some (base * numerator / denominator)

/-- Section 7. Accrued statutory interest is computed separately. -/
def refundValue (paid transferred accruedInterest : Rat) : Rat :=
  paid + transferred + accruedInterest

/-- Sections 8–10. Main actuarial weighting and value aggregation.
CIA adjustments and the statutory indexing table must be supplied independently. -/
def weightedActuarialValue (maleValue femaleValue : Rat) : Rat :=
  maleValue * 4 / 5 + femaleValue / 5

def rawPartialIndexInterestRate (nonIndexedInterestRate partialIndexingRate : Rat) : Option Rat :=
  if 1 + partialIndexingRate = 0 then none
  else some ((1 + nonIndexedInterestRate) / (1 + partialIndexingRate) - 1)

def accruedIndexedValue (fullyIndexed overOne overThree greaterOfHalfOrOverThree : Rat) : Rat :=
  fullyIndexed + overOne + overThree + greaterOfHalfOrOverThree

def payablePensionValue (actuarialValueAtAssessment : Rat) : Rat :=
  actuarialValueAtAssessment

/-- Sections 11–13. Payment application and proof. -/
def destinationDefinitionSource : String := "R-15.1, r. 6, ss. 18, 29 and 30"

def paymentApplicationComplies (assessmentAppliedForPreviously identificationComplete
    applicableSupportingDocuments : Prop) : Prop :=
  assessmentAppliedForPreviously ∧ identificationComplete ∧ applicableSupportingDocuments

def qualifyingCohabitationAgreement (signedBeforeNotaryOrAdvocate jointSwornDeclaration
    bothSignedWithinTwelveMonths : Prop) : Prop :=
  signedBeforeNotaryOrAdvocate ∨ (jointSwornDeclaration ∧ bothSignedWithinTwelveMonths)

/-- Sections 14–15. The transfer deadline is 120 days after the choice period expires. -/
def spouseChoiceTimely (statementMailed choiceProvided : Nat) : Prop :=
  withinDaysAfter statementMailed choiceProvided 60

def transferTimely (choicePeriodExpiry transferDay : Nat) : Prop :=
  withinDaysAfter choicePeriodExpiry transferDay 120

inductive TransferDestination where
  | annuity | lockedInAccount | lifeIncomeFund | retirementSavingsPlan
  | retirementIncomeFund | heirs
  deriving DecidableEq

def destinationAllowed (destination : TransferDestination) (spouseDied refundEntitlement
    spouseRequestedLockedInRoute : Prop) : Prop :=
  match destination with
  | .heirs => spouseDied
  | .annuity | .lockedInAccount | .lifeIncomeFund =>
      ¬ spouseDied ∧ (¬ refundEntitlement ∨ spouseRequestedLockedInRoute)
  | .retirementSavingsPlan | .retirementIncomeFund => ¬ spouseDied ∧ refundEntitlement

/-- Section 17. Transition rate and full annual compounding. Supply the
actuarial treatment of a fractional year separately. -/
def awardInterestRate (assessmentBeforeJune1_2001 : Bool) (scheduleVIIRate : Rat) : Rat :=
  if assessmentBeforeJune1_2001 then 534 / 10000 else scheduleVIIRate

def annualCompoundedAmount (principal rate : Rat) (fullYears : Nat) : Rat :=
  (List.replicate fullYears (1 + rate)).foldl (· * ·) principal

/-- Sections 18–20. Identify the correct category, date and indexation
component before computing a reduction. -/
def accruedBenefitReduction (originalBenefit assignedAmount interestSinceAssessment : Rat) : Rat :=
  originalBenefit - (assignedAmount + interestSinceAssessment)

def indexedComponentReduction (originalComponent correspondingAssignedPension : Rat) : Rat :=
  originalComponent - correspondingAssignedPension

/-- Sections 21–22. Month counts differ by route. Only the early adjustment
is capped at 65 percent. -/
def earlyReductionAmount (pensionEquivalent : Rat) (monthsEarly : Nat) : Rat :=
  pensionEquivalent * (1 - Std.Internal.mkRat (Int.ofNat (min monthsEarly 130)) 200)

def lateReductionAmount (pensionEquivalent : Rat) (monthsLate : Nat) : Rat :=
  pensionEquivalent * (1 + Std.Internal.mkRat (Int.ofNat monthsLate) 200)

/-- Sections 23–24. Refund following cessation of payments and death. -/
def discontinuedAdvantageRefund (paidWithInterest awarded assessedBenefits
    paidThroughAssessmentWithInterest : Rat) : Option Rat :=
  (proportionalAllocation paidThroughAssessmentWithInterest awarded assessedBenefits).map
    (paidWithInterest - ·)

def deathRefundAfterPartition (refund assignedAmount eligibleInterest : Rat) : Rat :=
  accruedBenefitReduction refund assignedAmount eligibleInterest

/-- Section 24.1. Reuse the actuarial basis used for the initial valuation. -/
def actuarialBasisComplies (initialValuationMethodAndAssumptionsReused : Prop) : Prop :=
  initialValuationMethodAndAssumptionsReused

/-- Section 25. -/
def predecessorOrder : String := "460-92"

end QuebecLaw.CourtsOfJustice.JudicialPensionPartition
