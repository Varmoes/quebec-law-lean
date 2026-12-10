/-! Partial historical A-25, r. 3.1 model. Fractional cent calculations
preserve exact amounts until the prescribed rounding stage. -/
namespace QuebecLaw.AutomobileInsurance.HistoricalContributionPayments

/-- Validity depends on verifying the historical applicable version. Dates use
YYYYMMDD. Section 53 supplies special transitional timing. -/
def historicalApplicability (date : Nat) (versionVerified : Prop) : Prop :=
  date < 20151001 ∧ versionVerified

def historicalRule (date : Nat) (versionVerified rule : Prop) : Prop :=
  historicalApplicability date versionVerified ∧ rule

structure ContributionFraction where
  numeratorCents : Nat
  denominator : Nat
  deriving DecidableEq

def ContributionFraction.whole (cents : Nat) : ContributionFraction := ⟨cents, 1⟩

def ContributionFraction.add (first second : ContributionFraction) : ContributionFraction :=
  ⟨first.numeratorCents * second.denominator + second.numeratorCents * first.denominator,
    first.denominator * second.denominator⟩

def prorate (coveredCents months divisor : Nat) : ContributionFraction :=
  ⟨coveredCents * months, divisor⟩

def seasonalContribution (baseCents : Nat) (rates : List Nat) (divisor : Nat) :
    ContributionFraction := prorate baseCents rates.sum divisor

/-- Months and percentages are taken under section 13. The divisor includes
both percentage conversion and section 29(b)'s one-half amount. -/
def probationaryMotorcycleFraction (baseCents : Nat) (ratesIncludingLastMonth : List Nat) :
    ContributionFraction := seasonalContribution baseCents ratesIncludingLastMonth.dropLast 200

def probationaryNonMotorcycleFraction (baseCents monthsIncludingParts : Nat) :
    ContributionFraction := prorate baseCents (monthsIncludingParts - 1) 24

def cappedMotorcyclePoints (mixedClasses : Bool) (points : Nat) : Nat :=
  if mixedClasses then min 3 points else points

def demeritBracketIndex (points : Nat) : Nat :=
  if points = 0 then 0 else if points ≤ 3 then 1 else if points ≤ 6 then 2
  else if points ≤ 9 then 3 else if points ≤ 14 then 4 else 5

/-- Section 28 table. Each displayed class category uses these same values. -/
def probationaryRateCents (year : Nat) (adjusted2012 : Bool) (points : Nat) : Option Nat :=
  let rates : List Nat := match year with
    | 2012 => if adjusted2012 then [12568, 18899, 27522, 35504, 47798, 71834]
              else [12567, 18899, 27533, 35490, 47756, 71790]
    | 2013 => [12476, 19662, 26232, 34966, 40024, 82350]
    | 2014 => [12588, 19839, 26468, 35281, 40384, 83091]
    | 2015 => [12789, 20156, 26891, 35845, 41030, 84420]
    | _ => []
  rates[demeritBracketIndex points]?

def startsNewSection30Lookback (issueDate fiveYearAnniversaryFromOldStart : Nat) : Prop :=
  fiveYearAnniversaryFromOldStart < issueDate

def section30ShiftComplete (issueDate fiveYearAnniversaryFromNewStart : Nat) : Prop :=
  issueDate < fiveYearAnniversaryFromNewStart

def contributionAfterCredit (due qualifyingWholeMonthCredit : Nat) : Nat :=
  due - qualifyingWholeMonthCredit

/-- Rounds a nonnegative rational number to the nearest whole unit, ties up.
The denominator must be positive for the computation to represent a fraction. -/
def roundHalfUp (numerator denominator : Nat) : Nat :=
  (2 * numerator + denominator) / (2 * denominator)

def cpiAverageTenths (monthlyIndicesInTenths : List Nat) : Nat :=
  roundHalfUp monthlyIndicesInTenths.sum monthlyIndicesInTenths.length

def partialCpiDataMayBeUsed (incompleteOnSeptember23 : Prop) : Prop :=
  incompleteOnSeptember23

/-- Section 28. Base contribution by year and demerit bracket, with separate §25 revocation surcharge and three-point motorcycle ceiling for mixed classes. -/
def probationaryIssueContribution
    (ordinaryCombinedOrSingleCents revocationSurchargeCents : Nat) : Nat :=
  ordinaryCombinedOrSingleCents + revocationSurchargeCents

/-- Section 29. Adds monthly non-motorcycle and applicable motorcycle parts and §28 surcharge for C-24.2 s. 92.0.1 cases. -/
def specialProbationaryContribution
    (nonMotorcycleFraction motorcycleFraction : ContributionFraction) (surchargeCents : Nat) : ContributionFraction :=
  nonMotorcycleFraction.add (motorcycleFraction.add (ContributionFraction.whole surchargeCents))

/-- Section 30. Same charge structure after §180 revocation or suspension, with separate input for the two-year window shift. -/
def postRevocationProbationaryContribution
    (nonMotorcycleFraction motorcycleFraction : ContributionFraction) (surchargeCents : Nat) : ContributionFraction :=
  specialProbationaryContribution nonMotorcycleFraction motorcycleFraction surchargeCents

/-- Section 31. Section 30 structure without surcharge after voluntary cancellation or §187.1 revocation. -/
def probationaryReissueWithoutSurcharge
    (nonMotorcycleFraction motorcycleFraction : ContributionFraction) : ContributionFraction :=
  specialProbationaryContribution nonMotorcycleFraction motorcycleFraction 0

/-- Section 32. Credit eligibility within three years, for unused complete months. -/
def probationaryCreditEligible
    (priorLicenceRevoked reimbursementEntitled notRequested : Prop) (reissueDate threeYearAnniversary : Nat) : Prop :=
  priorLicenceRevoked ∧ reimbursementEntitled ∧ notRequested ∧ reissueDate ≤ threeYearAnniversary

/-- Section 33. $119.56 archived annual rate multiplied by chargeable months over 12. -/
def interlockRestrictedContribution
    (monthsIncludingParts : Nat) : ContributionFraction :=
  prorate 11956 (monthsIncludingParts - 1) 12

/-- Section 34. Classes 1–5 monthly proration, using §11 annual input. -/
def livelihoodRestrictedContribution
    (annualCents monthsIncludingParts : Nat) : ContributionFraction :=
  prorate annualCents (monthsIncludingParts - 1) 12

/-- Section 35. Motorcycle-only livelihood contribution using §13 percentages and excluding the last month. -/
def motorcycleRestrictedContribution
    (annualCents : Nat) (ratesIncludingLastMonth : List Nat) : ContributionFraction :=
  seasonalContribution annualCents ratesIncludingLastMonth.dropLast 100

/-- Section 36. Sum of §§34–35 with three-point motorcycle cap. -/
def mixedRestrictedContribution
    (ordinary motorcycleWithPointCap : ContributionFraction) : ContributionFraction :=
  ordinary.add motorcycleWithPointCap

/-- Section 37. Credit eligibility for restricted issue and three-year deadline. -/
def restrictedCreditEligible
    (eligibleRefund notRequested : Prop) (issueDate threeYearAnniversary : Nat) : Prop :=
  eligibleRefund ∧ notRequested ∧ issueDate ≤ threeYearAnniversary

/-- Section 38. 2012 rate override at $140.29 before historical adjustment. -/
def restrictedIssue2012Contribution
    (monthsIncludingParts : Nat) : ContributionFraction :=
  prorate 14029 (monthsIncludingParts - 1) 12

/-- Section 39. Request, qualifying event, claimant and licence exclusions. -/
def refundEligible
    (request voluntaryCancellationRevocationOrSuspension claimantIsHolderHeirOrLegatee learnerOrOnlyClass8 : Prop) : Prop :=
  request ∧ voluntaryCancellationRevocationOrSuspension ∧ claimantIsHolderHeirOrLegatee ∧ ¬ learnerOrOnlyClass8

/-- Section 40. Motorcycle-only refund summed across complete months. -/
def motorcycleRefund
    (annualCents : Nat) (wholeMonthRates : List Nat) : ContributionFraction :=
  seasonalContribution annualCents wholeMonthRates 100

/-- Section 41. Mixed licence refund adds the ordinary and seasonal motorcycle components. -/
def mixedClassRefund
    (ordinaryAnnualCents ordinaryWholeMonths : Nat) (motorcycleShare : ContributionFraction) : ContributionFraction :=
  ((prorate ordinaryAnnualCents ordinaryWholeMonths 12).add motorcycleShare)

/-- Section 42. Eligible partial refund on ordinary classes with motorcycle classes retained. Use monthly proration for complete months. -/
def ordinaryClassOnlyRefundEligible
    (mixedLicence nonLearner ordinaryClassesCancelledAtRequestOrSuspended refundRequested : Prop) : Prop :=
  mixedLicence ∧ nonLearner ∧ ordinaryClassesCancelledAtRequestOrSuspended ∧ refundRequested

/-- Section 43. Eligible partial motorcycle class refund. Use seasonal proration for complete months. -/
def motorcycleClassOnlyRefundEligible
    (mixedLicence nonLearner motorcycleClassesCancelledAtRequestOrSuspended refundRequested : Prop) : Prop :=
  mixedLicence ∧ nonLearner ∧ motorcycleClassesCancelledAtRequestOrSuspended ∧ refundRequested

/-- Section 44. Half-up rounding at the cent. -/
def ordinaryRoundedCents
    (amount : ContributionFraction) : Nat :=
  roundHalfUp amount.numeratorCents amount.denominator

/-- Section 45. Tax gross-up, half-up dollar rounding, reverse gross-up and truncation to cents for pre-2013 due dates. -/
def pre2013AdjustedCents
    (amount : ContributionFraction) (taxPercent : Nat) : Nat :=
  let grossDollars := roundHalfUp (amount.numeratorCents * (100 + taxPercent)) (amount.denominator * 10000); grossDollars * 10000 / (100 + taxPercent)

/-- Section 46. January 1 indexation from 2014 for identified group. -/
def annualIndexationFrom2014
    (year : Nat) (contributionInSection46Group : Prop) : Prop :=
  2014 ≤ year ∧ contributionInSection46Group

/-- Section 47. January 1 indexation from 2013 for identified group. -/
def annualIndexationFrom2013
    (year : Nat) (contributionInSection47Group : Prop) : Prop :=
  2013 ≤ year ∧ contributionInSection47Group

/-- Section 48. February 1, 2012 indexation before §45 adjustment. -/
def february2012IndexationRequired
    (contributionInSection48Group : Prop) : Prop :=
  contributionInSection48Group

/-- Section 49. Apply CPI ratio and round to cents using unadjusted amount. -/
def indexedAmountCents
    (baseCents currentToPriorThousandths : Nat) : Nat :=
  roundHalfUp (baseCents * currentToPriorThousandths) 1000

/-- Section 50. CPI ratio rounded to thousandths, with average and incomplete-data rules modeled separately. -/
def cpiRatioThousandths
    (currentTenths precedingTenths : Nat) : Nat :=
  roundHalfUp (1000 * currentTenths) precedingTenths

/-- Section 51. Part 1 publication of indexed amounts and separate publication of 2012 adjustments. -/
def publicationCompliant
    (indexedAmountsInPartOne adjustment2012Published : Prop) : Prop :=
  indexedAmountsInPartOne ∧ adjustment2012Published

/-- Section 52. Historical replacement of A-25 r.3, subject to §53. -/
def replacedContributionRegulation : String :=
  "A-25, r. 3"

/-- Section 53. Preservation of r.3 as at January 31, 2012 with registration/right-to-operate override from February 1. -/
def previousRegulationContinues
    (qualifyingPreApril30Category registrationOrSection4FromFebruary1 : Prop) : Prop :=
  qualifyingPreApril30Category ∧ ¬ registrationOrSection4FromFebruary1

end QuebecLaw.AutomobileInsurance.HistoricalContributionPayments
