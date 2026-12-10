namespace QuebecLaw.HistoricalMunicipalElections.Provisions097To144

/-- Verify the applicable historical version and any transition before applying the archived text. -/
structure Applicability where
  verifiedHistoricalApplicability : Prop

/-- E-2.1, s. 50. Prompt supply of information for updating §49 registers. -/
def authorizationRegisterUpdateDuty (law : Applicability)
    (authorizedPartyOrIndependent : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (authorizedPartyOrIndependent)

/-- E-2.1, s. 51. Mandatory withdrawal upon written request of leader or authorized independent candidate. -/
def requestedAuthorizationWithdrawal (law : Applicability)
    (authorizedParty : Bool)
    (partyLeaderWrittenRequest independentCandidateWrittenRequest : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (if authorizedParty then partyLeaderWrittenRequest else independentCandidateWrittenRequest)

/-- E-2.1, s. 52. Party authorization null where candidate count is below one third of councillor offices. -/
def partyAuthorizationAutomaticallyNull (law : Applicability)
    (partyUnder43c : Prop)
    (candidates councillorOffices : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (partyUnder43c ∧ 0 < councillorOffices ∧ 3 * candidates < councillorOffices)

/-- E-2.1, s. 53. Withdrawal for missing updates or named contribution and reporting breaches. -/
def authorizationWithdrawalForNoncompliance (law : Applicability)
    (authorizedPartyOrIndependent missingUpdateInformation subdivision6Breach representativeSubdivision7Breach : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (authorizedPartyOrIndependent ∧ (missingUpdateInformation ∨ subdivision6Breach ∨ representativeSubdivision7Breach))

/-- E-2.1, s. 54. Mandatory authorization withdrawal on candidate withdrawal or death. -/
def candidateWithdrawalOrDeath (law : Applicability)
    (authorizedCandidate withdrewOrDied : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (authorizedCandidate ∧ withdrewOrDied)

/-- E-2.1, s. 55. Reasons and hearing opportunity before refusal or withdrawal. -/
def adverseAuthorizationDueProcess (law : Applicability)
    (refusalOrWithdrawalProposed : Prop)
    (reasonsGiven opportunityToBeHeard : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (refusalOrWithdrawalProposed → reasonsGiven ∧ opportunityToBeHeard)

/-- E-2.1, s. 56. Municipal newspaper notice with representative and applicable delegate names. -/
def authorizationDecisionPublication (law : Applicability)
    (coveredGrantRefusalOrWithdrawal municipalNewspaperNotice namesRepresentativeAndDelegatesAsApplicable : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (coveredGrantRefusalOrWithdrawal ∧ municipalNewspaperNotice ∧ namesRepresentativeAndDelegatesAsApplicable)

/-- E-2.1, s. 57. Remaining funds remitted on loss of authorization, then net balance paid to treasurer. -/
def balanceAfterAuthorityEnds (law : Applicability)
    (ceasedToBeAuthorized holderRemittedWithoutDelay directorPaidDebtsAndRemittedBalanceToTreasurer : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (ceasedToBeAuthorized ∧ holderRemittedWithoutDelay ∧ directorPaidDebtsAndRemittedBalanceToTreasurer)

/-- E-2.1, s. 58. Municipal elector and authorized local recipient conditions. -/
def personMayContribute (law : Applicability)
    (municipalElector authorizedLocalRecipient otherwiseConforms : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (municipalElector ∧ authorizedLocalRecipient ∧ otherwiseConforms)

/-- E-2.1, s. 58.1. Candidate outlays through official agent deemed contributions, subject to exceptions. -/
def candidateExpensePaymentDeemedContribution (law : Applicability)
    (candidatePaidThroughOfficialAgentForElectionExpense appliesNamedExpenseException : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (candidatePaidThroughOfficialAgentForElectionExpense ∧ ¬ appliesNamedExpenseException)

/-- E-2.1, s. 59. Personal contribution from elector's own property. -/
def contributionFromOwnProperty (law : Applicability)
    (madeByElectorPersonally fromElectorsOwnProperty : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (madeByElectorPersonally ∧ fromElectorsOwnProperty)

/-- E-2.1, s. 60. Aggregate same-elector calendar-year cap of $750. -/
def annualContributionCeiling (law : Applicability)
    (annualAggregateCents : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (annualAggregateCents ≤ 75000)

/-- E-2.1, s. 62. Solicitation under official representative and written designation. -/
def contributionSolicitationAuthorization (law : Applicability)
    (underOfficialRepresentativeResponsibility designatedInWriting : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (underOfficialRepresentativeResponsibility ∧ designatedInWriting)

/-- E-2.1, s. 63. Contribution goes to authorized recipient's official representative or qualifying designee. -/
def contributionRecipientAuthorized (law : Applicability)
    (representativeOfIntendedAuthorizedPartyOrCandidate writtenDesigneeUnder62 : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (representativeOfIntendedAuthorizedPartyOrCandidate ∨ writtenDesigneeUnder62)

/-- E-2.1, s. 64. Enumerates district delegate powers. -/
def districtDelegatedPowers (law : Applicability)
    (appointedForDistrict : Prop)
    (sectionNumber : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (appointedForDistrict ∧ sectionNumber ∈ [62, 63, 66, 73])

/-- E-2.1, s. 65. Over $100 requires qualifying payment order drawn on elector's account. -/
def monetaryContributionInstrumentRule (law : Applicability)
    (contributionCents : Nat)
    (signedChequeOrOrderOnQualifiedOwnAccount : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (contributionCents > 10000 → signedChequeOrOrderOnQualifiedOwnAccount)

/-- E-2.1, s. 66. Each contribution obtains receipt from representative or designee. -/
def contributionReceiptDuty (law : Applicability)
    (qualifyingRepresentativeOrDesignee receiptIssuedToContributor : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (qualifyingRepresentativeOrDesignee ∧ receiptIssuedToContributor)

/-- E-2.1, s. 67. Authorized party or independent named as payee. -/
def contributionPayee (law : Applicability)
    (orderPayableToAuthorizedPartyOrIndependent : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (orderPayableToAuthorizedPartyOrIndependent)

/-- E-2.1, s. 68. Receipt deemed on cashing for intended recipient. -/
def contributionDeemedReceived (law : Applicability)
    (contributionCashed : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (contributionCashed)

/-- E-2.1, s. 69. Money deposited at qualifying institution selected by recipient. -/
def contributionDepositLocation (law : Applicability)
    (qualifyingFinancialInstitution chosenByAuthorizedRecipient : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (qualifyingFinancialInstitution ∧ chosenByAuthorizedRecipient)

/-- E-2.1, s. 70. Known illegal contribution returned, or remitted to municipal funds through director if contributor unknown. -/
def illegalContributionDisposition (law : Applicability)
    (contraventionKnown : Prop)
    (contributorKnown : Bool)
    (returnedToContributor remittedViaDirectorToMunicipalFunds : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (contraventionKnown ∧ (if contributorKnown then returnedToContributor else remittedViaDirectorToMunicipalFunds))

/-- E-2.1, s. 71. Free media permitted on equitable terms to all applicable recipients. -/
def equitableFreeMedia (law : Applicability)
    (offeredByCoveredPublisherOrBroadcaster free qualitativeAndQuantitativeEquityToAllCoveredRecipients : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (offeredByCoveredPublisherOrBroadcaster ∧ free ∧ qualitativeAndQuantitativeEquityToAllCoveredRecipients)

/-- E-2.1, s. 72. Definition of elector for contribution rules. -/
def contributionSubdivisionElector (law : Applicability)
    (naturalPerson entitledToMunicipalElectoralListUnderGoverningAct : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (naturalPerson ∧ entitledToMunicipalElectoralListUnderGoverningAct)

/-- E-2.1, s. 73. Expense made under representative authority by written designee. -/
def partyExpenseAuthorization (law : Applicability)
    (underOfficialRepresentativeAuthority writtenDesignation : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (underOfficialRepresentativeAuthority ∧ writtenDesignation)

/-- E-2.1, s. 74. Appointment of eligible auditor and notification within 30 days. -/
def partyAuditorAppointment (law : Applicability)
    (leaderAuthorizedInWriting qualifiedPublicAccountantInQuebec : Prop)
    (treasurerNotified : Prop)
    (daysSincePartyAuthorization : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (leaderAuthorizedInWriting ∧ qualifiedPublicAccountantInQuebec ∧ treasurerNotified ∧ daysSincePartyAuthorization ≤ 30)

/-- E-2.1, s. 75. Disqualification extends to named persons and professional associates. -/
def partyAuditorDisqualified (law : Applicability)
    (personInListedClass partnerOrStaffMemberOfListedPerson : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (personInListedClass ∨ partnerOrStaffMemberOfListedPerson)

/-- E-2.1, s. 76. Replacement with written authorization and immediate treasurer notice. -/
def vacantAuditorReplacement (law : Applicability)
    (auditorCeasedToHoldOffice replacementWith74Authorization treasurerNotifiedImmediately : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (auditorCeasedToHoldOffice ∧ replacementWith74Authorization ∧ treasurerNotifiedImmediately)

/-- E-2.1, s. 77. Certification after checks of truthfulness, access and proper accounting. -/
def auditCertificationGate (law : Applicability)
    (comparedToVouchersAndBankDeposits returnsTruthful informationAndExplanationsReceived accountingCompliant : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (comparedToVouchersAndBankDeposits ∧ returnsTruthful ∧ informationAndExplanationsReceived ∧ accountingCompliant)

/-- E-2.1, s. 78. Access to party financial records. -/
def partyAuditorFinancialAccess (law : Applicability)
    (isPartyAuditor relevantBooksAccountsOrDocuments : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (isPartyAuditor ∧ relevantBooksAccountsOrDocuments)

/-- E-2.1, s. 79. Municipal reimbursement capped at $1,000. -/
def auditExpenseReimbursementAmount (law : Applicability)
    (authorizedParty : Prop)
    (eligibleAuditExpenseCents reimbursementCents : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (authorizedParty ∧ reimbursementCents = min eligibleAuditExpenseCents 100000)

/-- E-2.1, s. 80. April 1 annual report duty with three core statements. -/
def partyAnnualReturnDuty (law : Applicability)
    (representativeFiledWithTreasurerByApril1 precedingFinancialPeriod requiredStatementsAndAccounting : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (representativeFiledWithTreasurerByApril1 ∧ precedingFinancialPeriod ∧ requiredStatementsAndAccounting)

/-- E-2.1, s. 80.1. General income and expenses plus special event, contribution and fee categories. -/
def incomeAndExpenseStatementContent (law : Applicability)
    (generalIncomeAndTotalExpenses listedIncomeCategoriesAndRequiredEventDetails : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (generalIncomeAndTotalExpenses ∧ listedIncomeCategoriesAndRequiredEventDetails)

/-- E-2.1, s. 80.2. Additional account, contribution, surety, transfer, loan and receipt requirements. -/
def returnDetailAndRetention (law : Applicability)
    (financialAccountAndInKindDetails electorAndSuretyDetails transferAndLoanDetails receiptsRetainedTwoYearsAndProvidedOnRequest : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (financialAccountAndInKindDetails ∧ electorAndSuretyDetails ∧ transferAndLoanDetails ∧ receiptsRetainedTwoYearsAndProvidedOnRequest)

/-- E-2.1, s. 81. Financial period aligns with calendar year. -/
def financialPeriodIsCalendarYear (law : Applicability)
    (accountingPeriodMatchesCalendarYear : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (accountingPeriodMatchesCalendarYear)

/-- E-2.1, s. 82. Certificate is necessary for deemed filing. -/
def partyReturnDeemedSubmitted (law : Applicability)
    (financialReturnAccompaniedBySection77Certificate : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (financialReturnAccompaniedBySection77Certificate)

/-- E-2.1, s. 83. Ninety-day extension where regular deadline falls during election period. -/
def returnDeadlineDuringElection (law : Applicability)
    (originalDeadlineDuringGeneralElectionPeriod : Prop)
    (extendedDaysAfterGeneralElection : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (originalDeadlineDuringGeneralElectionPeriod ∧ extendedDaysAfterGeneralElection = 90)

/-- E-2.1, s. 84. One-hundred-twenty-day extension where regular deadline comes within ninety days after election. -/
def returnDeadlineSoonAfterElection (law : Applicability)
    (originalDeadlineWithin90DaysFollowingElection : Prop)
    (extendedDaysAfterElection : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (originalDeadlineWithin90DaysFollowingElection ∧ extendedDaysAfterElection = 120)

/-- E-2.1, s. 85. Independent candidate’s report and receipts within ninety days. -/
def independentCandidateReturn (law : Applicability)
    (filedByOfficialRepresentativeToTreasurer requiredIncomeAndExpenseInformation copiesOfContributionReceipts : Prop)
    (daysAfterPoll : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (filedByOfficialRepresentativeToTreasurer ∧ requiredIncomeAndExpenseInformation ∧ copiesOfContributionReceipts ∧ daysAfterPoll ≤ 90)

/-- E-2.1, s. 85.1. Year-end follow-up return triggered by later contributions or remaining fund property. -/
def independentFollowUpReturn (law : Applicability)
    (postPollContributionsSolicitedAndCollected residualFundAfterExpenseReturn : Prop)
    (periodEndsDecember31 filedByFollowingApril1 sameSection85Materials : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ ((postPollContributionsSolicitedAndCollected ∨ residualFundAfterExpenseReturn) ∧ periodEndsDecember31 ∧ filedByFollowingApril1 ∧ sameSection85Materials)

/-- E-2.1, s. 86. Inspection availability required no later than fourteen days, with receipts below $100 excluded. -/
def financialReportPublicInspection (law : Applicability)
    (coveredDocument notReceiptForContributionBelow100 : Prop)
    (daysSinceReceipt : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (coveredDocument ∧ notReceiptForContributionBelow100 ∧ 14 ≤ daysSinceReceipt)

/-- E-2.1, s. 87. Annual activity report to council by September 30. -/
def treasurerActivityReport (law : Applicability)
    (tabledBySeptember30 precedingFiscalYear underAct : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (tabledBySeptember30 ∧ precedingFiscalYear ∧ underAct)

/-- E-2.1, s. 88. Council disability ten days after deadline until filing for qualifying person. -/
def lateReturnCouncilDisqualification (law : Applicability)
    (personSelectedUnderStatutoryPriorityOrElectedIndependent filingOverdueAndOutstanding : Prop)
    (elapsedDaysAfterPrescribedTime : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (personSelectedUnderStatutoryPriorityOrElectedIndependent ∧ filingOverdueAndOutstanding ∧ 10 ≤ elapsedDaysAfterPrescribedTime)

/-- E-2.1, s. 89. Fine of $500 per day for sitting/voting in breach of §88. -/
def unlawfulCouncilSittingFine (law : Applicability)
    (satOrVotedContraryTo88 : Prop)
    (violationDays fineCents : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (satOrVotedContraryTo88 ∧ 0 < violationDays ∧ fineCents = 50000 * violationDays)

/-- E-2.1, s. 90. General offence and fine subject to §89. -/
def generalSubdivisionOffenceFine (law : Applicability)
    (contraventionOrPermittingToleratingParticipation appliesSection89 : Prop)
    (fineCents : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (contraventionOrPermittingToleratingParticipation ∧ ¬ appliesSection89 ∧ 10000 ≤ fineCents ∧ fineCents ≤ 100000)

/-- E-2.1, s. 91. Fine bands for contraventions of explicitly listed bare sections. -/
def specifiedFinanceOffenceFine (law : Applicability)
    (sectionNumber fineCents : Nat)
    (elector : Bool) : Prop :=
  law.verifiedHistoricalApplicability ∧ (((sectionNumber = 48 ∨ (57 ≤ sectionNumber ∧ sectionNumber ≤ 63) ∨ (65 ≤ sectionNumber ∧ sectionNumber ≤ 67) ∨ (69 ≤ sectionNumber ∧ sectionNumber ≤ 71) ∨ sectionNumber = 73) ∧ (if elector then 10000 else 100000) ≤ fineCents ∧ fineCents ≤ 2500000) ∨ (sectionNumber ∈ [36, 37, 50] ∧ 10000 ≤ fineCents ∧ fineCents ≤ 100000))

/-- E-2.1, s. 92. Proceedings by director general or authorized person. -/
def financeProceedingAuthority (law : Applicability)
    (coveredDivisionOrGuidelineContravention directorGeneralOrGeneralOrSpecialDesignee : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (coveredDivisionOrGuidelineContravention ∧ directorGeneralOrGeneralOrSpecialDesignee)

end QuebecLaw.HistoricalMunicipalElections.Provisions097To144
