import Std

namespace QuebecLaw.SupplementalPensions.Provisions231To345

/-- Applicability is independently established for the event and legal text. -/
structure Applicability where
  verifiedTextForEvent : Prop
  verifiedTemporalAndPlanScope : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.verifiedTextForEvent ∧ a.verifiedTemporalAndPlanScope

/-- Section 146.9. Plan may expressly authorize the specified extension of current-service surplus appropriation. -/
def useSurplusForCurrentService (a : Applicability) (surplusFirstForCurrentService planAuthorizesException : Prop) : Prop :=
  a.verified ∧ (surplusFirstForCurrentService ∧ planAuthorizesException)

/-- Section 146.9.1. Stop contributions appropriation when specified valuation or notice triggers cessation. -/
def endSurplusContributionUse (a : Applicability) (valuationOrNoticeUnderSection fundsInsufficient employerOrMemberContributionUse : Prop) : Prop :=
  a.verified ∧ (valuationOrNoticeUnderSection ∧ fundsInsufficient ∧ employerOrMemberContributionUse)

/-- Section 146.9.1.1. Determine target benefit surplus only after restoration to target. -/
def targetSurplusDetermination (a : Applicability) (targetBenefitPlan restoredToTarget : Prop) : Prop :=
  a.verified ∧ (targetBenefitPlan ∧ restoredToTarget)

/-- Section 146.9.1.2. 20% annual appropriation ceiling on funding surplus over liabilities and stabilization target. -/
def surplusFiscalYearCap (a : Applicability) (fundingAssets liabilities stabilizationTarget amountUsed : Nat) : Prop :=
  a.verified ∧ (liabilities + stabilizationTarget ≤ fundingAssets ∧ 5 * amountUsed ≤ fundingAssets - (liabilities + stabilizationTarget))

/-- Section 146.9.1.3. Surplus used for member contributions or amendment obligations with stabilization amount. -/
def eligibleSurplusUse (a : Applicability) (asProvidedInPlan memberContributions amendmentObligationsWithStabilization : Prop) : Prop :=
  a.verified ∧ (asProvidedInPlan ∧ (memberContributions ∨ amendmentObligationsWithStabilization))

/-- Section 146.9.1.4. Plan must not confer committee discretion over applicable appropriation measures. -/
def nondiscretionaryAppropriation (a : Applicability) (planSetsConditions committeeCanChooseMeasures : Prop) : Prop :=
  a.verified ∧ (planSetsConditions ∧ ¬ committeeCanChooseMeasures)

/-- Section 146.9.1.5. Surplus per liability for non-active beneficiaries cannot exceed active allocation proportion, and no disparities within group. -/
def nonActiveSurplusShare (a : Applicability) (nonActiveSurplus activeSurplus nonActiveLiabilities activeLiabilities : Nat)  (noDisparitiesWithinGroup : Prop) : Prop :=
  a.verified ∧ (0 < nonActiveLiabilities ∧ 0 < activeLiabilities ∧ nonActiveSurplus * activeLiabilities ≤ activeSurplus * nonActiveLiabilities ∧ noDisparitiesWithinGroup)

/-- Section 146.9.1.6. Appropriation effective from day after valuation and no later than one year after that day. -/
def surplusAppropriationTiming (a : Applicability) (afterValuationDate withinOneYearOfFollowingDay : Prop) : Prop :=
  a.verified ∧ (afterValuationDate ∧ withinOneYearOfFollowingDay)

/-- Section 146.9.2. Scope includes plans outside Chapter X and qualifying excluded portions. -/
def divisionFundScope (a : Applicability) (chapterXInapplicable relevantExcludedPortionOfChapterXPlan : Prop) : Prop :=
  a.verified ∧ (chapterXInapplicable ∨ relevantExcludedPortionOfChapterXPlan)

/-- Section 146.9.3. Surplus may pay additional amendment obligations within limit. -/
def surplusForPlanAmendment (a : Applicability) (amendmentCreatesAdditionalObligations amountWithinStatutoryLimit : Prop) : Prop :=
  a.verified ∧ (amendmentCreatesAdditionalObligations ∧ amountWithinStatutoryLimit)

/-- Section 146.9.4. Appropriate eligible excess of assets over assumed termination obligations. -/
def terminationBasisSurplus (a : Applicability) (assets terminationObligations applied : Nat) : Prop :=
  a.verified ∧ (terminationObligations ≤ assets ∧ applied ≤ assets - terminationObligations)

/-- Section 146.10. Ordinary scope of negotiated contribution plan chapter. -/
def negotiatedContributionChapterScope (a : Applicability) (multiEmployer definedBenefitDefinedContribution inForceFebruary18_2015 unilaterallyAmendable : Prop) : Prop :=
  a.verified ∧ (multiEmployer ∧ definedBenefitDefinedContribution ∧ inForceFebruary18_2015 ∧ ¬ unilaterallyAmendable)

/-- Section 146.11. Employer obligation limited to contribution stipulated for fiscal year. -/
def negotiatedEmployerContribution (a : Applicability) (required stipulated : Nat) : Prop :=
  a.verified ∧ (required = stipulated)

/-- Section 146.12. Minimum total contributions equal verified current service and required payments. -/
def requiredAggregateContributions (a : Applicability) (employer member eligibleCurrentServiceAndPayments : Nat) : Prop :=
  a.verified ∧ (eligibleCurrentServiceAndPayments ≤ employer + member)

/-- Section 146.13. Employer can appropriate surplus to its own contribution only when fiscally required. -/
def employerSurplusRestriction (a : Applicability) (usingSurplusForEmployer fiscalRuleRequires : Prop) : Prop :=
  a.verified ∧ (usingSurplusForEmployer → fiscalRuleRequires)

/-- Section 146.15. Section 60 exclusion and verified corresponding assumptions under section 61. -/
def negotiatedValuationAssumptions (a : Applicability) (negotiatedContributionPlan usesApplicableSection61Assumptions : Prop) : Prop :=
  a.verified ∧ (negotiatedContributionPlan ∧ usesApplicableSection61Assumptions)

/-- Section 146.16. Valuation every fiscal year-end and report within six months. -/
def annualNegotiatedValuation (a : Applicability) (asOfFiscalYearEnd reportSentWithinSixMonths : Prop) : Prop :=
  a.verified ∧ (asOfFiscalYearEnd ∧ reportSentWithinSixMonths)

/-- Section 146.17. Amendment affecting obligations first considered under specified rules. -/
def firstConsiderationOfAmendment (a : Applicability) (affectsPlanObligations consideredUnderSpecialRules : Prop) : Prop :=
  a.verified ∧ (affectsPlanObligations ∧ consideredUnderSpecialRules)

/-- Section 146.17.1. Withdrawal amendment effective by fiscal year-end of bankruptcy. -/
def bankruptEmployerWithdrawalEffective (a : Applicability) (allowsWithdrawalOfBankruptEmployer inForceByEndOfBankruptcyYear : Prop) : Prop :=
  a.verified ∧ (allowsWithdrawalOfBankruptEmployer → inForceByEndOfBankruptcyYear)

/-- Section 146.18. Section 125 stabilization provision does not apply. -/
def negotiatedPlanStabilizationExclusion (a : Applicability) (negotiatedContributionPlan : Prop) : Prop :=
  a.verified ∧ (negotiatedContributionPlan)

/-- Section 146.18.1. Below 90% pre-amendment solvency, payment equals higher obligation value. -/
def negotiatedSpecialImprovementPayment (a : Applicability) (solvencyValue solvencyObligations fundingObligations payment : Nat) : Prop :=
  a.verified ∧ (solvencyValue < 90 ∧ payment = max solvencyObligations fundingObligations)

/-- Section 146.19. Maximum amortization period twelve years. -/
def negotiatedDeficiencyAmortization (a : Applicability) (years : Nat) : Prop :=
  a.verified ∧ (years ≤ 12)

/-- Section 146.20. Pay eligible accrued benefit by verified most recent solvency proportion. -/
def negotiatedBenefitPayment (a : Applicability) (accrued payment solvencyNumerator solvencyDenominator : Nat)  (eligibleBenefit : Prop) : Prop :=
  a.verified ∧ (eligibleBenefit ∧ 0 < solvencyDenominator ∧ payment * solvencyDenominator = accrued * solvencyNumerator)

/-- Section 146.21. Section 146.20 payment constitutes final payment. -/
def negotiatedBenefitFinality (a : Applicability) (paymentAccordingTo14620 : Prop) : Prop :=
  a.verified ∧ (paymentAccordingTo14620)

/-- Section 146.22. Uses statutory solvency measure for assignment and support seizure. -/
def negotiatedAssignmentOrSeizureValuation (a : Applicability) (assignmentOrSupportSeizure usesMostRecentStatutorySolvency : Prop) : Prop :=
  a.verified ∧ (assignmentOrSupportSeizure ∧ usesMostRecentStatutorySolvency)

/-- Section 146.23. Prepare recovery plan when actuarial valuation shows insufficient contributions. -/
def negotiatedRecoveryTrigger (a : Applicability) (valuationShowsContributionsInsufficient preparedRecoveryPlan : Prop) : Prop :=
  a.verified ∧ (valuationShowsContributionsInsufficient → preparedRecoveryPlan)

/-- Section 146.24. Recovery plan must describe measures to restore compliance with funding law. -/
def negotiatedRecoveryContent (a : Applicability) (setsOutMeasures restoresFundingCompliance : Prop) : Prop :=
  a.verified ∧ (setsOutMeasures ∧ restoresFundingCompliance)

/-- Section 146.25. Proportional reduction of benefits in payment cannot exceed that of active members. -/
def recoveryReductionProtection (a : Applicability) (inPaymentReduction inPaymentBase activeReduction activeBase : Nat) : Prop :=
  a.verified ∧ (0 < inPaymentBase ∧ 0 < activeBase ∧ inPaymentReduction * activeBase ≤ activeReduction * inPaymentBase)

/-- Section 146.26. Measures may not reduce liabilities below assets on either basis. -/
def negotiatedRecoveryAssetFloor (a : Applicability) (assetsSolvency assetsFunding liabilitiesSolvency liabilitiesFunding : Nat) : Prop :=
  a.verified ∧ (assetsSolvency ≤ liabilitiesSolvency ∧ assetsFunding ≤ liabilitiesFunding)

/-- Section 146.27. Recovery plan requires actuarial certification as of deficiency valuation. -/
def recoveryActuaryCertification (a : Applicability) (actuaryCertifies implementsFromValuationDate fundingRequirementsVerified : Prop) : Prop :=
  a.verified ∧ (actuaryCertifies ∧ implementsFromValuationDate ∧ fundingRequirementsVerified)

/-- Section 146.28. Recovery plan due within 18 months of valuation. -/
def recoveryPlanFiling (a : Applicability) (pensionCommitteeSent withinEighteenMonthsOfValuation : Prop) : Prop :=
  a.verified ∧ (pensionCommitteeSent ∧ withinEighteenMonthsOfValuation)

/-- Section 146.29. Qualifying reduction may take effect early without ordinary section 20 consent. -/
def recoveryAmendmentEarlyEffect (a : Applicability) (benefitReductionInRecoveryPlan statutoryEarlyEffectConditions : Prop) : Prop :=
  a.verified ∧ (benefitReductionInRecoveryPlan ∧ statutoryEarlyEffectConditions)

/-- Section 146.30. Reduction cannot start before day following deficiency valuation. -/
def negotiatedReductionEffectiveDate (a : Applicability) (valuationDate effectiveDate : Nat) : Prop :=
  a.verified ∧ (valuationDate < effectiveDate)

/-- Section 146.31. Recovery amendment can reduce pension already in payment. -/
def reducePreviouslyCommencedPension (a : Applicability) (amendmentInRecoveryPlan paymentsBeganBeforeEffectiveDate : Prop) : Prop :=
  a.verified ∧ (amendmentInRecoveryPlan ∧ paymentsBeganBeforeEffectiveDate)

/-- Section 146.32. Protect amounts already paid at registration. -/
def registeredReductionProtection (a : Applicability) (paidByDateOfRegistration affectedByReduction : Prop) : Prop :=
  a.verified ∧ (paidByDateOfRegistration → ¬ affectedByReduction)

/-- Section 146.33. Adoption requires less than 30% opposition after consultation. -/
def adoptRecoveryPlanAfterConsultation (a : Applicability) (opposed eligible : Nat)  (consultationCompleted : Prop) : Prop :=
  a.verified ∧ (consultationCompleted ∧ 0 < eligible ∧ 100 * opposed < 30 * eligible)

/-- Section 146.34. Two statutory routes dispensing with ordinary recovery consultation. -/
def recoveryConsultationException (a : Applicability) (registeredTextOrAncillaryRoute amendmentApprovedUnderSpecialProcess : Prop) : Prop :=
  a.verified ∧ (registeredTextOrAncillaryRoute ∨ amendmentApprovedUnderSpecialProcess)

/-- Section 146.35. Special plan amendment needs separate consultation and less than 30% opposition. -/
def registeredTextAmendmentOpposition (a : Applicability) (opposed eligible : Nat)  (separateConsultationCompleted : Prop) : Prop :=
  a.verified ∧ (separateConsultationCompleted ∧ 0 < eligible ∧ 100 * opposed < 30 * eligible)

/-- Section 146.36. Deem recovery consultation notice to be notice under section 26. -/
def recoveryNoticeEquivalence (a : Applicability) (noticeUnder14633Or14635 : Prop) : Prop :=
  a.verified ∧ (noticeUnder14633Or14635)

/-- Section 146.37. Recovery amendments submitted for registration within 24 months. -/
def recoveryAmendmentFiled (a : Applicability) (registrationApplicationFiled withinTwentyFourMonthsOfValuation : Prop) : Prop :=
  a.verified ∧ (registrationApplicationFiled ∧ withinTwentyFourMonthsOfValuation)

/-- Section 146.38. Failure to produce plan or required document attracts equivalent actuarial report filing fee. -/
def unfiledRecoveryPlanFees (a : Applicability) (fee unfiledValuationReportFee : Nat)  (missingPlanOrRequiredDocument : Prop) : Prop :=
  a.verified ∧ (missingPlanOrRequiredDocument ∧ fee = unfiledValuationReportFee)

/-- Section 146.39. On filing default active members cease accruing benefits while retaining membership. -/
def unfiledRecoveryAmendmentAccrual (a : Applicability) (missingApplicationOrRequiredDocument accruesBenefitsAfterDefault activeMembershipContinues : Prop) : Prop :=
  a.verified ∧ (missingApplicationOrRequiredDocument → ¬ accruesBenefitsAfterDefault ∧ activeMembershipContinues)

/-- Section 146.40. Terminate plan as of expiry of 60-month filing period if no recovery filing. -/
def failureToFileRecoveryWithinSixtyMonths (a : Applicability) (sixtyMonthsPassed noRequiredPlanOrAmendmentFiled planTerminatedAtExpiry : Prop) : Prop :=
  a.verified ∧ (sixtyMonthsPassed ∧ noRequiredPlanOrAmendmentFiled → planTerminatedAtExpiry)

/-- Section 146.41. Pay benefits affected by employer withdrawal under specified winding-up provisions. -/
def negotiatedEmployerWithdrawalPayment (a : Applicability) (memberOrBeneficiaryAffected accruedBenefits paidUnderApplicableSections : Prop) : Prop :=
  a.verified ∧ (memberOrBeneficiaryAffected ∧ accruedBenefits → paidUnderApplicableSections)

/-- Section 146.42. Scope of special consequences for members paid under section 146.41 third paragraph. -/
def negotiatedPaymentsSpecialTreatment (a : Applicability) (negotiatedContributionPlan benefitsPaidUnderThirdParagraph14641 : Prop) : Prop :=
  a.verified ∧ (negotiatedContributionPlan ∧ benefitsPaidUnderThirdParagraph14641)

/-- Section 146.42.1. Exception triggered by inadequate assets under prescribed criteria for withdrawing employer. -/
def withdrawalInsufficientPlanAssets (a : Applicability) (employerWithdrawal regulatoryCriteriaApplied cannotPayBenefitsInFull : Prop) : Prop :=
  a.verified ∧ (employerWithdrawal ∧ regulatoryCriteriaApplied ∧ cannotPayBenefitsInFull)

/-- Section 146.43. Surplus allocated to members and beneficiaries proportionate to verified benefits. -/
def negotiatedTerminationSurplus (a : Applicability) (memberAllocation surplus memberBenefitValue totalBenefitValue : Nat)  (withdrawalOrTermination : Prop) : Prop :=
  a.verified ∧ (withdrawalOrTermination ∧ 0 < totalBenefitValue ∧ memberBenefitValue ≤ totalBenefitValue ∧ memberAllocation * totalBenefitValue = surplus * memberBenefitValue)

/-- Section 146.44. Employer debt rules limited to unpaid stipulated contributions at withdrawal or termination. -/
def negotiatedEmployerDebtScope (a : Applicability) (employerWithdrawalOrTermination contributionProvidedInPlan unpaidAtEvent : Prop) : Prop :=
  a.verified ∧ (employerWithdrawalOrTermination ∧ contributionProvidedInPlan ∧ unpaidAtEvent)

/-- Section 146.44.1. Regulated conversion to target benefit plan despite ordinary amendment rule. -/
def convertNegotiatedPlan (a : Applicability) (governedByNegotiatedChapter regulatoryConversionConditions : Prop) : Prop :=
  a.verified ∧ (governedByNegotiatedChapter ∧ regulatoryConversionConditions)

/-- Section 146.44.2. Conversion amendments under prescribed substitute consent route. -/
def conversionAmendmentGate (a : Applicability) (requiredForChapterX3Compliance referredToSection20 meetsSpecialConsentConditions : Prop) : Prop :=
  a.verified ∧ (requiredForChapterX3Compliance ∧ referredToSection20 ∧ meetsSpecialConsentConditions)

/-- Section 146.44.3. Converted plan may retain qualifying existing remuneration terms otherwise prohibited. -/
def grandfatherConvertedPlanRemuneration (a : Applicability) (convertedToTarget hadRestrictedParagraph1Terms : Prop) : Prop :=
  a.verified ∧ (convertedToTarget ∧ hadRestrictedParagraph1Terms)

/-- Section 146.45. Core risk and contribution characteristics of target benefit plan. -/
def targetBenefitCoreCharacteristics (a : Applicability) (membersAndBeneficiariesBearObligations employerContributionLimitedByPlan : Prop) : Prop :=
  a.verified ∧ (membersAndBeneficiariesBearObligations ∧ employerContributionLimitedByPlan)

/-- Section 146.46. Target benefit plan cannot be insured, floor or designated tax plan. -/
def targetBenefitPlanExclusions (a : Applicability) (insured floorPlan designatedTaxPlan : Prop) : Prop :=
  a.verified ∧ (¬ insured ∧ ¬ floorPlan ∧ ¬ designatedTaxPlan)

/-- Section 146.47. Ordinary ban on last- or highest-period salary bases. -/
def targetBenefitSalaryRestrictions (a : Applicability) (lastPeriodAverage highestPeriodAverage : Prop) : Prop :=
  a.verified ∧ (¬ lastPeriodAverage ∧ ¬ highestPeriodAverage)

/-- Section 146.48. Covered early-retirement or pre-retirement-indexing benefits must extend to all ceasing active membership. -/
def targetEarlyRetirementOrIndexingScope (a : Applicability) (earlyRetirementBenefits preRetirementIndexing benefitsGrantedToAllCeasingActiveMembership : Prop) : Prop :=
  a.verified ∧ ((earlyRetirementBenefits ∨ preRetirementIndexing) → benefitsGrantedToAllCeasingActiveMembership)

/-- Section 146.49. Target benefit chapter prevails on incompatibility. -/
def targetChapterPriority (a : Applicability) (targetBenefitPlan incompatibleOtherProvision : Prop) : Prop :=
  a.verified ∧ (targetBenefitPlan ∧ incompatibleOtherProvision)

/-- Section 146.50. Value accrued target benefits taking benefit adjustments into account. -/
def valueTargetBenefits (a : Applicability) (accruedUnderTargetProvisions adjustmentsTakenIntoAccount : Prop) : Prop :=
  a.verified ∧ (accruedUnderTargetProvisions → adjustmentsTakenIntoAccount)

/-- Section 146.51. Chapter ordinarily considers only target benefit provisions. -/
def targetOnlyScope (a : Applicability) (targetProvisions expressException : Prop) : Prop :=
  a.verified ∧ (targetProvisions ∨ expressException)

/-- Section 146.52. Insurer guarantees permitted only for final benefit payments. -/
def insurerGuaranteeLimit (a : Applicability) (guaranteedByInsurer forFinalBenefitPayment : Prop) : Prop :=
  a.verified ∧ (guaranteedByInsurer → forFinalBenefitPayment)

/-- Section 146.53. Prohibits section 106 general agreement for target benefit plan. -/
def noGeneralAgreement (a : Applicability) (targetBenefitPlan generalAgreementUnder106 : Prop) : Prop :=
  a.verified ∧ (targetBenefitPlan → ¬ generalAgreementUnder106)

/-- Section 146.54. Calendar fiscal year unless longer first year authorized. -/
def targetFiscalYear (a : Applicability) (matchesCalendarYear firstYear authorizedLongerPeriod : Prop) : Prop :=
  a.verified ∧ (matchesCalendarYear ∨ (firstYear ∧ authorizedLongerPeriod))

/-- Section 146.55. Eligible employees must consent to obligations on establishment. -/
def targetEstablishmentConsent (a : Applicability) (establishingTargetPlan eligibleEmployeesConsent : Prop) : Prop :=
  a.verified ∧ (establishingTargetPlan → eligibleEmployeesConsent)

/-- Section 146.56. Registration filed by committee or establisher in its absence. -/
def targetRegistrationFiler (a : Applicability) (committeeExists filedByCommittee filedByEstablisher : Prop) : Prop :=
  a.verified ∧ (((committeeExists → filedByCommittee) ∧ (¬ committeeExists → filedByEstablisher)))

/-- Section 146.57. Section 16 notice from committee or establisher in its absence. -/
def targetNoticeSender (a : Applicability) (committeeExists noticeByCommittee noticeByEstablisher : Prop) : Prop :=
  a.verified ∧ ((committeeExists → noticeByCommittee) ∧ (¬ committeeExists → noticeByEstablisher))

/-- Section 146.58. Current service contribution based on benefit target. -/
def currentServiceBasedOnTarget (a : Applicability) (currentServiceContribution foundedOnTarget : Prop) : Prop :=
  a.verified ∧ (currentServiceContribution → foundedOnTarget)

/-- Section 146.59. Liabilities equal verified covered obligations taking credited service into account. -/
def targetBenefitLiability (a : Applicability) (liabilities valueOfCoveredObligations : Nat)  (includesCreditedService : Prop) : Prop :=
  a.verified ∧ (includesCreditedService ∧ liabilities = valueOfCoveredObligations)

/-- Section 146.60. Specified target plan valuations as of fiscal year-end. -/
def targetActuarialValuationDate (a : Applicability) (specifiedValuation atFiscalYearEnd : Prop) : Prop :=
  a.verified ∧ (specifiedValuation → atFiscalYearEnd)

/-- Section 146.61. Ordinary applicable reports sent within six months. -/
def targetValuationReportTiming (a : Applicability) (applicableReport sentToRetraiteQuebec withinSixMonths : Prop) : Prop :=
  a.verified ∧ (applicableReport → sentToRetraiteQuebec ∧ withinSixMonths)

/-- Section 146.62. Six-month deadline for section 119.1 notice. -/
def targetValuationNoticeTiming (a : Applicability) (section119_1Notice sentWithinSixMonths : Prop) : Prop :=
  a.verified ∧ (section119_1Notice → sentWithinSixMonths)

/-- Section 146.63. Applies specified first consideration date to section 121 amendments. -/
def firstTargetAmendmentConsideration (a : Applicability) (amendmentUnder121 verifiedFirstConsiderationDate : Prop) : Prop :=
  a.verified ∧ (amendmentUnder121 ∧ verifiedFirstConsiderationDate)

/-- Section 146.64. No stabilization actuarial deficiency or improvement unfunded liability established. -/
def noTargetStabilizationOrImprovementDeficiency (a : Applicability) (stabilizationDeficiency improvementUnfundedLiability : Prop) : Prop :=
  a.verified ∧ (¬ stabilizationDeficiency ∧ ¬ improvementUnfundedLiability)

/-- Section 146.65. Monthly amortization may be rate-based or payroll percentage. -/
def targetAmortizationPaymentBasis (a : Applicability) (hourlyRate remunerationRate payrollPercentage : Prop) : Prop :=
  a.verified ∧ (hourlyRate ∨ remunerationRate ∨ payrollPercentage)

/-- Section 146.66. Technical deficiency amortization capped at five years. -/
def targetTechnicalDeficiencyAmortization (a : Applicability) (years : Nat) : Prop :=
  a.verified ∧ (years ≤ 5)

/-- Section 146.67. Section 139 applies at first consideration regardless of funding level. -/
def targetSpecialImprovementPaymentApplies (a : Applicability) (amendmentConsideredFirstTime section139Applies : Prop) : Prop :=
  a.verified ∧ (amendmentConsideredFirstTime → section139Applies)

/-- Section 146.68. Section 142.4 second paragraph excluded for compliant annuity-policy payment. -/
def targetAnnuityPurchasingException (a : Applicability) (paidUnderAnnuityPurchasingPolicy : Prop) : Prop :=
  a.verified ∧ (paidUnderAnnuityPurchasingPolicy)

/-- Section 146.69. Payment of specified accrued benefits uses verified degree of solvency. -/
def targetBenefitSolvencyPayment (a : Applicability) (value payment solvencyNumerator solvencyDenominator : Nat)  (eligibleBenefit : Prop) : Prop :=
  a.verified ∧ (eligibleBenefit ∧ 0 < solvencyDenominator ∧ payment * solvencyDenominator = value * solvencyNumerator)

/-- Section 146.70. Payment under section 146.69 final. -/
def targetPaymentFinality (a : Applicability) (paymentUnder14669 : Prop) : Prop :=
  a.verified ∧ (paymentUnder14669)

/-- Section 146.71. Value assigned or seized benefits using applicable solvency method. -/
def targetAssignmentOrSeizure (a : Applicability) (assignmentOrSupportSeizure applicableSolvencyValuation : Prop) : Prop :=
  a.verified ∧ (assignmentOrSupportSeizure ∧ applicableSolvencyValuation)

/-- Section 146.72. Plan must specify recovery measures without conferring discretion. -/
def nondiscretionaryRecoveryMeasures (a : Applicability) (textSpecifiesMeasures committeeDiscretion : Prop) : Prop :=
  a.verified ∧ (textSpecifiesMeasures ∧ ¬ committeeDiscretion)

/-- Section 146.73. Value reduction proportion for non-active members and beneficiaries limited by that for active members. -/
def protectNonActiveReductions (a : Applicability) (nonActiveReduction nonActiveBase activeReduction activeBase : Nat) : Prop :=
  a.verified ∧ (0 < nonActiveBase ∧ 0 < activeBase ∧ nonActiveReduction * activeBase ≤ activeReduction * nonActiveBase)

/-- Section 146.74. Recovery effective no earlier than day after valuation and no later than one year after that day. -/
def targetRecoveryEffectWindow (a : Applicability) (afterValuationDate withinOneYearOfFollowingDay : Prop) : Prop :=
  a.verified ∧ (afterValuationDate ∧ withinOneYearOfFollowingDay)

/-- Section 146.75. Committee implements plan recovery measures upon insufficiency. -/
def requiredTargetRecoveryImplementation (a : Applicability) (valuationShowsInsufficientContributions measuresApplied : Prop) : Prop :=
  a.verified ∧ (valuationShowsInsufficientContributions → measuresApplied)

/-- Section 146.76. Separate insufficiency and recovery analysis for future versus previously credited service. -/
def separateTargetRecoveryTests (a : Applicability) (valuationOfSufficiency separatesFutureAndCreditedService separateMeasures : Prop) : Prop :=
  a.verified ∧ (valuationOfSufficiency → separatesFutureAndCreditedService ∧ separateMeasures)

/-- Section 146.77. Future-service contributions must cover current service contribution. -/
def targetFutureServiceSufficiency (a : Applicability) (contributions currentServiceCost : Nat) : Prop :=
  a.verified ∧ (currentServiceCost ≤ contributions)

/-- Section 146.78. Offset future-service insufficiency using prescribed recovery measures. -/
def futureRecoveryRequired (a : Applicability) (insufficientFutureContributions planPrescribesChosenMeasure : Prop) : Prop :=
  a.verified ∧ (insufficientFutureContributions → planPrescribesChosenMeasure)

/-- Section 146.79. Three-year planned contributions less current service suffice if covering technical amortization. -/
def pastServiceThreeYearSufficiency (a : Applicability) (plannedContributions currentService technicalPayments : Nat)  (threeFiscalYearsVerified : Prop) : Prop :=
  a.verified ∧ (threeFiscalYearsVerified ∧ currentService + technicalPayments ≤ plannedContributions)

/-- Section 146.80. Offset credited-service insufficiency with prescribed recovery measures. -/
def pastRecoveryRequired (a : Applicability) (insufficientCreditedServiceContributions planPrescribesChosenMeasure : Prop) : Prop :=
  a.verified ∧ (insufficientCreditedServiceContributions → planPrescribesChosenMeasure)

/-- Section 146.81. Protect amounts already paid at sending of deficiency valuation report to Retraite Québec. -/
def targetRecoveryProtectsPaidAmounts (a : Applicability) (amountPaidByDateReportSent reductionChangesPaidAmount : Prop) : Prop :=
  a.verified ∧ (amountPaidByDateReportSent → ¬ reductionChangesPaidAmount)

/-- Section 146.82. Applying relevant credited-service reduction is not an amendment. -/
def targetReductionNotAmendment (a : Applicability) (reducesBenefitsForCreditedService recoveryMeasure : Prop) : Prop :=
  a.verified ∧ (reducesBenefitsForCreditedService ∧ recoveryMeasure)

/-- Section 146.83. Restoration needs assets strictly above 105% of liabilities and liabilities plus half stabilization target. -/
def restoreTargetBenefitsFundingGate (a : Applicability) (assets liabilities stabilizationTarget : Nat) : Prop :=
  a.verified ∧ (105 * liabilities < 100 * assets ∧ 2 * liabilities + stabilizationTarget < 2 * assets)

/-- Section 146.84. Plan provides restoration terms without committee discretion. -/
def restorationTermsWithoutDiscretion (a : Applicability) (conditionsAndProcedureSet committeeHasDiscretion : Prop) : Prop :=
  a.verified ∧ (conditionsAndProcedureSet ∧ ¬ committeeHasDiscretion)

/-- Section 146.85. Restoration does not constitute amendment. -/
def restorationNotAmendment (a : Applicability) (restorationUnderTargetChapter : Prop) : Prop :=
  a.verified ∧ (restorationUnderTargetChapter)

/-- Section 146.86. Restoration effective between day after valuation and one year afterward. -/
def restorationEffectWindow (a : Applicability) (afterValuationDate withinOneYearOfFollowingDay : Prop) : Prop :=
  a.verified ∧ (afterValuationDate ∧ withinOneYearOfFollowingDay)

/-- Section 146.87. Recovery or restoration amendment requires statutory consultation with less than 30% opposition. -/
def amendTargetRecoveryOrRestorationConditions (a : Applicability) (opposed eligible : Nat)  (amendsCoveredMeasuresOrConditions consultationCompleted : Prop) : Prop :=
  a.verified ∧ (amendsCoveredMeasuresOrConditions ∧ consultationCompleted ∧ 0 < eligible ∧ 100 * opposed < 30 * eligible)

/-- Section 146.88. Only unpaid benefits at withdrawal or termination are affected. -/
def affectedTargetParticipants (a : Applicability) (employerWithdrawalOrPlanTermination benefitsPaidBeforeRelevantDate : Prop) : Prop :=
  a.verified ∧ (employerWithdrawalOrPlanTermination ∧ ¬ benefitsPaidBeforeRelevantDate)

/-- Section 146.89. Value benefit at applicable statutory withdrawal or termination valuation date. -/
def dateOfTargetWithdrawalOrTerminationValuation (a : Applicability) (beneficiaryAffected usesApplicableStatutoryDate : Prop) : Prop :=
  a.verified ∧ (beneficiaryAffected ∧ usesApplicableStatutoryDate)

/-- Section 146.90. Section 200 notice substitutes target-benefit prescribed information. -/
def withdrawalNoticeAlternateContent (a : Applicability) (targetWithdrawalNotice givesPrescribedReplacementInformation : Prop) : Prop :=
  a.verified ∧ (targetWithdrawalNotice ∧ givesPrescribedReplacementInformation)

/-- Section 146.91. Committee statement to each member or beneficiary affected by withdrawal. -/
def affectedWithdrawalBenefitStatement (a : Applicability) (affectedMemberOrBeneficiary statementSentWithinPrescribedTimeAndManner : Prop) : Prop :=
  a.verified ∧ (affectedMemberOrBeneficiary → statementSentWithinPrescribedTimeAndManner)

/-- Section 146.92. Rule applies to accrued target benefits of multi-employer service member upon withdrawal. -/
def multiEmployerAccruedTargetBenefits (a : Applicability) (employerWithdraws memberWorkedForMultipleParticipatingEmployers accruedTargetBenefitsCovered : Prop) : Prop :=
  a.verified ∧ (employerWithdraws ∧ memberWorkedForMultipleParticipatingEmployers ∧ accruedTargetBenefitsCovered)

/-- Section 146.93. Certification-driven cessation deemed employer withdrawal. -/
def certificationDecisionDeemedWithdrawal (a : Applicability) (eligibilityCeased resultsFromAssociationCertificationDecision : Prop) : Prop :=
  a.verified ∧ (eligibilityCeased ∧ resultsFromAssociationCertificationDecision)

/-- Section 146.94. Termination notice sent by person or body empowered to amend plan. -/
def targetTerminationNoticeSender (a : Applicability) (noticeUnder204 senderCanAmendPlan : Prop) : Prop :=
  a.verified ∧ (noticeUnder204 → senderCanAmendPlan)

/-- Section 146.95. Use authorized payment method for benefits in payment or suspended at termination. -/
def targetTerminationPaymentScope (a : Applicability) (benefitsInPaymentOrSuspended atTermination specifiedPaymentMethod : Prop) : Prop :=
  a.verified ∧ (benefitsInPaymentOrSuspended ∧ atTermination ∧ specifiedPaymentMethod)

/-- Section 146.96. Specified ordinary winding-up provisions excluded for target plan. -/
def targetWindingUpExclusions (a : Applicability) (windingUpTargetPlan enumeratedExcludedProvision : Prop) : Prop :=
  a.verified ∧ (windingUpTargetPlan ∧ enumeratedExcludedProvision)

/-- Section 146.97. Pay withdrawal benefits in applicable solvency proportion. -/
def targetWithdrawalProportionalPayment (a : Applicability) (benefit paid solvencyNumerator solvencyDenominator : Nat)  (qualifyingWithdrawal : Prop) : Prop :=
  a.verified ∧ (qualifyingWithdrawal ∧ 0 < solvencyDenominator ∧ paid * solvencyDenominator = benefit * solvencyNumerator)

/-- Section 146.98. Apply post-payment balance to restoration up to target before remaining distribution. -/
def targetTerminationRemainingBalance (a : Applicability) (balance requiredToRestoreToTarget restoredAmount : Nat)  (terminated paidSpecifiedSection218Benefits : Prop) : Prop :=
  a.verified ∧ (terminated ∧ paidSpecifiedSection218Benefits ∧ restoredAmount = min balance requiredToRestoreToTarget)

/-- Section 146.99. Apply later recoveries for contributions outstanding at termination according to statutory priority. -/
def outstandingTerminationContributionApplication (a : Applicability) (employerAmountPaid outstandingUnpaidAtTermination appliedAsRequired : Prop) : Prop :=
  a.verified ∧ (employerAmountPaid ∧ outstandingUnpaidAtTermination → appliedAsRequired)

/-- Section 146.100. Exclude sections 239, 240 and 240.2 in target-plan settlement. -/
def targetBenefitSettlementExceptions (a : Applicability) (settlementUnderTargetChapter : Prop) : Prop :=
  a.verified ∧ (settlementUnderTargetChapter)

/-- Section 146.101. Employer contribution cap of 55% of total for covered classes. -/
def municipalOrUniversityContributionCap (a : Applicability) (employer member : Nat)  (coveredClass : Prop) : Prop :=
  a.verified ∧ (coveredClass → 100 * employer ≤ 55 * (employer + member))

/-- Section 146.102. Contributions paid by surplus appropriation count under section 146.101. -/
def surplusCountsForEmployerCap (a : Applicability) (surplusAppropriatedToContributions countedUnder146101 : Prop) : Prop :=
  a.verified ∧ (surplusAppropriatedToContributions → countedUnder146101)

/-- Section 147. Registered plan administered by committee with independent member and both member group representatives. -/
def ordinaryPensionCommitteeComposition (a : Applicability) (registeredPlan independentEligibleMember activeRepresentative nonActiveOrBeneficiaryRepresentative : Prop) : Prop :=
  a.verified ∧ (registeredPlan → independentEligibleMember ∧ activeRepresentative ∧ nonActiveOrBeneficiaryRepresentative)

/-- Section 147.1. Each specified group may designate an additional member at section 166 meeting. -/
def additionalPensionCommitteeRepresentatives (a : Applicability) (designatedAt166Meeting activeOrNonActiveGroup : Prop) : Prop :=
  a.verified ∧ (designatedAt166Meeting ∧ activeOrNonActiveGroup)

/-- Section 148. Pension committee member term cannot exceed three years. -/
def committeeTermLimit (a : Applicability) (termYears : Nat) : Prop :=
  a.verified ∧ (termYears ≤ 3)

/-- Section 149. Employer administers effective plan before registration and formation of committee. -/
def employerAdministratesBeforeRegistration (a : Applicability) (effectivePlan registered committeeFormed : Prop) : Prop :=
  a.verified ∧ (effectivePlan ∧ ¬ registered ∧ ¬ committeeFormed)

/-- Section 150. Committee acts as trustee except in insured plan. -/
def pensionCommitteeTrusteeDuty (a : Applicability) (insuredPlan committeeActsAsTrustee : Prop) : Prop :=
  a.verified ∧ (¬ insuredPlan → committeeActsAsTrustee)

end QuebecLaw.SupplementalPensions.Provisions231To345
