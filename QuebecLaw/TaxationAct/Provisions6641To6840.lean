import Std.Internal.Rat

namespace QuebecLaw.TaxationAct.Provisions6641To6840

open Std.Internal (Rat)

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 1029.8.36.166.61. Certificate-dependent eligible contract definition.. -/
def financialCentreCertifiedContract (c : Context) (corporateContract financeMinisterCertificateIdentifiesEligibleContractForPeriod : Prop) : Prop :=
  c.sectionApplies "1029.8.36.166.61" ∧
    (corporateContract ∧ financeMinisterCertificateIdentifiesEligibleContractForPeriod)

/-- Section 1029.8.36.166.62. Financial centre, certificate and filing prerequisites.. -/
def financialCentreOperatingCreditGate (c : Context) (operatingInternationalFinancialCentre validFinanceCertificate requiredReturnEnclosures : Prop) : Prop :=
  c.sectionApplies "1029.8.36.166.62" ∧
    (operatingInternationalFinancialCentre ∧ validFinanceCertificate ∧ requiredReturnEnclosures)

/-- Section 1029.8.36.166.63. Earlier wage assistance repayment gate.. -/
def financialCentreEarlierWageRepayment (c : Context) (paidUnderLegalObligation earlierAssistanceReducedQualifiedWages : Prop) : Prop :=
  c.sectionApplies "1029.8.36.166.63" ∧
    (paidUnderLegalObligation ∧ earlierAssistanceReducedQualifiedWages)

/-- Section 1029.8.36.166.64. Unreceived wage assistance no longer expected is deemed repaid.. -/
def financialCentreEarlierDeemedRepayment (c : Context) (reducedCoveredWages assistanceReceived ceasedReasonablyExpected : Prop) : Prop :=
  c.sectionApplies "1029.8.36.166.64" ∧
    (reducedCoveredWages ∧ ¬ assistanceReceived ∧ ceasedReasonablyExpected)

/-- Section 1029.8.36.166.65. Whole or certified part-year eligibility.. -/
def financialCentreCertifiedYearPeriod (c : Context) (financeCertificateCoversDay dayInTaxationYear : Prop) : Prop :=
  c.sectionApplies "1029.8.36.166.65" ∧
    (financeCertificateCoversDay ∧ dayInTaxationYear)

/-- Section 1029.8.36.166.66. Qualified certificate and return attachments.. -/
def financialCentreCertifiedWageClaim (c : Context) (qualifiedCorporation financeCertificate filedCopyAndRequiredDocuments : Prop) : Prop :=
  c.sectionApplies "1029.8.36.166.66" ∧
    (qualifiedCorporation ∧ financeCertificate ∧ filedCopyAndRequiredDocuments)

/-- Section 1029.8.36.166.67. Certified wage assistance repayment gate.. -/
def financialCentreCertifiedWageRepayment (c : Context) (paidUnderLegalObligation earlierAssistanceReducedQualifiedWages : Prop) : Prop :=
  c.sectionApplies "1029.8.36.166.67" ∧
    (paidUnderLegalObligation ∧ earlierAssistanceReducedQualifiedWages)

/-- Section 1029.8.36.166.68. Deemed repayment for unreceived assistance no longer expected.. -/
def financialCentreCertifiedWageDeemedRepayment (c : Context) (assistanceReducedDefinedWages assistanceReceived ceasedReasonablyExpected : Prop) : Prop :=
  c.sectionApplies "1029.8.36.166.68" ∧
    (assistanceReducedDefinedWages ∧ ¬ assistanceReceived ∧ ceasedReasonablyExpected)

/-- Section 1029.8.36.166.69. Applies certification to whole or part-year period.. -/
def financialCentreCertifiedActivityPeriod (c : Context) (taxYearDay coveredByFinanceCertificate : Prop) : Prop :=
  c.sectionApplies "1029.8.36.166.69" ∧
    (taxYearDay ∧ coveredByFinanceCertificate)

/-- Section 1029.8.36.166.70. Finance certificate and prescribed attachments for expenditure claim.. -/
def financialCentreExpenditureClaim (c : Context) (qualifiedCorporation validFinanceCertificate filedCopyAndRequiredDocuments : Prop) : Prop :=
  c.sectionApplies "1029.8.36.166.70" ∧
    (qualifiedCorporation ∧ validFinanceCertificate ∧ filedCopyAndRequiredDocuments)

/-- Section 1029.8.36.166.71. Standalone qualified expenditure limit of $375,000.. -/
def financialCentreStandaloneExpenseLimit (c : Context) (memberOfAssociatedGroup : Prop) (limit : Nat) : Prop :=
  c.sectionApplies "1029.8.36.166.71" ∧
    (¬ memberOfAssociatedGroup ∧ limit = 375000)

/-- Section 1029.8.36.166.72. Group allocation agreement and total $375,000 ceiling.. -/
def financialCentreGroupExpenseAgreement (c : Context) (allQualifiedGroupMembersAgree prescribedForm : Prop) (allocatedTotal : Rat) : Prop :=
  c.sectionApplies "1029.8.36.166.72" ∧
    (allQualifiedGroupMembersAgree ∧ prescribedForm ∧ allocatedTotal ≤ 375000)

/-- Section 1029.8.36.166.73. Failure to file in statutory notice window.. -/
def financialCentreGroupAgreementThirtyDayDeadline (c : Context) (failedToFile : Prop) (noticeDay referenceDay : Nat) : Prop :=
  c.sectionApplies "1029.8.36.166.73" ∧
    (failedToFile ∧ noticeDay + 30 ≤ referenceDay)

/-- Section 1029.8.36.166.74. Multiple-year group allocation override context.. -/
def financialCentreMultipleYearsOverrideGate (c : Context) (moreThanOneTaxYearEndsInSameCalendarYear associatedWithAnotherMemberInTwoOrMoreOfThoseYears : Prop) : Prop :=
  c.sectionApplies "1029.8.36.166.74" ∧
    (moreThanOneTaxYearEndsInSameCalendarYear ∧ associatedWithAnotherMemberInTwoOrMoreOfThoseYears)

/-- Section 1029.8.36.166.75. Main-purpose association inquiry.. -/
def financialCentreSeparateExistencePurpose (c : Context) (separateExistenceOfCorporations reasonableMainPurposeToCreateOrIncreaseCredit : Prop) : Prop :=
  c.sectionApplies "1029.8.36.166.75" ∧
    (separateExistenceOfCorporations ∧ reasonableMainPurposeToCreateOrIncreaseCredit)

/-- Section 1029.8.36.166.76. Subtract qualifying assistance from credited expenditure on verified values.. -/
def financialCentreReduceExpenseByAssistance (c : Context) (expense attributableAssistance netExpense : Rat) : Prop :=
  c.sectionApplies "1029.8.36.166.76" ∧
    (netExpense = expense - attributableAssistance)

/-- Section 1029.8.36.166.77. Third-party benefit or advantage attribution context.. -/
def financialCentreThirdPartyBenefitGate (c : Context) (relatesToQualifiedExpenditure personOrPartnershipReceivedEntitledOrReasonablyExpectsBenefit : Prop) : Prop :=
  c.sectionApplies "1029.8.36.166.77" ∧
    (relatesToQualifiedExpenditure ∧ personOrPartnershipReceivedEntitledOrReasonablyExpectsBenefit)

/-- Section 1029.8.36.166.78. Expense assistance repayment gate.. -/
def financialCentreExpenseRepaymentGate (c : Context) (paidUnderLegalObligation previousAssistanceUsedForQualifiedExpenditure : Prop) : Prop :=
  c.sectionApplies "1029.8.36.166.78" ∧
    (paidUnderLegalObligation ∧ previousAssistanceUsedForQualifiedExpenditure)

/-- Section 1029.8.36.166.79. Deemed repayment for assistance never received that ceased to be expected.. -/
def financialCentreExpenseDeemedRepayment (c : Context) (reducedQualifiedExpenditure assistanceReceived ceasedReasonablyExpected : Prop) : Prop :=
  c.sectionApplies "1029.8.36.166.79" ∧
    (reducedQualifiedExpenditure ∧ ¬ assistanceReceived ∧ ceasedReasonablyExpected)

/-- Section 1029.8.36.167. Four enumerated critical minerals.. -/
def criticalMineralExamples (c : Context) (antimony bismuth copper zinc : Prop) : Prop :=
  c.sectionApplies "1029.8.36.167" ∧
    (antimony ∨ bismuth ∨ copper ∨ zinc)

/-- Section 1029.8.36.167.1. Association at any time during taxation year.. -/
def renewableCreditAssociatedGroup (c : Context) (corporationsAssociatedAtSomeTimeDuringYear : Prop) : Prop :=
  c.sectionApplies "1029.8.36.167.1" ∧
    (corporationsAssociatedAtSomeTimeDuringYear)

/-- Section 1029.8.36.167.2. Standalone $100 million limit less verified cumulative usage.. -/
def renewableStandaloneCumulativeLimitBalance (c : Context) (associatedGroupMember : Prop) (verifiedPriorEligibleUsage rawBalance : Rat) : Prop :=
  c.sectionApplies "1029.8.36.167.2" ∧
    (¬ associatedGroupMember ∧ rawBalance = 100000000 - verifiedPriorEligibleUsage)

/-- Section 1029.8.36.167.3. Notice-based 30-day group agreement window.. -/
def renewableGroupAgreementNoticePeriod (c : Context) (agreementNotFiled : Prop) (noticeDay reviewDay : Nat) : Prop :=
  c.sectionApplies "1029.8.36.167.3" ∧
    (agreementNotFiled ∧ noticeDay + 30 ≤ reviewDay)

/-- Section 1029.8.36.167.4. Partnership’s $100 million cumulative limit.. -/
def renewablePartnershipCumulativeLimitBalance (c : Context) (verifiedCumulativeUsage rawBalance : Rat) : Prop :=
  c.sectionApplies "1029.8.36.167.4" ∧
    (rawBalance = 100000000 - verifiedCumulativeUsage)

/-- Section 1029.8.36.167.5. Joint venture’s $100 million cumulative limit.. -/
def renewableJointVentureCumulativeLimitBalance (c : Context) (verifiedCumulativeUsage rawBalance : Rat) : Prop :=
  c.sectionApplies "1029.8.36.167.5" ∧
    (rawBalance = 100000000 - verifiedCumulativeUsage)

/-- Section 1029.8.36.168. Ordinary direct claimant and form prerequisite.. -/
def renewableDirectCorporateClaim (c : Context) (qualifiedCorporation excludedSpecialCorporation prescribedFormWithReturn : Prop) : Prop :=
  c.sectionApplies "1029.8.36.168" ∧
    (qualifiedCorporation ∧ ¬ excludedSpecialCorporation ∧ prescribedFormWithReturn)

/-- Section 1029.8.36.169. Ordinary corporate partner claim context.. -/
def renewablePartnershipCorporateClaim (c : Context) (qualifiedCorporation qualifiedPartnershipMemberAtPeriodEnd excludedSpecialPartnership prescribedFormWithReturn : Prop) : Prop :=
  c.sectionApplies "1029.8.36.169" ∧
    (qualifiedCorporation ∧ qualifiedPartnershipMemberAtPeriodEnd ∧ ¬ excludedSpecialPartnership ∧ prescribedFormWithReturn)

/-- Section 1029.8.36.170. Special corporation class and filing.. -/
def renewableSpecialCorporateClaim (c : Context) (qualifiedCorporation satisfiesSecondParagraphClass prescribedFormWithReturn : Prop) : Prop :=
  c.sectionApplies "1029.8.36.170" ∧
    (qualifiedCorporation ∧ satisfiesSecondParagraphClass ∧ prescribedFormWithReturn)

/-- Section 1029.8.36.171. Special partnership membership and filing.. -/
def renewableSpecialPartnershipClaim (c : Context) (qualifiedCorporation memberOfSecondParagraphPartnershipAtPeriodEnd prescribedFormWithReturn : Prop) : Prop :=
  c.sectionApplies "1029.8.36.171" ∧
    (qualifiedCorporation ∧ memberOfSecondParagraphPartnershipAtPeriodEnd ∧ prescribedFormWithReturn)

/-- Section 1029.8.36.171.1. Carryforward form and year-end cutoff.. -/
def renewableCarryForwardDatedClaim (c : Context) (prescribedFormWithReturn section1713Override : Prop) (yearEnd : Nat) : Prop :=
  c.sectionApplies "1029.8.36.171.1" ∧
    (prescribedFormWithReturn ∧ ¬ section1713Override ∧ 20020820 < yearEnd)

/-- Section 1029.8.36.171.2. Carryback form and year-end cutoff.. -/
def renewableCarryBackDatedClaim (c : Context) (prescribedFormWithSubsequentReturn section1714Override : Prop) (yearEnd : Nat) : Prop :=
  c.sectionApplies "1029.8.36.171.2" ∧
    (prescribedFormWithSubsequentReturn ∧ ¬ section1714Override ∧ 20020820 < yearEnd)

/-- Section 1029.8.36.171.3. Acquisition-of-control gate for carryforward limitation.. -/
def renewableCarryForwardAcquisitionControlGate (c : Context) (controlAcquired verifiedAfterAcquisitionYearEnd : Prop) : Prop :=
  c.sectionApplies "1029.8.36.171.3" ∧
    (controlAcquired ∧ verifiedAfterAcquisitionYearEnd)

/-- Section 1029.8.36.171.4. Acquisition-of-control gate for carryback limitation.. -/
def renewableCarryBackAcquisitionControlGate (c : Context) (controlAcquired verifiedBeforeAcquisitionYearEnd : Prop) : Prop :=
  c.sectionApplies "1029.8.36.171.4" ∧
    (controlAcquired ∧ verifiedBeforeAcquisitionYearEnd)

/-- Section 1029.8.36.172. Assistance adjustment scope for original credits.. -/
def renewableExpenseAssistanceAdjustmentScope (c : Context) (computingClaimUnder168Through171 eligibleExpenseAndVerifiedAssistance : Prop) : Prop :=
  c.sectionApplies "1029.8.36.172" ∧
    (computingClaimUnder168Through171 ∧ eligibleExpenseAndVerifiedAssistance)

/-- Section 1029.8.36.172.1. Common prior-year unused-credit computation context.. -/
def renewableCarryForwardEarlierYearContext (c : Context) (unusedRefundableCreditFromVerifiedPrecedingYear applyingSection1711 : Prop) : Prop :=
  c.sectionApplies "1029.8.36.172.1" ∧
    (unusedRefundableCreditFromVerifiedPrecedingYear ∧ applyingSection1711)

/-- Section 1029.8.36.173. Corporate repayment route for assistance.. -/
def renewableCorporateAssistanceRepayment (c : Context) (corporationPaysUnderLegalObligation qualifyingAssistanceEarlierReducedEligibleExpense : Prop) : Prop :=
  c.sectionApplies "1029.8.36.173" ∧
    (corporationPaysUnderLegalObligation ∧ qualifyingAssistanceEarlierReducedEligibleExpense)

/-- Section 1029.8.36.174. Partnership repayment route for assistance.. -/
def renewablePartnershipAssistanceRepayment (c : Context) (partnershipPaysUnderLegalObligation qualifyingAssistanceEarlierReducedEligibleExpense : Prop) : Prop :=
  c.sectionApplies "1029.8.36.174" ∧
    (partnershipPaysUnderLegalObligation ∧ qualifyingAssistanceEarlierReducedEligibleExpense)

/-- Section 1029.8.36.175. Corporate partner repayment and membership gate.. -/
def renewableMemberAssistanceRepayment (c : Context) (corporateMemberAtEndOfRepaymentFiscalPeriod memberPaysUnderLegalObligation : Prop) : Prop :=
  c.sectionApplies "1029.8.36.175" ∧
    (corporateMemberAtEndOfRepaymentFiscalPeriod ∧ memberPaysUnderLegalObligation)

/-- Section 1029.8.36.176. Unreceived assistance no longer expected is deemed repaid.. -/
def renewableAssistanceDeemedRepayment (c : Context) (coveredExpensesPreviouslyReduced assistanceReceived ceasedReasonablyExpected : Prop) : Prop :=
  c.sectionApplies "1029.8.36.176" ∧
    (coveredExpensesPreviouslyReduced ∧ ¬ assistanceReceived ∧ ceasedReasonablyExpected)

/-- Section 1029.8.36.176.1. Carryforward computation context.. -/
def renewableCarryForwardRepaymentScope (c : Context) (unusedCreditFromPrecedingYear computingAmountUnder1711 : Prop) : Prop :=
  c.sectionApplies "1029.8.36.176.1" ∧
    (unusedCreditFromPrecedingYear ∧ computingAmountUnder1711)

/-- Section 1029.8.36.177. Third-party benefit attribution context.. -/
def renewableThirdPartyBenefitScope (c : Context) (relatesToQualifiedCorporationOrPartnershipExpense personOrPartnershipReceivedEntitledOrExpectsBenefit : Prop) : Prop :=
  c.sectionApplies "1029.8.36.177" ∧
    (relatesToQualifiedCorporationOrPartnershipExpense ∧ personOrPartnershipReceivedEntitledOrExpectsBenefit)

/-- Section 1029.8.36.178. Part-wide treatment of deemed payments on eligible expenses.. -/
def renewableDeemedPaymentTreatmentScope (c : Context) (deemedPaymentUnderNamedCreditProvisions verifiedEligibleExpense : Prop) : Prop :=
  c.sectionApplies "1029.8.36.178" ∧
    (deemedPaymentUnderNamedCreditProvisions ∧ verifiedEligibleExpense)

/-- Section 1029.8.50. Québec residency and qualifying benefit repayment.. -/
def benefitRepaymentClaimScope (c : Context) (residentInQuebecAtYearEnd repaysCoveredBenefitInYear : Prop) : Prop :=
  c.sectionApplies "1029.8.50" ∧
    (residentInQuebecAtYearEnd ∧ repaysCoveredBenefitInYear)

/-- Section 1029.8.50.2. Resident claimant’s aggregate deemed payment.. -/
def quebecResidentAggregateDeemedPayment (c : Context) (residentInQuebecAtTaxYearEnd : Prop) (verifiedComponents : List Rat) (deemedPayment : Rat) : Prop :=
  c.sectionApplies "1029.8.50.2" ∧
    (residentInQuebecAtTaxYearEnd ∧ deemedPayment = verifiedComponents.foldl (· + ·) 0)

/-- Section 1029.8.50.3. Convert negative pre-section-7.5 amount to positive.. -/
def negative76632TurnsPositive (c : Context) (applies76632 : Prop) (rawAmount positiveAmount : Rat) : Prop :=
  c.sectionApplies "1029.8.50.3" ∧
    (applies76632 ∧ rawAmount < 0 ∧ positiveAmount = -rawAmount)

/-- Section 1029.8.61.1. Child branch of legal dependant definition.. -/
def dependentChildClassification (c : Context) (dependentUponEligibleIndividual childOfEligibleIndividual : Prop) : Prop :=
  c.sectionApplies "1029.8.61.1" ∧
    (dependentUponEligibleIndividual ∧ childOfEligibleIndividual)

/-- Section 1029.8.61.1.2. Facility type for eligible expense rule.. -/
def nonAgreementPrivateFacilityExpenseScope (c : Context) (dwellingInEligiblePrivateFacilityNotUnderAgreement eligibleIndividual : Prop) : Prop :=
  c.sectionApplies "1029.8.61.1.2" ∧
    (dwellingInEligiblePrivateFacilityNotUnderAgreement ∧ eligibleIndividual)

/-- Section 1029.8.61.1.3. Specific historical month window and missing certificate gate, with other registry conditions external.. -/
def historicalCongregateFacilityCertificationScope (c : Context) (operatorLacksBothBeginningOfMonthCredentials : Prop) (monthStart : Nat) : Prop :=
  c.sectionApplies "1029.8.61.1.3" ∧
    (operatorLacksBothBeginningOfMonthCredentials ∧ 20121231 < monthStart ∧ monthStart < 20130701)

/-- Section 1029.8.61.2. Exclusion for deductions already taken, subject to cross-reference.. -/
def previouslyDeductedExpenseExclusion (c : Context) (amountAlreadyDeductedInComputingIncome section6127Override : Prop) : Prop :=
  c.sectionApplies "1029.8.61.2" ∧
    (amountAlreadyDeductedInComputingIncome ∧ ¬ section6127Override)

/-- Section 1029.8.61.2.1. Private seniors’ residence rent expense context.. -/
def seniorResidenceRentExpenseScope (c : Context) (monthRent paidForEligibleIndividualPrivateSeniorsResidence : Prop) : Prop :=
  c.sectionApplies "1029.8.61.2.1" ∧
    (monthRent ∧ paidForEligibleIndividualPrivateSeniorsResidence)

/-- Section 1029.8.61.2.2. Lesser of 75% of eligible rent and other verified cap.. -/
def seniorRentSeventyFivePercentCeiling (c : Context) (eligibleRent otherVerifiedCeiling eligiblePortion : Rat) : Prop :=
  c.sectionApplies "1029.8.61.2.2" ∧
    (eligiblePortion = (if eligibleRent * 75 / 100 ≤ otherVerifiedCeiling then eligibleRent * 75 / 100 else otherVerifiedCeiling))

/-- Section 1029.8.61.2.4. Lesser of 80% of eligible rent and other verified cap.. -/
def seniorRentEightyPercentCeiling (c : Context) (eligibleRent otherVerifiedCeiling eligiblePortion : Rat) : Prop :=
  c.sectionApplies "1029.8.61.2.4" ∧
    (eligiblePortion = (if eligibleRent * 80 / 100 ≤ otherVerifiedCeiling then eligibleRent * 80 / 100 else otherVerifiedCeiling))

/-- Section 1029.8.61.2.5. Rent rule for dwellings outside listed excluded facilities.. -/
def otherHousingRentExpenseScope (c : Context) (eligibleIndividualRent excludedPrivateSeniorOrCareFacility : Prop) : Prop :=
  c.sectionApplies "1029.8.61.2.5" ∧
    (eligibleIndividualRent ∧ ¬ excludedPrivateSeniorOrCareFacility)

/-- Section 1029.8.61.2.6. Co-leasing branch of attribution rules.. -/
def seniorRentSpouseCoLeaseContext (c : Context) (eligibleIndividualLivesInDwellingDuringMonth spouseCoLeasesWithAnother : Prop) : Prop :=
  c.sectionApplies "1029.8.61.2.6" ∧
    (eligibleIndividualLivesInDwellingDuringMonth ∧ spouseCoLeasesWithAnother)

/-- Section 1029.8.61.2.7. Refund scope for listed services.. -/
def seniorCareRefundAdjustmentScope (c : Context) (refundToEligibleIndividualSpouseOrLegalRepresentative appliesNamedServiceComponents : Prop) : Prop :=
  c.sectionApplies "1029.8.61.2.7" ∧
    (refundToEligibleIndividualSpouseOrLegalRepresentative ∧ appliesNamedServiceComponents)

/-- Section 1029.8.61.3. Purpose condition for listed in-home support.. -/
def homePersonalSupportServiceGate (c : Context) (supportServiceForEligibleIndividual necessaryForOrEnablesRemainingAtHome : Prop) : Prop :=
  c.sectionApplies "1029.8.61.3" ∧
    (supportServiceForEligibleIndividual ∧ necessaryForOrEnablesRemainingAtHome)

/-- Section 1029.8.61.3.1. One branch of legal meal preparation definition.. -/
def mealPreparationAssistanceBranch (c : Context) (helpsEligibleIndividualPrepareMealsInDwelling : Prop) : Prop :=
  c.sectionApplies "1029.8.61.3.1" ∧
    (helpsEligibleIndividualPrepareMealsInDwelling)

/-- Section 1029.8.61.4. Exclusion scope from eligible home support services.. -/
def excludedPersonalSupportServicesScope (c : Context) (otherwiseListedPersonalSupport verifiedExcludedService : Prop) : Prop :=
  c.sectionApplies "1029.8.61.4" ∧
    (otherwiseListedPersonalSupport ∧ verifiedExcludedService)

/-- Section 1029.8.61.5. Eligibility, paid expense and return filing.. -/
def homeSupportClaimFilingGate (c : Context) (eligibleIndividual eligibleExpense filedSection1000Return spouseOverride : Prop) : Prop :=
  c.sectionApplies "1029.8.61.5" ∧
    (eligibleIndividual ∧ eligibleExpense ∧ filedSection1000Return ∧ ¬ spouseOverride)

/-- Section 1029.8.61.5.1. Only one eligible spouse may receive deemed payment.. -/
def homeSupportSpouseOnlyOneClaim (c : Context) (mutuallyEligibleSpouses : Prop) (claimantCount : Nat) : Prop :=
  c.sectionApplies "1029.8.61.5.1" ∧
    (mutuallyEligibleSpouses ∧ claimantCount ≤ 1)

/-- Section 1029.8.61.5.2. Marriage separation trigger lasting at least 90 days.. -/
def homeSupportSeparationNinetyDays (c : Context) (eligibleSpousesCeaseCohabitingDueToMarriageBreakdown : Prop) (daysSeparated : Nat) : Prop :=
  c.sectionApplies "1029.8.61.5.2" ∧
    (eligibleSpousesCeaseCohabitingDueToMarriageBreakdown ∧ 90 ≤ daysSeparated)

/-- Section 1029.8.61.5.3. Return and absence of included eligible rent amount.. -/
def homeSupportNoRentExpenseIncludedContext (c : Context) (filedReturn noSection6125EligibleAmountIncluded : Prop) : Prop :=
  c.sectionApplies "1029.8.61.5.3" ∧
    (filedReturn ∧ noSection6125EligibleAmountIncluded)

/-- Section 1029.8.61.6. December 1 inclusive advance application deadline.. -/
def homeSupportAdvanceApplicationDecember1 (c : Context) (prescribedApplication : Prop) (year filingDate : Nat) : Prop :=
  c.sectionApplies "1029.8.61.6" ∧
    (prescribedApplication ∧ filingDate ≤ year * 10000 + 1201)

/-- Section 1029.8.61.6.1. Additional evidence authority for advance application.. -/
def homeSupportAdvanceAdditionalInfo (c : Context) (homeSupportAdvanceApplication ministerConsidersAdditionalInformationNecessary : Prop) : Prop :=
  c.sectionApplies "1029.8.61.6.1" ∧
    (homeSupportAdvanceApplication ∧ ministerConsidersAdditionalInformationNecessary)

/-- Section 1029.8.61.6.2. Discretionary advance denial context.. -/
def homeSupportAdvanceRefusalScope (c : Context) (coveredAdvanceApplication verifiedStatutoryRefusalGround : Prop) : Prop :=
  c.sectionApplies "1029.8.61.6.2" ∧
    (coveredAdvanceApplication ∧ verifiedStatutoryRefusalGround)

/-- Section 1029.8.61.6.3. Suspension or cessation context.. -/
def homeSupportAdvanceSuspensionScope (c : Context) (coveredAdvance verifiedStatutorySuspensionGround : Prop) : Prop :=
  c.sectionApplies "1029.8.61.6.3" ∧
    (coveredAdvance ∧ verifiedStatutorySuspensionGround)

/-- Section 1029.8.61.6.4. Information-based suspension, reduction or cessation threshold.. -/
def homeSupportAdvanceNewInformationScope (c : Context) (coveredAdvance documentsOrInformationWarrantIntervention : Prop) : Prop :=
  c.sectionApplies "1029.8.61.6.4" ∧
    (coveredAdvance ∧ documentsOrInformationWarrantIntervention)

/-- Section 1029.8.61.7. No deemed payment for listed tax-exempt individual.. -/
def homeSupportTaxExemptionDisqualification (c : Context) (exemptUnderListedProvisions : Prop) : Prop :=
  c.sectionApplies "1029.8.61.7" ∧
    (exemptUnderListedProvisions)

/-- Section 1029.8.61.7.1. Ministerial transitional compensation and fiscal-law scope.. -/
def homeSupportTransitionalProgram (c : Context) (transitionProgramForElderlyDwellingResidents : Prop) : Prop :=
  c.sectionApplies "1029.8.61.7.1" ∧
    (transitionProgramForElderlyDwellingResidents)

/-- Section 1029.8.61.8. First six months use second preceding year and last six use preceding year.. -/
def familyAllowanceBaseYear (c : Context) (calendarYear month baseYear : Nat) : Prop :=
  c.sectionApplies "1029.8.61.8" ∧
    (1 ≤ month ∧ month ≤ 12 ∧ baseYear = calendarYear - (if month ≤ 6 then 2 else 1))

/-- Section 1029.8.61.9. Context for separation deeming under cohabiting spouse definition.. -/
def familySpouseSeparationScope (c : Context) (testingCohabitingSpouse verifiedStatutorySeparationConditions : Prop) : Prop :=
  c.sectionApplies "1029.8.61.9" ∧
    (testingCohabitingSpouse ∧ verifiedStatutorySeparationConditions)

/-- Section 1029.8.61.9.1. Presumed child co-residence for designated primary and fallback cases.. -/
def lodgedChildPresumedResidence (c : Context) (eligibleDependentChildLegallyLodged priorEligibleIndividual noSuchEligibleIndividual filiation : Prop) : Prop :=
  c.sectionApplies "1029.8.61.9.1" ∧
    (eligibleDependentChildLegallyLodged ∧ (priorEligibleIndividual ∨ noSuchEligibleIndividual ∧ filiation))

/-- Section 1029.8.61.11. Care deeming for co-resident parent outside shared custody.. -/
def coResidentParentCareDeeming (c : Context) (filiation residesWithEligibleChild sharedCustodyAtMonthStart : Prop) : Prop :=
  c.sectionApplies "1029.8.61.11" ∧
    (filiation ∧ residesWithEligibleChild ∧ ¬ sharedCustodyAtMonthStart)

/-- Section 1029.8.61.11.1. Inclusive 40% care-and-upbringing threshold.. -/
def sharedCustodyCareThreshold (c : Context) (filiation eligibleChildInSharedCustody : Prop) (custodyPercentage : Rat) : Prop :=
  c.sectionApplies "1029.8.61.11.1" ∧
    (filiation ∧ eligibleChildInSharedCustody ∧ 40 ≤ custodyPercentage)

/-- Section 1029.8.61.11.2. Deemed non-residence below 40% custody.. -/
def belowFortyPercentDeemedNonresidence (c : Context) (filiation eligibleChildInSharedCustody : Prop) (custodyPercentage : Rat) : Prop :=
  c.sectionApplies "1029.8.61.11.2" ∧
    (filiation ∧ eligibleChildInSharedCustody ∧ custodyPercentage < 40)

/-- Section 1029.8.61.12. One factor for assessing responsibility for a child’s care.. -/
def dailySupervisionCareCriterion (c : Context) (supervisesDailyActivitiesAndNeeds : Prop) : Prop :=
  c.sectionApplies "1029.8.61.12" ∧
    (supervisesDailyActivitiesAndNeeds)

/-- Section 1029.8.61.12.1. Primary caregiver deeming context for separated or unmarried joint carers.. -/
def separateCaregiversPrimaryResponsibility (c : Context) (parentsUnmarriedOrNotLivingTogether eachFulfilsCareResponsibility onePrimarilyResponsible : Prop) : Prop :=
  c.sectionApplies "1029.8.61.12.1" ∧
    (parentsUnmarriedOrNotLivingTogether ∧ eachFulfilsCareResponsibility ∧ onePrimarilyResponsible)

/-- Section 1029.8.61.12.2. Agreement duty where joint care is equal among specified carers.. -/
def separateCarersEqualResponsibilityAgreement (c : Context) (careSharedEqually carersUnmarriedOrNotLivingTogether : Prop) : Prop :=
  c.sectionApplies "1029.8.61.12.2" ∧
    (careSharedEqually ∧ carersUnmarriedOrNotLivingTogether)

/-- Section 1029.8.61.12.3. Deemed noncohabitation for statutory 90-day period.. -/
def marriedCaregiversNinetyDaySeparation (c : Context) (marriedSeparatedByBreakdown : Prop) (separationDays : Nat) : Prop :=
  c.sectionApplies "1029.8.61.12.3" ∧
    (marriedSeparatedByBreakdown ∧ 90 ≤ separationDays)

/-- Section 1029.8.61.13. Deemed income based on Québec residence counterfactual.. -/
def familyIncomePartYearNonresidentDeeming (c : Context) (residentInCanadaThroughoutBaseYear : Prop) (verifiedFullQuebecResidenceIncome deemedIncome : Rat) : Prop :=
  c.sectionApplies "1029.8.61.13" ∧
    (¬ residentInCanadaThroughoutBaseYear ∧ deemedIncome = verifiedFullQuebecResidenceIncome)

/-- Section 1029.8.61.17. Displaces section 779 in family income computation.. -/
def bankruptcyFamilyIncomeNo779 (c : Context) (individualBecameBankruptInRelevantCalendarYear : Prop) : Prop :=
  c.sectionApplies "1029.8.61.17" ∧
    (individualBecameBankruptInRelevantCalendarYear)

/-- Section 1029.8.61.18. Base-year documentary prerequisite for family allowance.. -/
def familyAllowanceFilingGate (c : Context) (individualAndApplicableCohabitingSpouseFiledBaseYearDocument eligibleDependentChild : Prop) : Prop :=
  c.sectionApplies "1029.8.61.18" ∧
    (individualAndApplicableCohabitingSpouseFiledBaseYearDocument ∧ eligibleDependentChild)

/-- Section 1029.8.61.18.1. Coordination triggered by two otherwise entitled spouses.. -/
def cohabitingDuplicateFamilyAllowanceGate (c : Context) (twoMutuallyCohabitingSpousesOtherwiseEntitledSameMonth : Prop) : Prop :=
  c.sectionApplies "1029.8.61.18.1" ∧
    (twoMutuallyCohabitingSpousesOtherwiseEntitledSameMonth)

/-- Section 1029.8.61.18.2. Adjusted family allowance trigger for noncohabiting eligible carers.. -/
def sharedChildSeparateFamilyAllowanceGate (c : Context) (eachEligibleForSameChild mutuallyCohabitingSpouses bothDeemedCaregivers : Prop) : Prop :=
  c.sectionApplies "1029.8.61.18.2" ∧
    (eachEligibleForSameChild ∧ ¬ mutuallyCohabitingSpouses ∧ bothDeemedCaregivers)

/-- Section 1029.8.61.18.3. Waiver in favour of eligible individual for same child.. -/
def waiverInFavourOfAnotherEligibleCarer (c : Context) (waiverByEligibleIndividual otherIndividualEligibleForSameChild : Prop) : Prop :=
  c.sectionApplies "1029.8.61.18.3" ∧
    (waiverByEligibleIndividual ∧ otherIndividualEligibleForSameChild)

/-- Section 1029.8.61.18.4. Exceptional discretionary change of payee.. -/
def exceptionalCohabitingSpousePayment (c : Context) (exceptionalCircumstances retraiteQuebecConvincedInFamilyInterest spouseAlsoEligibleForChild : Prop) : Prop :=
  c.sectionApplies "1029.8.61.18.4" ∧
    (exceptionalCircumstances ∧ retraiteQuebecConvincedInFamilyInterest ∧ spouseAlsoEligibleForChild)

/-- Section 1029.8.61.19. Prescribed substantial impairment condition for supplement.. -/
def familyAllowanceDisabilitySupplementGate (c : Context) (eligibleDependentChild prescribedImpairmentSubstantiallyLimitingActivities : Prop) : Prop :=
  c.sectionApplies "1029.8.61.19" ∧
    (eligibleDependentChild ∧ prescribedImpairmentSubstantiallyLimitingActivities)

/-- Section 1029.8.61.19.1. First-level supplement context subject to exclusions.. -/
def exceptionalCareFirstLevelScope (c : Context) (eligibleDependentChild qualifyingFirstLevelCondition excludedUnderLinkedSections : Prop) : Prop :=
  c.sectionApplies "1029.8.61.19.1" ∧
    (eligibleDependentChild ∧ qualifyingFirstLevelCondition ∧ ¬ excludedUnderLinkedSections)

/-- Section 1029.8.61.19.2. Two legal ineligibility categories for exceptional care supplement.. -/
def exceptionalCareResidenceOrAssistanceExclusion (c : Context) (legallyLodgedOrSheltered benefitsFromSpecifiedPersonalHomeAssistance : Prop) : Prop :=
  c.sectionApplies "1029.8.61.19.2" ∧
    (legallyLodgedOrSheltered ∨ benefitsFromSpecifiedPersonalHomeAssistance)

/-- Section 1029.8.61.19.3. Statutory classification dependency for specified complex home care.. -/
def specifiedComplexHomeCareClass (c : Context) (qualifiedCareClassListedInSection : Prop) : Prop :=
  c.sectionApplies "1029.8.61.19.3" ∧
    (qualifiedCareClassListedInSection)

/-- Section 1029.8.61.19.4. Legal gates for qualifying parent-administered care.. -/
def exceptionalCareParentQualification (c : Context) (parentAlreadyAdministersQualifyingHomeCare parentPreviouslyTrainedAtSpecializedCentre childCanSelfAdminister : Prop) : Prop :=
  c.sectionApplies "1029.8.61.19.4" ∧
    (parentAlreadyAdministersQualifyingHomeCare ∧ parentPreviouslyTrainedAtSpecializedCentre ∧ ¬ childCanSelfAdminister)

/-- Section 1029.8.61.19.4.1. Legal oral-motor and other conditions for disability class.. -/
def verySevereMotorDisabilityGate (c : Context) (verifiedOralMotorDisability meetsRemainingPrescribedConditions : Prop) : Prop :=
  c.sectionApplies "1029.8.61.19.4.1" ∧
    (verifiedOralMotorDisability ∧ meetsRemainingPrescribedConditions)

/-- Section 1029.8.61.19.5. School supplement age band at September 30.. -/
def schoolSupplementChildAgeBand (c : Context) (hasCoveredDisabilitySupplement : Bool) (ageAtFollowingSeptember30 : Nat) : Prop :=
  c.sectionApplies "1029.8.61.19.5" ∧
    (4 ≤ ageAtFollowingSeptember30 ∧ ageAtFollowingSeptember30 ≤ (if hasCoveredDisabilitySupplement then 17 else 16))

/-- Section 1029.8.61.20. Annual indexation by ratio of verified statutory CPI periods.. -/
def familyAllowancePost2020Indexation (c : Context) (taxYear : Nat) (previousAmount currentIndex previousIndex adjustedAmount : Rat) : Prop :=
  c.sectionApplies "1029.8.61.20" ∧
    (2020 < taxYear ∧ 0 < previousIndex ∧ adjustedAmount = previousAmount * currentIndex / previousIndex)

/-- Section 1029.8.61.21. Nearest whole dollar, midpoint up for nonnegative amounts.. -/
def familyAllowanceDollarRounding (c : Context) (raw : Rat) (roundedDollars : Nat) : Prop :=
  c.sectionApplies "1029.8.61.21" ∧
    (Std.Internal.mkRat roundedDollars 1 - 1 / 2 ≤ raw ∧ raw < Std.Internal.mkRat roundedDollars 1 + 1 / 2)

/-- Section 1029.8.61.22. Applicable income reduction threshold dependency.. -/
def familyAllowanceReductionThresholdScope (c : Context) (applyingSpecifiedReductionParagraph verifiedApplicableThreshold : Prop) : Prop :=
  c.sectionApplies "1029.8.61.22" ∧
    (applyingSpecifiedReductionParagraph ∧ verifiedApplicableThreshold)

/-- Section 1029.8.61.22.1. Finance Minister’s annual Gazette threshold publication.. -/
def gazetteFamilyAllowanceThresholdNotice (c : Context) (annualNoticePublishedByFinanceMinister officialGazette containsDeterminedThresholds : Prop) : Prop :=
  c.sectionApplies "1029.8.61.22.1" ∧
    (annualNoticePublishedByFinanceMinister ∧ officialGazette ∧ containsDeterminedThresholds)

/-- Section 1029.8.61.23. Québec-resident base-year fiscal return branch.. -/
def familyAllowanceResidentReturnDocument (c : Context) (quebecResidentDecember31 canadianResidentAllBaseYear filedQualifyingFiscalReturn : Prop) : Prop :=
  c.sectionApplies "1029.8.61.23" ∧
    (quebecResidentDecember31 ∧ canadianResidentAllBaseYear ∧ filedQualifyingFiscalReturn)

/-- Section 1029.8.61.24. Application gate for child-specific allowance eligibility.. -/
def childSpecificAllowanceApplicationGate (c : Context) (eligibleDependentChild qualifyingApplicationFiledForChild : Prop) : Prop :=
  c.sectionApplies "1029.8.61.24" ∧
    (eligibleDependentChild ∧ qualifyingApplicationFiledForChild)

/-- Section 1029.8.61.24.1. Written late-filing relief route.. -/
def lateFamilyAllowanceWrittenRequest (c : Context) (missedNamedDeadline requestsReliefInWritingToRetraiteQuebec : Prop) : Prop :=
  c.sectionApplies "1029.8.61.24.1" ∧
    (missedNamedDeadline ∧ requestsReliefInWritingToRetraiteQuebec)

/-- Section 1029.8.61.25. Cessation rule excluding reaching age 18.. -/
def familyAllowanceLossOfEligibilityScope (c : Context) (receivedFamilyAllowance ceasedEligibilityInMonth childReached18 : Prop) : Prop :=
  c.sectionApplies "1029.8.61.25" ∧
    (receivedFamilyAllowance ∧ ceasedEligibilityInMonth ∧ ¬ childReached18)

/-- Section 1029.8.61.26. Duty to notify Retraite Québec of material changes.. -/
def familyAllowanceMaterialChangeNotice (c : Context) (eligibleForChildAtMonthStart changeMayAffectEntitlement : Prop) : Prop :=
  c.sectionApplies "1029.8.61.26" ∧
    (eligibleForChildAtMonthStart ∧ changeMayAffectEntitlement)

/-- Section 1029.8.61.26.1. Revision from next month with notice by the end of its eleventh following month, or from eleven months before late notice.. -/
def familyAllowanceIncreaseNextMonth (c : Context) (changeIncreasesEntitlement : Prop) (changeMonth notificationMonth revisedFromMonth : Nat) : Prop :=
  c.sectionApplies "1029.8.61.26.1" ∧
    (changeIncreasesEntitlement ∧ revisedFromMonth = (if notificationMonth ≤ changeMonth + 12 then changeMonth + 1 else notificationMonth - 11))

/-- Section 1029.8.61.27. Twelve-month amount notice beginning July 1.. -/
def familyAllowanceAnnualNotice (c : Context) (eligibleIndividualEntitled annualAmountNoticeForPeriodBeginningJuly1 : Prop) : Prop :=
  c.sectionApplies "1029.8.61.27" ∧
    (eligibleIndividualEntitled ∧ annualAmountNoticeForPeriodBeginningJuly1)

/-- Section 1029.8.61.28. Ordinary first-15-days quarterly payment schedule.. -/
def quarterlyAllowancePaymentTiming (c : Context) (eligibleIndividualEntitled : Prop) (month day : Nat) : Prop :=
  c.sectionApplies "1029.8.61.28" ∧
    (eligibleIndividualEntitled ∧ (month = 1 ∨ month = 4 ∨ month = 7 ∨ month = 10) ∧ 1 ≤ day ∧ day ≤ 15)

/-- Section 1029.8.61.29. Offset for specified recoverable amount on Minister’s request.. -/
def familyAllowanceMinisterRequestedDeduction (c : Context) (requiredMinisterRequest amountRepayableUnderAssistanceAct90 : Prop) : Prop :=
  c.sectionApplies "1029.8.61.29" ∧
    (requiredMinisterRequest ∧ amountRepayableUnderAssistanceAct90)

/-- Section 1029.8.61.30. Named tax recovery provisions displaced for section 61.28 payment.. -/
def familyAllowanceRecoveryDisapplication (c : Context) (paymentUnderSection6128 : Prop) : Prop :=
  c.sectionApplies "1029.8.61.30" ∧
    (paymentUnderSection6128)

/-- Section 1029.8.61.31. Ordinary three-year prescription threshold, subject to new calculation exception.. -/
def familyAllowanceThreeYearPrescription (c : Context) (newDeterminationException : Prop) (elapsedYears : Nat) : Prop :=
  c.sectionApplies "1029.8.61.31" ∧
    (¬ newDeterminationException ∧ 3 ≤ elapsedYears)

/-- Section 1029.8.61.31.1. Statutory exclusion from bereaved-parent claimant class.. -/
def bereavementExcludedIndividual (c : Context) (individualFoundGuiltyOfAttemptOnChildsLife : Prop) : Prop :=
  c.sectionApplies "1029.8.61.31.1" ∧
    (individualFoundGuiltyOfAttemptOnChildsLife)

/-- Section 1029.8.61.31.2. Continued entitlement for qualifying minority months in 12-month interval.. -/
def bereavedParentContinuationWindow (c : Context) (receivedFamilyAllowanceInDeathMonth excludedIndividual childMinorityMonth verifiedContinuingConditions : Prop) (monthAfterDeath : Nat) : Prop :=
  c.sectionApplies "1029.8.61.31.2" ∧
    (receivedFamilyAllowanceInDeathMonth ∧ ¬ excludedIndividual ∧ childMinorityMonth ∧ verifiedContinuingConditions ∧ 1 ≤ monthAfterDeath ∧ monthAfterDeath ≤ 12)

/-- Section 1029.8.61.31.3. 50% bereavement amount replacement when verified statutory parental and spouse conditions are met.. -/
def bereavedParentAmountCoordinationScope (c : Context) (eligibleMonth verifiedCohabitingEligibleParentConditions : Prop) (ordinaryAmount sharedAmount : Rat) : Prop :=
  c.sectionApplies "1029.8.61.31.3" ∧
    (eligibleMonth ∧ verifiedCohabitingEligibleParentConditions ∧ sharedAmount = ordinaryAmount / 2)

/-- Section 1029.8.61.31.4. Substitute claimant gate tied to condition b.. -/
def bereavementSubstituteForParagraphBFailure (c : Context) (postDeathMinorityMonth noPrimaryAmountSolelyBecauseConditionBFailed substituteMeetsContinuingConditions : Prop) : Prop :=
  c.sectionApplies "1029.8.61.31.4" ∧
    (postDeathMinorityMonth ∧ noPrimaryAmountSolelyBecauseConditionBFailed ∧ substituteMeetsContinuingConditions)

/-- Section 1029.8.61.31.5. Substitute claimant gate tied to condition a and section 61.8(c).. -/
def bereavementSubstituteForParagraphAFailure (c : Context) (postDeathMinorityMonth noPrimaryAmountSolelyBecauseSpecifiedConditionAFailed substituteMeetsContinuingConditions : Prop) : Prop :=
  c.sectionApplies "1029.8.61.31.5" ∧
    (postDeathMinorityMonth ∧ noPrimaryAmountSolelyBecauseSpecifiedConditionAFailed ∧ substituteMeetsContinuingConditions)

/-- Section 1029.8.61.31.6. Substitute claimant gate triggered by excluded original claimant.. -/
def bereavementSubstituteForExcludedIndividual (c : Context) (postDeathMinorityMonth lackOfPrimaryAmountSolelyFromExcludedIndividual substituteMeetsContinuingConditions : Prop) : Prop :=
  c.sectionApplies "1029.8.61.31.6" ∧
    (postDeathMinorityMonth ∧ lackOfPrimaryAmountSolelyFromExcludedIndividual ∧ substituteMeetsContinuingConditions)

/-- Section 1029.8.61.31.7. Duty to notify Retraite Québec of changed circumstances affecting bereavement.. -/
def bereavementMaterialChangeNotice (c : Context) (changeMayAffectBereavementAllowance : Prop) : Prop :=
  c.sectionApplies "1029.8.61.31.7" ∧
    (changeMayAffectBereavementAllowance)

/-- Section 1029.8.61.31.8. Discretionary suspension trigger and reasoned written notice requirement.. -/
def bereavementAllowanceSuspensionNotice (c : Context) (otherwiseEntitledForDeceasedChild notifiedIndividualChargedWithAttemptOnChildsLife writtenReasonedSuspensionNotice : Prop) : Prop :=
  c.sectionApplies "1029.8.61.31.8" ∧
    (otherwiseEntitledForDeceasedChild ∧ notifiedIndividualChargedWithAttemptOnChildsLife ∧ writtenReasonedSuspensionNotice)

/-- Section 1029.8.61.31.9. Incorporation through necessary modifications of specified family allowance rules.. -/
def bereavementIncorporatedAllowanceProvisions (c : Context) (appliesBereavementSubdivision verifiedAdaptationOfNamedFamilyAllowanceRules : Prop) : Prop :=
  c.sectionApplies "1029.8.61.31.9" ∧
    (appliesBereavementSubdivision ∧ verifiedAdaptationOfNamedFamilyAllowanceRules)

/-- Section 1029.8.61.32. Triggers prompt notice to Retraite Québec.. -/
def undueFamilyAllowancePromptNotice (c : Context) (receivedAllowanceOrBereavementPaymentWithoutEntitlement : Prop) : Prop :=
  c.sectionApplies "1029.8.61.32" ∧
    (receivedAllowanceOrBereavementPaymentWithoutEntitlement)

/-- Section 1029.8.61.33. Ordinary repayment and administrative-error exception.. -/
def undueFamilyAllowanceRepaymentGate (c : Context) (receivedWithoutEntitlement administrativeErrorNotReasonablyDiscoverable : Prop) : Prop :=
  c.sectionApplies "1029.8.61.33" ∧
    (receivedWithoutEntitlement ∧ ¬ administrativeErrorNotReasonablyDiscoverable)

/-- Section 1029.8.61.34. Formal notice gate for immediate full repayment.. -/
def familyAllowanceFormalRepaymentNotice (c : Context) (amountOwing formalNoticeSent statesRepaymentGrounds : Prop) : Prop :=
  c.sectionApplies "1029.8.61.34" ∧
    (amountOwing ∧ formalNoticeSent ∧ statesRepaymentGrounds)

/-- Section 1029.8.61.35. Month-specific spouse overpayment context.. -/
def unduePaymentCohabitingSpouseScope (c : Context) (undueAllowancePaid recipientCohabitingSpouseOfEligibleIndividual : Prop) : Prop :=
  c.sectionApplies "1029.8.61.35" ∧
    (undueAllowancePaid ∧ recipientCohabitingSpouseOfEligibleIndividual)

/-- Section 1029.8.61.36. Discretionary allocation against qualifying debt.. -/
def familyAllowanceDebtAllocationGate (c : Context) (allowancePayableForMonth individualOwesCoveredAllowanceDebt : Prop) : Prop :=
  c.sectionApplies "1029.8.61.36" ∧
    (allowancePayableForMonth ∧ individualOwesCoveredAllowanceDebt)

/-- Section 1029.8.61.37. Excludes listed tax enforcement provisions for debt owing under section 61.34.. -/
def offsetRecoveryDisapplication (c : Context) (amountOwedUnder6134 : Prop) : Prop :=
  c.sectionApplies "1029.8.61.37" ∧
    (amountOwedUnder6134)

/-- Section 1029.8.61.38. Ministerial notice context following expiration of review or contest window.. -/
def familyAllowanceDebtNotificationScope (c : Context) (debtUnder6134 reviewOrContestationPeriodExpired : Prop) : Prop :=
  c.sectionApplies "1029.8.61.38" ∧
    (debtUnder6134 ∧ reviewOrContestationPeriodExpired)

/-- Section 1029.8.61.39. Ordinary 90-day administrative review deadline from sending.. -/
def familyAllowanceReviewNinetyDays (c : Context) (noExtension : Prop) (sentDay applicationDay : Nat) : Prop :=
  c.sectionApplies "1029.8.61.39" ∧
    (noExtension ∧ sentDay ≤ applicationDay ∧ applicationDay ≤ sentDay + 90)

/-- Section 1029.8.61.40. Reasons and recourse information on adverse review decision.. -/
def reviewReasonsAndRecourseNotice (c : Context) (unfavourableReviewDecision writtenReasons noticeOfRightToContest : Prop) : Prop :=
  c.sectionApplies "1029.8.61.40" ∧
    (unfavourableReviewDecision ∧ writtenReasons ∧ noticeOfRightToContest)

/-- Section 1029.8.61.41. Ordinary 60-day deadline to contest review before Tribunal.. -/
def familyAllowanceContestSixtyDays (c : Context) (reviewDecisionSent : Prop) (sentDay contestDay : Nat) : Prop :=
  c.sectionApplies "1029.8.61.41" ∧
    (reviewDecisionSent ∧ sentDay ≤ contestDay ∧ contestDay ≤ sentDay + 60)

/-- Section 1029.8.61.42. Special dispute route for accuracy of transmitted income information.. -/
def allowanceIncomeInformationAccuracyDispute (c : Context) (contestsAccuracyOfMinisterialIncomeInformation affectsAllowanceEntitlement : Prop) : Prop :=
  c.sectionApplies "1029.8.61.42" ∧
    (contestsAccuracyOfMinisterialIncomeInformation ∧ affectsAllowanceEntitlement)

/-- Section 1029.8.61.43. Triggers Minister’s notice of immediate payment to Minister.. -/
def ministerImmediatePaymentNotice (c : Context) (retirementAgencyNoticeUnder6138 : Prop) : Prop :=
  c.sectionApplies "1029.8.61.43" ∧
    (retirementAgencyNoticeUnder6138)

/-- Section 1029.8.61.44. Displaces section 61.37 for debt due to Minister.. -/
def ministerPayableOverridesRecoveryRestriction (c : Context) (amountPayableToMinisterUnder6143 : Prop) : Prop :=
  c.sectionApplies "1029.8.61.44" ∧
    (amountPayableToMinisterUnder6143)

/-- Section 1029.8.61.45. Trigger context for statutory solidary liability.. -/
def allowanceSpousalLiabilityGate (c : Context) (allowancePaidOrAllocated qualifyingSpousalLiabilityConditions : Prop) : Prop :=
  c.sectionApplies "1029.8.61.45" ∧
    (allowancePaidOrAllocated ∧ qualifyingSpousalLiabilityConditions)

/-- Section 1029.8.61.46. Assessment power for qualifying cohabiting spouse liability.. -/
def cohabitingSpouseAssessment (c : Context) (cohabitingSpouse amountPayableUnder6145 : Prop) : Prop :=
  c.sectionApplies "1029.8.61.46" ∧
    (cohabitingSpouse ∧ amountPayableUnder6145)

/-- Section 1029.8.61.47. Trigger for reducing spouse’s solidary liability.. -/
def solidaryLiabilityReducedByPayment (c : Context) (solidaryLiabilityUnder6145 paymentReducedIndividualDebt : Prop) (remainingIndividualDebt previousSolidaryAmount : Rat) : Prop :=
  c.sectionApplies "1029.8.61.47" ∧
    (solidaryLiabilityUnder6145 ∧ paymentReducedIndividualDebt ∧ remainingIndividualDebt < previousSolidaryAmount)

/-- Section 1029.8.61.48. Statutory $250 to $1,500 fine range.. -/
def familyAllowanceOffenceFine (c : Context) (statutoryOffence : Prop) (fineDollars : Nat) : Prop :=
  c.sectionApplies "1029.8.61.48" ∧
    (statutoryOffence ∧ 250 ≤ fineDollars ∧ fineDollars ≤ 1500)

/-- Section 1029.8.61.49. Administration assigned to Retraite Québec.. -/
def retirementAgencyAllowanceAdministration (c : Context) (familyAllowanceOrBereavedParentAllowance administeredByRetraiteQuebec : Prop) : Prop :=
  c.sectionApplies "1029.8.61.49" ∧
    (familyAllowanceOrBereavedParentAllowance ∧ administeredByRetraiteQuebec)

/-- Section 1029.8.61.50. Ministerial responsibility for payment administration.. -/
def familyMinisterOversight (c : Context) (retirementAgencyAdministersAllowance underResponsibilityOfNamedMinister : Prop) : Prop :=
  c.sectionApplies "1029.8.61.50" ∧
    (retirementAgencyAdministersAllowance ∧ underResponsibilityOfNamedMinister)

/-- Section 1029.8.61.51. Power to request documentation for ongoing eligibility.. -/
def familyAllowanceVerificationDocuments (c : Context) (individualReceivingAllowance informationRequestedToVerifyEntitlement : Prop) : Prop :=
  c.sectionApplies "1029.8.61.51" ∧
    (individualReceivingAllowance ∧ informationRequestedToVerifyEntitlement)

/-- Section 1029.8.61.52. Less-than-$2 noncollection or nonpayment discretion.. -/
def retirementAgencySmallAmountDiscretion (c : Context) (amountCents : Nat) : Prop :=
  c.sectionApplies "1029.8.61.52" ∧
    (amountCents < 200)

/-- Section 1029.8.61.53. Agreement authority for authorized persons or bodies.. -/
def familyAllowanceAgreementCounterparty (c : Context) (verifiedAuthorizedCounterparty : Prop) : Prop :=
  c.sectionApplies "1029.8.61.53" ∧
    (verifiedAuthorizedCounterparty)

/-- Section 1029.8.61.54. Borrowing power for family allowance disbursements.. -/
def familyAllowanceBorrowingAuthority (c : Context) (retirementAgencyActsAsPaymentAuthority loanFromFinanceMinisterFinancingFund : Prop) : Prop :=
  c.sectionApplies "1029.8.61.54" ∧
    (retirementAgencyActsAsPaymentAuthority ∧ loanFromFinanceMinisterFinancingFund)

/-- Section 1029.8.61.55. Prescribed annual return deadline at February month-end.. -/
def annualAllowanceReturnFebruary (c : Context) (priorYearAllowancePaymentInformation prescribedReturnSent : Prop) (sendDay februaryEnd : Nat) : Prop :=
  c.sectionApplies "1029.8.61.55" ∧
    (priorYearAllowancePaymentInformation ∧ prescribedReturnSent ∧ sendDay ≤ februaryEnd)

/-- Section 1029.8.61.56. Authority for full or partial debt remission.. -/
def ministerFamilyAllowanceDebtRemission (c : Context) (ministerConsidersRecoveryInappropriate : Prop) : Prop :=
  c.sectionApplies "1029.8.61.56" ∧
    (ministerConsidersRecoveryInappropriate)

/-- Section 1029.8.61.57. Statutory funding source for family allowance and bereavement.. -/
def allowancePaymentsFundedFromTaxRevenue (c : Context) (familyAllowanceOrBereavedParentAllowance paymentFromCollectedTaxRevenue : Prop) : Prop :=
  c.sectionApplies "1029.8.61.57" ∧
    (familyAllowanceOrBereavedParentAllowance ∧ paymentFromCollectedTaxRevenue)

/-- Section 1029.8.61.58. Annual administration report due by June 30.. -/
def annualAllowanceReportJune30 (c : Context) (retirementAgencyReportToNamedMinister : Prop) (year reportDay : Nat) : Prop :=
  c.sectionApplies "1029.8.61.58" ∧
    (retirementAgencyReportToNamedMinister ∧ reportDay ≤ year * 10000 + 630)

/-- Section 1029.8.61.59. Three named institutional representatives on advisory committee.. -/
def familyAllowanceAdvisoryCommitteeRepresentation (c : Context) (familyMinistryRepresentative retraiteQuebecRepresentative revenueAgencyRepresentative : Prop) : Prop :=
  c.sectionApplies "1029.8.61.59" ∧
    (familyMinistryRepresentative ∧ retraiteQuebecRepresentative ∧ revenueAgencyRepresentative)

/-- Section 1029.8.61.60. Administration on behalf of Minister of Revenue.. -/
def allowanceAdministrationForRevenueMinister (c : Context) (retirementAgencyAdministersFamilyOrBereavementPayment actsOnBehalfOfRevenueMinister : Prop) : Prop :=
  c.sectionApplies "1029.8.61.60" ∧
    (retirementAgencyAdministersFamilyOrBereavementPayment ∧ actsOnBehalfOfRevenueMinister)

end QuebecLaw.TaxationAct.Provisions6641To6840
