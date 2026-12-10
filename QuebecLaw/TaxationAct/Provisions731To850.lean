import Std

namespace QuebecLaw.TaxationAct.Provisions731To850

/-- Applicability is independently established for the event and legal text. -/
structure Applicability where
  verifiedTextForEvent : Prop
  verifiedTemporalAndPlanScope : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.verifiedTextForEvent ∧ a.verifiedTemporalAndPlanScope

/-- Section 120. Separate interest and non-interest income components from capital, subject to section 123. -/
def mixedCapitalAndIncomeAllocation (a : Applicability) (underContractOrArrangement partlyCapital interestPart otherIncomePart section123Applies : Prop) : Prop :=
  a.verified ∧ (underContractOrArrangement ∧ partlyCapital ∧ (interestPart ∨ otherIncomePart) ∧ ¬ section123Applies)

/-- Section 121. Exclude annuity payments and satisfaction of annuity-contract rights from section 120. -/
def annuityExceptionToMixedAllocation (a : Applicability) (annuityPayment satisfiesAnnuityContractRights : Prop) : Prop :=
  a.verified ∧ (annuityPayment ∨ satisfiesAnnuityContractRights)

/-- Section 122. Covered debt instruments issued by qualifying issuer for sections 123–125. -/
def discountObligationDefinition (a : Applicability) (bondDebentureBillHypothecMortgageOrSimilar qualifyingIssuer : Prop) : Prop :=
  a.verified ∧ (bondDebentureBillHypothecMortgageOrSimilar ∧ qualifyingIssuer)

/-- Section 123. First qualifying owner includes issue discount where statutory date and yield tests met. -/
def discountIncludedInIncome (a : Applicability) (principal issuePrice inclusion : Nat)  (firstCanadianResidentOwner exempt capitalProperty applicableRateConditions : Prop) : Prop :=
  a.verified ∧ (firstCanadianResidentOwner ∧ ¬ exempt ∧ capitalProperty ∧ applicableRateConditions ∧ issuePrice < principal ∧ inclusion = principal - issuePrice)

/-- Section 124. Stipulated rate from annual interest on principal in ordinary fixed-rate case. -/
def annualStipulatedInterest (a : Applicability) (annualInterest principal basisPoints : Nat)  (fixedRateCase : Prop) : Prop :=
  a.verified ∧ (fixedRateCase ∧ 0 < principal ∧ 10000 * annualInterest = principal * basisPoints)

/-- Section 125. Determine annual yield using statutory early repayment rule when holder has such right. -/
def annualYieldEarlyRepaymentBasis (a : Applicability) (holderCanRequireEarlyPayment usedApplicableEarlyRepaymentBasis : Prop) : Prop :=
  a.verified ∧ (holderCanRequireEarlyPayment → usedApplicableEarlyRepaymentBasis)

/-- Section 125.0.1. Holder deemed to receive and pay prescribed interest components, subject to exception. -/
def indexedDebtHolderInterest (a : Applicability) (taxpayerHeldIndexedDebtRight exemptUnder12503 prescribedReceiptAndPayment : Prop) : Prop :=
  a.verified ∧ (taxpayerHeldIndexedDebtRight ∧ ¬ exemptUnder12503 ∧ prescribedReceiptAndPayment)

/-- Section 125.0.2. Issuer's deemed interest treatment for an indexed debt obligation. -/
def indexedDebtIssuerInterest (a : Applicability) (indexedDebtWasTaxpayerObligation prescribedAdjustmentApplied : Prop) : Prop :=
  a.verified ∧ (indexedDebtWasTaxpayerObligation ∧ prescribedAdjustmentApplied)

/-- Section 125.0.3. Section 125.0.1 excluded for periods of impairment when section 140(b) deduction applies. -/
def excludeIndexedDebtHolderRule (a : Applicability) (impairedThroughoutRelevantPart deductibleUnder140B : Prop) : Prop :=
  a.verified ∧ (impairedThroughoutRelevantPart ∧ deductibleUnder140B)

/-- Section 125.1. Scope for lease election on eligible corporeal property. -/
def leaseElectionGate (a : Applicability) (leasesCorporealProperty prescribedProperty wouldBeDepreciableIfOwned jointlyElectedAsRequired : Prop) : Prop :=
  a.verified ∧ (leasesCorporealProperty ∧ ¬ prescribedProperty ∧ wouldBeDepreciableIfOwned ∧ jointlyElectedAsRequired)

/-- Section 125.2. Ordinary deemed disposition or related consequence when covered elected leasing ceases. -/
def electedLeaseDispositionScope (a : Applicability) (lesseeMadeElection terminatingEvent occursAtVerifiedTime specialSection1253Or1254Applies : Prop) : Prop :=
  a.verified ∧ (lesseeMadeElection ∧ terminatingEvent ∧ occursAtVerifiedTime ∧ ¬ specialSection1253Or1254Applies)

/-- Section 125.3. Special transfer route upon assignment of elected lease, subject to section 125.4. -/
def transferElectedLease (a : Applicability) (priorSection1251Election assignmentToOtherLessee section1254Applies : Prop) : Prop :=
  a.verified ∧ (priorSection1251Election ∧ assignmentToOtherLessee ∧ ¬ section1254Applies)

/-- Section 125.4. Corporation can qualify for special elected lease assignment treatment. -/
def corporateElectedLeaseAssignment (a : Applicability) (assignorCorporation validSection1251Election coveredAssignmentQualifies : Prop) : Prop :=
  a.verified ∧ (assignorCorporation ∧ validSection1251Election ∧ coveredAssignmentQualifies)

/-- Section 125.5. Section 125.1 treatment of qualifying replacement leased property. -/
def leasedReplacementTreatment (a : Applicability) (providedBySameLessor replacesSimilarProperty otherStatutoryRequirements : Prop) : Prop :=
  a.verified ∧ (providedBySameLessor ∧ replacesSimilarProperty ∧ otherStatutoryRequirements)

/-- Section 125.6. Special treatment under section 125.1 for eligible additions or alterations. -/
def leaseAdditionTreatment (a : Applicability) (additionOrAlteration toElectedLeaseProperty thresholdsAndConditionsVerified : Prop) : Prop :=
  a.verified ∧ (additionOrAlteration ∧ toElectedLeaseProperty ∧ thresholdsAndConditionsVerified)

/-- Section 125.7. Special section 125.1 treatment of covered renegotiated lease. -/
def renegotiatedLeaseTreatment (a : Applicability) (originalLease renegotiatedDuringBusiness verifiedContinuationRequirements : Prop) : Prop :=
  a.verified ∧ (originalLease ∧ renegotiatedDuringBusiness ∧ verifiedContinuationRequirements)

/-- Section 127.1. Active business uses federal Income Tax Act subsection 95(1) meaning in this division. -/
def activeBusinessImportedDefinition (a : Applicability) (withinForeignLoanDivision activeBusinessUnderFederal95_1 : Prop) : Prop :=
  a.verified ∧ (withinForeignLoanDivision ∧ activeBusinessUnderFederal95_1)

/-- Section 127.2. Special rules determine relatedness and affiliation for foreign loan division. -/
def specialRelatednessDetermination (a : Applicability) (foreignLoanDivision relationshipUsesStatutoryRules : Prop) : Prop :=
  a.verified ∧ (foreignLoanDivision ∧ relationshipUsesStatutoryRules)

/-- Section 127.3. Include qualifying trust settlor in statutory relatedness deeming. -/
def trustSettlorRelatednessScope (a : Applicability) (settlor qualifyingTrust relationshipDetermination : Prop) : Prop :=
  a.verified ∧ (settlor ∧ qualifyingTrust ∧ relationshipDetermination)

/-- Section 127.3.1. Disregard rights to extent exercise prohibited by governing foreign ownership or control law. -/
def ignoreCertainControlRights (a : Applicability) (rightsUnderSection20B exerciseProhibitedByForeignOwnershipOrControlLaw : Prop) : Prop :=
  a.verified ∧ (rightsUnderSection20B ∧ exerciseProhibitedByForeignOwnershipOrControlLaw)

/-- Section 127.3.2. Intermediate loans meeting statutory connection rules taken into account under sections 127.7 and 127.8. -/
def intermediateLoanScope (a : Applicability) (intermediateLender intendedBorrower traceableQualifyingLoan : Prop) : Prop :=
  a.verified ∧ (intermediateLender ∧ intendedBorrower ∧ traceableQualifyingLoan)

/-- Section 127.3.3. Special relationship analysis for section 127.8(b). -/
def corporateRelationshipsFor1278 (a : Applicability) (residentCanadianCorporation applying1278B coveredPersonRelationship : Prop) : Prop :=
  a.verified ∧ (residentCanadianCorporation ∧ applying1278B ∧ coveredPersonRelationship)

/-- Section 127.4. Special controlled foreign affiliate determination for division. -/
def controlledForeignAffiliateSpecialScope (a : Applicability) (nonResidentPerson canadianResidentCorporation verifiedSpecialControlMethod : Prop) : Prop :=
  a.verified ∧ (nonResidentPerson ∧ canadianResidentCorporation ∧ verifiedSpecialControlMethod)

/-- Section 127.5. Special relatedness consequence for Canadian resident corporations. -/
def relatedCanadianCorporations (a : Applicability) (bothCanadianResident relatedIndependentOfSpecifiedRight : Prop) : Prop :=
  a.verified ∧ (bothCanadianResident ∧ relatedIndependentOfSpecifiedRight)

/-- Section 127.6. Income inclusion trigger for qualifying amount owed to Canadian corporation. -/
def foreignIndebtednessIncomeInclusion (a : Applicability) (residentCanadianCorporation amountOwedByCoveredNonresident statutoryConditionsMet : Prop) : Prop :=
  a.verified ∧ (residentCanadianCorporation ∧ amountOwedByCoveredNonresident ∧ statutoryConditionsMet)

/-- Section 127.7. Qualifying indirect debt deemed owed to Canadian resident corporation, subject to exception. -/
def indirectAmountDeemedOwed (a : Applicability) (nonResidentDebtor eligibleIndirectDebt exception1278 : Prop) : Prop :=
  a.verified ∧ (nonResidentDebtor ∧ eligibleIndirectDebt ∧ ¬ exception1278)

/-- Section 127.8. Exclude section 127.7 when eligible party and exception conditions are verified. -/
def excludeIndirectDebtDeeming (a : Applicability) (nonResidentDebt toSpecifiedPersonOrPartnership meetsException1278 : Prop) : Prop :=
  a.verified ∧ (nonResidentDebt ∧ toSpecifiedPersonOrPartnership ∧ meetsException1278)

/-- Section 127.9. Allocate nonresident debt among partners by relative fair market value of interests. -/
def allocateDebtToPartners (a : Applicability) (amount partnerInterestValue totalInterestValue allocated : Nat)  (nonResidentOwesPartnership noDeemingUnder1277 : Prop) : Prop :=
  a.verified ∧ (nonResidentOwesPartnership ∧ noDeemingUnder1277 ∧ 0 < totalInterestValue ∧ partnerInterestValue ≤ totalInterestValue ∧ allocated * totalInterestValue = amount * partnerInterestValue)

/-- Section 127.10. Ordinary non-discretionary trust attribution by proportionate beneficial interest. -/
def allocateDebtToTrustBeneficiary (a : Applicability) (amount beneficiaryInterestValue totalInterestValue allocated : Nat)  (nonResidentOwesTrust trustNonDiscretionary noDeemingUnder1277 : Prop) : Prop :=
  a.verified ∧ (nonResidentOwesTrust ∧ trustNonDiscretionary ∧ noDeemingUnder1277 ∧ 0 < totalInterestValue ∧ beneficiaryInterestValue ≤ totalInterestValue ∧ allocated * totalInterestValue = amount * beneficiaryInterestValue)

/-- Section 127.11. Apply statutory debt attribution where partnership itself owes amount. -/
def partnershipDebtorScope (a : Applicability) (partnershipOwesCoveredCreditor qualifyingMemberAtTime : Prop) : Prop :=
  a.verified ∧ (partnershipOwesCoveredCreditor ∧ qualifyingMemberAtTime)

/-- Section 127.12. Section 127.6 excluded in prescribed foreign tax case. -/
def prescribedForeignTaxException (a : Applicability) (nonResidentOwesCanadianCorporation prescribedTaxPaid : Prop) : Prop :=
  a.verified ∧ (nonResidentOwesCanadianCorporation ∧ prescribedTaxPaid)

/-- Section 127.13. Exception to section 127.6 based on qualifying affiliate’s circumstances. -/
def foreignAffiliateException (a : Applicability) (canadianCorporation owedCoveredAmount meetsControlledAffiliateUseConditions : Prop) : Prop :=
  a.verified ∧ (canadianCorporation ∧ owedCoveredAmount ∧ meetsControlledAffiliateUseConditions)

/-- Section 127.13.1. Specified new borrowings may qualify for presumption. -/
def newBorrowingPresumptionScope (a : Applicability) (controlledAffiliate newBorrowing coversQualifyingExistingBorrowing : Prop) : Prop :=
  a.verified ∧ (controlledAffiliate ∧ newBorrowing ∧ coversQualifyingExistingBorrowing)

/-- Section 127.14. Distinct section 127.6 exclusion for qualifying debt and activities. -/
def foreignBorrowerActivityException (a : Applicability) (canadianCorporation coveredForeignDebt statutoryActivitiesException : Prop) : Prop :=
  a.verified ∧ (canadianCorporation ∧ coveredForeignDebt ∧ statutoryActivitiesException)

/-- Section 127.15. Certain present or future rights deemed relevant to foreign loan rules. -/
def contingentRightsScope (a : Applicability) (contractualOrOtherRight immediateOrFuture coveredAcquisitionOrControlPower : Prop) : Prop :=
  a.verified ∧ (contractualOrOtherRight ∧ immediateOrFuture ∧ coveredAcquisitionOrControlPower)

/-- Section 127.16. Canadian corporation defined by Canadian residency. -/
def canadianCorporationDefinition (a : Applicability) (corporation residentInCanada : Prop) : Prop :=
  a.verified ∧ (corporation ∧ residentInCanada)

/-- Section 127.16.1. Attribute qualifying partnership event or transaction by proportionate market value of member interest. -/
def pertinentLoanPartnershipEventShare (a : Applicability) (memberInterestValue allInterestsValue numerator denominator : Nat)  (partnershipEventOrTransaction : Prop) : Prop :=
  a.verified ∧ (partnershipEventOrTransaction ∧ 0 < allInterestsValue ∧ 0 < denominator ∧ numerator * allInterestsValue = memberInterestValue * denominator)

/-- Section 127.16.2. Treat trust as single-class voting share corporation for specified loan relatedness and control analysis. -/
def pertinentLoanTrustControlDeeming (a : Applicability) (coveredTrust pertinentLoanRelatednessAnalysis : Prop) : Prop :=
  a.verified ∧ (coveredTrust ∧ pertinentLoanRelatednessAnalysis)

/-- Section 127.17. Pertinent loan income inclusion for covered debtor and creditor, subject to section 127.18. -/
def pertinentLoanInclusionGate (a : Applicability) (nonResidentCorporationOrMemberPartnership owesCanadianCorporationOrEligiblePartnership pertinentDebt statutoryException : Prop) : Prop :=
  a.verified ∧ (nonResidentCorporationOrMemberPartnership ∧ owesCanadianCorporationOrEligiblePartnership ∧ pertinentDebt ∧ ¬ statutoryException)

/-- Section 127.18. No section 127.17 income inclusion in covered exception. -/
def pertinentLoanInclusionException (a : Applicability) (canadianCorporation pertinentLoan conditionsOfExclusion : Prop) : Prop :=
  a.verified ∧ (canadianCorporation ∧ pertinentLoan ∧ conditionsOfExclusion)

/-- Section 127.19. Loan deemed not pertinent in qualifying treaty case. -/
def treatyPertinentLoanException (a : Applicability) (loanOrDebt treatyLimitsInclusion qualifyingTreatyCondition : Prop) : Prop :=
  a.verified ∧ (loanOrDebt ∧ treatyLimitsInclusion ∧ qualifyingTreatyCondition)

/-- Section 128. Ordinary business or property deduction only for income-producing expenses. -/
def businessExpenseDeduction (a : Applicability) (outlayInTaxYear incurredToProduceBusinessOrPropertyIncome otherRestrictionsSatisfied : Prop) : Prop :=
  a.verified ∧ (outlayInTaxYear ∧ incurredToProduceBusinessOrPropertyIncome ∧ otherRestrictionsSatisfied)

/-- Section 129. Exclude capital or depreciation items absent statutory permission. -/
def capitalOutlayExcluded (a : Applicability) (capitalLossOrReplacement capitalPayment depreciationAllowance expresslyPermitted : Prop) : Prop :=
  a.verified ∧ ((capitalLossOrReplacement ∨ capitalPayment ∨ depreciationAllowance) ∧ ¬ expresslyPermitted)

/-- Section 130. Deduct prescribed capital cost allowance subject to section 130.0.1. -/
def prescribedCapitalCostAllowance (a : Applicability) (prescribedCapitalCostAmount prohibition13001Applies : Prop) : Prop :=
  a.verified ∧ (prescribedCapitalCostAmount ∧ ¬ prohibition13001Applies)

/-- Section 130.0.1. No section 130(a) deduction for taxpayer’s certified Québec film after 1987 taxation year. -/
def individualCapitalAllowanceRestriction (a : Applicability) (year : Nat)  (individual certifiedQuebecFilm : Prop) : Prop :=
  a.verified ∧ (individual ∧ 1987 < year ∧ certifiedQuebecFilm)

/-- Section 130.1. Positive class balance excess after all property leaves class triggers terminal loss treatment. -/
def terminalClassLossScope (a : Applicability) (classBalance relevantStatutoryAmount excess : Nat)  (noPropertyOfClassAtYearEnd : Prop) : Prop :=
  a.verified ∧ (noPropertyOfClassAtYearEnd ∧ relevantStatutoryAmount < classBalance ∧ excess = classBalance - relevantStatutoryAmount)

/-- Section 131. Exclude expenses attributable to exempt income. -/
def exemptIncomeExpenseExcluded (a : Applicability) (reasonablyIncurredToProduceExemptIncome : Prop) : Prop :=
  a.verified ∧ (reasonablyIncurredToProduceExemptIncome)

/-- Section 132. Do not deduct annual property value except business rent for leased property. -/
def annualPropertyValueDeductionBar (a : Applicability) (annualValueOfProperty rentForBusinessLeasedProperty : Prop) : Prop :=
  a.verified ∧ (annualValueOfProperty ∧ ¬ rentForBusinessLeasedProperty)

/-- Section 132.1. Restriction on deduction of covered insurance claim amounts. -/
def insuranceClaimsDeductionBar (a : Applicability) (insurer claimAmount meetsStatutoryRestriction : Prop) : Prop :=
  a.verified ∧ (insurer ∧ claimAmount ∧ meetsStatutoryRestriction)

/-- Section 132.2. Loan impairment deduction barred on retained asset absent express statutory permission. -/
def undisposedLoanLossBar (a : Applicability) (loanOrLendingAsset ordinaryInsuranceOrLendingBusiness disposedInYear expressPermission : Prop) : Prop :=
  a.verified ∧ (loanOrLendingAsset ∧ ordinaryInsuranceOrLendingBusiness ∧ ¬ disposedInYear ∧ ¬ expressPermission)

/-- Section 132.3. No deduction for amount subject to valid federal section 110(1.1) election. -/
def federalElectionDeductionBar (a : Applicability) (validElectionUnderFederal110_1_1 businessOrPropertyDeduction : Prop) : Prop :=
  a.verified ∧ (validElectionUnderFederal110_1_1 ∧ businessOrPropertyDeduction)

/-- Section 132.4. Political contributions not deductible from business or property income. -/
def politicalContributionBar (a : Applicability) (paidDirectlyOrIndirectly forPoliticalPurpose : Prop) : Prop :=
  a.verified ∧ (paidDirectlyOrIndirectly ∧ forPoliticalPurpose)

/-- Section 133. Personal and living expenses generally not deductible. -/
def personalExpenseDeductionBar (a : Applicability) (personalOrLivingExpense permittedException : Prop) : Prop :=
  a.verified ∧ (personalOrLivingExpense ∧ ¬ permittedException)

/-- Section 133.2.1. Disallow excess vehicle allowance unless required in recipient’s income. -/
def automobileAllowanceCap (a : Applicability) (allowanceCents prescribedCents disallowedCents : Nat)  (includedInRecipientIncome : Prop) : Prop :=
  a.verified ∧ (¬ includedInRecipientIncome ∧ disallowedCents = allowanceCents - prescribedCents)

/-- Section 133.4. No business or property deduction for services to a taxpayer’s covered registered plan. -/
def registeredPlanServicesDeductionBar (a : Applicability) (serviceExpense coveredRegisteredPlan taxpayerAnnuitantOrHolder : Prop) : Prop :=
  a.verified ∧ (serviceExpense ∧ coveredRegisteredPlan ∧ taxpayerAnnuitantOrHolder)

/-- Section 133.5. Restricts clothing deduction of non-performing artists unless only usable for earning income. -/
def clothingExpenseRestriction (a : Applicability) (individual performingArtist clothingExpense cannotReasonablyUseOutsideIncomeProduction : Prop) : Prop :=
  a.verified ∧ (individual ∧ ¬ performingArtist ∧ clothingExpense ∧ ¬ cannotReasonablyUseOutsideIncomeProduction)

/-- Section 133.6. Interest deduction restriction for authorized foreign bank. -/
def foreignBankInterestLimit (a : Applicability) (authorizedForeignBank interestOtherwiseDeductible meetsStatutoryRestriction : Prop) : Prop :=
  a.verified ∧ (authorizedForeignBank ∧ interestOtherwiseDeductible ∧ meetsStatutoryRestriction)

/-- Section 133.7. No deduction for specified deemed amount in business or property income. -/
def deemedAmountDeductionRestriction (a : Applicability) (deemedUnderReferencedSection coveredIncomeComputation : Prop) : Prop :=
  a.verified ∧ (deemedUnderReferencedSection ∧ coveredIncomeComputation)

/-- Section 133.8. Restrict year-end write-down on retained specified property using lower of cost and FMV. -/
def yearEndPropertyValueReductionBar (a : Applicability) (reducedValue usedLowerOfCostAndMarketValue propertyUnder8307 disposedDuringYear : Prop) : Prop :=
  a.verified ∧ (reducedValue ∧ usedLowerOfCostAndMarketValue ∧ propertyUnder8307 ∧ ¬ disposedDuringYear)

/-- Section 133.9. No deduction for exact cross-referenced statutory amount. -/
def crossReferencedAmountDeductionRestriction (a : Applicability) (amountUnderReferencedSection relatesToBusinessOrPropertyIncome : Prop) : Prop :=
  a.verified ∧ (amountUnderReferencedSection ∧ relatesToBusinessOrPropertyIncome)

/-- Section 134. Generally disallow qualifying recreational facility use and maintenance expenses. -/
def recreationalFacilityExpenseRestriction (a : Applicability) (after1971 yachtLodgeCampOrGolf expenseForUseOrMaintenance statutoryException : Prop) : Prop :=
  a.verified ∧ (after1971 ∧ yachtLodgeCampOrGolf ∧ expenseForUseOrMaintenance ∧ ¬ statutoryException)

/-- Section 134.1. Individual deduction bar for dues within statutory category. -/
def individualDuesRestriction (a : Applicability) (individual paidOrPayableInTaxYear coveredDues : Prop) : Prop :=
  a.verified ∧ (individual ∧ paidOrPayableInTaxYear ∧ coveredDues)

/-- Section 134.2. Partnership-level deduction bar for statutory dues. -/
def partnershipDuesRestriction (a : Applicability) (partnership paidOrPayableInTaxYear coveredDues : Prop) : Prop :=
  a.verified ∧ (partnership ∧ paidOrPayableInTaxYear ∧ coveredDues)

/-- Section 134.3. Special member deduction for qualifying partnership dues not deducted by partnership. -/
def partnerDuesAllocationRoute (a : Applicability) (otherwiseDeductibleButFor1342 partnerEligible underVerifiedAllocation : Prop) : Prop :=
  a.verified ∧ (otherwiseDeductibleButFor1342 ∧ partnerEligible ∧ underVerifiedAllocation)

/-- Section 135. Disallow patronage dividend unless permitted under specified provisions. -/
def patronageDividendDeductionRestriction (a : Applicability) (patronageDividendPaidToCustomer permittedPatronageProvision : Prop) : Prop :=
  a.verified ∧ (patronageDividendPaidToCustomer ∧ ¬ permittedPatronageProvision)

/-- Section 135.1. Section 135(c) excluded for qualifying employee benefit contribution to statutory extent. -/
def employeeBenefitContributionException (a : Applicability) (employeeBenefitPlanContribution statutoryExtentAndConditions : Prop) : Prop :=
  a.verified ∧ (employeeBenefitPlanContribution ∧ statutoryExtentAndConditions)

/-- Section 135.1.1. Qualifying salary deferral arrangement escapes ordinary section 135(d) disallowance. -/
def salaryDeferralExpenseException (a : Applicability) (salaryDeferralArrangement principallyForSpecifiedPurpose statutoryConditions : Prop) : Prop :=
  a.verified ∧ (salaryDeferralArrangement ∧ principallyForSpecifiedPurpose ∧ statutoryConditions)

/-- Section 135.2. Corporation personal services business deductions restricted to listed outlays. -/
def personalServicesBusinessDeductionScope (a : Applicability) (corporationPersonalServicesBusiness amongEnumeratedOutlays : Prop) : Prop :=
  a.verified ∧ (corporationPersonalServicesBusiness ∧ amongEnumeratedOutlays)

/-- Section 135.3. No general deduction for paying to cancel lease of taxpayer property. -/
def leaseCancellationDeductionRestriction (a : Applicability) (paidToCancelLeaseOfTaxpayerProperty coveredException : Prop) : Prop :=
  a.verified ∧ (paidToCancelLeaseOfTaxpayerProperty ∧ ¬ coveredException)

/-- Section 135.3.1. Bar for taxes under specified federal Income Tax Act Parts. -/
def federalTaxAmountsNotDeductible (a : Applicability) (paidOrPayableUnderListedFederalIncomeTaxPart : Prop) : Prop :=
  a.verified ∧ (paidOrPayableUnderListedFederalIncomeTaxPart)

/-- Section 135.3.2. Individual cannot deduct safety deposit box rental fee at financial institution. -/
def individualSafetyDepositBoxRestriction (a : Applicability) (individual businessOrPropertyIncome boxRentalFeeAtFinancialInstitution : Prop) : Prop :=
  a.verified ∧ (individual ∧ businessOrPropertyIncome ∧ boxRentalFeeAtFinancialInstitution)

/-- Section 135.3.3. Do not deduct or account for undeclared amount or deficient information return under QST section 350.49. -/
def undeclaredSupplyAmountNotDeductible (a : Applicability) (requiredInformationReturn amountRequiredToBeDeclared returnFiledAsRequired amountAndInformationDeclared : Prop) : Prop :=
  a.verified ∧ (requiredInformationReturn ∧ amountRequiredToBeDeclared ∧ ¬ (returnFiledAsRequired ∧ amountAndInformationDeclared))

/-- Section 135.4. Restriction on qualifying construction and land costs. -/
def constructionCostDeductionRestriction (a : Applicability) (coveredConstructionOrLandExpense relevantConstructionPeriod statutoryException : Prop) : Prop :=
  a.verified ∧ (coveredConstructionOrLandExpense ∧ relevantConstructionPeriod ∧ ¬ statutoryException)

/-- Section 135.5. Capital cost treatment for amounts disallowed under construction restriction. -/
def costTreatmentOfDisallowedConstructionExpense (a : Applicability) (disallowedUnder1354 otherwiseDeductible : Prop) : Prop :=
  a.verified ∧ (disallowedUnder1354 ∧ otherwiseDeductible)

/-- Section 135.6. Scope of qualifying construction or land carrying costs. -/
def constructionRelatedCostsScope (a : Applicability) (relatesToConstructionOrOwnershipOfLand coveredExpenseType : Prop) : Prop :=
  a.verified ∧ (relatesToConstructionOrOwnershipOfLand ∧ coveredExpenseType)

/-- Section 135.7. Completion is earlier of actual completion and substantially entire building in intended use. -/
def deemedCompletionDate (a : Applicability) (actualCompletion substantiallyAllUsed completionDate : Nat) : Prop :=
  a.verified ∧ (completionDate = min actualCompletion substantiallyAllUsed)

/-- Section 135.8. Special percentage deduction route for qualifying pre-1992 real property business costs. -/
def historicImmovableBusinessException (a : Applicability) (expenseDateKey : Nat)  (qualifyingCorporationOrPartnership qualifyingImmovableBusiness : Prop) : Prop :=
  a.verified ∧ (expenseDateKey < 19920101 ∧ qualifyingCorporationOrPartnership ∧ qualifyingImmovableBusiness)

/-- Section 135.9. Exclude qualified building or land expenditure from sections 135.4 and 135.5. -/
def constructionRestrictionException (a : Applicability) (coveredBuildingOrLand satisfiesDevelopmentException : Prop) : Prop :=
  a.verified ∧ (coveredBuildingOrLand ∧ satisfiesDevelopmentException)

/-- Section 135.10. Special multiple-building project rule where section 135.9 applies. -/
def multiBuildingProjectDeeming (a : Applicability) (multipleBuildings sameLand qualifying1359Circumstances : Prop) : Prop :=
  a.verified ∧ (multipleBuildings ∧ sameLand ∧ qualifying1359Circumstances)

/-- Section 135.11. Treat first applicable footing or base support installation as commencement. -/
def deemedFoundationCommencement (a : Applicability) (coveredBuilding firstPermanentFootingOrBaseSupportInstallation : Prop) : Prop :=
  a.verified ∧ (coveredBuilding ∧ firstPermanentFootingOrBaseSupportInstallation)

/-- Section 136. Employer retirement-plan deduction requires authorization under this division. -/
def exclusiveEmployerRetirementDeduction (a : Applicability) (employerPaidUnderRetirementPlan authorizedByDivision : Prop) : Prop :=
  a.verified ∧ (employerPaidUnderRetirementPlan → authorizedByDivision)

/-- Section 137. Deduction for qualifying employer amount allowed under linked federal rules. -/
def ordinaryEmployerPensionContributionDeduction (a : Applicability) (employerContribution deductibleUnderVerifiedFederalProvision coveredYear : Prop) : Prop :=
  a.verified ∧ (employerContribution ∧ deductibleUnderVerifiedFederalProvision ∧ coveredYear)

/-- Section 139.1. May deduct amount allowable under section 890.12 for same taxation year. -/
def deductionForPensionRule89012 (a : Applicability) (allowedUnder89012 deducted : Nat) : Prop :=
  a.verified ∧ (deducted = allowedUnder89012)

/-- Section 139.2. Employer deduction for qualified trustee contribution. -/
def qualifyingEmployerTrustContribution (a : Applicability) (contributionPaidToTrustee employer coveredArrangement duringApplicableYear : Prop) : Prop :=
  a.verified ∧ (contributionPaidToTrustee ∧ employer ∧ coveredArrangement ∧ duringApplicableYear)

/-- Section 140. Aggregate permissible doubtful-debt and lending reserve components. -/
def businessReserveDeductions (a : Applicability) (doubtfulDebtReserve loanReserve totalReserve : Nat)  (componentsWithinLimits : Prop) : Prop :=
  a.verified ∧ (componentsWithinLimits ∧ totalReserve = doubtfulDebtReserve + loanReserve)

/-- Section 140.1. Special reserve calculation under section 140(b). -/
def impairedLoanReserveScope (a : Applicability) (impairedLoansOrLendingAssets calculating140B verifiedPrescribedAmounts : Prop) : Prop :=
  a.verified ∧ (impairedLoansOrLendingAssets ∧ calculating140B ∧ verifiedPrescribedAmounts)

/-- Section 140.1.1. Statutory category of sectoral lending reserve. -/
def sectoralReserve (a : Applicability) (reserveOrAllowance attributableToQualifyingSector : Prop) : Prop :=
  a.verified ∧ (reserveOrAllowance ∧ attributableToQualifyingSector)

/-- Section 140.1.2. Specified percentage equals claimed share of prescribed reserve, otherwise 100%. -/
def specifiedReservePercentage (a : Applicability) (claimed prescribed numerator denominator : Nat)  (hasPrescribedReserve : Prop) : Prop :=
  a.verified ∧ (0 < denominator ∧ ((hasPrescribedReserve ∧ 0 < prescribed ∧ numerator * prescribed = claimed * denominator) ∨ (¬ hasPrescribedReserve ∧ numerator = denominator)))

/-- Section 140.1.3. Special reserve adjustment for qualifying loan under linked provision. -/
def loanSpecifiedReserveAdjustment (a : Applicability) (loanAdjustmentForTaxYear linkedTo1401B verifiedStatutoryAmount : Prop) : Prop :=
  a.verified ∧ (loanAdjustmentForTaxYear ∧ linkedTo1401B ∧ verifiedStatutoryAmount)

/-- Section 140.2. Additional covered reserve deduction for insurer or lender. -/
def insurerLenderDeductionScope (a : Applicability) (insurer ordinaryBusinessLending meetsSpecificReserveConditions : Prop) : Prop :=
  a.verified ∧ ((insurer ∨ ordinaryBusinessLending) ∧ meetsSpecificReserveConditions)

/-- Section 141. Deduct established bad debt previously included in income. -/
def badDebtDeduction (a : Applicability) (debtOwing previouslyIncludedInIncome establishedBadInYear : Prop) : Prop :=
  a.verified ∧ (debtOwing ∧ previouslyIncludedInIncome ∧ establishedBadInYear)

/-- Section 141.1. Special coordination for lending and insurer reserve and bad debt deductions. -/
def insurerLenderDeductionCoordination (a : Applicability) (insurer ordinaryBusinessLending computingUnder140To141 : Prop) : Prop :=
  a.verified ∧ ((insurer ∨ ordinaryBusinessLending) ∧ computingUnder140To141)

/-- Section 142. Reserve scope on unpaid prescribed depreciable-property proceeds. -/
def dispositionProceedsReserve (a : Applicability) (prescribedDepreciableProperty proceedsOwing excludedPassengerVehicle : Prop) : Prop :=
  a.verified ∧ (prescribedDepreciableProperty ∧ proceedsOwing ∧ ¬ excludedPassengerVehicle)

/-- Section 142.0.1. Special reserve on unpaid sale proceeds of eligible zero-emission passenger vehicle. -/
def zeroEmissionVehicleProceedsReserve (a : Applicability) (eligibleZeroEmissionVehicle proceedsOwing section99D5Applies : Prop) : Prop :=
  a.verified ∧ (eligibleZeroEmissionVehicle ∧ proceedsOwing ∧ section99D5Applies)

/-- Section 142.1. Adjust reserve for disposition of property subject to section 93.19. -/
def adjustStatutoryReserve (a : Applicability) (deductibleUnder142 section9319Applied : Prop) : Prop :=
  a.verified ∧ (deductibleUnder142 ∧ section9319Applied)

/-- Section 143. Deduct mining income tax amount allowed by regulation. -/
def miningIncomeTaxDeduction (a : Applicability) (allowedByRegulation claimed : Nat) : Prop :=
  a.verified ∧ (claimed ≤ allowedByRegulation)

/-- Section 144. Business or property deduction barred for specified taxes in pre-2008-start years. -/
def historicTaxDeductionRestriction (a : Applicability) (yearStartDate : Nat)  (coveredTaxAmount : Prop) : Prop :=
  a.verified ∧ (yearStartDate < 20080101 ∧ coveredTaxAmount)

/-- Section 145. Specified business or property deduction for tax years beginning before 2007. -/
def historicTaxAmountDeduction (a : Applicability) (yearStartDate : Nat)  (coveredDeductibleAmount : Prop) : Prop :=
  a.verified ∧ (yearStartDate < 20070101 ∧ coveredDeductibleAmount)

/-- Section 146. Foreign tax deduction on non-immovable property income of individual under applicable conditions. -/
def foreignPropertyIncomeTaxDeductionScope (a : Applicability) (taxYear : Nat)  (individual incomeFromForeignSource notImmovableProperty : Prop) : Prop :=
  a.verified ∧ (1975 < taxYear ∧ individual ∧ incomeFromForeignSource ∧ notImmovableProperty)

/-- Section 146.1. Resident foreign tax deduction route subject to section 772.6.1. -/
def foreignTaxResidentDeductionScope (a : Applicability) (residentInCanadaDuringYear qualifyingForeignTax coordination77261 : Prop) : Prop :=
  a.verified ∧ (residentInCanadaDuringYear ∧ qualifyingForeignTax ∧ coordination77261)

/-- Section 146.2. Business foreign tax deduction route subject to statutory amount and coordination. -/
def foreignBusinessTaxDeductionScope (a : Applicability) (computesBusinessIncome qualifyingForeignTax coordination77261 : Prop) : Prop :=
  a.verified ∧ (computesBusinessIncome ∧ qualifyingForeignTax ∧ coordination77261)

/-- Section 147. Qualifying security or interest issuance expense deductible subject to section 147.1 limits. -/
def eligibleIssuanceExpense (a : Applicability) (expenseOfCoveredIssuanceOrSale alreadyDeductible excludedUnder176 : Prop) : Prop :=
  a.verified ∧ (expenseOfCoveredIssuanceOrSale ∧ ¬ alreadyDeductible ∧ ¬ excludedUnder176)

/-- Section 147.1. Cap at time-prorated 20% and undeducted balance. -/
def deductibleExpenseAnnualCap (a : Applicability) (expense daysInYear priorDeductible currentDeduction : Nat) : Prop :=
  a.verified ∧ (1825 * currentDeduction ≤ expense * daysInYear ∧ currentDeduction ≤ expense - priorDeductible)

/-- Section 147.2. Former partnership cannot deduct under sections 147 and 147.1 following cessation. -/
def ceasedPartnershipExpenseTreatment (a : Applicability) (partnershipCeased claimedByFormerPartnership : Prop) : Prop :=
  a.verified ∧ (partnershipCeased → ¬ claimedByFormerPartnership)

end QuebecLaw.TaxationAct.Provisions731To850
