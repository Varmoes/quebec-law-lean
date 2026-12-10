import Std

namespace QuebecLaw.CertainTeachersPension.Provisions084To165

/-- Applicability must be established for the event independently of the archive date. -/
structure Applicability where
  verifiedTextForEvent : Prop
  verifiedTemporalAndPlanScope : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.verifiedTextForEvent ∧ a.verifiedTemporalAndPlanScope

/-- Section 41.7. Excludes R-10 Title III Chapter IV for covered partition decisions. -/
def partitionReviewExclusion (a : Applicability) (decisionOfRetraiteQuebec coveredPartitionDecision : Prop) : Prop :=
  a.verified ∧ (decisionOfRetraiteQuebec ∧ coveredPartitionDecision)

/-- Section 41.8. Government may regulate authorized matters after Retraite Québec consults pension committee. -/
def partitionRegulationAuthority (a : Applicability) (governmentRegulation pensionCommitteeConsulted authorizedSubjectMatter : Prop) : Prop :=
  a.verified ∧ (governmentRegulation ∧ pensionCommitteeConsulted ∧ authorizedSubjectMatter)

/-- Section 42. Primary transition into named chapters and pension credit cancellation for eligible employee. -/
def formerTeacherCoverageTransition (a : Applicability) (usedFormerTeacherCoverage isEmployeeUnderR10 : Prop) : Prop :=
  a.verified ∧ (usedFormerTeacherCoverage ∧ isEmployeeUnderR10)

/-- Section 43. Ordinary transition for prior entitlement to a listed deferred annuity unpaid before June 26, 1986. -/
def deferredAnnuityTransition (a : Applicability) (listedPlan eligibleBeforeJune26_1986 deferredPaymentBeforeThatDate : Prop) : Prop :=
  a.verified ∧ (listedPlan ∧ eligibleBeforeJune26_1986 ∧ ¬ deferredPaymentBeforeThatDate)

/-- Section 44. Transition for existing pensioner under R-10, R-11 or R-12 who used predecessor coverage. -/
def existingPensionRoute (a : Applicability) (receivesListedPlanPension usedFormerCoverage : Prop) : Prop :=
  a.verified ∧ (receivesListedPlanPension ∧ usedFormerCoverage)

/-- Section 44.1. Replacement pension under Chapter V Division I once relevant section 19 criteria are met. -/
def replacementGovernmentPlanPension (a : Applicability) (receivingR10Pension meetsSection19WithSpecifiedAgeAndService : Prop) : Prop :=
  a.verified ∧ (receivingR10Pension ∧ meetsSection19WithSpecifiedAgeAndService)

/-- Section 45. Historic pre-June 26, 1986 pension payment route for specified plans. -/
def teacherOrCivilServiceRetireeTransition (a : Applicability) (preJune26_1986PensionPayable coveredTeacherOrCivilServicePlan : Prop) : Prop :=
  a.verified ∧ (preJune26_1986PensionPayable ∧ coveredTeacherOrCivilServicePlan)

/-- Section 46. Transitional route for age 65 before June 26, 1986 and previously transferred R-10 service. -/
def age65TransferTransition (a : Applicability) (attained65BeforeJune26_1986 transferredR10Service : Prop) : Prop :=
  a.verified ∧ (attained65BeforeJune26_1986 ∧ transferredR10Service)

/-- Section 47. Index original transitional amount at R-10 rates from date it would have become payable. -/
def applyHistoricalIndexRates (a : Applicability) (coveredTransitionCalculation indexedFromWouldBePayableDate appliedRelevantR10Rates : Prop) : Prop :=
  a.verified ∧ (coveredTransitionCalculation ∧ indexedFromWouldBePayableDate ∧ appliedRelevantR10Rates)

/-- Section 48. Transition applies only when verified new amount strictly exceeds comparable earlier benefit. -/
def moreAdvantageousTransition (a : Applicability) (newComputed previousComparable : Nat) (comparabilityVerified : Prop) : Prop :=
  a.verified ∧ (comparabilityVerified ∧ previousComparable < newComputed)

/-- Section 49. Only post-June 25, 1986 instalments owing under specified more-advantageous routes. -/
def earliestTransitionInstalment (a : Applicability) (instalmentDateKey : Nat) (moreAdvantageous under42Or44Or46 : Prop) : Prop :=
  a.verified ∧ (moreAdvantageous ∧ under42Or44Or46 ∧ 19860625 < instalmentDateKey)

/-- Section 50. Covered previous beneficiaries may elect comparison outcome before January 1988. -/
def existingBenefitElection (a : Applicability) (covered44To46 receivedFormerBenefitOnJune25_1986 formerSection18Election timelyNoticeBefore1988 : Prop) : Prop :=
  a.verified ∧ (covered44To46 ∧ receivedFormerBenefitOnJune25_1986 ∧ formerSection18Election ∧ timelyNoticeBefore1988)

/-- Section 51. Return-to-work rules for listed plan apply to covered pension amount. -/
def returnToWorkTransition (a : Applicability) (coveredPlan pensionerReturnedToWork verifiedApplicablePlanRule : Prop) : Prop :=
  a.verified ∧ (coveredPlan ∧ pensionerReturnedToWork ∧ verifiedApplicablePlanRule)

/-- Section 52. Former P-32.1 ceases from June 26, 1986 except enumerated saved sections in applicable circumstances. -/
def formerActSurvival (a : Applicability) (sectionNumber dateKey : Nat) (savedConditionVerified : Prop) : Prop :=
  a.verified ∧ (19860626 ≤ dateKey ∧ (sectionNumber = 17 ∨ (19 ≤ sectionNumber ∧ sectionNumber ≤ 21)) ∧ savedConditionVerified)

/-- Section 53. Transfer eligible pre-transition Caisse sums to Consolidated Revenue Fund after previous benefit deduction. -/
def preTransitionCaisseSums (a : Applicability) (paid priorBenefits transferred : Nat) (paidToCaisseUnderR10 paidBeforeJune26_1986 coveredPerson exceptedFunds : Prop) : Prop :=
  a.verified ∧ (paidToCaisseUnderR10 ∧ paidBeforeJune26_1986 ∧ coveredPerson ∧ ¬ exceptedFunds ∧ priorBenefits ≤ paid ∧ transferred = paid - priorBenefits)

/-- Section 54. Post-transition eligible sums deposited in Consolidated Revenue Fund. -/
def postTransitionCoveredSums (a : Applicability) (paidAfterJune25_1986 madeForCoveredPerson excludedSection102Transfer excludedEmployerContribution : Prop) : Prop :=
  a.verified ∧ (paidAfterJune25_1986 ∧ madeForCoveredPerson ∧ ¬ excludedSection102Transfer ∧ ¬ excludedEmployerContribution)

/-- Section 55. Schedule VI annual compounding from July 1 of payment year through transfer date. -/
def transferInterestPeriod (a : Applicability) (qualifyingTransfer fromJuly1OfPaymentYear untilTransfer annualCompounding scheduleVIRates : Prop) : Prop :=
  a.verified ∧ (qualifyingTransfer ∧ fromJuly1OfPaymentYear ∧ untilTransfer ∧ annualCompounding ∧ scheduleVIRates)

/-- Section 56. All required sums drawn from Consolidated Revenue Fund. -/
def planFundingSource (a : Applicability) (requiredUnderAct fromConsolidatedRevenueFund : Prop) : Prop :=
  a.verified ∧ (requiredUnderAct → fromConsolidatedRevenueFund)

/-- Section 57. Valuation at least every three years by Retraite Québec-designated actuaries. -/
def actuarialValuationInterval (a : Applicability) (intervalYears : Nat) (actuariesDesignatedByRetraiteQuebec : Prop) : Prop :=
  a.verified ∧ (intervalYears ≤ 3 ∧ actuariesDesignatedByRetraiteQuebec)

/-- Section 58. Amounts paid or refunded under Act cannot be alienated or seized. -/
def protectPaidAmounts (a : Applicability) (paidOrRefundedUnderAct inalienable unseizable : Prop) : Prop :=
  a.verified ∧ (paidOrRefundedUnderAct → inalienable ∧ unseizable)

/-- Section 59. Application required for ordinary claims except section 48 cases. -/
def benefitClaimApplication (a : Applicability) (applicationFiled section48Exception : Prop) : Prop :=
  a.verified ∧ (applicationFiled ∨ section48Exception)

/-- Section 59.1. Acceptance received before expiration of 60-day proposal and required lump sum paid within deadline. -/
def timelyRedemptionAcceptance (a : Applicability) (daysBeforeExpiry : Nat) (acceptedNoticeReceived lumpSumRequired lumpSumPaidBeforeExpiry : Prop) : Prop :=
  a.verified ∧ (0 < daysBeforeExpiry ∧ daysBeforeExpiry ≤ 60 ∧ acceptedNoticeReceived ∧ (lumpSumRequired → lumpSumPaidBeforeExpiry))

/-- Section 59.1.1. Timely reexamination suspends acceptance and payment obligation until final decision. -/
def suspendRedemptionProposalDuty (a : Applicability) (reviewFiledWhileProposalValid finalDecisionMade : Prop) : Prop :=
  a.verified ∧ (reviewFiledWhileProposalValid ∧ ¬ finalDecisionMade)

/-- Section 59.2. Redemption benefits for pre-1990 service subject to federal defined-benefit ceiling. -/
def prior1990BenefitCap (a : Applicability) (benefit applicableDefinedBenefitLimit : Nat) (redeemedBefore1990Service : Prop) : Prop :=
  a.verified ∧ (redeemedBefore1990Service → benefit ≤ applicableDefinedBenefitLimit)

/-- Section 59.3. Creditable absences after 1991 determined by regulation. -/
def post1991AbsenceCredits (a : Applicability) (absenceAfter1991 eligibleType creditDeterminedByRegulation : Prop) : Prop :=
  a.verified ∧ (absenceAfter1991 ∧ eligibleType ∧ creditDeterminedByRegulation)

/-- Section 60. Apply R-10 sections 151 and 152 with statutory exception. -/
def benefitAdministrationImport (a : Applicability) (benefitPayable underApplicableR10Procedure verifiedExceptionRespected : Prop) : Prop :=
  a.verified ∧ (benefitPayable ∧ underApplicableR10Procedure ∧ verifiedExceptionRespected)

/-- Section 61. Government may amend Schedule I by order with retroactivity limited to twelve months. -/
def amendScheduleIOrder (a : Applicability) (retroactiveMonths : Nat) (governmentOrder : Prop) : Prop :=
  a.verified ∧ (governmentOrder ∧ retroactiveMonths ≤ 12)

/-- Section 61.1. Deemed cessation on date plan applicability ended in qualifying pre-1989 case. -/
def deemedCessationBefore1989 (a : Applicability) (ceasedApplicability outOfPensionableService ceasedParticipationBefore1989 : Prop) : Prop :=
  a.verified ∧ (ceasedApplicability ∧ outOfPensionableService ∧ ceasedParticipationBefore1989)

/-- Section 62. Express archival notwithstanding wording for the two named rights provisions, subject to independently verified temporal applicability. -/
def expressOverrideText (a : Applicability) (actProvisionApplied conflictsWithQuebecCharter10 conflictsWithConstitution15 : Prop) : Prop :=
  a.verified ∧ (actProvisionApplied ∧ (conflictsWithQuebecCharter10 ∨ conflictsWithConstitution15))

/-- Section 63. Government designates responsible minister. -/
def ministerialDesignation (a : Applicability) (governmentDesignatedMinister : Prop) : Prop :=
  a.verified ∧ (governmentDesignatedMinister)

/-- Section 106. Sections 83 and 84 have effect from July 1, 1983. -/
def commencementOf83And84 (a : Applicability) (dateKey : Nat) : Prop :=
  a.verified ∧ (19830701 ≤ dateKey)

/-- Section 107. Schedule amendments take effect on individually specified institution dates. -/
def listedOrganizationAmendmentEffect (a : Applicability) (eventDateKey effectiveDateKey : Nat) (verifiedListedOrganizationDate : Prop) : Prop :=
  a.verified ∧ (verifiedListedOrganizationDate ∧ effectiveDateKey ≤ eventDateKey)

/-- Section 108. Specified amendments apply to consecutive leave in progress on June 19, 1986 or beginning afterward. -/
def consecutiveLeaveTransition (a : Applicability) (listedSection coveredConsecutiveLeave inProgressOnJune19_1986 beginsAfterJune19_1986 : Prop) : Prop :=
  a.verified ∧ (listedSection ∧ coveredConsecutiveLeave ∧ (inProgressOnJune19_1986 ∨ beginsAfterJune19_1986))

/-- Section 109. Sections 96 and 104 apply only to applications received after June 19, 1986. -/
def applicationTimingFor96Or104 (a : Applicability) (receiptDateKey : Nat) (section96Or104 : Prop) : Prop :=
  a.verified ∧ (section96Or104 ∧ 19860619 < receiptDateKey)

/-- Section 110. Published pre-1987 regulations under listed teacher and civil service powers may apply from June 19, 1986. -/
def olderRegulationTransition (a : Applicability) (applicationDateKey : Nat) (madeBefore1987 underSpecifiedTeacherOrCivilServicePower gazettePublished : Prop) : Prop :=
  a.verified ∧ (madeBefore1987 ∧ underSpecifiedTeacherOrCivilServicePower ∧ gazettePublished ∧ 19860619 ≤ applicationDateKey)

/-- Section 111. Published pre-1987 section 197 regulations may apply from July 1, 1983. -/
def olderGovernmentPlanRegulation (a : Applicability) (applicationDateKey : Nat) (madeBefore1987 madeUnderR10Section197 gazettePublished : Prop) : Prop :=
  a.verified ∧ (madeBefore1987 ∧ madeUnderR10Section197 ∧ gazettePublished ∧ 19830701 ≤ applicationDateKey)

/-- Section 112. First-paragraph deemed government plan employment from January 1, 1987 for specified casual class. -/
def socialAffairsCasualDeeming (a : Applicability) (socialAffairsSector casualUnderRegulation hiredSpecificallyForCasualJob : Prop) : Prop :=
  a.verified ∧ (socialAffairsSector ∧ casualUnderRegulation ∧ ¬ hiredSpecificallyForCasualJob)

/-- Section 113. Treat pending prior-plan reexamination as decided under new plan for specified R-10 purpose. -/
def carryPendingReview (a : Applicability) (pendingUnderFormerAct noDecisionByJune26_1986 : Prop) : Prop :=
  a.verified ∧ (pendingUnderFormerAct ∧ noDecisionByJune26_1986)

/-- Section 114. May 28, 1986 effect date for section 62 and limited section 87 reference. -/
def specifiedRetroactiveEffect (a : Applicability) (dateKey : Nat) (section62 section87RefersTo1154 : Prop) : Prop :=
  a.verified ∧ (19860528 ≤ dateKey ∧ (section62 ∨ section87RefersTo1154))

end QuebecLaw.CertainTeachersPension.Provisions084To165
