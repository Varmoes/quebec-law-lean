import Std

namespace QuebecLaw.QuebecSalesTax.Provisions1661To1800

/-- T-0.1, s. 498. Models the recordkeeping duty. -/
def officerKeepsCollectionAccount (verifiedApplicableVersion : Prop)
    (registeredOfficer maintainedAccountOfAmountsCollected : Prop) : Prop :=
  verifiedApplicableVersion ∧ (registeredOfficer → maintainedAccountOfAmountsCollected)

/-- T-0.1, s. 499. Models debt from failure to collect or remit in the registered branch. -/
def collectionFailureDebt (verifiedApplicableVersion : Prop)
    (registeredOfficer failedRequiredCollectionOrRemittance deemedGovernmentDebt : Prop) : Prop :=
  verifiedApplicableVersion ∧ (registeredOfficer ∧ failedRequiredCollectionOrRemittance → deemedGovernmentDebt)

/-- T-0.1, s. 499.1. Models the computed instalment for a verified yearly reporting case, before rounding. -/
def quarterlyInstalmentAmount (verifiedApplicableVersion : Prop)
    (base instalment : Nat) : Prop :=
  verifiedApplicableVersion ∧ (4 * instalment = base)

/-- T-0.1, s. 499.2. Models the minimum structure for verified comparison amounts. -/
def leastInstalmentBase (verifiedApplicableVersion : Prop)
    (currentMeasure priorAnnualizedMeasure base : Nat) : Prop :=
  verifiedApplicableVersion ∧ (base = min currentMeasure priorAnnualizedMeasure)

/-- T-0.1, s. 499.3. Models the strict threshold and nil deeming for section 499.1 instalments. -/
def smallInstalmentBaseDeemedNil (verifiedApplicableVersion : Prop)
    (baseDollars deemedBase : Nat) : Prop :=
  verifiedApplicableVersion ∧ (baseDollars < 3000 → deemedBase = 0)

/-- T-0.1, s. 499.4. Models eligibility for the fiscal-year election. -/
def annualReportingElectionThreshold (verifiedApplicableVersion : Prop)
    (usesMonthlyOrQuarterlyPeriod : Prop) (priorYearRemittedDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (usesMonthlyOrQuarterlyPeriod ∧ priorYearRemittedDollars < 3000)

/-- T-0.1, s. 499.5. Models timely written notice. -/
def periodElectionNotice (verifiedApplicableVersion : Prop)
    (writtenNotice : Prop) (sentDate effectiveDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (writtenNotice ∧ sentDate ≤ effectiveDate)

/-- T-0.1, s. 499.6. Models one earliest-ending event. -/
def newElectionEndsEarlierElection (verifiedApplicableVersion : Prop)
    (newElectionTakesEffect oldElectionStillEffective : Prop) : Prop :=
  verifiedApplicableVersion ∧ (newElectionTakesEffect → ¬ oldElectionStillEffective)

/-- T-0.1, s. 499.7. Models means of revocation. -/
def revokePeriodElectionInWriting (verifiedApplicableVersion : Prop)
    (revokesElection writtenNoticeSentToMinister : Prop) : Prop :=
  verifiedApplicableVersion ∧ (revokesElection → writtenNoticeSentToMinister)

/-- T-0.1, s. 500. Models qualified sale prohibition. -/
def saleToUnregisteredAlcoholBuyerRestriction (verifiedApplicableVersion : Prop)
    (coveredQuebecSale buyerHasCertificate statutoryException permitted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredQuebecSale ∧ ¬ buyerHasCertificate ∧ ¬ statutoryException → ¬ permitted)

/-- T-0.1, s. 501. Models source requirement subject to verified exceptions. -/
def alcoholPurchaseFromRegisteredSource (verifiedApplicableVersion : Prop)
    (coveredOfficerOrVendorQuebecPurchase registeredSource statutoryException permitted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredOfficerOrVendorQuebecPurchase ∧ ¬ registeredSource ∧ ¬ statutoryException → ¬ permitted)

/-- T-0.1, s. 502. Models fine range after an established contravention. -/
def alcoholSection500Or501Fine (verifiedApplicableVersion : Prop)
    (fine : Nat) : Prop :=
  verifiedApplicableVersion ∧ (2000 ≤ fine ∧ fine ≤ 25000)

/-- T-0.1, s. 503. Models the offence category. -/
def listedAlcoholAdministrativeOffenceScope (verifiedApplicableVersion : Prop)
    (contravenesProvisionListedIn503 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (contravenesProvisionListedIn503)

/-- T-0.1, s. 504. Models the mandatary offence gateway. -/
def alcoholMandataryCollectionOffenceScope (verifiedApplicableVersion : Prop)
    (ministerialMandatary verifiedCollectionOrAccountingFailure : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerialMandatary ∧ verifiedCollectionOrAccountingFailure)

/-- T-0.1, s. 505. Models actor and demand scope. -/
def ministerAlcoholDocumentDemand (verifiedApplicableVersion : Prop)
    (holdsOrRequiredToHoldRegistration requiredInformationWithinDemand : Prop) : Prop :=
  verifiedApplicableVersion ∧ (holdsOrRequiredToHoldRegistration ∧ requiredInformationWithinDemand)

/-- T-0.1, s. 505.1. Models threshold facts for the refund route. -/
def alcoholBadDebtNonRetailSaleScope (verifiedApplicableVersion : Prop)
    (registeredOfficer nonRetailAlcoholSale qualifyingArmLengthCustomer : Prop) : Prop :=
  verifiedApplicableVersion ∧ (registeredOfficer ∧ nonRetailAlcoholSale ∧ qualifyingArmLengthCustomer)

/-- T-0.1, s. 505.2. Models relationship deeming for the refund rule. -/
def alcoholBadDebtRelatedPersonsReading (verifiedApplicableVersion : Prop)
    (fallsWithinSpecifiedRelationshipRules treatedNonArmLength : Prop) : Prop :=
  verifiedApplicableVersion ∧ (fallsWithinSpecifiedRelationshipRules → treatedNonArmLength)

/-- T-0.1, s. 505.3. Models prior refund and later recovery trigger. -/
def alcoholBadDebtRecoveryScope (verifiedApplicableVersion : Prop)
    (registeredOfficer recoversDebtWithPriorSection505point1Refund : Prop) : Prop :=
  verifiedApplicableVersion ∧ (registeredOfficer ∧ recoversDebtWithPriorSection505point1Refund)

/-- T-0.1, s. 506. Models ordinary incorporation of person definition. -/
def insuranceTaxPersonDefinition (verifiedApplicableVersion : Prop)
    (qualifiesUnderSection1 contextIndicatesOtherwise : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifiesUnderSection1 ∧ ¬ contextIndicatesOtherwise)

/-- T-0.1, s. 506.1. Models corporate designation regardless of gainful purpose. -/
def insuranceTaxCorporationIncludesLegalPerson (verifiedApplicableVersion : Prop)
    (legalPerson classifiedCorporation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (legalPerson → classifiedCorporation)

/-- T-0.1, s. 507. Models a statutory premium category. -/
def insuranceTaxPremiumDeemingScope (verifiedApplicableVersion : Prop)
    (payableToObtainCoveredProtection : Prop) : Prop :=
  verifiedApplicableVersion ∧ (payableToObtainCoveredProtection)

/-- T-0.1, s. 508. Models ordinary Québec nexus classes. -/
def residentOrBusinessSubjectToInsuranceTax (verifiedApplicableVersion : Prop)
    (quebecResident orCarriesOnBusinessInQuebec : Prop) : Prop :=
  verifiedApplicableVersion ∧ (quebecResident ∨ orCarriesOnBusinessInQuebec)

/-- T-0.1, s. 509. Models two residence routes. -/
def quebecResidentForInsuranceTax (verifiedApplicableVersion : Prop)
    (ordinarilyResidentInQuebec deemedResidentUnderTaxationAct : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ordinarilyResidentInQuebec ∨ deemedResidentUnderTaxationAct)

/-- T-0.1, s. 510. Models actual and deemed establishment routes. -/
def quebecBusinessInsuranceTaxNexus (verifiedApplicableVersion : Prop)
    (hasQuebecEstablishment deemedQuebecEstablishment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (hasQuebecEstablishment ∨ deemedQuebecEstablishment)

/-- T-0.1, s. 511. Models one definition element. -/
def uninsuredBenefitsRiskCoverage (verifiedApplicableVersion : Prop)
    (protectsAgainstOtherwiseInsurableRisk : Prop) : Prop :=
  verifiedApplicableVersion ∧ (protectsAgainstOtherwiseInsurableRisk)

/-- T-0.1, s. 512. Models the archived 9% rate before rounding, including application to the paid amount in an instalment. -/
def baseInsurancePremiumTaxRate (verifiedApplicableVersion : Prop)
    (paidByEndOf2026 : Prop) (paidPremium exactTax : Nat) : Prop :=
  verifiedApplicableVersion ∧ (paidByEndOf2026 ∧ 100 * exactTax = 9 * paidPremium)

/-- T-0.1, s. 513. Models basic payment-deeming gateways. -/
def thirdPartyPremiumPaymentDeemingScope (verifiedApplicableVersion : Prop)
    (residentOrQuebecBusiness premiumPaidByPersonNotSubjectToTax coveredProtection : Prop) : Prop :=
  verifiedApplicableVersion ∧ (residentOrQuebecBusiness ∧ premiumPaidByPersonNotSubjectToTax ∧ coveredProtection)

/-- T-0.1, s. 514. Models one deemed premium category. -/
def personsInsuranceAdministrationChargeScope (verifiedApplicableVersion : Prop)
    (administrationCostConnectedToPersonsPolicy statutoryPayeeCondition : Prop) : Prop :=
  verifiedApplicableVersion ∧ (administrationCostConnectedToPersonsPolicy ∧ statutoryPayeeCondition)

/-- T-0.1, s. 515. Models qualifying deposit treated as payment. -/
def qualifyingRiskFundDeposit (verifiedApplicableVersion : Prop)
    (depositIntoFund toObtainBenefitOnRiskOccurrence deemedPremiumPayment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (depositIntoFund ∧ toObtainBenefitOnRiskOccurrence → deemedPremiumPayment)

/-- T-0.1, s. 515.1. Models the cross-reference identifying affected premiums. -/
def prescriptionDrugIndividualContractScope (verifiedApplicableVersion : Prop)
    (individualContractUnderPrescriptionDrugActSection42point2 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (individualContractUnderPrescriptionDrugActSection42point2)

/-- T-0.1, s. 516. Models the joint exception from deemed premiums. -/
def damagePolicyAdministrativeCostException (verifiedApplicableVersion : Prop)
    (paidToNonInsurer separatelyIndicated treatedAsPremiumUnder516 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (paidToNonInsurer ∧ separatelyIndicated → ¬ treatedAsPremiumUnder516)

/-- T-0.1, s. 517.1. Models express classification. -/
def travelCancellationInterruptionDeemedDamage (verifiedApplicableVersion : Prop)
    (travelCancellationOrInterruptionInsurance deemedDamageInsurance : Prop) : Prop :=
  verifiedApplicableVersion ∧ (travelCancellationOrInterruptionInsurance → deemedDamageInsurance)

/-- T-0.1, s. 518. Models whole-premium fallback in the statutory partial-risk case. -/
def damagesPremiumDefaultWholeBase (verifiedApplicableVersion : Prop)
    (quebecBusiness partiallyQuebecRisk meetsPrescribedConditions : Prop) (totalPremium taxableBase : Nat) : Prop :=
  verifiedApplicableVersion ∧ (quebecBusiness ∧ partiallyQuebecRisk ∧ 1000 < totalPremium ∧ ¬ meetsPrescribedConditions → taxableBase = totalPremium)

/-- T-0.1, s. 519. Models regulatory approval element. -/
def automobilePremiumPolicyApprovalScope (verifiedApplicableVersion : Prop)
    (formAndConditionsApprovedByMarketAuthority : Prop) : Prop :=
  verifiedApplicableVersion ∧ (formAndConditionsApprovedByMarketAuthority)

/-- T-0.1, s. 520. Models one exemption subject to its limits. -/
def ordinaryIndividualPersonsPolicyExemption (verifiedApplicableVersion : Prop)
    (coveredIndividualPersonsPolicy overridingException taxApplies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredIndividualPersonsPolicy ∧ ¬ overridingException → ¬ taxApplies)

/-- T-0.1, s. 521. Models override for the relevant SAAQ premium. -/
def saaqPremiumTaxDespiteSection520 (verifiedApplicableVersion : Prop)
    (coveredPremiumToSAAQ taxApplies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredPremiumToSAAQ → taxApplies)

/-- T-0.1, s. 522. Models tax reimbursement on the reimbursed portion. -/
def reimburseCollectedInsuranceTax (verifiedApplicableVersion : Prop)
    (reimbursesPremium : Prop) (correspondingCollectedTax taxRefund : Nat) : Prop :=
  verifiedApplicableVersion ∧ (reimbursesPremium → taxRefund = correspondingCollectedTax)

/-- T-0.1, s. 522.1. Models trigger for the overcollection rule. -/
def insuranceTaxOvercollectionScope (verifiedApplicableVersion : Prop)
    (collectedAsTax exceedsLawfulTax : Prop) : Prop :=
  verifiedApplicableVersion ∧ (collectedAsTax ∧ exceedsLawfulTax)

/-- T-0.1, s. 523. Models payee and policy gateway for collection. -/
def insurancePersonsPolicyCollectorScope (verifiedApplicableVersion : Prop)
    (receivesPremiumForSpecifiedPersonsInsurancePolicy : Prop) : Prop :=
  verifiedApplicableVersion ∧ (receivesPremiumForSpecifiedPersonsInsurancePolicy)

/-- T-0.1, s. 524. Models the administrator’s collection duty. -/
def uninsuredBenefitsTaxAdministratorCollector (verifiedApplicableVersion : Prop)
    (administersCoveredUninsuredPlan collectsTaxAtStatutoryPaymentTime : Prop) : Prop :=
  verifiedApplicableVersion ∧ (administersCoveredUninsuredPlan → collectsTaxAtStatutoryPaymentTime)

/-- T-0.1, s. 525. Models contemporaneous collection. -/
def damageInsuranceTaxTiming (verifiedApplicableVersion : Prop)
    (taxableDamagePremium collectedAtSameTimeAsPremium : Prop) : Prop :=
  verifiedApplicableVersion ∧ (taxableDamagePremium → collectedAtSameTimeAsPremium)

/-- T-0.1, s. 526. Models registration requirement and named exception. -/
def insuranceRemitterRegistration (verifiedApplicableVersion : Prop)
    (requiredToRemit section528Exception mustRegister : Prop) : Prop :=
  verifiedApplicableVersion ∧ (requiredToRemit ∧ ¬ section528Exception → mustRegister)

/-- T-0.1, s. 526.1. Models filing before first required day. -/
def insuranceRegistrationApplicationDeadline (verifiedApplicableVersion : Prop)
    (mustRegister : Prop) (applicationDay firstRemittanceRequirementDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (mustRegister → applicationDay < firstRemittanceRequirementDay)

/-- T-0.1, s. 526.2. Models relevant cancellation provisions. -/
def insuranceCancellationStatutoryCrossReference (verifiedApplicableVersion : Prop)
    (insuranceRegistrationCancelled applySections416And418WithAdaptations : Prop) : Prop :=
  verifiedApplicableVersion ∧ (insuranceRegistrationCancelled → applySections416And418WithAdaptations)

/-- T-0.1, s. 527. Models default monthly duty and election exception. -/
def ordinaryMonthlyInsuranceTaxAccounting (verifiedApplicableVersion : Prop)
    (registrationHeldOrRequired alternateElectionException accountsByMonthEnd : Prop) : Prop :=
  verifiedApplicableVersion ∧ (registrationHeldOrRequired ∧ ¬ alternateElectionException → accountsByMonthEnd)

/-- T-0.1, s. 527.1. Models notice and strict quarterly threshold. -/
def quarterlyInsuranceTaxElectionThreshold (verifiedApplicableVersion : Prop)
    (ministerInformed : Prop) (priorTwelveMonthTax : Nat) : Prop :=
  verifiedApplicableVersion ∧ (ministerInformed ∧ priorTwelveMonthTax < 12000)

/-- T-0.1, s. 527.2. Models notice and strict annual threshold. -/
def annualInsuranceTaxElectionThreshold (verifiedApplicableVersion : Prop)
    (ministerInformed : Prop) (priorTwelveMonthTax : Nat) : Prop :=
  verifiedApplicableVersion ∧ (ministerInformed ∧ priorTwelveMonthTax < 1500)

/-- T-0.1, s. 527.3. Models first determination under special election calculation. -/
def initialInsuranceTaxDeterminationScope (verifiedApplicableVersion : Prop)
    (holderFirstDeterminesCollectedOrCollectibleTax : Prop) : Prop :=
  verifiedApplicableVersion ∧ (holderFirstDeterminesCollectedOrCollectibleTax)

/-- T-0.1, s. 528. Models direct payment when tax is not collected. -/
def uncapturedInsuranceTaxDirectPayment (verifiedApplicableVersion : Prop)
    (taxNotCollectedAtPremiumPayment taxablePersonPaysDirectly : Prop) : Prop :=
  verifiedApplicableVersion ∧ (taxNotCollectedAtPremiumPayment → taxablePersonPaysDirectly)

/-- T-0.1, s. 528.1. Models the controlled historical class. -/
def historicalInsuranceRegistrationContinuityScope (verifiedApplicableVersion : Prop)
    (requiredToRemit heldCoveredCertificateOn1995July31 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (requiredToRemit ∧ heldCoveredCertificateOn1995July31)

/-- T-0.1, s. 529. Models certification requirement. -/
def certifyTaxablePortionOfPremium (verifiedApplicableVersion : Prop)
    (premiumPartlyNontaxable certifiedTaxablePortion : Prop) : Prop :=
  verifiedApplicableVersion ∧ (premiumPartlyNontaxable → certifiedTaxablePortion)

/-- T-0.1, s. 530. Models ordinary upward cent rounding per premium payment. -/
def wholeCentInsuranceTaxRoundUp (verifiedApplicableVersion : Prop)
    (exactTaxNumerator denominator roundedCents : Nat) : Prop :=
  verifiedApplicableVersion ∧ (0 < denominator ∧ roundedCents = (exactTaxNumerator + denominator - 1) / denominator)

/-- T-0.1, s. 531. Models ordinary separate disclosure. -/
def separateInsuranceTaxDisclosure (verifiedApplicableVersion : Prop)
    (requiredToCollect separateOnInvoiceAndBooks : Prop) : Prop :=
  verifiedApplicableVersion ∧ (requiredToCollect → separateOnInvoiceAndBooks)

/-- T-0.1, s. 532. Models authority to determine the base. -/
def ministerDeterminesUnspecifiedPremium (verifiedApplicableVersion : Prop)
    (notSpecifiedOrCombined mayDeterminePremiumBase : Prop) : Prop :=
  verifiedApplicableVersion ∧ (notSpecifiedOrCombined → mayDeterminePremiumBase)

/-- T-0.1, s. 533. Models earnings-statement relief. -/
def salaryDeductedPremiumStatementException (verifiedApplicableVersion : Prop)
    (premiumPaidThroughSalaryDeduction separateTaxOnEarningsStatementRequired : Prop) : Prop :=
  verifiedApplicableVersion ∧ (premiumPaidThroughSalaryDeduction → ¬ separateTaxOnEarningsStatementRequired)

/-- T-0.1, s. 534. Models the class of covered contraventions. -/
def insuranceTaxListedContraventionScope (verifiedApplicableVersion : Prop)
    (contravenesListedInsuranceTaxRequirement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (contravenesListedInsuranceTaxRequirement)

/-- T-0.1, s. 535. Models official capacity and duty failure gateway. -/
def insuranceMandataryOffenceScope (verifiedApplicableVersion : Prop)
    (ministerialMandatary verifiedCollectionOrAccountingFailure : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerialMandatary ∧ verifiedCollectionOrAccountingFailure)

/-- T-0.1, s. 536. Models the registration gate on court recovery. -/
def insuranceTaxDebtProceedingRegistrationGate (verifiedApplicableVersion : Prop)
    (section526Applies coveredRecoveryProceeding permittedRegistrationStatus : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section526Applies ∧ coveredRecoveryProceeding → permittedRegistrationStatus)

/-- T-0.1, s. 537. Models incorporated person definition. -/
def pariMutuelPersonMeaning (verifiedApplicableVersion : Prop)
    (qualifiesUnderSection1 contextOverrides : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifiesUnderSection1 ∧ ¬ contextOverrides)

/-- T-0.1, s. 538. Models 2.5% tax on gross stake, before rounding. -/
def pariMutuelBetTax (verifiedApplicableVersion : Prop)
    (verifiedQuebecHorseRaceBet : Prop) (stake tax : Nat) : Prop :=
  verifiedApplicableVersion ∧ (verifiedQuebecHorseRaceBet ∧ 40 * tax = stake)

/-- T-0.1, s. 539. Models collection timing and capacity. -/
def pariMutuelRecipientCollectsOnReceipt (verifiedApplicableVersion : Prop)
    (receivesBetDuringRaceCard collectsAsMandataryAtReceipt : Prop) : Prop :=
  verifiedApplicableVersion ∧ (receivesBetDuringRaceCard → collectsAsMandataryAtReceipt)

/-- T-0.1, s. 540. Models the mandatory certificate. -/
def pariMutuelCollectorRegistration (verifiedApplicableVersion : Prop)
    (requiredToCollect holdsTitleIRegistrationCertificate : Prop) : Prop :=
  verifiedApplicableVersion ∧ (requiredToCollect → holdsTitleIRegistrationCertificate)

/-- T-0.1, s. 541. Models the municipal levy restriction. -/
def municipalRacetrackTaxProhibition (verifiedApplicableVersion : Prop)
    (coveredRacetrackOperatingLevy municipalityMayLevy : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredRacetrackOperatingLevy → ¬ municipalityMayLevy)

/-- T-0.1, s. 541.23. Models one type of accommodation unit. -/
def accommodationRoomDefinitionScope (verifiedApplicableVersion : Prop)
    (roomQualifiesUnderAccommodationTerms includedAccommodationUnit : Prop) : Prop :=
  verifiedApplicableVersion ∧ (roomQualifiesUnderAccommodationTerms → includedAccommodationUnit)

/-- T-0.1, s. 541.24. Models 3.5% rate output before statutory rounding. -/
def accommodationOperatorOrdinaryRate (verifiedApplicableVersion : Prop)
    (verifiedOperatorPercentageBranch : Prop) (consideration tax : Nat) : Prop :=
  verifiedApplicableVersion ∧ (verifiedOperatorPercentageBranch ∧ 200 * tax = 7 * consideration)

/-- T-0.1, s. 541.24.1. Models mandatory rounding up at or above half a cent. -/
def accommodationTaxFractionAtLeastHalfCent (verifiedApplicableVersion : Prop)
    (wholeCents fractionalNumerator denominator finalCents : Nat) : Prop :=
  verifiedApplicableVersion ∧ (0 < denominator ∧ fractionalNumerator < denominator ∧ denominator ≤ 2 * fractionalNumerator ∧ finalCents = wholeCents + 1)

/-- T-0.1, s. 541.25. Models actor and transaction for collection. -/
def accommodationReceiptCollectionScope (verifiedApplicableVersion : Prop)
    (operatorOrIntermediary receivesCoveredSupplyAmount : Prop) : Prop :=
  verifiedApplicableVersion ∧ (operatorOrIntermediary ∧ receivesCoveredSupplyAmount)

/-- T-0.1, s. 541.26. Models accounting requirement. -/
def accommodationCollectorAccount (verifiedApplicableVersion : Prop)
    (requiredToCollectCoveredTaxOrAmount duringReportingPeriod keepsAccount : Prop) : Prop :=
  verifiedApplicableVersion ∧ (requiredToCollectCoveredTaxOrAmount ∧ duringReportingPeriod → keepsAccount)

/-- T-0.1, s. 541.26.1. Models nexus and independently verified conditions. -/
def nonresidentSpecialAccommodationScope (verifiedApplicableVersion : Prop)
    (notQuebecResident notCarryingOnQuebecBusiness statutoryFurtherConditions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (notQuebecResident ∧ notCarryingOnQuebecBusiness ∧ statutoryFurtherConditions)

/-- T-0.1, s. 541.27. Models the full-refund branch. -/
def fullyRefundedStayRequiresTaxRefund (verifiedApplicableVersion : Prop)
    (reimbursesEntireStay reimbursesCollectedTax : Prop) : Prop :=
  verifiedApplicableVersion ∧ (reimbursesEntireStay → reimbursesCollectedTax)

/-- T-0.1, s. 541.27.1. Models status and collection threshold for adjustment. -/
def accommodationPlatformCollectionAdjustmentScope (verifiedApplicableVersion : Prop)
    (registeredDigitalPlatformOperator collectedCoveredAmount : Prop) : Prop :=
  verifiedApplicableVersion ∧ (registeredDigitalPlatformOperator ∧ collectedCoveredAmount)

/-- T-0.1, s. 541.28. Models registration for qualified remitters. -/
def accommodationRemitterRegistrationScope (verifiedApplicableVersion : Prop)
    (requiredToRemitCoveredTaxOrAmount statutoryRegistrationException mustRegister : Prop) : Prop :=
  verifiedApplicableVersion ∧ (requiredToRemitCoveredTaxOrAmount ∧ ¬ statutoryRegistrationException → mustRegister)

/-- T-0.1, s. 541.29. Models threshold for transitional registration. -/
def accommodationExistingRegistrantTransitionScope (verifiedApplicableVersion : Prop)
    (mustRegister heldEligibleCertificateBeforeRelevantDay : Prop) : Prop :=
  verifiedApplicableVersion ∧ (mustRegister ∧ heldEligibleCertificateBeforeRelevantDay)

/-- T-0.1, s. 541.30. Models first-required-day filing cutoff. -/
def accommodationRegistrationApplicationDeadline (verifiedApplicableVersion : Prop)
    (mustRegister : Prop) (applicationDay firstRequiredDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (mustRegister → applicationDay < firstRequiredDay)

/-- T-0.1, s. 541.31. Models authority to cancel under adapted rules. -/
def accommodationRegistrationCancellationScope (verifiedApplicableVersion : Prop)
    (coveredAccommodationRegistrant ministerMayCancelWithImportedRules : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredAccommodationRegistrant → ministerMayCancelWithImportedRules)

/-- T-0.1, s. 541.32. Models document disclosure duty. -/
def accommodationCollectionDocumentDisclosure (verifiedApplicableVersion : Prop)
    (requiredBy541point25ToCollect indicatesAmountOnCoveredDocument : Prop) : Prop :=
  verifiedApplicableVersion ∧ (requiredBy541point25ToCollect → indicatesAmountOnCoveredDocument)

/-- T-0.1, s. 541.33. Models institutional destination. -/
def accommodationTaxTransferToFund (verifiedApplicableVersion : Prop)
    (coveredAccommodationRevenue transferToTourismPartnershipFund : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredAccommodationRevenue → transferToTourismPartnershipFund)

/-- T-0.1, s. 541.45. Models subject-matter and agreement gates. -/
def quebecBandAgreementImplementationScope (verifiedApplicableVersion : Prop)
    (agreementConcerningApplicationOfAct concludedByCoveredParties : Prop) : Prop :=
  verifiedApplicableVersion ∧ (agreementConcerningApplicationOfAct ∧ concludedByCoveredParties)

/-- T-0.1, s. 541.46. Models the relation to necessary provisions and their adaptation. -/
def modifiedActApplicationToAgreement (verifiedApplicableVersion : Prop)
    (neededToImplementCoveredAgreement subjectTo541point47 appliesWithNecessaryModifications : Prop) : Prop :=
  verifiedApplicableVersion ∧ (neededToImplementCoveredAgreement ∧ subjectTo541point47 → appliesWithNecessaryModifications)

/-- T-0.1, s. 541.47. Models the subject of one regulatory grant. -/
def agreementImplementationRegulatoryScope (verifiedApplicableVersion : Prop)
    (regulationContainsProvisionNecessaryToGiveEffectToAgreement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (regulationContainsProvisionNecessaryToGiveEffectToAgreement)

/-- T-0.1, s. 541.47.1. Models covered purpose and institutional scope. -/
def fiscalBandCouncilPurposeScope (verifiedApplicableVersion : Prop)
    (agreementWithCouncilEmpoweredToAdoptFiscalText : Prop) : Prop :=
  verifiedApplicableVersion ∧ (agreementWithCouncilEmpoweredToAdoptFiscalText)

/-- T-0.1, s. 541.47.2. Models incorporated meanings subject to context. -/
def fiscalBandFederalDefinitionReference (verifiedApplicableVersion : Prop)
    (applicableExpression hasSpecifiedFederalMeaning contextIndicatesOtherwise : Prop) : Prop :=
  verifiedApplicableVersion ∧ (applicableExpression ∧ hasSpecifiedFederalMeaning ∧ ¬ contextIndicatesOtherwise)

/-- T-0.1, s. 541.47.3. Models eligible council and text gateway. -/
def fiscalBandAgreementEligibility (verifiedApplicableVersion : Prop)
    (bandCouncilListedInFederalSchedule2 coveredBandText : Prop) : Prop :=
  verifiedApplicableVersion ∧ (bandCouncilListedInFederalSchedule2 ∧ coveredBandText)

/-- T-0.1, s. 541.47.4. Models both prerequisites for the agreement. -/
def bandTextAdoptionHarmonization (verifiedApplicableVersion : Prop)
    (dulyAdoptedByCouncil harmonizedWithApplicableLaw : Prop) : Prop :=
  verifiedApplicableVersion ∧ (dulyAdoptedByCouncil ∧ harmonizedWithApplicableLaw)

/-- T-0.1, s. 541.47.5. Models required administration terms. -/
def ministerAdministersBandTextUnderAgreement (verifiedApplicableVersion : Prop)
    (coveredAgreement providesForMinisterialAdministrationAndApplication : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredAgreement → providesForMinisterialAdministrationAndApplication)

/-- T-0.1, s. 541.47.6. Models mandatory agreement content for applicable tax sharing. -/
def bandAgreementRevenueSharingContent (verifiedApplicableVersion : Prop)
    (qualifyingAgreement applicableSharing termsProvideForSharing : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingAgreement ∧ applicableSharing → termsProvideForSharing)

/-- T-0.1, s. 541.47.7. Models the three ministerial signatures and signature by the authorized band council body. -/
def bandAgreementRequiredSignatures (verifiedApplicableVersion : Prop)
    (ministerSigned financeMinisterSigned responsibleMinisterSigned authorizedCouncilBodySigned : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerSigned ∧ financeMinisterSigned ∧ responsibleMinisterSigned ∧ authorizedCouncilBodySigned)

/-- T-0.1, s. 541.47.8. Models evaluation of harmonization against the specified text. -/
def firstBandTextHarmonizationScope (verifiedApplicableVersion : Prop)
    (textHarmonizationFor541point47point4 firstReferenceLawRulesVerified : Prop) : Prop :=
  verifiedApplicableVersion ∧ (textHarmonizationFor541point47point4 ∧ firstReferenceLawRulesVerified)

/-- T-0.1, s. 541.47.9. Models ordinary supply route with verified reserve location conditions. -/
def ordinaryReserveSupplyLocationScope (verifiedApplicableVersion : Prop)
    (notTaxableSupplyBroughtIntoQuebec deemedMadeInQuebec meetsReserveConditions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (notTaxableSupplyBroughtIntoQuebec ∧ deemedMadeInQuebec ∧ meetsReserveConditions)

/-- T-0.1, s. 541.47.10. Models vehicle and transaction gateway to special location rule. -/
def reserveRoadVehicleLeaseSpecialScope (verifiedApplicableVersion : Prop)
    (roadVehicle suppliedByLeaseLicenceOrSimilar coveredAgreement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (roadVehicle ∧ suppliedByLeaseLicenceOrSimilar ∧ coveredAgreement)

/-- T-0.1, s. 541.47.11. Models the import and reserve location entry gates. -/
def taxableSupplyBroughtIntoQuebecReserveScope (verifiedApplicableVersion : Prop)
    (taxableSupplyBroughtIntoQuebec meetsVerifiedReserveLocationConditions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (taxableSupplyBroughtIntoQuebec ∧ meetsVerifiedReserveLocationConditions)

/-- T-0.1, s. 541.47.12. Models transfer, property and territory gateway. -/
def corporealMoveableTransferIntoReserveScope (verifiedApplicableVersion : Prop)
    (corporealMovableProperty transferredIntoReserveFromOutside : Prop) : Prop :=
  verifiedApplicableVersion ∧ (corporealMovableProperty ∧ transferredIntoReserveFromOutside)

/-- T-0.1, s. 541.47.13. Models the relationship to the second referenced law. -/
def secondBandTextHarmonizationScope (verifiedApplicableVersion : Prop)
    (testsSection541point47point4 secondReferenceLawCompliance : Prop) : Prop :=
  verifiedApplicableVersion ∧ (testsSection541point47point4 ∧ secondReferenceLawCompliance)

/-- T-0.1, s. 541.47.14. Models the base tax reference for reserve determination. -/
def reserveAlcoholOrFuelTaxScope (verifiedApplicableVersion : Prop)
    (taxableAlcoholOrFuelSupply applicableTaxVerifiedWithout541point47point18 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (taxableAlcoholOrFuelSupply ∧ applicableTaxVerifiedWithout541point47point18)

/-- T-0.1, s. 541.47.15. Models reference text class for harmonization. -/
def remainingBandTextHarmonizationScope (verifiedApplicableVersion : Prop)
    (testsHarmonizationUnder541point47point4 referenceInStatutoryParagraph3Through6 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (testsHarmonizationUnder541point47point4 ∧ referenceInStatutoryParagraph3Through6)

/-- T-0.1, s. 541.47.16. Models one purpose of authorized withdrawal. -/
def withdrawalFromConsolidatedRevenueFundForAgreement (verifiedApplicableVersion : Prop)
    (ministerActsForGovernment qualifyingPaymentToNativeCommunity : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerActsForGovernment ∧ qualifyingPaymentToNativeCommunity)

/-- T-0.1, s. 541.47.17. Models the dual commencement requirement. -/
def bandTextAndAgreementConcurrentEffect (verifiedApplicableVersion : Prop)
    (agreementInForce bandTextInForce statutoryConsequencesTriggered : Prop) : Prop :=
  verifiedApplicableVersion ∧ (agreementInForce ∧ bandTextInForce → statutoryConsequencesTriggered)

/-- T-0.1, s. 541.47.18. Models no-tax consequences for a verified category. -/
def noTaxCoveredBandCases (verifiedApplicableVersion : Prop)
    (agreementAndBandTextInForce verifiedNoTaxCategory taxPayableOrDeemedPayable : Prop) : Prop :=
  verifiedApplicableVersion ∧ (agreementAndBandTextInForce ∧ verifiedNoTaxCategory → ¬ taxPayableOrDeemedPayable)

/-- T-0.1, s. 541.47.19. Models the measure of government actor scope. -/
def governmentBoundByBandTextScope (verifiedApplicableVersion : Prop)
    (governmentActor boundByHarmonizedLawProvision : Prop) : Prop :=
  verifiedApplicableVersion ∧ (governmentActor ∧ boundByHarmonizedLawProvision)

/-- T-0.1, s. 541.48. Models one incorporated definition. -/
def tireDutyCommercialActivityDefinition (verifiedApplicableVersion : Prop)
    (commercialActivityUnderReferencedDefinition contextOverrides : Prop) : Prop :=
  verifiedApplicableVersion ∧ (commercialActivityUnderReferencedDefinition ∧ ¬ contextOverrides)

/-- T-0.1, s. 541.49. Models both dimension tiers for qualifying new tires, including those on qualifying vehicles. -/
def retailNewTireDutyAmount (verifiedApplicableVersion : Prop)
    (rimHundredthsCm totalHundredthsCm exactCents : Nat) : Prop :=
  verifiedApplicableVersion ∧ (rimHundredthsCm ≤ 6223 ∧ totalHundredthsCm ≤ 12319 ∧ exactCents = (if totalHundredthsCm ≤ 8382 then 450 else 600))

/-- T-0.1, s. 541.50. Models report and corresponding duty on covered import. -/
def qualifyingImportedNewTireDuty (verifiedApplicableVersion : Prop)
    (quebecBusinessOrOrdinaryResident verifiedImportPurpose reportsAndPays : Prop) : Prop :=
  verifiedApplicableVersion ∧ (quebecBusinessOrOrdinaryResident ∧ verifiedImportPurpose → reportsAndPays)

end QuebecLaw.QuebecSalesTax.Provisions1661To1800
