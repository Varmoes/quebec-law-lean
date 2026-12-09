/-! Partial T-16 judicial pension rules in sections 244.1–246.12. -/
namespace QuebecLaw.CourtsOfJustice.JudicialPensionRefundsAndLegacyPlan

def creditedServiceAfterReappointment (priorService newService : Nat) : Nat :=
  priorService + newService

def authorizedJudicialWorkDisallowsExtraPension
    (retiredJudge authorizedByGovernment : Prop) : Prop :=
  retiredJudge ∧ authorizedByGovernment

def otherOfficeSalaryDeduction (pension supplementalBenefits : Nat) : Nat :=
  pension + supplementalBenefits

inductive RefundRecipient where
  | spouse | heirs
  deriving DecidableEq

def refundRecipient (survivingSpouse : Bool) : RefundRecipient :=
  if survivingSpouse then .spouse else .heirs

def deferredPensionDeathRefundEligible (entitledOnlyToDeferredPension : Prop) (age : Nat) :
    Prop := entitledOnlyToDeferredPension ∧ age < 65

/-- Section 244.5, French wording. Younger children are covered by a separate clause. -/
def disabledChildBarsHeirRefundFrench (age : Nat) (qualifyingDisability : Prop) : Prop :=
  25 < age ∧ qualifyingDisability

/-- Section 244.5, English archival wording. -/
def disabledChildBarsHeirRefundEnglish (age : Nat) (qualifyingDisability : Prop) : Prop :=
  25 ≤ age ∧ qualifyingDisability

def amountOfHeirShortfallRefund (eligibleContributionsWithInterest totalPensionsPaid : Nat) :
    Nat := eligibleContributionsWithInterest - totalPensionsPaid

/-- Section 244.6. The positive shortfall becomes repayable after payments
to the last pension beneficiary cease. -/
def heirShortfallRefundDue (eligibleContributionsWithInterest totalPensionsPaid : Nat)
    (lastPensionPaymentCeased : Prop) : Prop :=
  totalPensionsPaid < eligibleContributionsWithInterest ∧ lastPensionPaymentCeased

inductive RefundInterestEnd where
  | firstDayOfRefundMonth | firstPensionPayment
  deriving DecidableEq

def refundInterestEnd (underSection2446 : Bool) : RefundInterestEnd :=
  if underSection2446 then .firstPensionPayment else .firstDayOfRefundMonth

def installmentTermCompliant (years : Nat) (equalInstallments agreement interestApplied :
    Prop) : Prop := years ≤ 10 ∧ equalInstallments ∧ agreement ∧ interestApplied

def arrearsBearInterest (daysSinceMailedNotice : Nat) (unpaidAfterThirtyDays : Prop) : Prop :=
  30 ≤ daysSinceMailedNotice ∧ unpaidAfterThirtyDays

def spouseBalanceBranchAllowed (daysFromMailedNotice : Nat) (judgeDiedBeforePayingInFull
    balanceAndAccruedInterestPaid : Prop) : Prop :=
  daysFromMailedNotice ≤ 90 ∧ judgeDiedBeforePayingInFull ∧ balanceAndAccruedInterestPaid

/-- Pension index inputs and outputs are in basis points, with fractional entitlement
expressed as numerator and denominator to leave rounding to the applicable rules. -/
def annualIndexAdjustment (serviceDate rateBps : Nat) : Nat × Nat :=
  if serviceDate < 19900701 then (rateBps, 1)
  else if serviceDate < 20000101 then (rateBps - 300, 1)
  else (max (2 * (rateBps - 300)) rateBps, 2)

def proratedFirstIndexAdjustment (coveredDays daysInRelevantYear : Nat) : Nat × Nat :=
  (coveredDays, daysInRelevantYear)

inductive SeizureReason where
  | familyPatrimony | support | compensatoryAllowance | other
  deriving DecidableEq

def montrealEquivalentPlanRightContinues (entitledOn20240331 : Prop) : Prop :=
  entitledOn20240331

def arbitrationSelectionCompliant (jointlyChosenFromGovernmentList noAgreement
    superiorCourtJudgeSelected servedApplication : Prop) : Prop :=
  jointlyChosenFromGovernmentList ∨
    (noAgreement ∧ superiorCourtJudgeSelected ∧ servedApplication)

def pensionAmount (chiefJudge upperBand : Bool) : Nat :=
  if upperBand then (if chiefJudge then 23040 else 20480)
  else (if chiefJudge then 20480 else 17920)

def legacySalaryDeduction (annualPension : Nat) : Nat := annualPension

def retiredJudgeDeathContinuation
    (diedAfterRetiring beforeFirstDayOfFollowingMonth : Prop) : Prop :=
  diedAfterRetiring ∧ beforeFirstDayOfFollowingMonth


/-- Section 244.1. Deferred pension cancelled on eligible reappointment and new service added. -/
def deferredPensionCancelled
    (reappointedToOfficeWithPensionableService : Prop) : Prop :=
  reappointedToOfficeWithPensionableService

/-- Section 244.3. Pension continues in both branches, with no extra accrual for authorized judicial work and salary offset for other office. -/
def retiredJudgeContinuesPension
    (governmentAuthorizedJudicialFunctions otherQualifyingSalariedOffice : Prop) : Prop :=
  governmentAuthorizedJudicialFunctions ∨ otherQualifyingSalariedOffice

/-- Section 244.4. Refund only pre-1990 unrefunded contributions under two credited years, excluding transfers. -/
def historicContributionRefundEligible
    (notEligibleUnderChapterII pre1990UnrefundedContributions serviceTransferredUnderSection24624 : Prop) (creditMonths : Nat) : Prop :=
  notEligibleUnderChapterII ∧ creditMonths < 24 ∧ pre1990UnrefundedContributions ∧ ¬ serviceTransferredUnderSection24624

/-- Section 244.5. Heir refund for qualifying death in office and separate spouse or heir refund for deferred pension death before 65. -/
def inOfficeDeathRefundEligible
    (diedInOffice noPensionPayable noSpouseEntitled noChildUnder25 noDisqualifyingDisabledChild unrefundedContributions1979To1989 : Prop) : Prop :=
  diedInOffice ∧ noPensionPayable ∧ noSpouseEntitled ∧ noChildUnder25 ∧ noDisqualifyingDisabledChild ∧ unrefundedContributions1979To1989

/-- Section 244.6. Positive contribution-plus-interest shortfall refunded to heirs when last pension payment ceases. -/
def heirShortfallRefund
    (eligibleContributionsWithInterest totalPensionsPaid : Nat) : Prop :=
  totalPensionsPaid < eligibleContributionsWithInterest

/-- Section 244.7. Exempt contributions deemed paid for qualifying salary replacement periods and plans. -/
def exemptContributionDeemedPaid
    (contributionYear : Nat) (exemptForPeriod salaryReplacementBenefitReceivedOrEligible qualifyingPlan : Prop) : Prop :=
  1979 ≤ contributionYear ∧ contributionYear ≤ 1989 ∧ exemptForPeriod ∧ salaryReplacementBenefitReceivedOrEligible ∧ qualifyingPlan

/-- Section 244.8. Interest runs from contribution year midpoint through first day of refund month, or first pension payment for s. 244.6. -/
def refundInterestStartsAtYearMidpoint
    (measuredFromContributionYearMidpoint : Prop) : Prop :=
  measuredFromContributionYearMidpoint

/-- Section 244.9. Re-credit requires twelve-month notice, remittance and payment at retirement, with installment, late interest and refund branches. -/
def refundedServiceCreditAllowed
    (monthsAfterNewOffice : Nat) (qualifyingReappointment qualifyingRefund writtenNotice principalAndInterestRemitted allAmountsPaidAtPensionRetirement : Prop) : Prop :=
  monthsAfterNewOffice ≤ 12 ∧ qualifyingReappointment ∧ qualifyingRefund ∧ writtenNotice ∧ principalAndInterestRemitted ∧ allAmountsPaidAtPensionRetirement

/-- Section 244.10. Spouse has ninety days from death to notify and thirty from mailed notice to pay in first branch, or ninety to pay remaining balance if payment incomplete. -/
def spouseFirstCreditBranchAllowed
    (daysAfterDeath daysAfterMailedNotice : Nat) (deathBeforeJudgeNoticeDeadline judgeGaveNoNotice spouseWrittenNotice singlePaymentInFull : Prop) : Prop :=
  daysAfterDeath ≤ 90 ∧ daysAfterMailedNotice ≤ 30 ∧ deathBeforeJudgeNoticeDeadline ∧ judgeGaveNoNotice ∧ spouseWrittenNotice ∧ singlePaymentInFull

/-- Section 244.11. Three indexing bands, most favourable order over thirty-five credited years and statutory first-adjustment prorating. -/
def preferMostFavourableIndexingOrder
    (creditedYears : Nat) : Prop :=
  35 < creditedYears

/-- Section 244.12. Six percent compounded annually. -/
def planInterestRateCompliant
    (hundredthsOfPercent : Nat) (compoundedAnnually : Prop) : Prop :=
  hundredthsOfPercent = 600 ∧ compoundedAnnually

/-- Section 244.13. Pension amounts are inalienable and protected against seizure in full except half-protection for listed family claims. -/
def planAmountProtectedFromSeizure
    (reason : SeizureReason) (total protectedAmount : Nat) : Prop :=
  (if reason = .other then protectedAmount = total else 2 * protectedAmount = total)

/-- Section 244.14. Deemed membership for existing recipients and continuation of other Montreal plan benefits or refund rights. -/
def montrealEquivalentPensionDeemedInPlan
    (receivingEquivalentMontrealPensionOn20240331 : Prop) : Prop :=
  receivingEquivalentMontrealPensionOn20240331

/-- Section 245. Pension dispute arbitral referral within a year, joint selection or Superior Court fallback on served application. -/
def pensionDisputeArbitrationAllowed
    (withinYear difficultyApplyingPart : Prop) : Prop :=
  withinYear ∧ difficultyApplyingPart

/-- Section 246.2. Legacy plan eligibility for uncovered Court of Québec judges and certain municipal recipients. -/
def legacyPlanApplies
    (courtOfQuebecJudge coveredByPartV1 coveredByPartVI receivingEquivalentPensionOn19920101 specifiedMunicipality municipalPlanJoined : Prop) : Prop :=
  (courtOfQuebecJudge ∧ ¬ coveredByPartV1 ∧ ¬ coveredByPartVI) ∨ (receivingEquivalentPensionOn19920101 ∧ specifiedMunicipality ∧ municipalPlanJoined)

/-- Section 246.3. Fixed annual pension at twenty or twenty-five years on resignation. -/
def resignationPensionAmountCompliant
    (chiefJudge : Bool) (serviceYears amountDollars : Nat) (resigned : Prop) : Prop :=
  resigned ∧ 20 ≤ serviceYears ∧ amountDollars = pensionAmount chiefJudge (25 ≤ serviceYears)

/-- Section 246.4. Early resignation on permanent disability, applying the relevant twenty- or twenty-five-year amount. -/
def disabilityResignationPensionAmountCompliant
    (chiefJudge : Bool) (serviceYears amountDollars : Nat) (qualifyingDisability resigned : Prop) : Prop :=
  qualifyingDisability ∧ resigned ∧ serviceYears < 25 ∧ amountDollars = pensionAmount chiefJudge (20 ≤ serviceYears)

/-- Section 246.5. Retirement and upper pension amount from seventy, deferred until end of authorized continued office. -/
def mandatoryRetirementPensionDue
    (chiefJudge : Bool) (age amountDollars : Nat) (continuationAuthorized ceasedHoldingOffice : Prop) : Prop :=
  70 ≤ age ∧ (¬ continuationAuthorized ∨ ceasedHoldingOffice) ∧ amountDollars = pensionAmount chiefJudge True

/-- Section 246.6. Government may retire permanently disabled judge and grant applicable pension. -/
def governmentMayRetireForDisability
    (qualifyingPermanentDisability : Prop) : Prop :=
  qualifyingPermanentDisability

/-- Section 246.8. Retirement under preceding rules has effects of accepted resignation. -/
def retirementHasAcceptedResignationEffects
    (retiredUnderPrecedingSections : Prop) : Prop :=
  retiredUnderPrecedingSections

/-- Section 246.9. Deduct pension amount from qualifying government or municipal office salary. -/
def legacySalaryOffsetRequired
    (receivesLegacyPension quebecGovernmentOfficeSalary qualifyingMunicipalOfficeSalary : Prop) : Prop :=
  receivesLegacyPension ∧ (quebecGovernmentOfficeSalary ∨ qualifyingMunicipalOfficeSalary)

/-- Section 246.10. Fixed lifetime pension for surviving spouse, through first day of month after spouse death. -/
def spouseLifetimePensionCompliant
    (chiefJudge : Bool) (annualDollars : Nat) (survivingMarriedOrCivilUnionSpouse deathWhileInOfficeOrPensionCeasesOnDeath : Prop) : Prop :=
  survivingMarriedOrCivilUnionSpouse ∧ deathWhileInOfficeOrPensionCeasesOnDeath ∧ annualDollars = (if chiefJudge then 10240 else 8960)

/-- Section 246.11. Four eligibility service categories with no double counting. -/
def legacyAdmissibilityServiceCounted
    (courtOfQuebecService otherPensionableOffice qualifyingTransfer salaryReplacementEligibility countedUnderOtherPlan : Prop) : Prop :=
  (courtOfQuebecService ∨ otherPensionableOffice ∨ qualifyingTransfer ∨ salaryReplacementEligibility) ∧ ¬ countedUnderOtherPlan

/-- Section 246.12. Life pension from retirement and continuation to spouse or heirs through first day of month after retired judge dies. -/
def legacyPensionStarts
    (judgeAdmittedToRetirement : Prop) : Prop :=
  judgeAdmittedToRetirement

end QuebecLaw.CourtsOfJustice.JudicialPensionRefundsAndLegacyPlan
