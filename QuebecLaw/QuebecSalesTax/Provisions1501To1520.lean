import Std.Internal.Rat

namespace QuebecLaw.QuebecSalesTax.Provisions1501To1520

open Std.Internal (Rat)

structure Context where
  sectionApplies : String → Prop

inductive ReportingPeriod where
  | cessationPeriod
  | thresholdFiscalYear
  | firstFollowingPeriod
  | fifthFollowingPeriod
  deriving DecidableEq

/-- Section 457.1.1. The threshold fiscal year is the refund claim's fiscal year. -/
def entertainmentAdjustmentPeriod (c : Context)
    (section457Point1AdditionRequired ceasedRegistrationInYear annualReporting : Prop)
    (period : ReportingPeriod) : Prop :=
  c.sectionApplies "457.1.1" ∧ section457Point1AdditionRequired ∧
    ((ceasedRegistrationInYear ∧ period = .cessationPeriod) ∨
      (¬ ceasedRegistrationInYear ∧ annualReporting ∧ period = .thresholdFiscalYear) ∨
      (¬ ceasedRegistrationInYear ∧ ¬ annualReporting ∧ period = .firstFollowingPeriod))

def unreasonableConsiderationAdjustment (c : Context) (section206ExcludesInputTaxRefund : Prop)
    (total unreasonableConsideration associatedGratuitiesDutiesFeesAndTaxes adjusted : Nat) : Prop :=
  c.sectionApplies "457.1.2" ∧ section206ExcludesInputTaxRefund ∧
    adjusted = total - (unreasonableConsideration + associatedGratuitiesDutiesFeesAndTaxes)

/-- Section 457.1.3. Distance is measured from the employee's ordinary establishment. -/
def remoteLocationAmount (c : Context)
    (registrantExpenseRelatesToFoodOrBeverages ordinarilyWorksOrReportsAtEstablishment
      consumedInActivitiesOrdinarilyRequiringRemoteWork : Prop)
    (distanceMetres : Nat) : Prop :=
  c.sectionApplies "457.1.3" ∧ registrantExpenseRelatesToFoodOrBeverages ∧
    ordinarilyWorksOrReportsAtEstablishment ∧ consumedInActivitiesOrdinarilyRequiringRemoteWork ∧
    40000 ≤ distanceMetres

def mealsAndEntertainmentAdditionRequired (c : Context)
    (qualifyingCompositeExpense nonRemote section421Point1AppliesOrWouldApply refundClaimed
      charityOrPublicInstitution : Prop) (particularAmount allowableIncomeDeduction : Rat) : Prop :=
  c.sectionApplies "457.1.4" ∧ qualifyingCompositeExpense ∧ nonRemote ∧
    section421Point1AppliesOrWouldApply ∧ refundClaimed ∧ ¬ charityOrPublicInstitution ∧
    2 * allowableIncomeDeduction < particularAmount

def mealsAndEntertainmentAddition (c : Context) (additionRequired : Prop)
    (particularAmount determinedAmount compositeAmount refund addition : Rat) : Prop :=
  c.sectionApplies "457.1.5" ∧ additionRequired ∧ 0 < compositeAmount ∧
    addition = ((particularAmount - determinedAmount) / compositeAmount) * refund / 2

inductive FilingFrequency where
  | year | quarter | month

/-- Section 457.1.6. The later fiscal year is established from the two statutory dates. -/
def compositeExpenseAdjustmentPeriod (c : Context)
    (additionRequired ceasedRegistrationInRefundYear : Prop) (frequency : FilingFrequency)
    (period : ReportingPeriod) : Prop :=
  c.sectionApplies "457.1.6" ∧ additionRequired ∧
    ((ceasedRegistrationInRefundYear ∧ period = .cessationPeriod) ∨
      (¬ ceasedRegistrationInRefundYear ∧
        match frequency with
        | .year => period = .thresholdFiscalYear
        | .quarter => period = .firstFollowingPeriod
        | .month => period = .fifthFollowingPeriod))

def homeWorkspaceAddition (c : Context)
    (individualRegistrant claimedQualifyingMaintenanceRefund exclusiveWorkspaceUse
      registeredTouristAccommodationException : Prop) (refund addition : Rat) : Prop :=
  c.sectionApplies "457.2" ∧ individualRegistrant ∧ claimedQualifyingMaintenanceRefund ∧
    ¬ exclusiveWorkspaceUse ∧ ¬ registeredTouristAccommodationException ∧ addition = refund / 2

def commodityInterestAdditionRequired (c : Context)
    (registrantReceivedQualifyingZeroRatedCommodity exportedAsPrescribed suppliedAsPrescribed : Prop) : Prop :=
  c.sectionApplies "457.3" ∧ registrantReceivedQualifyingZeroRatedCommodity ∧
    ¬ exportedAsPrescribed ∧ ¬ suppliedAsPrescribed

def shippingCertificateInterestAdditionRequired (c : Context)
    (registrantReceivedQualifyingProperty providedShippingCertificate authorizationInEffect
      shippedOutsideQuebecAsPrescribed : Prop) : Prop :=
  c.sectionApplies "457.4" ∧ registrantReceivedQualifyingProperty ∧ providedShippingCertificate ∧
    (¬ authorizationInEffect ∨ ¬ shippedOutsideQuebecAsPrescribed)

/-- Sections 457.5 and 457.7 use the same rate and monthly factor on different totals. -/
def shippingInterestAddition (qualifyingTotal prescribedAnnualInterestRate : Rat) : Rat :=
  (qualifyingTotal * 9975 / 100000) * prescribedAnnualInterestRate / 12

def revokedShippingCertificateAddition (c : Context) (authorizationDeemedRevokedAfterYear : Prop)
    (qualifyingInventoryTotal lastDayInterestRate addition : Rat) : Prop :=
  c.sectionApplies "457.5" ∧ authorizationDeemedRevokedAfterYear ∧
    addition = shippingInterestAddition qualifyingInventoryTotal lastDayInterestRate

def distributionCentreInterestAdditionRequired (c : Context)
    (registrantReceivedQualifyingProperty providedDistributionCentreCertificate authorizationInEffect
      acquiredForDomesticInventoryOrAddedPropertyInCommercialActivity : Prop) : Prop :=
  c.sectionApplies "457.6" ∧ registrantReceivedQualifyingProperty ∧
    providedDistributionCentreCertificate ∧
    (¬ authorizationInEffect ∨ ¬ acquiredForDomesticInventoryOrAddedPropertyInCommercialActivity)

def distributionCentreAnnualAddition (c : Context)
    (authorizationInEffectDuringYear statutoryCircumstancesExist : Prop)
    (shippingRevenuePercent qualifyingTotal lastDayInterestRate addition : Rat) : Prop :=
  c.sectionApplies "457.7" ∧ authorizationInEffectDuringYear ∧
    (shippingRevenuePercent < 90 ∨ statutoryCircumstancesExist) ∧
    addition = shippingInterestAddition qualifyingTotal lastDayInterestRate

/-- Section 457.8. Dates use YYYYMMDD and inputs identify the specified historical tests. -/
def historicalBuilderElection (c : Context)
    (builder qualifyingDeemedSale noPriorTaxReporting qualifyingRebateRoute noSaleBeforeCutoff
      prescribedElectionFiledOnTime noPriorElection : Prop)
    (deemedSaleDate reportingPeriodEnd : Nat) : Prop :=
  c.sectionApplies "457.8" ∧ builder ∧ qualifyingDeemedSale ∧ deemedSaleDate < 20080227 ∧
    noPriorTaxReporting ∧ qualifyingRebateRoute ∧ noSaleBeforeCutoff ∧
    reportingPeriodEnd < 20100227 ∧ prescribedElectionFiledOnTime ∧ noPriorElection

/-- Section 457.9. Negative adjustments are represented as signed amounts. -/
def historicalBuilderNetTaxAdjustment (c : Context) (madeElection : Prop)
    (particularTax rebate eligibleRefunds priorClaimsOrAdjustments adjustment : Int) : Prop :=
  c.sectionApplies "457.9" ∧ madeElection ∧
    adjustment = (particularTax - rebate) - (eligibleRefunds - priorClaimsOrAdjustments)

def historicalBuilderRebateDeemedReceived (c : Context) (madeElection : Prop)
    (statutoryRebate deemedRebate : Nat) : Prop :=
  c.sectionApplies "457.10" ∧ madeElection ∧ deemedRebate = statutoryRebate

def historicalBuilderRefundPeriodForSection431 (c : Context)
    (madeElection deemedRefundUnderParagraphOne : Prop) (periodStart periodEnd : Nat) : Prop :=
  c.sectionApplies "457.11" ∧ madeElection ∧ deemedRefundUnderParagraphOne ∧
    periodStart ≤ 20080226 ∧ 20080226 ≤ periodEnd

def historicalBuilderAssessmentOnTime (c : Context) (madeElection assessmentConcernsFormula : Prop)
    (assessmentDate fourYearsAfterElectionDeadline : Nat) : Prop :=
  c.sectionApplies "457.12" ∧ madeElection ∧ assessmentConcernsFormula ∧
    assessmentDate ≤ fourYearsAfterElectionDeadline

def builderAdditionAndRemainderDeemedSeparate (c : Context)
    (builderOfAddition eligibleElectionForAddition eligibleElectionForRemainder : Prop) : Prop :=
  c.sectionApplies "457.13" ∧ builderOfAddition ∧
    (eligibleElectionForAddition ∨ eligibleElectionForRemainder)

/-- Section 458.0.1, first paragraph's ordinary instalment route. -/
def ordinaryQuarterlyInstalment (c : Context)
    (annualOrSection461Point1Reporting quarterEndsInPeriod alternativeRouteApplies : Prop)
    (instalmentBase payment : Rat) (paidOn oneMonthAfterQuarterEnd : Nat) : Prop :=
  c.sectionApplies "458.0.1" ∧ annualOrSection461Point1Reporting ∧ quarterEndsInPeriod ∧
    ¬ alternativeRouteApplies ∧ payment = instalmentBase / 4 ∧ paidOn ≤ oneMonthAfterQuarterEnd

end QuebecLaw.QuebecSalesTax.Provisions1501To1520
