namespace QuebecLaw.MunicipalDebts.Provisions001To034


/-- Section 1. Original repayment term may not exceed forty years or financed property's useful life. -/
def originalLoanTermGate
    (repaymentYears usefulLifeYears : Nat) : Prop :=
  repaymentYears ≤ 40 ∧ repaymentYears ≤ usefulLifeYears

/-- Section 2. Resolution for shorter security and outstanding-balance limit on subsequent issues. Separate renewal-extension and early-refinancing limits. -/
def shortIssueGate
    (authorizedResolution firstIssue : Prop) (issueTerm originalTerm issueAmount outstandingBalance : Nat) : Prop :=
  authorizedResolution ∧ issueTerm < originalTerm ∧ (firstIssue ∨ issueAmount ≤ outstandingBalance)

/-- Section 3. Deficit loan authorized by conforming by-law requiring only named minister's approval. -/
def deficitLoanGate
    (coversDeficit conformingBylaw municipalAffairsMinisterApproval : Prop) : Prop :=
  coversDeficit ∧ conformingBylaw ∧ municipalAffairsMinisterApproval

/-- Section 4. Loan by-law may prescribe annuity repayment within legally authorized term. -/
def annuityLoanBylawGate
    (lawfulLoan bylawStipulatesAnnuities : Prop) (annuityTerm lawfulMaximum : Nat) : Prop :=
  lawfulLoan ∧ bylawStipulatesAnnuities ∧ annuityTerm ≤ lawfulMaximum

/-- Section 5. Annuities include interest and annual capital portion to extinguish debt as agreed. -/
def annuityIncludesPrincipalAndInterest
    (includesInterest includesAnnualCapital extinguishesAtAgreedTime : Prop) : Prop :=
  includesInterest ∧ includesAnnualCapital ∧ extinguishesAtAgreedTime

/-- Section 6. Debentures for annuity payments payable every six or twelve months until extinguishment. -/
def annuityDebentureFrequencyGate
    (issuedToPayAnnuities : Prop) (intervalMonths : Nat) : Prop :=
  issuedToPayAnnuities ∧ (intervalMonths = 6 ∨ intervalMonths = 12)

/-- Section 7. Original-purpose restriction and subsequent approved by-law pathway for excess. -/
def loanProceedsUseGate
    (originalPurpose excessProceeds otherPurposeInSubsequentApprovedBylaw : Prop) : Prop :=
  originalPurpose ∨ (excessProceeds ∧ otherPurposeInSubsequentApprovedBylaw)

/-- Section 8. Three additional uses of excess proceeds. -/
def excessLoanProceedsPermittedUse
    (earlyRedemptionInAccordanceWithPartVII annualPrincipalAndInterest shortenedIssueBalanceOrReissueExpense : Prop) : Prop :=
  earlyRedemptionInAccordanceWithPartVII ∨ annualPrincipalAndInterest ∨ shortenedIssueBalanceOrReissueExpense

/-- Section 9. Council member authorizing misapplication incurs personal responsibility. -/
def councillorDiversionLiability
    (councillor authorizedMisapplication : Prop) : Prop :=
  councillor ∧ authorizedMisapplication

/-- Section 10. Extends joint and several responsibility to participating or causative officers. -/
def officerDiversionLiability
    (clerkTreasurerOrOfficer causesOrParticipatesInIllegalDiversion : Prop) : Prop :=
  clerkTreasurerOrOfficer ∧ causesOrParticipatesInIllegalDiversion

/-- Section 11. Additional statutory claimants for recovery of diverted funds. -/
def additionalRecoveryStanding
    (ratepayer statutoryMinister : Prop) : Prop :=
  ratepayer ∨ statutoryMinister

/-- Section 12. Certificate requirement before delivery for covered instruments and certification of required approvals. -/
def statutoryCertificateGate
    (coveredBondOrForeignCurrencyInstrument approvedIssuanceBeforeDelivery certifiedByMinisterOrDelegate : Prop) : Prop :=
  coveredBondOrForeignCurrencyInstrument ∧ approvedIssuanceBeforeDelivery ∧ certifiedByMinisterOrDelegate

/-- Section 12.1. Facsimile certificate triggers manual municipal signature condition for section 12 incontestability. -/
def facsimileIncontestabilityCondition
    (certificateFacsimile manualAuthorizedMunicipalSignature : Prop) : Prop :=
  certificateFacsimile → manualAuthorizedMunicipalSignature

/-- Section 12.2. Notes of $100,000 or more and notes issued after tenders may bear certificate. -/
def noteMayBearCertificate
    (amount : Nat) (issuedFollowingTender : Prop) : Prop :=
  100000 ≤ amount ∨ issuedFollowingTender

/-- Section 12.3. Section 12 incontestability applies to any note even absent certificate. -/
def noteIncontestability
    (isNote : Prop) : Prop :=
  isNote

/-- Section 14. Covered salary and fees form part of Consolidated Revenue Fund. -/
def salaryFeesFormRevenueFund
    (salaryOrFee establishedOrRecoveredUnderReferencedRegulations : Prop) : Prop :=
  salaryOrFee ∧ establishedOrRecoveredUnderReferencedRegulations

/-- Section 15. Prior Finance Minister authorization trigger for foreign-market or foreign-currency borrowing. -/
def financeAuthorizationTrigger
    (nonCanadianMarket repaidAnyPartInForeignCurrency : Prop) : Prop :=
  nonCanadianMarket ∨ repaidAnyPartInForeignCurrency

/-- Section 15.1. Information regulation takes effect at Gazette publication or specified later date. -/
def financeInformationRegulationEffective
    (gazetteDate effectiveDate : Nat) (laterFixedDate : Option Nat) : Prop :=
  effectiveDate = max gazetteDate (laterFixedDate.getD gazetteDate)

/-- Section 15.2. May choose relevant foreign law for covered securities/contracts while complying with Québec municipal loan statutes. -/
def foreignGoverningLawGate
    (municipalForeignLoan coveredForeignSecurityOrContract compliesWithQuebecMunicipalLoanStatutes : Prop) : Prop :=
  municipalForeignLoan ∧ coveredForeignSecurityOrContract ∧ compliesWithQuebecMunicipalLoanStatutes

/-- Section 15.3. Authorization for swap conclusion or termination according to agreement terms. -/
def swapAuthorizationGate
    (currencyOrInterestSwap concludeOrTerminateWithinTerms financeMinisterAuthorization : Prop) : Prop :=
  currencyOrInterestSwap ∧ concludeOrTerminateWithinTerms ∧ financeMinisterAuthorization

/-- Section 15.4. Authorization for municipality transaction in government-determined financial instrument or contract. -/
def financialTransactionAuthorizationGate
    (governmentDeterminedInstrumentOrContract coveredMunicipality financeMinisterAuthorization : Prop) : Prop :=
  governmentDeterminedInstrumentOrContract ∧ coveredMunicipality ∧ financeMinisterAuthorization

/-- Section 15.5. Approved municipal program removes transaction-specific authorization where features and financial commitments are constrained. -/
def approvedProgramAuthorizationException
    (withinMunicipalProgram governmentApproved compulsoryFeaturesSet commitmentsLimited : Prop) : Prop :=
  withinMunicipalProgram ∧ governmentApproved ∧ compulsoryFeaturesSet ∧ commitmentsLimited

/-- Section 15.6. Government exemption from sections 15.3–15.4 where applicable and conditions satisfied. -/
def governmentExemptionGate
    (governmentExempts subjectAndMunicipalityCovered allConditionsMet : Prop) : Prop :=
  governmentExempts ∧ subjectAndMunicipalityCovered ∧ allConditionsMet

/-- Section 15.7. Purpose test for defined financial instruments/contracts, with swaps, options and futures among listed examples. -/
def financialRiskInstrumentGate
    (financialInstrumentOrContract managesFinancialRisk : Prop) : Prop :=
  financialInstrumentOrContract ∧ managesFinancialRisk

/-- Section 17. Early redemption stipulated through authorized procedure at or above face value; absent notation, cannot enforce against holders' will. -/
def earlyRedemptionStipulationGate
    (authorizedLoanProcedure conditionsAndTimesFixed redemptionRightMentioned holdersConsent : Prop) (price faceValue : Nat) : Prop :=
  authorizedLoanProcedure ∧ conditionsAndTimesFixed ∧ faceValue ≤ price ∧ (redemptionRightMentioned ∨ holdersConsent)

/-- Section 18. Interest maturity, issue terms, municipal notice, and Gazette and registered mail notice within window. -/
def earlyRedemptionNoticeGate
    (interestMaturityDate issueConditionsMet gazetteNoticeOnce municipalPublicNotice noticeRegisteredMailWithinWindow : Prop) (gazetteDaysBefore : Nat) : Prop :=
  interestMaturityDate ∧ issueConditionsMet ∧ gazetteNoticeOnce ∧ municipalPublicNotice ∧ noticeRegisteredMailWithinWindow ∧ 30 ≤ gazetteDaysBefore ∧ gazetteDaysBefore ≤ 60

/-- Section 19. Interest stops as of noticed date only if proper order and funds available there on that date. -/
def interestCeasesOnRedemptionDate
    (redemptionLawfullyOrdered fundsAvailableAtPaymentPlaceOnDate : Prop) : Prop :=
  redemptionLawfullyOrdered ∧ fundsAvailableAtPaymentPlaceOnDate

/-- Section 20. By-law with only Municipal Affairs Minister approval, capped at face value to redeem. -/
def redemptionLoanGate
    (necessaryForCoveredRedemption loanBylaw ministerApproved : Prop) (loanAmount faceValue : Nat) : Prop :=
  necessaryForCoveredRedemption ∧ loanBylaw ∧ ministerApproved ∧ loanAmount ≤ faceValue

/-- Section 21. Three covered officer categories for this division. Paragraph 1 repealed. -/
def officerForGuaranteeProhibition
    (councilMember municipalOfficer municipalEmployee : Prop) : Prop :=
  councilMember ∨ municipalOfficer ∨ municipalEmployee

/-- Section 22. Provision nullifies prohibited municipal officer guarantee or undertaking. -/
def municipalGuaranteeVoid
    (coveredMunicipalOfficer guaranteeOrPersonalResponsibility directlyOrIndirectlyForMunicipality : Prop) : Prop :=
  coveredMunicipalOfficer ∧ guaranteeOrPersonalResponsibility ∧ directlyOrIndirectlyForMunicipality

/-- Section 22.1. Alternative issuance or replacement procedure under Finance Minister conditions and approved framework. -/
def alternativeBondProcedureGate
    (financeMinisterConditionsMet governmentApprovedFramework municipalIssuanceOrSubstitution : Prop) : Prop :=
  financeMinisterConditionsMet ∧ governmentApprovedFramework ∧ municipalIssuanceOrSubstitution

/-- Section 22.2. One bond can replace several under same ordinary procedure and ministerial conditions. -/
def conventionalBondConsolidationGate
    (financeMinisterConditionsMet sameApplicableProcedureOutside22_1 : Prop) (replacedBonds : Nat) : Prop :=
  financeMinisterConditionsMet ∧ sameApplicableProcedureOutside22_1 ∧ 2 ≤ replacedBonds

/-- Section 2. An eligible subsequent issue may extend the term by up to twelve months. -/
def subsequentIssueExtensionGate (validResolution shortIssueLoan refinancingItsBalance : Prop)
    (extensionMonths : Nat) : Prop :=
  validResolution ∧ shortIssueLoan ∧ refinancingItsBalance ∧ extensionMonths ≤ 12

/-- Section 2. Separate ceiling on the new borrowing to retire unmatured instruments. -/
def earlyRefinancingGate (necessaryForRetirement sameLoanBylaw : Prop)
    (monthsBeforeMaturity amountDue paidIntoSinkingFund newBorrowing : Nat) : Prop :=
  necessaryForRetirement ∧ sameLoanBylaw ∧ monthsBeforeMaturity ≤ 6 ∧
    newBorrowing ≤ amountDue - paidIntoSinkingFund

end QuebecLaw.MunicipalDebts.Provisions001To034
