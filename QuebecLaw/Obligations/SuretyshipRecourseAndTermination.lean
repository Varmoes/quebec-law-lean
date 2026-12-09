namespace QuebecLaw.Obligations

inductive Article2356RecourseBasis where
  | debtorConsented (paidCapitalInterestAndCosts injuryDamages interestOnPayments : Nat)
  | debtorDidNotConsent (underlyingAmountIncludingDamages costsAfterNoticeOfPayment : Nat)
  deriving Repr, DecidableEq

/--
Amounts must be assessed on the proper basis. With consent, interest on sums
the surety paid may be included even if the principal debt bore no interest.
Without consent, the ordinary limit is what the debtor would have owed absent the suretyship.
-/
def Article2356RecourseBasis.maximumClaim (basis : Article2356RecourseBasis) : Nat :=
  match basis with
  | .debtorConsented paid damages interest => paid + damages + interest
  | .debtorDidNotConsent underlying laterCosts => underlying + laterCosts

def article2357ReimbursementWithinEnrichment
    (debtorDischargedByInvokingIncapacity : Bool) (claimed retainedEnrichment : Nat) : Bool :=
  debtorDischargedByInvokingIncapacity && decide (claimed ≤ retainedEnrichment)

inductive Article2358DefenseAtPayment where
  | wouldExtinguishDebt
  | wouldReduceDebtTo (reducedAmount : Nat)
  | noSuchDefense
  deriving Repr, DecidableEq

inductive Article2358DebtorRecourse where
  | barred
  | limitedTo (amount : Nat)
  | noRestrictionUnderArticle2358
  deriving Repr, DecidableEq

/-- This rule assumes the surety paid the debt. -/
def article2358DebtorRecourse (debtorInformedOfSuretysPayment debtorSubsequentlyPaid : Bool)
    (defenseAtPayment : Article2358DefenseAtPayment) : Article2358DebtorRecourse :=
  if debtorInformedOfSuretysPayment then .noRestrictionUnderArticle2358
  else if debtorSubsequentlyPaid then .barred
  else
    match defenseAtPayment with
    | .wouldExtinguishDebt => .barred
    | .wouldReduceDebtTo reducedAmount => .limitedTo reducedAmount
    | .noSuchDefense => .noRestrictionUnderArticle2358

/-- The article 2358 limits on debtor recourse do not remove recovery recourse against the creditor. -/
def article2358RetainsCreditorRecourse (suretyPaidDebt : Bool) : Bool :=
  suretyPaidDebt

inductive Article2359PrepaymentGround where
  | suretySuedForPayment
  | debtorInsolvent
  | debtorPromisedToObtainAcquittanceWithinCertainTime
  | applicableTermExpiredAndDebtPayable
  | appreciablyGreaterRiskFromDebtorLossesOrFault
  deriving Repr, DecidableEq

/-- A classified term-expiry ground disregards an extension granted without the surety's consent. -/
def article2359MayActBeforePaying (debtorConsentedToSuretyship : Bool)
    (ground : Option Article2359PrepaymentGround) : Bool :=
  debtorConsentedToSuretyship && ground.isSome

def article2360PersonalRecourseForCoSuretysShare
    (suretyPaid sameDebtorAndDebt couldHaveActedBeforePayment : Bool) : Bool :=
  suretyPaid && sameDebtorAndDebt && couldHaveActedBeforePayment

/-- This baseline subrogation route is distinct from the additional personal action. -/
def article2360HasSubrogationRecourse (suretyPaid sameDebtorAndDebt : Bool) : Bool :=
  suretyPaid && sameDebtorAndDebt

inductive Article2360Contributor where
  | suretyWhoPaid
  | otherCoSuretyOfSameDebtorAndDebt
  | insolventSuretyWhoseShareIsAllocated
  | other
  deriving Repr, DecidableEq

/-- Identifies participants in the insolvency contribution, including the paying surety. -/
def Article2360Contributor.bearsInsolvencyContribution (party : Article2360Contributor) :
    Bool :=
  match party with
  | .suretyWhoPaid | .otherCoSuretyOfSameDebtorAndDebt => true
  | .insolventSuretyWhoseShareIsAllocated | .other => false

/-- Contrary stipulations do not prevent termination on the surety's death. -/
def article2361TerminatesOnSuretyDeath (suretyDied : Bool) : Bool :=
  suretyDied

structure Article2362TerminationFacts where
  coversFutureOrIndeterminateDebtsOrPeriodIndeterminate : Bool
  isJudicialSuretyship : Bool
  threeYearThresholdMet : Bool
  coveredDebtHasBecomeDue : Bool
  sufficientPriorNoticeGivenToDebtor : Bool
  sufficientPriorNoticeGivenToCreditor : Bool
  sufficientPriorNoticeGivenToAllOtherSuretiesWhereApplicable : Bool
  deriving Repr

def Article2362TerminationFacts.suretyMayTerminate (facts : Article2362TerminationFacts) : Bool :=
  facts.coversFutureOrIndeterminateDebtsOrPeriodIndeterminate && !facts.isJudicialSuretyship &&
    facts.threeYearThresholdMet && !facts.coveredDebtHasBecomeDue &&
    facts.sufficientPriorNoticeGivenToDebtor && facts.sufficientPriorNoticeGivenToCreditor &&
    facts.sufficientPriorNoticeGivenToAllOtherSuretiesWhereApplicable

def article2363TerminatesOnCessationOfDuties (suretyshipAttachedToSpecialDuties dutiesCeased :
    Bool) : Bool :=
  suretyshipAttachedToSpecialDuties && dutiesCeased

/-- A debt may exist at termination despite a condition or term. -/
def article2364LiabilitySurvivesTermination (debtExistedAtTermination : Bool) : Bool :=
  debtExistedAtTermination

/-- The discharge is limited to assessed injury from loss of useful subrogation. -/
def article2365DischargeAmount (creditorActOrOmissionPreventedUsefulSubrogation : Bool)
    (suretyExposure injuryResultingFromLossOfSubrogation : Nat) : Nat :=
  if creditorActOrOmissionPreventedUsefulSubrogation then
    min suretyExposure injuryResultingFromLossOfSubrogation
  else 0

/-- Subsequent eviction of the creditor does not reverse discharge. -/
def article2366SuretyDischarged (creditorVoluntarilyAcceptedPropertyInPaymentOfPrincipalDebt :
    Bool) : Bool :=
  creditorVoluntarilyAcceptedPropertyInPaymentOfPrincipalDebt

end QuebecLaw.Obligations
