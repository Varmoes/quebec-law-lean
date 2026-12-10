namespace QuebecLaw.TaxationAct.Provisions4381To4530

/-- Verify the applicable pension plan, statutory edition, regulations and savings independently. -/
def inApplicableEdition (editionVerified rule : Prop) : Prop :=
  editionVerified ∧ rule

/-- I-3, s. 890.7. Separates retirement compensation arrangement portion for purposes of Part. -/
def mixedPlanRetirementArrangementRingFence (planIncludesRetirementCompensationArrangement alsoHasUnrelatedAmounts : Prop) : Prop :=
  planIncludesRetirementCompensationArrangement ∧ alsoHasUnrelatedAmounts

/-- I-3, s. 890.8. No tax payable by RCA trust under this Part. -/
def rcaTrustTaxUnderPart : Nat :=
  0

/-- I-3, s. 890.9. Qualifying arrangement receipts included in income. -/
def retirementCompensationReceiptInclusionGate (coveredRetirementCompensationReceipt statutoryExclusion : Prop) : Prop :=
  coveredRetirementCompensationReceipt ∧ ¬ statutoryExclusion

/-- I-3, s. 890.10. Covered trust transactions trigger deemed receipt under section 890.9(a)/(c). -/
def retirementCompensationDeemedReceiptThreshold (rcaTrust qualifyingPropertyTransaction : Prop) : Prop :=
  rcaTrust ∧ qualifyingPropertyTransaction

/-- I-3, s. 890.11. Aggregates specified arrangement-related business receipts for income. -/
def rcaBusinessReceiptAggregate (qualifyingBusinessReceipts : List Nat) : Nat :=
  qualifyingBusinessReceipts.sum

/-- I-3, s. 890.12. Threshold for employee contribution deduction. -/
def rcaEmployeeContributionDeductionThreshold (paidCurrentYear serviceAsEmployeeUnderArrangement : Prop) : Prop :=
  paidCurrentYear ∧ serviceAsEmployeeUnderArrangement

/-- I-3, s. 890.13. Lesser of included amounts and remaining statutory contribution basis. -/
def rcaReceiptDeductionCap (inclusion availableContributionBasis : Nat) : Nat :=
  min inclusion availableContributionBasis

/-- I-3, s. 890.14. Eligible direct transfer generates neither income solely by transfer nor deduction. -/
def rcaDirectTransferTaxNeutralityGate (directFromRcaToRca nonPeriodic destinationCustodianResident destinationNotDeemedUnder890_6 : Prop) : Prop :=
  directFromRcaToRca ∧ nonPeriodic ∧ destinationCustodianResident ∧ destinationNotDeemedUnder890_6

/-- I-3, s. 890.15. Threshold for accumulated income payment definition. -/
def educationAccumulatedIncomePaymentScope (paidOutOfEducationPlan excludedPaymentKind : Prop) : Prop :=
  paidOutOfEducationPlan ∧ ¬ excludedPaymentKind

/-- I-3, s. 890.15.1. Specified government incentives excluded from contribution classification. -/
def educationPlanGovernmentAmountsExcluded (federalEducationSavingsPayment designatedProgramAmount : Prop) : Prop :=
  federalEducationSavingsPayment ∨ designatedProgramAmount

/-- I-3, s. 890.15.2. Special construction of statutory references for plan rules. -/
def educationSavingsStatutoryReferenceScope (referencingFederalEducationSavingsActOrPayments : Prop) : Prop :=
  referencingFederalEducationSavingsActOrPayments

/-- I-3, s. 890.16. Ordinary loss of plan status starts day after revocation or cancellation. -/
def educationRegistrationStatusEnds (registrationRevokedOrCancelled applying904Or904_1 : Prop) : Prop :=
  registrationRevokedOrCancelled ∧ ¬ applying904Or904_1

/-- I-3, s. 890.16.1. Special interpretation of post-secondary education for plan regulation. -/
def educationPostSecondaryScope (institutionProgramMeetsStatutoryTest : Prop) : Prop :=
  institutionProgramMeetsStatutoryTest

/-- I-3, s. 890.17. Excludes qualifying person from subscriber term under specified paragraph. -/
def educationPlanSubscriberExclusion (individualOrPublicPrimaryCaregiver qualifyingExcludedCapacity : Prop) : Prop :=
  individualOrPublicPrimaryCaregiver ∧ qualifyingExcludedCapacity

/-- I-3, s. 893. Pre-1998 contract and parties threshold. -/
def historicalEducationSavingsContractGate (betweenIndividualAndPromoter : Prop) (contractDate : Nat) : Prop :=
  betweenIndividualAndPromoter ∧ contractDate < 19980101

/-- I-3, s. 894.1. Federal election authorizes qualifying accumulated income payment routing. -/
def electedAccumulatedIncomePlanTransferGate (validFederal146_1Election : Prop) : Prop :=
  validFederal146_1Election

/-- I-3, s. 895. Prescribed promoter filing is required for registration. -/
def educationPlanRegistrationApplicationGate (promoterAppliesInPrescribedFormWithInformation : Prop) : Prop :=
  promoterAppliesInPrescribedFormWithInformation

/-- I-3, s. 895.0.1. Minister may waive specified education assistance condition on written application. -/
def ministerEducationPaymentWaiverGate (writtenPromoterApplication : Prop) : Prop :=
  writtenPromoterApplication

/-- I-3, s. 895.0.1.1. Permits education assistance payment during six months after qualifying enrolment ends. -/
def educationPaymentAfterEnrolmentEnds (withinSixMonthsOfCessation wouldHaveCompliedImmediatelyBefore : Prop) : Prop :=
  withinSixMonthsOfCessation ∧ wouldHaveCompliedImmediatelyBefore

/-- I-3, s. 895.0.1.2. Payment deemed made immediately before enrolment ceased for section 895(f.1). -/
def educationPaymentDeemedBeforeCessation (madeUnder895_0_1_1 didNotOtherwiseComplyWith895f_1 : Prop) : Prop :=
  madeUnder895_0_1_1 ∧ didNotOtherwiseComplyWith895f_1

/-- I-3, s. 895.0.2. Special reading of federal minister payment amount in education plan condition. -/
def educationProgramPaymentReferenceScope (referenceUnder895f_1ToDesignatedMinisterAmount : Prop) : Prop :=
  referenceUnder895f_1ToDesignatedMinisterAmount

/-- I-3, s. 895.0.3. Eligible transaction may omit social insurance number under exception. -/
def educationPlanSinExceptionGate (coveredContributionOrDesignationException : Prop) : Prop :=
  coveredContributionOrDesignationException

/-- I-3, s. 895.1. Threshold for statutory treatment of transfers between education plan trusts. -/
def educationPlanPropertyTransferThreshold (irrevocablyHeldByTransferorTrust transferredToAnotherRegisteredPlanTrust : Prop) : Prop :=
  irrevocablyHeldByTransferorTrust ∧ transferredToAnotherRegisteredPlanTrust

/-- I-3, s. 896. Deemed registration rule for sole section 895(a) failure cured by later registration. -/
def educationPlanLateRegistrationDeemingThreshold (onlyFailed895a laterRegistered : Prop) : Prop :=
  onlyFailed895a ∧ laterRegistered

/-- I-3, s. 897. Minister may register despite missing prospectus in qualifying case. -/
def educationProspectusExceptionThreshold (prospectusNotFiled qualifiesForMinisterException : Prop) : Prop :=
  prospectusNotFiled ∧ qualifiesForMinisterException

/-- I-3, s. 898. Later-of-1972-or-creation-year formula for paragraph (a) registration. -/
def historicalEducationRegistrationYear (creationYear : Nat) : Nat :=
  max 1972 creationYear

/-- I-3, s. 898.1. Grounds for issuing revocation intent notice. -/
def educationPlanRevocationIntentGround (revocable noncompliantPlanOrRegistrationConditions specifiedNonperformance : Prop) : Prop :=
  revocable ∨ noncompliantPlanOrRegistrationConditions ∨ specifiedNonperformance

/-- I-3, s. 898.1.1. Temporal threshold for specified revocability grounds. -/
def educationPlanRevocabilityHistoricalCutoff (timeDate : Nat) (operativeRevocationGround : Prop) : Prop :=
  19981027 < timeDate ∧ operativeRevocationGround

/-- I-3, s. 898.2. Written revocation may follow after 30 days from receipt and cannot predate stated intent date. -/
def educationRevocationNoticeGate (priorIntentNoticeReceived effectiveDayNotBeforeIntentDay : Prop) (elapsedDays : Nat) : Prop :=
  priorIntentNoticeReceived ∧ effectiveDayNotBeforeIntentDay ∧ 30 < elapsedDays

/-- I-3, s. 899. Ordinary revocation takes effect on date specified absent court intervention. -/
def educationRevocationEffectiveGate (validRevocationNotice courtOrdersOtherwise : Prop) : Prop :=
  validRevocationNotice ∧ ¬ courtOrdersOtherwise

/-- I-3, s. 901. Ordinary plan trust tax exemption for covered year. -/
def educationPlanOrdinaryTrustExemption (governedByRegisteredPlanThroughoutExistenceInYear : Prop) : Prop :=
  governedByRegisteredPlanThroughoutExistenceInYear

/-- I-3, s. 901.1. Taxable base restricted to nonqualified property sources and dispositions. -/
def educationPlanNonqualifiedInvestmentTaxGate (registeredEducationPlanTrust heldNonqualifiedPropertyDuringYear : Prop) : Prop :=
  registeredEducationPlanTrust ∧ heldNonqualifiedPropertyDuringYear

/-- I-3, s. 901.2. Includes specified dividends in taxable plan trust base. -/
def educationPlanDividendInclusionGate (dividendDescribedIn501To503 : Prop) : Prop :=
  dividendDescribedIn501To503

/-- I-3, s. 904. Individual includes eligible educational assistance received in year. -/
def educationAssistanceIncomeGate (educationalAssistancePaidFromRegisteredPlan toOrForIndividualInYear : Prop) : Prop :=
  educationalAssistancePaidFromRegisteredPlan ∧ toOrForIndividualInYear

/-- I-3, s. 904.1. Ordinary accumulated income payment included except specified transfer. -/
def educationAccumulatedIncomePaymentGate (accumulatedIncomePayment transferUnder894_1 : Prop) : Prop :=
  accumulatedIncomePayment ∧ ¬ transferUnder894_1

/-- I-3, s. 905.0.1. Promoter must file amendment text within 60 days. -/
def educationPlanAmendmentDeadlineDays : Nat :=
  60

/-- I-3, s. 905.0.2. Government may require promoter information returns by regulation. -/
def educationPlanInformationReturnAuthority (appliesToEducationPlanPromoters : Prop) : Prop :=
  appliesToEducationPlanPromoters

/-- I-3, s. 905.0.3. Assistance holdback amount imported from federal regulation. -/
def disabilityAssistanceHoldbackDefinitionGate (usesFederalDisabilitySavingsRegulationDefinition : Prop) : Prop :=
  usesFederalDisabilitySavingsRegulationDefinition

/-- I-3, s. 905.0.3.1. Threshold for continuation of qualifying disability plan holder. -/
def disabilityPlanFormerQualifyingHolderThreshold (qualifyingHolderWhenPlanEntered : Prop) : Prop :=
  qualifyingHolderWhenPlanEntered

/-- I-3, s. 905.0.3.2. Statutory appointment triggers plan holder rules. -/
def appointedDisabilityPlanPersonThreshold (qualifyingAppointeeInRespectOfBeneficiary : Prop) : Prop :=
  qualifyingAppointeeInRespectOfBeneficiary

/-- I-3, s. 905.0.3.3. Trigger for issuer duties in family-holder dispute. -/
def disabilityPlanAcceptanceDisputeThreshold (disputeFromIssuerAcceptingQualifyingFamilyMember : Prop) : Prop :=
  disputeFromIssuerAcceptingQualifyingFamilyMember

/-- I-3, s. 905.0.3.4. Threshold for legal rule on issuer finding competence in doubt. -/
def disabilityIssuerReasonableInquiryGate (issuerMadeReasonableInquiry contractualCompetenceInDoubt : Prop) : Prop :=
  issuerMadeReasonableInquiry ∧ contractualCompetenceInDoubt

/-- I-3, s. 905.0.4. Qualified amount excluded as contribution except specified purpose. -/
def disabilityExcludedContributionGate (paymentFallsWithinListedExclusion applyingDefinitionParagraphB : Prop) : Prop :=
  paymentFallsWithinListedExclusion ∧ ¬ applyingDefinitionParagraphB

/-- I-3, s. 905.0.4.1. Specified plan effective on Minister receipt after qualifying certification and election. -/
def specifiedDisabilityPlanElectionGate (licensedClinicianWrittenAtMostFiveYears holderFilesAndProvidesElectionAndCertification issuerNoticeReceivedByMinister : Prop) : Prop :=
  licensedClinicianWrittenAtMostFiveYears ∧ holderFilesAndProvidesElectionAndCertification ∧ issuerNoticeReceivedByMinister

/-- I-3, s. 905.0.4.2. Specified plan status terminates on earliest listed event. -/
def specifiedDisabilityPlanExpiryGate (listedExpiryEventOccurred : Prop) : Prop :=
  listedExpiryEventOccurred

/-- I-3, s. 905.0.4.3. Minimum wait after prior plan status ends before new election. -/
def specifiedDisabilityReelectionWaitMonths : Nat :=
  24

/-- I-3, s. 905.0.4.4. Minister may waive cessation or waiting-period rules. -/
def specifiedDisabilityPlanWaiverGate (ministerFindsJustAndEquitable : Prop) : Prop :=
  ministerFindsJustAndEquitable

/-- I-3, s. 905.0.5. Establishment and registration conditions threshold. -/
def disabilityPlanRegistrationThreshold (issuerVerifiesStatutoryPreconditions otherRegistrationConditions : Prop) : Prop :=
  issuerVerifiesStatutoryPreconditions ∧ otherRegistrationConditions

/-- I-3, s. 905.0.6. Exclusive beneficiary purpose is a governing plan condition. -/
def disabilityPlanExclusiveBenefitCondition (operatedExclusivelyForBeneficiary : Prop) : Prop :=
  operatedExclusivelyForBeneficiary

/-- I-3, s. 905.0.7. Prompt issuer notification necessary for registration to stand. -/
def disabilityPlanIssuerNotificationCondition (withoutDelayEstablishmentNotice compliantFormAndInformation : Prop) : Prop :=
  withoutDelayEstablishmentNotice ∧ compliantFormAndInformation

/-- I-3, s. 905.0.8. Corresponding treatment for plan deemed never registered federally. -/
def neverRegisteredDisabilityPlanDeemingGate (deemedNeverRegisteredUnderFederal146_4_3aOrB : Prop) : Prop :=
  deemedNeverRegisteredUnderFederal146_4_3aOrB

/-- I-3, s. 905.0.9. Ordinary no tax on qualifying trust’s annual taxable income. -/
def disabilityPlanOrdinaryTrustExemption (registeredPlanThroughoutTrustExistenceInYear : Prop) : Prop :=
  registeredPlanThroughoutTrustExistenceInYear

/-- I-3, s. 905.0.10. Trust tax despite exemption if statutory borrowing trigger applies. -/
def disabilityPlanBorrowingTaxGate (registeredDisabilityPlanTrust qualifyingBorrowing : Prop) : Prop :=
  registeredDisabilityPlanTrust ∧ qualifyingBorrowing

/-- I-3, s. 905.0.11. Business income exception when borrowing tax rule does not apply. -/
def disabilityPlanBusinessTaxGate (registeredDisabilityPlanTrust carriesOnBusiness section905_0_10Applies : Prop) : Prop :=
  registeredDisabilityPlanTrust ∧ carriesOnBusiness ∧ ¬ section905_0_10Applies

/-- I-3, s. 905.0.12. Nonqualified investment exception absent borrowing rule. -/
def disabilityPlanNonqualifiedInvestmentTaxGate (registeredDisabilityPlanTrust heldNonqualifiedInvestment section905_0_10Applies : Prop) : Prop :=
  registeredDisabilityPlanTrust ∧ heldNonqualifiedInvestment ∧ ¬ section905_0_10Applies

/-- I-3, s. 905.0.13. Specified trust dividends included in taxable base. -/
def disabilityPlanTrustDividendInclusionGate (underBusinessOrNonqualifiedRules dividendUnder501To503 : Prop) : Prop :=
  underBusinessOrNonqualifiedRules ∧ dividendUnder501To503

/-- I-3, s. 905.0.14. Positive difference included in beneficiary’s taxable income or succession's if deceased. -/
def disabilityAssistanceTaxablePart (payment nonTaxablePart : Nat) : Nat :=
  payment - nonTaxablePart

/-- I-3, s. 905.0.15. Non-taxable portion is lesser of payment and statutory formula result. -/
def disabilityAssistanceNontaxableCap (payment formulaAmount : Nat) : Nat :=
  min payment formulaAmount

/-- I-3, s. 905.0.16. Qualified transfer requires same beneficiary, immediate closure, information and conditional undertaking. -/
def disabilityPlanTransferGate (directToAnotherPlanSameBeneficiary oldPlanImmediatelyCeases completeRequiredInformation ageBasedPaymentUndertakingIfRequired : Prop) : Prop :=
  directToAnotherPlanSameBeneficiary ∧ oldPlanImmediatelyCeases ∧ completeRequiredInformation ∧ ageBasedPaymentUndertakingIfRequired

/-- I-3, s. 905.0.17. Transfer alone does not cause income inclusion. -/
def noIncomeFromDisabilityTransferAlone (qualifiedTransferUnder905_0_16 : Prop) : Prop :=
  qualifiedTransferUnder905_0_16

/-- I-3, s. 905.0.18. Enumerated noncompliance categories. -/
def disabilityPlanNoncomplianceGround (violatesRequiredCondition failureInAdministration otherListedGround : Prop) : Prop :=
  violatesRequiredCondition ∨ failureInAdministration ∨ otherListedGround

/-- I-3, s. 905.0.19. Threshold for discretionary relief from specified failure. -/
def disabilityPlanNoncomplianceReliefThreshold (wouldBeNoncompliantUnder905_0_18aOrB : Prop) : Prop :=
  wouldBeNoncompliantUnder905_0_18aOrB

/-- I-3, s. 905.0.20. Registration ceases at noncompliance time. -/
def noncompliantDisabilityPlanStatusEnds (noncompliantUnder905_0_18 : Prop) : Prop :=
  noncompliantUnder905_0_18

/-- I-3, s. 905.0.21. Issuer notification duty on subsequent holder addition. -/
def disabilityChangeOfHolderNotificationGate (newHolderAfterPlanEntered : Prop) : Prop :=
  newHolderAfterPlanEntered

/-- I-3, s. 905.1. Benefit includes plan distributions except statutory exclusions. -/
def retirementPlanBenefitDefinitionGate (receivedOutOfOrUnderRetirementSavingsPlan statutoryException : Prop) : Prop :=
  receivedOutOfOrUnderRetirementSavingsPlan ∧ ¬ statutoryException

/-- I-3, s. 905.1.1. Special contribution treatment for eligible individual or spouse account. -/
def retirementContributionDeemingThreshold (contributionToOwnOrSpousalSpecifiedAccount : Prop) : Prop :=
  contributionToOwnOrSpousalSpecifiedAccount

/-- I-3, s. 905.1.2. Extends registered plan references to specified pension plans for listed provisions. -/
def specifiedPensionPlanInterpretationThreshold (applyingEnumeratedProvisionsToSpecifiedPlan : Prop) : Prop :=
  applyingEnumeratedProvisionsToSpecifiedPlan

/-- I-3, s. 905.1.3. For listed provisions treats specified pension plan payment as registered plan payment. -/
def specifiedPensionPlanPaymentDeemingGate (receivedFromSpecifiedPensionPlan forEnumeratedPurpose : Prop) : Prop :=
  receivedFromSpecifiedPensionPlan ∧ forEnumeratedPurpose

/-- I-3, s. 905.2. Historic application-date threshold from January 1, 1989 for limited section 905.1(d) rule. -/
def historicRetirementPlanRuleDateThreshold (applicationDate : Nat) : Prop :=
  19890101 ≤ applicationDate

/-- I-3, s. 908. Initial refund-of-premiums classification. -/
def retirementPremiumRefundThreshold (paidOutOfRegisteredPlan becauseAnnuitantDied isTaxPaidAmount : Prop) : Prop :=
  paidOutOfRegisteredPlan ∧ becauseAnnuitantDied ∧ ¬ isTaxPaidAmount

/-- I-3, s. 913. Threshold for early-payment amendment rules. -/
def retirementPlanPrematurityAmendmentThreshold (planRevisedOrAmended allowsTransferOrPaymentBeforeFirstBenefits : Prop) : Prop :=
  planRevisedOrAmended ∧ allowsTransferOrPaymentBeforeFirstBenefits

/-- I-3, s. 914. Plan loses qualifying status following covered amendment. -/
def retirementPlanNonqualifyingAmendmentThreshold (registeredPlanAmendedOrDeemedAmended changesQualification : Prop) : Prop :=
  registeredPlanAmendedOrDeemedAmended ∧ changesQualification

/-- I-3, s. 915. Specified security or rights-release arrangements treated as plan amendment. -/
def retirementSecurityArrangementDeeming (amountPaidOnSecurityOfPlanRight releaseOrExtinctionOfRight : Prop) : Prop :=
  amountPaidOnSecurityOfPlanRight ∨ releaseOrExtinctionOfRight

/-- I-3, s. 915.2. Historical date gate for deemed annuitant receipt at death. -/
def deceasedAnnuitantAfterJune1978Gate (annuitantDeathDate firstBenefitsDate : Nat) : Prop :=
  19780629 < annuitantDeathDate ∧ 19780629 < firstBenefitsDate

/-- I-3, s. 915.4. Threshold for special treatment where estate representative becomes entitled after death. -/
def postFirstPaymentAnnuitantDeathThreshold (diedAfterFirstPaymentDate personalRepresentativeEntitledBecauseDeath : Prop) : Prop :=
  diedAfterFirstPaymentDate ∧ personalRepresentativeEntitledBecauseDeath

/-- I-3, s. 917. Deems payment outside RRSP benefit regime when plan was not registered at end of its start year. -/
def lateRegisteredPlanBenefitThreshold (benefitFromRegisteredPlan notRegisteredAtEndOfStartYear : Prop) : Prop :=
  benefitFromRegisteredPlan ∧ notRegisteredAtEndOfStartYear

/-- I-3, s. 917.1. Threshold for legal treatment of eligible deposit credit. -/
def retirementDepositCreditThreshold (amountCreditedOrAddedToEligibleDeposit : Prop) : Prop :=
  amountCreditedOrAddedToEligibleDeposit

/-- I-3, s. 919. Ordinary no-tax treatment for qualifying RRSP trust. -/
def ordinaryRetirementTrustExemption (governedByRegisteredRetirementSavingsPlanThroughoutExistenceInYear : Prop) : Prop :=
  governedByRegisteredRetirementSavingsPlanThroughoutExistenceInYear

/-- I-3, s. 920. Borrowing may trigger annual taxable income under RRSP trust exception. -/
def retirementTrustBorrowingExceptionThreshold (registeredRetirementPlanTrust borrowedOrQualifyingEarlierDebt : Prop) : Prop :=
  registeredRetirementPlanTrust ∧ borrowedOrQualifyingEarlierDebt

/-- I-3, s. 921. RRSP trust business tax gate where section 920 does not apply. -/
def retirementTrustBusinessTaxGate (registeredRetirementPlanTrust carriesOnBusiness section920Applies : Prop) : Prop :=
  registeredRetirementPlanTrust ∧ carriesOnBusiness ∧ ¬ section920Applies

/-- I-3, s. 921.1. Trust liable from specified later years after annuitant death. -/
def retirementTrustPostDeathTaxGate (laterThanYearAfterAnnuitantDeath : Prop) : Prop :=
  laterThanYearAfterAnnuitantDeath

/-- I-3, s. 921.2. RRSP trust tax exception for nonqualified investments. -/
def retirementTrustNonqualifiedInvestmentTaxGate (registeredRetirementPlanTrust heldNonqualifiedPropertyInYear : Prop) : Prop :=
  registeredRetirementPlanTrust ∧ heldNonqualifiedPropertyInYear

/-- I-3, s. 921.3. Includes statutory dividends for section 921.2. -/
def retirementTrustNonqualifiedDividendInclusion (underSection921_2 listedDividend : Prop) : Prop :=
  underSection921_2 ∧ listedDividend

/-- I-3, s. 922. Uses ordinary federal subsection 146(5) deductible amount. -/
def federalRetirementDeductionCarryover (eligibleFederal146_5Amount : Nat) : Nat :=
  eligibleFederal146_5Amount

/-- I-3, s. 922.1. Deduction based on federal designation net of required adjustment. -/
def retirementDesignationDeductionBalance (designatedAmount statutoryReduction : Nat) : Nat :=
  designatedAmount - statutoryReduction

/-- I-3, s. 923. Uses deductible federal subsection 146(5.1) amount. -/
def federalSpousalRetirementDeduction (eligibleFederal146_5_1Amount : Nat) : Nat :=
  eligibleFederal146_5_1Amount

/-- I-3, s. 923.0.1. Window for qualifying defined benefit transfers. -/
def historicDefinedBenefitTransferWindow (transferDate : Nat) : Prop :=
  20090228 < transferDate ∧ transferDate < 20110101

/-- I-3, s. 923.5. Carries covered federal subsection 146(6.1) deduction into income calculation. -/
def federalRetirementPremiumDeduction (eligibleFederal146_6_1Amount : Nat) : Nat :=
  eligibleFederal146_6_1Amount

/-- I-3, s. 924. Uses covered federal subsection 146(8.2) deduction. -/
def federalRetirementRefundDeduction (eligibleFederal146_8_2Amount : Nat) : Nat :=
  eligibleFederal146_8_2Amount

/-- I-3, s. 924.0.1. Threshold for deduction tied to qualifying refunded plan premium. -/
def retirementPlanPaymentPremiumThreshold (paymentFromRrspOrRrif relatesToQualifyingPaymentOrPremium : Prop) : Prop :=
  paymentFromRrspOrRrif ∧ relatesToQualifyingPaymentOrPremium

/-- I-3, s. 924.1. Gate for deduction associated with spousal plan attribution. -/
def spouseInclusionPremiumDeductionThreshold (spouseHasRelevantIncomeInclusion premiumAttributedUnder931_1 : Prop) : Prop :=
  spouseHasRelevantIncomeInclusion ∧ premiumAttributedUnder931_1

/-- I-3, s. 924.2. Death-year deduction ceiling after total payments from plan are known. -/
def deceasedAnnuitantDeclineDeductionCap (statutoryAggregate postDeathPayouts : Int) : Int :=
  statutoryAggregate - postDeathPayouts

/-- I-3, s. 924.3. Restricts death deduction unless Minister grants written waiver. -/
def annuitantDeclineDeductionRestrictionGate (statutoryBarApplies ministerWaivedInWriting : Prop) : Prop :=
  statutoryBarApplies ∧ ¬ ministerWaivedInWriting

/-- I-3, s. 928. Deduction formula when covered secured loan ceases. -/
def retirementLoanSecurityReleaseDeduction (includedSecurityValue qualifiedNetLoss : Nat) : Nat :=
  includedSecurityValue - qualifiedNetLoss

/-- I-3, s. 929. Ordinary RRSP benefit income inclusion subject to exclusions. -/
def retirementBenefitOrdinaryIncomeGate (benefitReceivedFromRegisteredRetirementPlan exceptionApplies : Prop) : Prop :=
  benefitReceivedFromRegisteredRetirementPlan ∧ ¬ exceptionApplies

/-- I-3, s. 929.1. Threshold for extraordinary reassessment under designated withdrawal rules. -/
def retirementWithdrawalReassessmentThreshold (designatedWithdrawalOrCoveredEligibleAmount : Prop) : Prop :=
  designatedWithdrawalOrCoveredEligibleAmount

/-- I-3, s. 930. Joint refund-of-premiums designation with representative. -/
def jointPremiumRefundDesignationGate (individualAndDeceasedLegalRepresentative fileJointPrescribedDesignation : Prop) : Prop :=
  individualAndDeceasedLegalRepresentative ∧ fileJointPrescribedDesignation

/-- I-3, s. 931.1. Attribution lower of qualifying three-year premium total and spouse’s inclusion. -/
def spousalRetirementAttributionAmount (eligiblePremiumAggregate spouseIncludedAmount : Nat) : Nat :=
  min eligiblePremiumAggregate spouseIncludedAmount

/-- I-3, s. 931.3. Ordering applies to multiple spousal premiums. -/
def premiumAttributionOrderingGate (multiplePremiumsDescribedIn931_1 : Prop) : Prop :=
  multiplePremiumsDescribedIn931_1

/-- I-3, s. 931.5. Two exclusions from spousal attribution. -/
def spousalAttributionDeathOrResidencyException (yearOfIndividualDeath individualOrSpouseNonresident : Prop) : Prop :=
  yearOfIndividualDeath ∨ individualOrSpouseNonresident

/-- I-3, s. 932. Positive difference on trust disposition for less than FMV. -/
def retirementPropertyUndervalueDifference (fairMarketValue actualConsideration : Nat) : Nat :=
  fairMarketValue - actualConsideration

/-- I-3, s. 933. Use of trust asset as loan security triggers annuitant inclusion. -/
def retirementPropertyUsedAsSecurityGate (rrspTrust usesOrPermitsPropertyAsLoanSecurity : Prop) : Prop :=
  rrspTrust ∧ usesOrPermitsPropertyAsLoanSecurity

/-- I-3, s. 935.1. Home Buyers’ Plan imports annuitant and benefit definitions from section 905.1. -/
def homeBuyersPlanDefinitionsScope (annuitantOrBenefitTerm : Prop) : Prop :=
  annuitantOrBenefitTerm

/-- I-3, s. 935.2. Joint purchase counts as acquiring qualifying home. -/
def jointQualifyingHomeAcquisitionDeeming (qualifyingHomeAcquiredJointly : Prop) : Prop :=
  qualifyingHomeAcquiredJointly

/-- I-3, s. 935.2.1. Special acquisition rules override section 935.2(a.1) for qualifying HBP withdrawal. -/
def specialHomeAcquisitionOverrideThreshold (appliesToRegularEligibleAmount coveredOverrideCircumstances : Prop) : Prop :=
  appliesToRegularEligibleAmount ∧ coveredOverrideCircumstances

/-- I-3, s. 935.3. Annual designation must be singular, qualify, and accompany tax return. -/
def annualHomeBuyerPremiumDesignationGate (singleAmount prescribedFormWithAnnualReturn qualifyingPremium : Prop) : Prop :=
  singleAmount ∧ prescribedFormWithAnnualReturn ∧ qualifyingPremium

/-- I-3, s. 935.4. Exact relationship for annual repayment shortfall with 15 minus D denominator. -/
def homeBuyerRepaymentIncomeRatio (included aAmount bAmount cAmount dYears eAmount : Int) : Prop :=
  0 ≤ dYears ∧ dYears ≤ 14 ∧ (included + eAmount) * (15 - dYears) = aAmount - bAmount - cAmount

/-- I-3, s. 935.4.1. Special repayment schedule for completion dates 2023–2026. -/
def homeBuyerExtendedGraceWindow (completionDate : Nat) : Prop :=
  20221231 < completionDate ∧ completionDate < 20270101

/-- I-3, s. 935.4.2. Enumerates zero-A year pairs for completion years 2023–2026 and the three following taxation years. -/
def homeBuyerGraceYearGate (completionYear taxYear : Nat) : Prop :=
  2023 ≤ completionYear ∧ completionYear ≤ 2026 ∧ completionYear < taxYear ∧ taxYear ≤ completionYear + 3

/-- I-3, s. 935.5. Resident-period departure inclusion equals eligible receipts less permitted designations and earlier inclusions. -/
def homeBuyerEmigrationInclusion (eligibleReceipts timelyDesignations earlierInclusions : Nat) : Nat :=
  eligibleReceipts - (timelyDesignations + earlierInclusions)

/-- I-3, s. 935.6. Death-year inclusion of unrepaid specified balance less designation. -/
def homeBuyerDeathBalanceInclusion (preDeathSpecifiedBalance amountDesignated : Nat) : Nat :=
  preDeathSpecifiedBalance - amountDesignated

/-- I-3, s. 935.7. Valid death rollover election disapplies section 935.6 and deems receipt by spouse. -/
def homeBuyerSpousalDeathElectionGate (spouseCanadianResidentBeforeDeath jointWrittenElectionWithRepresentativeInReturn : Prop) : Prop :=
  spouseCanadianResidentBeforeDeath ∧ jointWrittenElectionWithRepresentativeInReturn

/-- I-3, s. 935.8.1. Special timing treatment when Minister directs for premium outside first 60 days. -/
def ministerPremiumTimingDirectionGate (premiumPaidInYear outsideFirst60Days ministerDirects : Prop) : Prop :=
  premiumPaidInYear ∧ outsideFirst60Days ∧ ministerDirects

end QuebecLaw.TaxationAct.Provisions4381To4530
