import Std.Internal.Rat


namespace QuebecLaw.ConsumerProtection.PrepaidAndServiceContracts

open Std.Internal (Rat)

/-- Sections 187.17–187.18. Approximate equality is a classified legal standard. -/
def timeshareScheduleComplies (annualInstalments approximatelyEqual statesEachAnnualTotal
    statesDueDates : Prop) : Prop :=
  annualInstalments ∧ approximatelyEqual ∧ statesEachAnnualTotal ∧ statesDueDates

def timeshareStipulationProhibited (departsFromStatutoryInstalmentConditions : Prop) : Prop :=
  departsFromStatutoryInstalmentConditions

/-- Section 187.19. Applies to collection of any payment before the initial resolution period ends. -/
def merchantCollectionProhibitedDuringResolutionPeriod (collectingPayment
    initialResolutionPeriodUnexpired : Prop) : Prop :=
  collectingPayment ∧ initialResolutionPeriodUnexpired

/-- Section 187.20. A paper statement and a technologically delivered statement share
the required contents and easy retention rule. -/
def annualStatementComplies (sentAtLeast21DaysBeforeDemand statesAmount
    statesDeadlineIfApplicable easilyRetained : Prop) : Prop :=
  sentAtLeast21DaysBeforeDemand ∧ statesAmount ∧ statesDeadlineIfApplicable ∧ easilyRetained

def technologicalStatementDeliveryAllowed (expresslyAuthorized authorizationWithdrawn :
    Prop) : Prop :=
  expresslyAuthorized ∧ ¬ authorizationWithdrawn

inductive ResolutionPeriod where
  | tenDaysFromDuplicatePossessionByBoth
  | oneYearFromContractMaking
  deriving DecidableEq

/-- Section 187.21. The special period replaces the default period on either ground. -/
def timeshareResolutionPeriod (contractDefectOrMissingRequiredParticular
    prescribedRightsStatementOrFormMissingAtMaking : Bool) : ResolutionPeriod :=
  if contractDefectOrMissingRequiredParticular || prescribedRightsStatementOrFormMissingAtMaking
  then .oneYearFromContractMaking
  else .tenDaysFromDuplicatePossessionByBoth

/-- Sections 187.22–187.23. The right is exercised by sending the form or written notice;
resolution takes effect by operation of law on sending. -/
def timeshareRightExercised (sentFormOrWrittenNotice sentToMerchantOrRepresentative
    rightAvailable : Prop) : Prop :=
  sentFormOrWrittenNotice ∧ sentToMerchantOrRepresentative ∧ rightAvailable

def resolutionEffectiveOnSending (rightValidlyExercised : Bool) (sendingDay : Nat) :
    Option Nat :=
  if rightValidlyExercised then some sendingDay else none

/-- Section 187.24. Linked contract may include a third-party contract when merchant conduct
and the connection to the timeshare contract are established. -/
def contractsFormWhole (linkedInMakingOrRelation resultsFromTimeshareMerchantConduct : Prop) :
    Prop :=
  linkedInMakingOrRelation ∧ resultsFromTimeshareMerchantConduct

def linkedContractEndsAutomatically (formsWhole timeshareResolvedOrResiliated : Prop) : Prop :=
  formsWhole ∧ timeshareResolvedOrResiliated

def directRecourseAgainstThirdParty (formsWhole thirdPartyMerchant
    nonperformanceOrActRecourse : Prop) : Prop :=
  formsWhole ∧ thirdPartyMerchant ∧ nonperformanceOrActRecourse

def linkedCreditDisbursementProhibited (qualifyingThirdPartyCredit
    initialResolutionPeriodUnexpired directRemittanceToMerchant : Prop) : Prop :=
  qualifyingThirdPartyCredit ∧ initialResolutionPeriodUnexpired ∧ directRemittanceToMerchant

/-- Section 187.25. Amounts are classified covered payments, including linked third-party sums. -/
def timeshareRefundAmount (paidUnderTimeshare paidUnderLinkedContracts : Nat) : Nat :=
  paidUnderTimeshare + paidUnderLinkedContracts

def timeshareRestitutionTimely (daysAfterTermination : Nat) : Prop :=
  daysAfterTermination ≤ 15

def merchantBearsGoodsReturnCost (qualifyingTermination goodsToRestore : Prop) : Prop :=
  qualifyingTermination ∧ goodsToRestore

/-- Sections 187.26–187.27. Pre-performance resiliation and amendment form. -/
def timeshareResiliationWithoutCostAvailable (principalPerformanceBegun : Prop) : Prop :=
  ¬ principalPerformanceBegun

def newSignedTimeshareContractRequired (agreedChange consumerObligationIncreased
    merchantObligationReduced : Prop) : Prop :=
  agreedChange ∧ (consumerObligationIncreased ∨ merchantObligationReduced)

/-- Sections 187.28–187.29. Online cancellation and written notice of price step-up. -/
def onlineCancellationButtonRequired (onlineSequentialContract withoutCauseResiliation : Prop) :
    Prop :=
  onlineSequentialContract ∧ withoutCauseResiliation

def introductoryPriceNoticeRequired (sequentialContract determinedIntroductoryTerm
    freeOrReducedDuringTerm higherPriceAfterTerm : Prop) : Prop :=
  sequentialContract ∧ determinedIntroductoryTerm ∧ freeOrReducedDuringTerm ∧ higherPriceAfterTerm

def introductoryPriceNoticeComplies (written clearAndLegible prescribedTime
    statesEndDate statesSubsequentPrice : Prop) : Prop :=
  written ∧ clearAndLegible ∧ prescribedTime ∧ statesEndDate ∧ statesSubsequentPrice

/-- Section 188(g.1)'s archival nested marker fixes commencement at March 31, 2007. -/
def conservatoireExclusionApplies (qualifyingConservatoire : Prop) (date : Nat) : Prop :=
  qualifyingConservatoire ∧ 20070331 ≤ date

def sequentialServiceProviderTreatedAsMerchant (offersOrProvidesServiceUnder189
    otherEnumeratedExclusion conservatoireExclusion : Prop) : Prop :=
  offersOrProvidesServiceUnder189 ∧ ¬ otherEnumeratedExclusion ∧ ¬ conservatoireExclusion

/-- Section 189. Instruction or training, relationships, and goods use are alternatives. -/
def ordinarySequentialServiceSubdivisionApplies (sequentialService fitnessStudio
    trainingOrAssistance personalOrSocialRelations goodsUseForEitherPurpose : Prop) : Prop :=
  sequentialService ∧ ¬ fitnessStudio ∧
    (trainingOrAssistance ∨ personalOrSocialRelations ∨ goodsUseForEitherPurpose)

/-- Sections 190 and 199. Contents and model forms are checked independently. -/
def writtenSequentialContractConforms (written statutoryParticulars prescribedFormAttachedToDuplicate
    duplicateGivenToConsumer : Prop) : Prop :=
  written ∧ statutoryParticulars ∧ prescribedFormAttachedToDuplicate ∧ duplicateGivenToConsumer

/-- Section 191. The stipulated unit rate must remain constant throughout. -/
def unitRateRemainsConstant (stipulatedRate : Nat) (appliedRates : List Nat) : Prop :=
  ∀ rate ∈ appliedRates, rate = stipulatedRate

/-- Sections 192 and 201. Two or more installments; equality and timing are classified. -/
def sequentialPaymentScheduleConforms (merchantPerformanceBegun
    approximatelyEqualInstalments prescribedSpacing : Prop) (instalments : Nat) : Prop :=
  merchantPerformanceBegun ∧ 2 ≤ instalments ∧ approximatelyEqualInstalments ∧ prescribedSpacing

/-- Sections 193–194. Ordinary service cancellation operates at sending. -/
def serviceCancellationEffectiveOnSending (sentFormOrWrittenNoticeToMerchant : Bool)
    (sendingDay : Nat) : Option Nat :=
  if sentFormOrWrittenNoticeToMerchant then some sendingDay else none

def prePerformanceCancellationFree (cancelled principalPerformanceBegun : Prop) : Prop :=
  cancelled ∧ ¬ principalPerformanceBegun

/-- Section 195. Amounts expressed in dollars. Decimal rounding is a separate operation. -/
def postPerformancePenaltyCeiling (unrenderedServicePrice : Rat) : Rat :=
  if unrenderedServicePrice / 10 ≤ 50 then unrenderedServicePrice / 10 else 50

def postPerformanceChargeCeiling (stipulatedPriceOfRenderedServices unrenderedServicePrice :
    Rat) : Rat :=
  stipulatedPriceOfRenderedServices + postPerformancePenaltyCeiling unrenderedServicePrice

/-- Section 196. Merchant refunds the sum owed within ten days after cancellation. -/
def cancellationRefundTimely (daysAfterCancellation : Nat) : Prop := daysAfterCancellation ≤ 10

/-- Sections 197–198. Fitness studio status and sequential contract scope. -/
def fitnessStudioClassification (establishment providesGoodsOrServicesForPhysicalFitness
    qualifyingWeightTreatmentDietOrExerciseMeans : Prop) : Prop :=
  establishment ∧ providesGoodsOrServicesForPhysicalFitness ∧
    qualifyingWeightTreatmentDietOrExerciseMeans

def fitnessSubdivisionApplies (sequentialService consumerContract fitnessStudioMerchant : Prop) :
    Prop :=
  sequentialService ∧ consumerContract ∧ fitnessStudioMerchant

/-- Section 200. The supplied legally determined duration is at most one year. -/
def fitnessContractTermComplies (noMoreThanOneYear : Prop) : Prop := noMoreThanOneYear

end QuebecLaw.ConsumerProtection.PrepaidAndServiceContracts
