namespace QuebecLaw.HistoricalPoliticalFinancing.Provisions050To098

/-- Verify the applicable historical version and any transition before applying the archived text. -/
structure Applicability where
  verifiedHistoricalApplicability : Prop

/-- F-2, s. 45. Authorized independent candidates may collect before polling day and after it only to pay covered debts. -/
def independentContributionCollection (law : Applicability)
    (authorizedIndependentCandidate : Prop)
    (beforePollingDay : Prop)
    (afterPollingDay : Prop)
    (payingLawfullyIncurredElectionExpenseDebts : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (authorizedIndependentCandidate ∧ (beforePollingDay ∨ (afterPollingDay ∧ payingLawfullyIncurredElectionExpenseDebts)))

/-- F-2, s. 46. Director must maintain registers with the three referenced sources of particulars. -/
def authorizationRegistersDuty (law : Applicability)
    (authorizedPartiesAssociationsAndCandidatesRecorded : Prop)
    (informationUnder40_43_44Included : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (authorizedPartiesAssociationsAndCandidatesRecorded ∧ informationUnder40_43_44Included)

/-- F-2, s. 47. Prompt supply of information for updating §46 registers. -/
def authorizationRegisterUpdates (law : Applicability)
    (coveredEntity : Prop)
    (requiredRegisterUpdateInformationFurnishedWithoutDelay : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (coveredEntity → requiredRegisterUpdateInformationFurnishedWithoutDelay)

/-- F-2, s. 48. Mandatory withdrawal on proper written request. -/
def withdrawalOnWrittenRequest (law : Applicability)
    (authorizedPartyOrAssociation : Prop)
    (writtenRequestOfLeader : Prop)
    (authorizedIndependentCandidate : Prop)
    (candidateWrittenRequest : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ ((authorizedPartyOrAssociation ∧ writtenRequestOfLeader) ∨ (authorizedIndependentCandidate ∧ candidateWrittenRequest))

/-- F-2, s. 49. Mandatory withdrawal when a §39(d) party is below ten candidate divisions. -/
def withdrawalForTooFewOfficialCandidates (law : Applicability)
    (partyUnder39d : Prop)
    (divisionsWithOfficialCandidates : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (partyUnder39d ∧ divisionsWithOfficialCandidates < 10)

/-- F-2, s. 50. Withdrawal required on three grounds. -/
def withdrawalForNoncompliance (law : Applicability)
    (coveredAuthorizedEntity : Prop)
    (missingRegisterUpdates : Prop)
    (divisionIXNoncompliance : Prop)
    (representativeDivisionXNoncompliance : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (coveredAuthorizedEntity ∧ (missingRegisterUpdates ∨ divisionIXNoncompliance ∨ representativeDivisionXNoncompliance))

/-- F-2, s. 51. Mandatory withdrawal on rejected nomination, withdrawal or death. -/
def candidateAuthorizationWithdrawal (law : Applicability)
    (candidateAuthorization : Prop)
    (nominationRejected : Prop)
    (candidateWithdrawsOrDies : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (candidateAuthorization ∧ (nominationRejected ∨ candidateWithdrawsOrDies))

/-- F-2, s. 52. Reasons and hearing opportunity for refusal or withdrawal. -/
def adverseAuthorizationDueProcess (law : Applicability)
    (refusalOrWithdrawalProposed : Prop)
    (reasonsGiven : Prop)
    (opportunityToBeHeard : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (refusalOrWithdrawalProposed → reasonsGiven ∧ opportunityToBeHeard)

/-- F-2, s. 53. Dual Gazette/newspaper notice for grants and withdrawals with representative details. -/
def authorizationDecisionNotice (law : Applicability)
    (authorizationGrantedOrWithdrawn : Prop)
    (gazetteNotice : Prop)
    (qualifyingNewspaperNotice : Prop)
    (representativeAndDelegatesNamedAsApplicable : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (authorizationGrantedOrWithdrawn ∧ gazetteNotice ∧ qualifyingNewspaperNotice ∧ representativeAndDelegatesNamedAsApplicable)

/-- F-2, s. 54. Prompt return of residual funds and onward payment after debts. -/
def remainingFundsOnWithdrawal (law : Applicability)
    (ceasedAuthorization : Prop)
    (holderPromptlyRemitsToDirector : Prop)
    (debtsPaidAndBalanceRemittedToFinanceMinister : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (ceasedAuthorization ∧ holderPromptlyRemitsToDirector ∧ debtsPaidAndBalanceRemittedToFinanceMinister)

/-- F-2, s. 55. Annual allowance only for represented authorized parties. -/
def annualAllowanceEligibility (law : Applicability)
    (authorizedPoliticalParty : Prop)
    (representedInNationalAssembly : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (authorizedPoliticalParty ∧ representedInNationalAssembly)

/-- F-2, s. 56. Exact allowance proportion at 25 cents per elector at last annual enumeration. -/
def annualAllowanceExactProportion (law : Applicability)
    (electors partyValidVotes totalValidVotes allowanceCents : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (0 < totalValidVotes ∧ partyValidVotes ≤ totalValidVotes ∧ allowanceCents * totalValidVotes = 25 * electors * partyValidVotes)

/-- F-2, s. 57. One twelfth of allowance paid each month. -/
def monthlyAllowanceExactProportion (law : Applicability)
    (monthlyCents annualCents : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (12 * monthlyCents = annualCents)

/-- F-2, s. 58. Allowance covers qualifying paid and incurred costs only. -/
def allowanceQualifyingCost (law : Applicability)
    (coveredAdministrationProgramOrMemberActivities : Prop)
    (costActuallyIncurred : Prop)
    (costActuallyPaid : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (coveredAdministrationProgramOrMemberActivities ∧ costActuallyIncurred ∧ costActuallyPaid)

/-- F-2, s. 59. Cheque after required demand, statement and vouchers, with vouchers returned. -/
def allowanceChequeProcedure (law : Applicability)
    (chequeToOfficialRepresentative : Prop)
    (paymentDemandAndPrescribedStatement : Prop)
    (vouchersOrCertifiedCopiesProducedAndReturned : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (chequeToOfficialRepresentative ∧ paymentDemandAndPrescribedStatement ∧ vouchersOrCertifiedCopiesProducedAndReturned)

/-- F-2, s. 60. Finance Minister pays certified amount to named representative. -/
def certifiedAllowancePayment (law : Applicability)
    (signedCertificateReceived : Prop)
    (ministerPaysNamedRepresentativeIndicatedAmount : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (signedCertificateReceived ∧ ministerPaysNamedRepresentativeIndicatedAmount)

/-- F-2, s. 61. Signed payment summary in Gazette within thirty days. -/
def allowancePublicationDeadline (law : Applicability)
    (signedSummaryOfCoveredPaymentsInGazette : Prop)
    (daysSincePayment : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (signedSummaryOfCoveredPaymentsInGazette ∧ daysSincePayment ≤ 30)

/-- F-2, s. 62. Elector, qualifying beneficiary and conformity with financing division. -/
def contributionEligibility (law : Applicability)
    (elector : Prop)
    (authorizedRecipient : Prop)
    (divisionRequirementsMet : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (elector ∧ authorizedRecipient ∧ divisionRequirementsMet)

/-- F-2, s. 62.1. Personal outlay through official agent deemed contribution except identified expenses. -/
def candidateExpenseDeemedContribution (law : Applicability)
    (candidateOutlayThroughOfficialAgentForElectionExpense : Prop)
    (namedExpenseException : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (candidateOutlayThroughOfficialAgentForElectionExpense ∧ ¬ namedExpenseException)

/-- F-2, s. 63. Elector personally contributes own property. -/
def contributionOwnProperty (law : Applicability)
    (madeByElectorPersonally : Prop)
    (outOfOwnProperty : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (madeByElectorPersonally ∧ outOfOwnProperty)

/-- F-2, s. 64. $3,000 annual aggregate per elector across recipients. -/
def annualContributionCeiling (law : Applicability)
    (annualAggregateCents : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (annualAggregateCents ≤ 300000)

/-- F-2, s. 66. Solicitation under official responsibility and written designation. -/
def contributionSolicitationAuthority (law : Applicability)
    (underOfficialRepresentativeResponsibility : Prop)
    (designatedInWritingByRepresentative : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (underOfficialRepresentativeResponsibility ∧ designatedInWritingByRepresentative)

/-- F-2, s. 67. Contribution to official representative or authorized written designee. -/
def directContributionRecipient (law : Applicability)
    (officialRepresentativeOfIntendedEntity : Prop)
    (writtenDesigneeUnder66 : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (officialRepresentativeOfIntendedEntity ∨ writtenDesigneeUnder66)

/-- F-2, s. 68. Named section powers in appointment division. -/
def districtDelegatePower (law : Applicability)
    (delegateAppointedForDivision : Prop)
    (sectionNumber : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (delegateAppointedForDivision ∧ sectionNumber ∈ [66, 67, 70, 76])

/-- F-2, s. 69. More than $100 requires qualifying signed cheque or order. -/
def monetaryContributionPaymentInstrument (law : Applicability)
    (amountCents : Nat)
    (signedChequeOrOrderOnOwnQualifyingAccount : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (amountCents > 10000 → signedChequeOrOrderOnOwnQualifyingAccount)

/-- F-2, s. 70. Receipt for each contribution. -/
def contributionReceiptDuty (law : Applicability)
    (representativeOrSection66Designee : Prop)
    (receiptIssuedToContributor : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (representativeOrSection66Designee ∧ receiptIssuedToContributor)

/-- F-2, s. 71. Authorized beneficiary is payee. -/
def contributionInstrumentPayee (law : Applicability)
    (payableToAuthorizedPartyAssociationOrIndependent : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (payableToAuthorizedPartyAssociationOrIndependent)

/-- F-2, s. 72. Deemed receipt on cashing. -/
def contributionReceiptOnCashing (law : Applicability)
    (contributionCashed : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (contributionCashed)

/-- F-2, s. 73. Deposit at eligible financial institution selected by authorized recipient. -/
def contributionDeposit (law : Applicability)
    (qualifyingInstitution : Prop)
    (chosenByAuthorizedRecipient : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (qualifyingInstitution ∧ chosenByAuthorizedRecipient)

/-- F-2, s. 74. Known contributor receives return, otherwise funds go to Finance Minister through director. -/
def unlawfulContributionDisposition (law : Applicability)
    (contraventionKnown : Prop)
    (contributorIdentified : Bool)
    (returnedToContributor : Prop)
    (remittedViaDirectorToFinanceMinister : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (contraventionKnown ∧ (if contributorIdentified then returnedToContributor else remittedViaDirectorToFinanceMinister))

/-- F-2, s. 75. Free media outside election period offered equitably to represented and at-least-three-percent parties. -/
def equitableMediaOutsideElection (law : Applicability)
    (outsideElectionPeriod : Prop)
    (qualifyingMediaOfferedFree : Prop)
    (equityForAllAssemblyRepresentedAndThreePercentParties : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (outsideElectionPeriod ∧ qualifyingMediaOfferedFree ∧ equityForAllAssemblyRepresentedAndThreePercentParties)

/-- F-2, s. 76. Entity authority and written designation required for spending. -/
def entityExpenditureAuthorization (law : Applicability)
    (underAuthorityOfEntity : Prop)
    (writtenDesignationByOfficialRepresentative : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (underAuthorityOfEntity ∧ writtenDesignationByOfficialRepresentative)

/-- F-2, s. 77. Qualified auditor and director notice within 30 days of authorization. -/
def partyAuditorAppointment (law : Applicability)
    (qualifiedQuebecPublicAccountant : Prop)
    (leaderWrittenApproval : Prop)
    (directorNotified : Prop)
    (daysSincePartyAuthorization : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (qualifiedQuebecPublicAccountant ∧ leaderWrittenApproval ∧ directorNotified ∧ daysSincePartyAuthorization ≤ 30)

/-- F-2, s. 78. Named officials and candidates, their partners and staff barred. -/
def auditorDisqualified (law : Applicability)
    (inNamedClass : Prop)
    (partnerOrStaffOfNamedPerson : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (inNamedClass ∨ partnerOrStaffOfNamedPerson)

/-- F-2, s. 79. Replace vacated auditor and immediately notify director. -/
def auditorReplacement (law : Applicability)
    (priorAuditorCeases : Prop)
    (replacementAuthorizedUnder77 : Prop)
    (directorImmediatelyNotified : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (priorAuditorCeases ∧ replacementAuthorizedUnder77 ∧ directorImmediatelyNotified)

/-- F-2, s. 80. Certificate based on review, truthfulness and proper accounting. -/
def auditCertificateConditions (law : Applicability)
    (comparedVouchersAndDeposits : Prop)
    (truthfulReturnAndRequiredInformationReceived : Prop)
    (accountingFollowsStandardsAndGuidelines : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (comparedVouchersAndDeposits ∧ truthfulReturnAndRequiredInformationReceived ∧ accountingFollowsStandardsAndGuidelines)

/-- F-2, s. 81. Auditor access to party financial records. -/
def partyAuditorAccess (law : Applicability)
    (partyAuditor : Prop)
    (partyFinancialBooksAccountsOrDocuments : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (partyAuditor ∧ partyFinancialBooksAccountsOrDocuments)

/-- F-2, s. 82. Half of qualifying audit costs up to $4,000, in exact cents. -/
def auditReimbursementAmount (law : Applicability)
    (authorizedParty : Prop)
    (eligibleCostCents reimbursementCents : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (authorizedParty ∧ reimbursementCents ≤ 400000 ∧ (2 * reimbursementCents = eligibleCostCents ∨ (reimbursementCents = 400000 ∧ 800000 ≤ eligibleCostCents)))

/-- F-2, s. 83. Party return with qualifying statements by April 1. -/
def partyAnnualReturn (law : Applicability)
    (representativeFiledByApril1WithDirector : Prop)
    (precedingFinancialPeriod : Prop)
    (statutoryStatementsAndAccountingStandards : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (representativeFiledByApril1WithDirector ∧ precedingFinancialPeriod ∧ statutoryStatementsAndAccountingStandards)

/-- F-2, s. 83.1. Totals and categorized receipts and fees, with event particulars. -/
def incomeStatementParticulars (law : Applicability)
    (generalIncomeAndTotalExpenses : Prop)
    (requiredContributionDonationAndFeeCategoriesAndEventDetails : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (generalIncomeAndTotalExpenses ∧ requiredContributionDonationAndFeeCategoriesAndEventDetails)

/-- F-2, s. 83.2. Additional required disclosures and two-year receipt retention. -/
def additionalFinancialReturnParticulars (law : Applicability)
    (institutionAccountAndInKindDetails : Prop)
    (contributorAndSuretyDetails : Prop)
    (transfersLoansAndReferendumFundingDetails : Prop)
    (twoYearReceiptRetentionAndProvisionOnRequest : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (institutionAccountAndInKindDetails ∧ contributorAndSuretyDetails ∧ transfersLoansAndReferendumFundingDetails ∧ twoYearReceiptRetentionAndProvisionOnRequest)

/-- F-2, s. 84. Financial period is calendar year. -/
def financialPeriodCalendar (law : Applicability)
    (financialPeriodEqualsCalendarYear : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (financialPeriodEqualsCalendarYear)

/-- F-2, s. 85. Auditor’s certificate required for deemed filing. -/
def partyReturnCertificateAttachment (law : Applicability)
    (section80CertificateAccompaniesSection83Return : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (section80CertificateAccompaniesSection83Return)

/-- F-2, s. 86. Association report by April 1 and two-year receipt retention. -/
def associationAnnualReturn (law : Applicability)
    (representativeFiledByApril1WithDirector : Prop)
    (precedingCalendarYear : Prop)
    (requiredInformationAndStatement : Prop)
    (retainedReceiptsForTwoYearsAndGaveOnRequest : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (representativeFiledByApril1WithDirector ∧ precedingCalendarYear ∧ requiredInformationAndStatement ∧ retainedReceiptsForTwoYearsAndGaveOnRequest)

/-- F-2, s. 87. Extension to ninety days after general election. -/
def returnDeadlineDuringElection (law : Applicability)
    (deadlineUnder83Or86ExpiredDuringElectionPeriod : Prop)
    (daysAfterGeneralElection : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (deadlineUnder83Or86ExpiredDuringElectionPeriod ∧ daysAfterGeneralElection = 90)

/-- F-2, s. 88. Extension to one hundred twenty days after general election. -/
def returnDeadlineAfterElection (law : Applicability)
    (deadlineUnder83Or86Within90DaysAfterGeneralElection : Prop)
    (daysAfterGeneralElection : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (deadlineUnder83Or86Within90DaysAfterGeneralElection ∧ daysAfterGeneralElection = 120)

/-- F-2, s. 89. Adapted §§87–88 apply to division associations at other elections. -/
def extensionAppliedToByElection (law : Applicability)
    (electionOtherThanGeneral : Prop)
    (authorizedAssociationInAffectedDivision : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (electionOtherThanGeneral ∧ authorizedAssociationInAffectedDivision)

/-- F-2, s. 90. Independent candidate’s return and receipt copies within ninety days. -/
def independentCandidateReturnDeadline (law : Applicability)
    (qualifiedRepresentativeFiledWithDirector : Prop)
    (requiredStatementInformationAndReceiptCopies : Prop)
    (daysAfterPolling : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (qualifiedRepresentativeFiledWithDirector ∧ requiredStatementInformationAndReceiptCopies ∧ daysAfterPolling ≤ 90)

end QuebecLaw.HistoricalPoliticalFinancing.Provisions050To098
