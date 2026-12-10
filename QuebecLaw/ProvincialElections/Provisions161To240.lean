namespace QuebecLaw.ProvincialElections.Provisions161To240

/-- Verify the applicable edition, any transition, and applicable supplementary rules. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

/-- E-3.3, s. 66. Interim leader appointment and notice within 30 days with prescribed evidence. -/
def interimLeaderAppointment (law : Applicability)
    (leaderVacancy : Prop)
    (appointedAndNotifiedWithin30Days signedNoticeAndByLawResolution : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (leaderVacancy ∧ appointedAndNotifiedWithin30Days ∧ signedNoticeAndByLawResolution)

/-- E-3.3, s. 67. Application gate, closing and prior reports, certified resolution and independent debt condition. -/
def voluntaryWithdrawalApplication (law : Applicability)
    (writtenApplicationByAuthorizedApplicant closingAndAnyOutstandingReport partyResolutionIfRequired independentDebtConditionMet : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (writtenApplicationByAuthorizedApplicant ∧ closingAndAnyOutstandingReport ∧ partyResolutionIfRequired ∧ independentDebtConditionMet)

/-- E-3.3, s. 68. Discretionary withdrawal grounds. -/
def noncomplianceWithdrawalGround (law : Applicability)
    (registerUpdateFailure auditorNoncompliance qualifyingExpenseLoanOrReportBreach party51_2Failure : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registerUpdateFailure ∨ auditorNoncompliance ∨ qualifyingExpenseLoanOrReportBreach ∨ party51_2Failure)

/-- E-3.3, s. 68.1. Mandatory withdrawal below two candidates absent death exception. -/
def insufficientCandidatesWithdrawal (law : Applicability)
    (generalElection authorizedParty shortageDueToDeath : Prop)
    (candidates : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (generalElection ∧ authorizedParty ∧ candidates < 2 ∧ ¬ shortageDueToDeath)

/-- E-3.3, s. 69. Mandatory withdrawal when an independent Member joins a party. -/
def independentJoiningPartyWithdrawal (law : Applicability)
    (authorizedIndependentMember joinsPoliticalParty : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (authorizedIndependentMember ∧ joinsPoliticalParty)

/-- E-3.3, s. 70. Withdrawal for death or undertaking to run without timely nomination. -/
def deathOrMissingNominationWithdrawal (law : Applicability)
    (authorizedIndependentMemberOrCandidateDied prospectiveCandidateMissedNominationDeadline : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (authorizedIndependentMemberOrCandidateDied ∨ prospectiveCandidateMissedNominationDeadline)

/-- E-3.3, s. 71. Reasons and opportunity to be heard for §§67–68 withdrawals. -/
def withdrawalProceduralDuty (law : Applicability)
    (proposedUnder67Or68 reasonsGiven hearingOpportunity : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (proposedUnder67Or68 → reasonsGiven ∧ hearingOpportunity)

/-- E-3.3, s. 72. Gazette and website notice with required named persons. -/
def withdrawalNoticeContents (law : Applicability)
    (publishedInGazette postedOnline namesOfRepresentativeAndAppointeesAsApplicable : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (publishedInGazette ∧ postedOnline ∧ namesOfRepresentativeAndAppointeesAsApplicable)

/-- E-3.3, s. 73. Party withdrawal entails authority withdrawals. -/
def partyAuthorityAuthorizationEnds (law : Applicability)
    (partyAuthorizationWithdrawn : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (partyAuthorizationWithdrawn)

/-- E-3.3, s. 74. Remittance of residual property on voluntary withdrawal. -/
def voluntaryIndependentCandidateRemainder (law : Applicability)
    (candidateAuthorizationEndedOn67Application promptRemittanceViaChiefElectoralOfficerToFinanceMinister : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (candidateAuthorizationEndedOn67Application ∧ promptRemittanceViaChiefElectoralOfficerToFinanceMinister)

/-- E-3.3, s. 74.1. Independent Member follows adapted §§76, 77 and 88 with residual surplus paid. -/
def independentMemberLiquidation (law : Applicability)
    (coveredIndependentMemberAuthorizationEnded adaptedLiquidationAndReportingRulesApplied surplusPaidAfterDebts : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredIndependentMemberAuthorizationEnded ∧ adaptedLiquidationAndReportingRulesApplied ∧ surplusPaidAfterDebts)

/-- E-3.3, s. 75. Authority remits assets to party and files reports within 60 days. -/
def authorityOnlyWithdrawalReporting (law : Applicability)
    (authorityUnauthorizedPartyRemainsAuthorized assetsSentToPartyRepresentative reportedToChiefElectoralOfficer : Prop)
    (daysSinceWithdrawal : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (authorityUnauthorizedPartyRemainsAuthorized ∧ assetsSentToPartyRepresentative ∧ reportedToChiefElectoralOfficer ∧ daysSinceWithdrawal ≤ 60)

/-- E-3.3, s. 76. Remittance and reporting within 60 days after party withdrawal. -/
def partyWithdrawalReporting (law : Applicability)
    (partyUnauthorized promptRemittanceOfPartyAndAuthorityAssets reportsFiledByPartyAndAuthorities : Prop)
    (daysSinceWithdrawal : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (partyUnauthorized ∧ promptRemittanceOfPartyAndAuthorityAssets ∧ reportsFiledByPartyAndAuthorities ∧ daysSinceWithdrawal ≤ 60)

/-- E-3.3, s. 77. Separate liquidation of party and authorities and individual asset ceilings. -/
def separateLiquidation (law : Applicability)
    (assetsKeptSeparate debtsDischargedOnlyToExtentOfEachEntityAssets : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (assetsKeptSeparate ∧ debtsDischargedOnlyToExtentOfEachEntityAssets)

/-- E-3.3, s. 78. Surplus applied pro rata to unpaid creditors after §77. -/
def liquidationSurplusCreditorUse (law : Applicability)
    (section77Completed assetSurplus unpaidCreditors proRataPayment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (section77Completed ∧ assetSurplus ∧ unpaidCreditors ∧ proRataPayment)

/-- E-3.3, s. 79. Remaining balance paid to Finance Minister. -/
def liquidationBalanceRecipient (law : Applicability)
    (debtsPaid balanceExists paidToMinisterOfFinance : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (debtsPaid ∧ balanceExists ∧ paidToMinisterOfFinance)

/-- E-3.3, s. 80. Chief Electoral Officer may open liquidation accounts at qualifying institutions. -/
def liquidationAccountAuthority (law : Applicability)
    (forLiquidationOfFormerPartyAndAuthorities qualifyingFinancialInstitution : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (forLiquidationOfFormerPartyAndAuthorities ∧ qualifyingFinancialInstitution)

/-- E-3.3, s. 81. Allowance determination, annual revision and payment consultation. -/
def partyAllowanceAdministration (law : Applicability)
    (determinedAfterGeneralElection annuallyRevised consultedPartyOnPaymentFrequency monthlyOrQuarterly : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (determinedAfterGeneralElection ∧ annuallyRevised ∧ consultedPartyOnPaymentFrequency ∧ monthlyOrQuarterly)

/-- E-3.3, s. 82. Exact unrounded pro rata allowance using verified indexed rate as an input. -/
def annualAllowanceProportion (law : Applicability)
    (rateCents electorate partyValidVotes totalValidVotes amountCents : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (0 < totalValidVotes ∧ partyValidVotes ≤ totalValidVotes ∧ amountCents * totalValidVotes = rateCents * electorate * partyValidVotes)

/-- E-3.3, s. 82.1. Payment within ten days at fixed $1.00 per listed elector, distributed pro rata. -/
def generalElectionAdditionalAllowance (law : Applicability)
    (daysSinceOrder electorate partyValidVotes totalValidVotes amountCents : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (daysSinceOrder ≤ 10 ∧ 0 < totalValidVotes ∧ partyValidVotes ≤ totalValidVotes ∧ amountCents * totalValidVotes = 100 * electorate * partyValidVotes)

/-- E-3.3, s. 82.2. First-tier $2.50 per dollar on up to $20,000 qualified contributions. -/
def partyFirstContributionMatchingTier (law : Applicability)
    (qualifiedContributionCents matchingCents : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedContributionCents ≤ 2000000 ∧ 2 * matchingCents = 5 * qualifiedContributionCents)

/-- E-3.3, s. 82.3. Alternative lists of 1,000, or 500 with qualifying regional distribution. -/
def recentPartyMembershipEligibility (law : Applicability)
    (authorizedSinceLastGeneralElection notEntitledUnder81 requiredListSubmitted : Prop)
    (memberCount regionsWithAtLeast25 : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (authorizedSinceLastGeneralElection ∧ notEntitledUnder81 ∧ requiredListSubmitted ∧ (1000 ≤ memberCount ∨ (500 ≤ memberCount ∧ 10 ≤ regionsWithAtLeast25)))

/-- E-3.3, s. 82.4. $2.50 per dollar up to $800 contributions per year for covered independent. -/
def independentContributionMatching (law : Applicability)
    (qualifiedContributionCents matchingCents : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedContributionCents ≤ 80000 ∧ 2 * matchingCents = 5 * qualifiedContributionCents)

/-- E-3.3, s. 83. Public funding use including loan principal. -/
def publicFundingPermittedUses (law : Applicability)
    (qualifyingOperatingPoliticalOrElectionCosts reimbursesLoanPrincipal : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingOperatingPoliticalOrElectionCosts ∨ reimbursesLoanPrincipal)

/-- E-3.3, s. 84. Authorized payment channel for allowance and matching amounts. -/
def publicFundingPaymentChannel (law : Applicability)
    (chequeToOfficialRepresentative transferToRepresentativesAccount : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (chequeToOfficialRepresentative ∨ transferToRepresentativesAccount)

/-- E-3.3, s. 86. Annual Gazette disclosure of payments by April 1. -/
def publicFundingGazetteReport (law : Applicability)
    (publishedByApril1 inGazette summarizesEachCoveredPayment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (publishedByApril1 ∧ inGazette ∧ summarizesEachCoveredPayment)

/-- E-3.3, s. 87. Contribution eligibility and authorized recipient. -/
def contributionEligibility (law : Applicability)
    (elector authorizedEntity otherDivisionRequirementsMet : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (elector ∧ authorizedEntity ∧ otherDivisionRequirementsMet)

/-- E-3.3, s. 88. Contribution classification subject to enumerated exceptions. -/
def politicalContributionClassification (law : Applicability)
    (moneyOrFreeGoodsOrServicesForPoliticalPurpose toAuthorizedEntity listedException : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (moneyOrFreeGoodsOrServicesForPoliticalPurpose ∧ toAuthorizedEntity ∧ ¬ listedException)

/-- E-3.3, s. 89. Candidate expenditure deemed contribution subject to specified §404 exceptions. -/
def candidateElectionExpenseDeemedContribution (law : Applicability)
    (candidatePaysElectionExpenseDirectlyOrThroughAgent exceptionUnder404 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (candidatePaysElectionExpenseDirectlyOrThroughAgent ∧ ¬ exceptionUnder404)

/-- E-3.3, s. 90. Personal own-property and voluntariness requirements. -/
def ownPropertyVoluntaryContribution (law : Applicability)
    (personalAndOwnProperty voluntary noCompensationOrConsideration noReimbursement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (personalAndOwnProperty ∧ voluntary ∧ noCompensationOrConsideration ∧ noReimbursement)

/-- E-3.3, s. 91. Ordinary annual $100 cap per elector and beneficiary. -/
def ordinaryContributionCap (law : Applicability)
    (ordinaryContributionsCents : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (ordinaryContributionsCents ≤ 10000)

/-- E-3.3, s. 92. Official responsibility and written designation for solicitation by designee. -/
def contributionSolicitationGate (law : Applicability)
    (underOfficialRepresentativesResponsibility authorizedWrittenDesignee : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (underOfficialRepresentativesResponsibility ∧ authorizedWrittenDesignee)

/-- E-3.3, s. 93. Ordinary payment through Chief Electoral Officer and narrow direct-recipient exceptions. -/
def contributionRecipientAllowed (law : Applicability)
    (paidToChiefElectoralOfficer qualifiedRepresentativeOrDesignee : Prop)
    (cashAtMost50OrCitedInKind : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (paidToChiefElectoralOfficer ∨ (qualifiedRepresentativeOrDesignee ∧ cashAtMost50OrCitedInKind))

/-- E-3.3, s. 93.1. Thirty working days to publish classified fields with statutory place substitutions. -/
def contributionPublicationTimeliness (law : Applicability)
    (workingDaysAfterCashing : Nat)
    (qualifyingFieldsAndDomicileSubstitutionAsRequired : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (workingDaysAfterCashing ≤ 30 ∧ qualifyingFieldsAndDomicileSubstitutionAsRequired)

/-- E-3.3, s. 94. Delegate powers limited to statutory sections and division. -/
def electoralDivisionDelegatePowers (law : Applicability)
    (qualifiedDivisionDelegate : Prop)
    (sectionNumber : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedDivisionDelegate ∧ sectionNumber ∈ [92, 93, 102])

/-- E-3.3, s. 95. Monetary contribution over $50 requires permitted instrument or qualifying card process. -/
def largeMonetaryContributionInstrument (law : Applicability)
    (contributionCents : Nat)
    (signedPaymentOrderOnQualifiedQuebecAccount qualifyingCardPayment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (contributionCents > 5000 → signedPaymentOrderOnQualifiedQuebecAccount ∨ qualifyingCardPayment)

/-- E-3.3, s. 95.1. Approved slip and signed declaration for every contribution. -/
def contributionSlipCompleteness (law : Applicability)
    (approvedSlip personalFields amount statedStatutoryDeclarationSigned : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (approvedSlip ∧ personalFields ∧ amount ∧ statedStatutoryDeclarationSigned)

/-- E-3.3, s. 97. Payment order payee and beneficiary. -/
def contributionChequePayee (law : Applicability)
    (payableToChiefElectoralOfficer authorizedBeneficiarySpecified : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (payableToChiefElectoralOfficer ∧ authorizedBeneficiarySpecified)

/-- E-3.3, s. 98. Deemed payment and receipt on cashing. -/
def contributionDeemedPaidOnCashing (law : Applicability)
    (cashed : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (cashed)

/-- E-3.3, s. 98.1. Deemed preceding-year attribution for qualifying early-January contributions. -/
def earlyJanuaryPriorYearAttribution (law : Applicability)
    (daysFollowingDecember31 : Nat)
    (paidToChiefElectoralOfficer contributionSlip chequeDatedBeforeJanuary1 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (0 < daysFollowingDecember31 ∧ daysFollowingDecember31 ≤ 20 ∧ paidToChiefElectoralOfficer ∧ contributionSlip ∧ chequeDatedBeforeJanuary1)

/-- E-3.3, s. 99. Single account for cashed contributions in qualifying Québec branch. -/
def contributionDepositAccount (law : Applicability)
    (singleOfficialRepresentativeAccount qualifyingQuebecBranch : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (singleOfficialRepresentativeAccount ∧ qualifyingQuebecBranch)

/-- E-3.3, s. 100. Return and onward remittance of unlawful contribution. -/
def unlawfulContributionRemittance (law : Applicability)
    (knownContraryContribution remittedToChiefElectoralOfficer paidToFinanceMinister : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (knownContraryContribution ∧ remittedToChiefElectoralOfficer ∧ paidToFinanceMinister)

/-- E-3.3, s. 100.0.1. Chief Electoral Officer may give notice after prescription expired. -/
def expiredPrescriptionNotice (law : Applicability)
    (unlawfulContributionHeld prescriptionExpired writtenNotice : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (unlawfulContributionHeld ∧ prescriptionExpired ∧ writtenNotice)

/-- E-3.3, s. 101. Annual notice of authorized entities and representatives. -/
def annualPublicAuthorizationNotice (law : Applicability)
    (madePublicAnnually requiredAuthorizedEntitiesAndRepresentativeDetails : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (madePublicAnnually ∧ requiredAuthorizedEntitiesAndRepresentativeDetails)

/-- E-3.3, s. 102. Covered expense may be incurred only by representative or written designee. -/
def expenseIncurringAuthority (law : Applicability)
    (officialRepresentative writtenDesignee : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (officialRepresentative ∨ writtenDesignee)

/-- E-3.3, s. 103. Pay uncontested accounts and invoices within six months. -/
def uncontestedInvoiceDeadline (law : Applicability)
    (qualifyingRepresentativeOrDesignee contested : Prop)
    (monthsAfterReceipt : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingRepresentativeOrDesignee ∧ ¬ contested ∧ monthsAfterReceipt ≤ 6)

/-- E-3.3, s. 104. Representative may contract loans. -/
def authorizedEntityBorrowing (law : Applicability)
    (officialRepresentativeOfAuthorizedEntity : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (officialRepresentativeOfAuthorizedEntity)

/-- E-3.3, s. 104.1. Loan from elector by qualifying signed payment order. -/
def electorLoanInstrument (law : Applicability)
    (loanFromElector signedOrderOnOwnQualifiedQuebecAccount : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (loanFromElector → signedOrderOnOwnQualifiedQuebecAccount)

/-- E-3.3, s. 105. Writing for loans and prescribed elector surety particulars. -/
def loanAndSuretyDocumentation (law : Applicability)
    (qualifyingWrittenLoanTerms electorSurety : Prop)
    (qualifiedSuretyDeed : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingWrittenLoanTerms ∧ (electorSurety → qualifiedSuretyDeed))

/-- E-3.3, s. 105.1. Cumulative $25,000 per elector across authorized entities. -/
def electorLoanAndSuretyCeiling (law : Applicability)
    (principalCents suretyCents : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (principalCents + suretyCents ≤ 2500000)

/-- E-3.3, s. 106. Annual interest payment and onward remittance if lender cannot be found. -/
def annualLoanInterestDuty (law : Applicability)
    (interestPaidAtLeastAnnually : Prop)
    (lenderUnlocatable : Bool)
    (remittedViaChiefElectoralOfficer : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (if lenderUnlocatable then remittedViaChiefElectoralOfficer else interestPaidAtLeastAnnually)

/-- E-3.3, s. 107. Appointment and professional status requirements. -/
def partyAuditorAppointment (law : Applicability)
    (appointedByRepresentative writtenLeaderApproval qualifyingCpaPublicAccountancyPermit : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (appointedByRepresentative ∧ writtenLeaderApproval ∧ qualifyingCpaPublicAccountancyPermit)

/-- E-3.3, s. 108. Named offices/statuses and related persons barred. -/
def partyAuditorIneligibility (law : Applicability)
    (listedDisqualifiedOfficeOrStatus coveredPartnerOrStaff : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (listedDisqualifiedOfficeOrStatus ∨ coveredPartnerOrStaff)

/-- E-3.3, s. 109. Replacement after vacancy with written leader approval. -/
def replacementPartyAuditor (law : Applicability)
    (auditorCeasedHoldingOffice replacementByRepresentative writtenApproval : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (auditorCeasedHoldingOffice ∧ replacementByRepresentative ∧ writtenApproval)

/-- E-3.3, s. 110. Examination and reporting under Chief Electoral Officer directive. -/
def partyAuditorReport (law : Applicability)
    (examinedSection113Report auditReportFollowsDirective : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (examinedSection113Report ∧ auditReportFollowsDirective)

/-- E-3.3, s. 111. Access to books, accounts and financial documents. -/
def partyAuditorFinancialAccess (law : Applicability)
    (partyAuditor documentPertainsToPartyFinance : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (partyAuditor ∧ documentPertainsToPartyFinance)

/-- E-3.3, s. 112. Half qualifying cost, capped by verified adjusted amount, in exact cents. -/
def ordinaryAuditReimbursement (law : Applicability)
    (eligibleCombinedCostCents verifiedIndexedCapCents reimbursementCents : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (reimbursementCents ≤ verifiedIndexedCapCents ∧ (2 * reimbursementCents = eligibleCombinedCostCents ∨ (reimbursementCents = verifiedIndexedCapCents ∧ eligibleCombinedCostCents ≥ 2 * verifiedIndexedCapCents)))

/-- E-3.3, s. 112.1. Authorized entity supplies requested information within 30 days. -/
def financialInformationRequestDeadline (law : Applicability)
    (chiefElectoralOfficerRequestedRequiredInformation supplied : Prop)
    (daysAfterRequest : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (chiefElectoralOfficerRequestedRequiredInformation ∧ supplied ∧ daysAfterRequest ≤ 30)

/-- E-3.3, s. 113. Annual party filing with classified statements and accounting standards. -/
def partyAnnualFinancialReport (law : Applicability)
    (filedByApril30 prescribedForm precedingFiscalYear : Prop)
    (requiredStatementsAndAccountingStandards : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (filedByApril30 ∧ prescribedForm ∧ precedingFiscalYear ∧ requiredStatementsAndAccountingStandards)

/-- E-3.3, s. 114. General amounts and classified specific receipts or expenses. -/
def incomeStatementClassifiedContent (law : Applicability)
    (generalRevenueAndTotalExpenditures requiredSubtotalsAndEventDetails : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (generalRevenueAndTotalExpenditures ∧ requiredSubtotalsAndEventDetails)

/-- E-3.3, s. 115. Selected report fields with remainder classified. -/
def financialReportClassifiedContent (law : Applicability)
    (institutionAndAccountDetails inKindValues contributorRecords otherClassifiedRequiredDetails : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (institutionAndAccountDetails ∧ inKindValues ∧ contributorRecords ∧ otherClassifiedRequiredDetails)

/-- E-3.3, s. 115.1. Party leader signature and accompanying declaration. -/
def partyLeaderFinancialReportDeclaration (law : Applicability)
    (signedByPartyLeader requiredPrescribedDeclarationAttached : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (signedByPartyLeader ∧ requiredPrescribedDeclarationAttached)

/-- E-3.3, s. 116. Ordinary annual report deemed filed only with auditor report. -/
def financialReportAuditAttachment (law : Applicability)
    (annualReport : Prop)
    (auditorReportAttached : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (annualReport → auditorReportAttached)

/-- E-3.3, s. 116.1. Annual report includes list of §92 designation records. -/
def annualReportSolicitorList (law : Applicability)
    (prescribedListOfDesignationsDuringFiscalYearAttached : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (prescribedListOfDesignationsDuringFiscalYearAttached)

/-- E-3.3, s. 117. April 1 report for authorized authority or independent Member. -/
def partyAuthorityOrMemberReport (law : Applicability)
    (filedByApril1 precedingFiscalYear qualifyingOfficialRepresentative requiredFinancialReportContents : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (filedByApril1 ∧ precedingFiscalYear ∧ qualifyingOfficialRepresentative ∧ requiredFinancialReportContents)

/-- E-3.3, s. 118. Seven-year voucher retention and on-request release. -/
def voucherRetention (law : Applicability)
    (coveredOfficialRepresentative retainedSufficientVouchersSevenYears remittedOnRequest : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredOfficialRepresentative ∧ retainedSufficientVouchersSevenYears ∧ remittedOnRequest)

/-- E-3.3, s. 119. Deadline deferred 60 days in election period. -/
def reportElectionPeriodExtension (law : Applicability)
    (deadlineUnder113Or117WithinElectionPeriod : Prop)
    (daysDeferred : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (deadlineUnder113Or117WithinElectionPeriod ∧ daysDeferred = 60)

/-- E-3.3, s. 120. Later of original deadline plus 120 and polling date plus 135. -/
def reportDuringExpenseFilingExtension (law : Applicability)
    (deadlineUnder113Or117DuringExpenseReturnPeriod : Prop)
    (deadlinePlus120 pollPlus135 extendedDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (deadlineUnder113Or117DuringExpenseReturnPeriod ∧ extendedDate = max deadlinePlus120 pollPlus135)

/-- E-3.3, s. 120.1. Deferral when expense return overlaps financial report period. -/
def expenseReturnOverlapExtension (law : Applicability)
    (deadlineUnder432Or434DuringFinancialFilingWindow : Prop)
    (section113Window : Bool)
    (daysDeferred : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (deadlineUnder432Or434DuringFinancialFilingWindow ∧ daysDeferred = (if section113Window then 60 else 30))

/-- E-3.3, s. 121. Adapted election deadline extensions apply in relevant divisions outside general election. -/
def byElectionExtensionScope (law : Applicability)
    (notGeneralElection relevantDivisionAuthorityOrIndependentMember : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (notGeneralElection ∧ relevantDivisionAuthorityOrIndependentMember)

/-- E-3.3, s. 122. Financial report for unelected independent within 120 days. -/
def unelectedIndependentReportDeadline (law : Applicability)
    (authorizedUnelectedIndependent representativeFiledRequiredContents : Prop)
    (daysAfterPoll : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (authorizedUnelectedIndependent ∧ representativeFiledRequiredContents ∧ daysAfterPoll ≤ 120)

/-- E-3.3, s. 123. Continuing reporting through authorization years when debt or property persists. -/
def subsequentIndependentReportDuty (law : Applicability)
    (unelectedIndependentAfterBothReturns residualExpenseDebtOrElectionProperty filedEachRequiredYearByApril1 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (unelectedIndependentAfterBothReturns ∧ residualExpenseDebtOrElectionProperty ∧ filedEachRequiredYearByApril1)

/-- E-3.3, s. 124. Remittance of remaining funds on statutory December 31 date. -/
def independentResidualRemittance (law : Applicability)
    (unelectedIndependent residualFundsAtDecember31OfFollowingYear remittedViaChiefElectoralOfficerToMinister : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (unelectedIndependent ∧ residualFundsAtDecember31OfFollowingYear ∧ remittedViaChiefElectoralOfficerToMinister)

/-- E-3.3, s. 125. Disqualification for next general election and any by-election. -/
def independentDisqualificationForUnpaidDebt (law : Applicability)
    (unelectedIndependent unpaidElectionDebtAtDecember31OfFollowingYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (unelectedIndependent ∧ unpaidElectionDebtAtDecember31OfFollowingYear)

/-- E-3.3, s. 126. Default public status and classified privacy exceptions. -/
def reportInformationPublic (law : Applicability)
    (informationInPrescribedTitleDocument listedDisclosureException : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (informationInPrescribedTitleDocument ∧ ¬ listedDisclosureException)

/-- E-3.3, s. 127. Loss of Assembly participation after ten days until report filed. -/
def lateReportAssemblyDisqualification (law : Applicability)
    (coveredMember reportOverdueAndNotFiled : Prop)
    (daysAfterDeadline : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredMember ∧ reportOverdueAndNotFiled ∧ 10 ≤ daysAfterDeadline)

/-- E-3.3, s. 127.1. Leadership race declaration by qualifying person including key dates and spending ceiling. -/
def leadershipCampaignDeclaration (law : Applicability)
    (authorizedPartyCallsLeadershipCampaign qualifiedDeclarant filedRequiredLeadershipFields : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (authorizedPartyCallsLeadershipCampaign ∧ qualifiedDeclarant ∧ filedRequiredLeadershipFields)

end QuebecLaw.ProvincialElections.Provisions161To240
