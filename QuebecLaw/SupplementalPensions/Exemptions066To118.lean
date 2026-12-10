import Std.Internal.Rat

namespace QuebecLaw.SupplementalPensions.Exemptions066To118

open Std.Internal

/-- The caller verifies the edition and any governing transitional rules for the facts. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

/-- R-15.1, r. 7, s. 40. Employer change ordinarily terminates continuous membership. -/
def membershipEndsAtEmployerChange (law : Applicability)
    (employerChanged authorizedSubstitution : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (employerChanged ∧ ¬ authorizedSubstitution)

/-- R-15.1, r. 7, s. 41. Requires clearly headed statement of benefits at continuous membership end. -/
def connectedPlanBenefitStatement (law : Applicability)
    (planConnected clearHeading statesEntitlementAtContinuousEnd : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (planConnected → (clearHeading ∧ statesEntitlementAtContinuousEnd))

/-- R-15.1, r. 7, s. 42. Models the adapted section 60 reference date. -/
def section60BenefitReferenceDate (law : Applicability)
    (continuousMembershipEnd referenceDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (referenceDate = continuousMembershipEnd)

/-- R-15.1, r. 7, s. 43. Continued membership benefit protection on withdrawal or termination. -/
def benefitOnWithdrawalOrTermination (law : Applicability)
    (beforeContinuousMembershipEnd employerWithdraws planTerminates : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (beforeContinuousMembershipEnd ∧ (employerWithdraws ∨ planTerminates))

/-- R-15.1, r. 7, s. 44. Substitutes end of continuous employment for end of active membership. -/
def continuousEmploymentReferenceDate (law : Applicability)
    (continuousEmploymentEnd referenceDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (referenceDate = continuousEmploymentEnd)

/-- R-15.1, r. 7, s. 45. Deems continuous membership ended at valuation for aggregate benefits. -/
def valuationDeemedMembershipEnd (law : Applicability)
    (membershipContinuesAtValuation : Prop)
    (valuationDate deemedEnd : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (membershipContinuesAtValuation ∧ deemedEnd = valuationDate)

/-- R-15.1, r. 7, s. 46. Preserves ordinary annual statement information through continuous membership. -/
def annualStatementConnectedMember (law : Applicability)
    (activeMembershipEnded continuousMembershipContinues includesOrdinaryRequiredInformation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((activeMembershipEnded ∧ continuousMembershipContinues) → includesOrdinaryRequiredInformation)

/-- R-15.1, r. 7, s. 47. Requires section 58 contents once the committee learns that continuous membership ended. -/
def continuousMembershipEndStatement (law : Applicability)
    (committeeInformedContinuousEnded containsSection58Information : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (committeeInformedContinuousEnded → containsSection58Information)

/-- R-15.1, r. 7, s. 65. Treats the member-funded plan’s annual indexation assumption as CPI bounded by zero and four percent. -/
def memberFundedIndexationBounds (law : Applicability)
    (inflation indexation : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (indexation = (if inflation < 0 then 0 else if 4/100 < inflation then 4/100 else inflation))

/-- R-15.1, r. 7, s. 66. Four plan types excluded from the member-funded category. -/
def excludedMemberFundedPlanCategories (law : Applicability)
    (usesFinalPayAverage usesHighestPayYears automaticIndexing insuredPlan : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (usesFinalPayAverage ∨ usesHighestPayYears ∨ automaticIndexing ∨ insuredPlan)

/-- R-15.1, r. 7, s. 66.1. Bars identical defined-contribution terms in a member-funded plan. -/
def definedContributionTermsProhibition (law : Applicability)
    (memberFundedPlan containsEquivalentDefinedContributionTerms : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (memberFundedPlan → ¬ containsEquivalentDefinedContributionTerms)

/-- R-15.1, r. 7, s. 66.2. Division controls if incompatible with the governing Act. -/
def divisionPriority (law : Applicability)
    (incompatibleWithAct divisionRulePrevails : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (incompatibleWithAct → divisionRulePrevails)

/-- R-15.1, r. 7, s. 67. Bars both conversion directions by amendment. -/
def memberFundedConversionBar (law : Applicability)
    (convertsExistingPlanToMemberFunded convertsMemberFundedPlanOut : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ convertsExistingPlanToMemberFunded ∧ ¬ convertsMemberFundedPlanOut)

/-- R-15.1, r. 7, s. 68. Deems consent obtained where fewer than thirty percent of the affected unrepresented group oppose. -/
def unrepresentedConsentThreshold (law : Applicability)
    (eligibleCount opposedCount : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (0 < eligibleCount ∧ opposedCount ≤ eligibleCount ∧ 100 * opposedCount < 30 * eligibleCount)

/-- R-15.1, r. 7, s. 69. Requires additional plan text disclosure for member-funded plans. -/
def additionalPlanTextGateway (law : Applicability)
    (memberFundedPlan requiredAdditionalDetailsIncluded : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (memberFundedPlan → requiredAdditionalDetailsIncluded)

/-- R-15.1, r. 7, s. 70. Requires notice to identify a member-funded plan effective before registration. -/
def preRegistrationNotice (law : Applicability)
    (effectiveBeforeRegistration noticeIdentifiesMemberFundedType : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (effectiveBeforeRegistration → noticeIdentifiesMemberFundedType)

/-- R-15.1, r. 7, s. 71. Requires attestation and ability to supply consents on request. -/
def registrationConsentAttestation (law : Applicability)
    (consentsObtained attestationAccompaniesApplication producibleOnRequest : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (consentsObtained ∧ attestationAccompaniesApplication ∧ producibleOnRequest)

/-- R-15.1, r. 7, s. 72. Requires the initial valuation report to show funding and solvency at commencement. -/
def initialRegistrationFinancialTests (law : Applicability)
    (valuationReportFullyFunded valuationReportSolvent : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (valuationReportFullyFunded ∧ valuationReportSolvent)

/-- R-15.1, r. 7, s. 73. Active members bear required contributions net of the employer contribution fixed in the plan. -/
def requiredActiveMemberContribution (law : Applicability)
    (contributionPayable planEmployerContribution activeMembersPay : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (activeMembersPay = contributionPayable - planEmployerContribution)

/-- R-15.1, r. 7, s. 74. Equal member instalments at the plan frequency. -/
def equalContributionInstalments (law : Applicability)
    (fixedAmount : Rat)
    (instalments : List Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (∀ amount ∈ instalments, amount = fixedAmount)

/-- R-15.1, r. 7, s. 75. Applies statutory monthly payment rule to every employer contribution type. -/
def employerMonthlyContributionRule (law : Applicability)
    (employerContributionMonthly followsSection41Paragraph2 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (employerContributionMonthly → followsSection41Paragraph2)

/-- R-15.1, r. 7, s. 76. Identifies two sections of the Act excluded for member-funded plans. -/
def excludedCreditProvisions (law : Applicability)
    (legalSection : List Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (legalSection = [42, 1] ∨ legalSection = [42, 2])

/-- R-15.1, r. 7, s. 77. Keeps voluntary contributions in an exclusive account until retirement. -/
def separateVoluntaryContributionAccount (law : Applicability)
    (beforeRetirement voluntaryContribution inSeparateAccount otherContributionsInAccount : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((beforeRetirement ∧ voluntaryContribution) → (inSeparateAccount ∧ ¬ otherContributionsInAccount))

/-- R-15.1, r. 7, s. 78. Bars both special payment types for member-funded plans. -/
def prohibitedSpecialPayments (law : Applicability)
    (specialImprovementPayment specialAnnuityPurchasingPayment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ specialImprovementPayment ∧ ¬ specialAnnuityPurchasingPayment)

/-- R-15.1, r. 7, s. 79. Values accrued benefits as of vesting. -/
def vestedBenefitValuationDate (law : Applicability)
    (vestingDate valuationDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (valuationDate = vestingDate)

/-- R-15.1, r. 7, s. 80. Substitutes section 79 actuarial assumptions in the ordinary branch. -/
def adaptedActuarialAssumptionsReference (law : Applicability)
    (ordinaryReferenceToSection61 usesSection79Paragraph2 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ordinaryReferenceToSection61 → usesSection79Paragraph2)

/-- R-15.1, r. 7, s. 81. Uses the statutory hypothetical payout value for the early benefit. -/
def earlyBenefitHypotheticalPaymentValue (law : Applicability)
    (classifiedHypotheticalPaymentValue applicableValue : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (applicableValue = classifiedHypotheticalPaymentValue)

/-- R-15.1, r. 7, s. 82. Disapplies the Act’s pension postponement contribution rule. -/
def postponementContributionRuleExcluded (law : Applicability)
    (memberFundedPlan appliesActSection78 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (memberFundedPlan → ¬ appliesActSection78)

/-- R-15.1, r. 7, s. 83. Bars the indexed or rate-escalating replacement option. -/
def indexLinkedReplacementBar (law : Applicability)
    (memberFundedPlan offersIndexOrRateLinkedReplacement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (memberFundedPlan → ¬ offersIndexOrRateLinkedReplacement)

/-- R-15.1, r. 7, s. 84. Precludes terms more favourable than the subdivision. -/
def noMoreAdvantageousTerms (law : Applicability)
    (withinSubdivision planTermsMoreAdvantageous : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (withinSubdivision → ¬ planTermsMoreAdvantageous)

/-- R-15.1, r. 7, s. 85. Applies section 107 payment conditions instead of the Act’s section 101 route. -/
def paymentOfTransferredAmounts (law : Applicability)
    (transferredAmount compliesWithSection107 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (transferredAmount → compliesWithSection107)

/-- R-15.1, r. 7, s. 86. Bars the general transfer agreement for member-funded plans. -/
def generalTransferAgreementBar (law : Applicability)
    (memberFundedPlan subjectToSection106GeneralAgreement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (memberFundedPlan → ¬ subjectToSection106GeneralAgreement)

/-- R-15.1, r. 7, s. 87. Converts incoming amounts to normal pension at transfer using latest valuation assumptions. -/
def incomingTransferConversion (law : Applicability)
    (transferDate conversionDate : Nat)
    (usesLatestFundingAssumptions convertedToNormalPension : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (conversionDate = transferDate ∧ usesLatestFundingAssumptions ∧ convertedToNormalPension)

/-- R-15.1, r. 7, s. 88. Uses most recent preceding section 143 solvency measurement for specified benefit valuations. -/
def priorSolvencyMeasurement (law : Applicability)
    (benefitValuationDate solvencyDate : Nat)
    (latestPriorQualifyingSolvency : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (solvencyDate < benefitValuationDate ∧ latestPriorQualifyingSolvency)

/-- R-15.1, r. 7, s. 89. Models four required summary topics. -/
def memberFundedPlanSummary (law : Applicability)
    (indexationOnlyIfFullyFunded terminationAssetsDisclosure exemptionDisclosure activeMemberObligationsDisclosure : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (indexationOnlyIfFullyFunded ∧ terminationAssetsDisclosure ∧ exemptionDisclosure ∧ activeMemberObligationsDisclosure)

end QuebecLaw.SupplementalPensions.Exemptions066To118
