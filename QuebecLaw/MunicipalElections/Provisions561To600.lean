namespace QuebecLaw.MunicipalElections.Provisions561To600

/-- E-2.2, s. 463: Attribution for covered printed or manufactured election material. -/
def MunicipalPrintedElectionAdvertisementAttributionSatisfied (printerOrManufacturerNamed officialAgentOrDeputyNameAndTitleShown : Prop) : Prop :=
  printerOrManufacturerNamed ∧ officialAgentOrDeputyNameAndTitleShown

/-- E-2.2, s. 463.1: Private intervenor attribution applies when required by section 450. -/
def MunicipalPrivateIntervenorAttributionSubstitutionApplies (section450RequiresPrivateIntervenorAttribution : Prop) : Prop :=
  section450RequiresPrivateIntervenorAttribution

/-- E-2.2, s. 464: Covered free and fairly allocated media access outside election expenses. -/
def MunicipalFairFreeMediaOutsideElectionExpense (duringElectionPeriod freeCoveredMediaAccess fairQuantitativelyAndQualitatively : Prop) : Prop :=
  duringElectionPeriod ∧ freeCoveredMediaAccess ∧ fairQuantitativelyAndQualitatively

/-- E-2.2, s. 465: Archived councillor ceiling uses larger elector count, in cents. -/
def municipalElectionCouncillorExpenseCeilingCents (unrevisedElectors revisedElectors : Nat) : Nat :=
  219900 + 35 * max unrevisedElectors revisedElectors

/-- E-2.2, s. 466: Election expense invoice identifies supplier, supply date and amount. -/
def MunicipalElectionExpenseInvoiceRequirementSatisfied (supplierNameAndAddress shownSupplyDate shownAmount : Prop) : Prop :=
  supplierNameAndAddress ∧ shownSupplyDate ∧ shownAmount

/-- E-2.2, s. 467: Ordinary presentation within 60 days to agent or permitted substitute. -/
def MunicipalElectionExpenseOrdinaryClaimTimely (presentedToOfficialAgentOrStatutorySubstitute : Prop) (daysAfterPoll : Nat) : Prop :=
  presentedToOfficialAgentOrStatutorySubstitute ∧ daysAfterPoll ≤ 60

/-- E-2.2, s. 468: Timely uncontested claims payable before return. -/
def MunicipalAgentMustPayUncontestedClaimBeforeReturn (claimReceivedWithinSixtyDays claimContested : Prop) : Prop :=
  claimReceivedWithinSixtyDays ∧ ¬ claimContested

/-- E-2.2, s. 469: Deadline calculated from expiration of ordinary claim period. -/
def MunicipalTreasurerLateElectionClaimTimingSatisfied (presentedToTreasurer : Prop) (daysAfterOrdinaryClaimPeriodExpired : Nat) : Prop :=
  presentedToTreasurer ∧ daysAfterOrdinaryClaimPeriodExpired ≤ 120

/-- E-2.2, s. 470: Full payment for eligible claim at or below reserve. -/
def MunicipalTreasurerMustPayElectionClaimWithinReserve (claimEligible : Prop) (claimAmount reservedAmount : Nat) : Prop :=
  claimEligible ∧ claimAmount ≤ reservedAmount

/-- E-2.2, s. 471: Forwards invoice and advises agent when reserve falls short. -/
def MunicipalTreasurerMustNotifyAgentOfReserveShortfall (coveredClaim : Prop) (claimAmount reservedAmount : Nat) : Prop :=
  coveredClaim ∧ reservedAmount < claimAmount

/-- E-2.2, s. 472: Unclaimed reserve goes to general fund. -/
def MunicipalLateClaimUnclaimedReserveToGeneralFund (reservedForClaim presentedToTreasurerInTime : Prop) : Prop :=
  reservedForClaim ∧ ¬ presentedToTreasurerInTime

/-- E-2.2, s. 473: Listed actors cannot pay contested claim or part. -/
def MunicipalContestedElectionClaimPaymentBarApplies (payerIsAgentLeaderOrIndependentCandidate contestedClaimOrPart : Prop) : Prop :=
  payerIsAgentLeaderOrIndependentCandidate ∧ contestedClaimOrPart

/-- E-2.2, s. 474: Deadline on December 31 of second calendar year following poll. -/
def MunicipalIndependentElectionDebtsDueBySecondFollowingYearEnd (independentCandidate coveredDebtIncurredDuringAuthorization : Prop) (pollYear currentDate : Nat) : Prop :=
  independentCandidate ∧ coveredDebtIncurredDuringAuthorization ∧ (pollYear + 2) * 10000 + 1231 ≤ currentDate

/-- E-2.2, s. 474.1: Advance return may be filed from fifth day after poll. -/
def MunicipalElectionAdvanceReturnEarliestDaySatisfied (daysAfterPoll : Nat) : Prop :=
  5 ≤ daysAfterPoll

/-- E-2.2, s. 474.2: Receipt triggers verification after advance. -/
def MunicipalElectionAdvanceAccountsMustBeVerified (returnOfElectionExpensesReceived priorAdvancePaidUnder474Point1 : Prop) : Prop :=
  returnOfElectionExpensesReceived ∧ priorAdvancePaidUnder474Point1

/-- E-2.2, s. 475: Election or at least fifteen percent of votes. -/
def MunicipalPartyCandidateExpenseReimbursementVoteGate (elected : Prop) (votesForCandidate totalVotes : Nat) : Prop :=
  elected ∨ (0 < totalVotes ∧ 15 * totalVotes ≤ 100 * votesForCandidate)

/-- E-2.2, s. 476: Aggregate independent candidate cap based on debts and receipted contribution. -/
def MunicipalIndependentExpenseReimbursementAggregateCapSatisfied (otherPayment reimbursement campaignExpenseDebts receiptedPersonalContribution : Nat) : Prop :=
  otherPayment + reimbursement ≤ campaignExpenseDebts + receiptedPersonalContribution

/-- E-2.2, s. 477: Party filing condition before reimbursement. -/
def MunicipalPartyExpenseReimbursementFilingGate (partyFiledElectionExpenseReturn : Prop) : Prop :=
  partyFiledElectionExpenseReturn

/-- E-2.2, s. 478: Reimbursement to independent candidate and representative jointly. -/
def MunicipalIndependentReimbursementJointPayeesSatisfied (payableJointlyToCandidateAndOfficialRepresentative : Prop) : Prop :=
  payableJointlyToCandidateAndOfficialRepresentative

/-- E-2.2, s. 479: Annual April 1 financial report deadline. -/
def MunicipalPartyAnnualFinancialReportTimely (officialRepresentativeFiledWithTreasurer forPrecedingFiscalYear byApril1 : Prop) : Prop :=
  officialRepresentativeFiledWithTreasurer ∧ forPrecedingFiscalYear ∧ byApril1

/-- E-2.2, s. 480: General revenues and total expenditures among required contents. -/
def MunicipalPartyIncomeStatementGeneralContentsSatisfied (includesGeneralRevenueStatement includesTotalExpenditures : Prop) : Prop :=
  includesGeneralRevenueStatement ∧ includesTotalExpenditures

/-- E-2.2, s. 481: Lists depositories and account numbers. -/
def MunicipalPartyReportAccountInformationSatisfied (listsRelevantFinancialInstitutions listsAccountNumbers : Prop) : Prop :=
  listsRelevantFinancialInstitutions ∧ listsAccountNumbers

/-- E-2.2, s. 481.1: Leader signature and prescribed declaration. -/
def MunicipalPartyReportLeaderSignatureAndDeclarationSatisfied (partyLeaderSigned prescribedLeaderDeclarationIncluded : Prop) : Prop :=
  partyLeaderSigned ∧ prescribedLeaderDeclarationIncluded

/-- E-2.2, s. 482: Required auditor report accompanies filing. -/
def MunicipalAuditedPartyReportDeemedFiledCondition (auditRequired auditorReportAccompanies : Prop) : Prop :=
  auditRequired → auditorReportAccompanies

/-- E-2.2, s. 483: Contribution receipts retained for seven years after filing. -/
def MunicipalPartyContributionReceiptRetentionDutyApplies (contributionReceipt coveredPartyRepresentative : Prop) (yearsAfterFiling : Nat) : Prop :=
  contributionReceipt ∧ coveredPartyRepresentative ∧ yearsAfterFiling < 7

/-- E-2.2, s. 483.1: April 1 election-year deadline for prior-year authorization. -/
def MunicipalPreElectionAuthorizedIndependentReportDeadlineSatisfied (authorizedYearBeforeGeneralElection filedWithTreasurerByApril1ElectionYear : Prop) : Prop :=
  authorizedYearBeforeGeneralElection ∧ filedWithTreasurerByApril1ElectionYear

/-- E-2.2, s. 484: Independent candidate financial report within ninety days. -/
def MunicipalIndependentPostPollReportTimely (officialRepresentativeFiledWithTreasurer : Prop) (daysAfterPoll : Nat) : Prop :=
  officialRepresentativeFiledWithTreasurer ∧ daysAfterPoll ≤ 90

/-- E-2.2, s. 484.1: Candidate signature and prescribed declaration. -/
def MunicipalIndependentReportSignatureAndDeclarationSatisfied (candidateSigned prescribedCandidateDeclarationIncluded : Prop) : Prop :=
  candidateSigned ∧ prescribedCandidateDeclarationIncluded

/-- E-2.2, s. 485: Outstanding debts at filing trigger further reporting. -/
def MunicipalIndependentFurtherReportOutstandingDebtTrigger (debtsFromAuthorizationStillOutstandingOnFinancialReportFiling : Prop) : Prop :=
  debtsFromAuthorizationStillOutstandingOnFinancialReportFiling

/-- E-2.2, s. 486: Chief Electoral Officer transmits a copy to treasurer. -/
def MunicipalChiefElectoralOfficerMustSendFinancialReportCopy (reportSubmittedWithCoveredAuthorizationApplication : Prop) : Prop :=
  reportSubmittedWithCoveredAuthorizationApplication

/-- E-2.2, s. 487: Report due within sixty days from leaving office. -/
def MunicipalOutgoingRepresentativeReportTimely (sentReportToPartyLeaderOrCandidate : Prop) (daysAfterLeavingOffice : Nat) : Prop :=
  sentReportToPartyLeaderOrCandidate ∧ daysAfterLeavingOffice ≤ 60

/-- E-2.2, s. 488: Party audit required above $5,000 in revenues. -/
def MunicipalPartyAuditRequiredRevenueThreshold (partyRevenuesCents : Nat) : Prop :=
  500000 < partyRevenuesCents

/-- E-2.2, s. 489: Access to covered financial records. -/
def MunicipalPartyAuditorAccessEntitlement (bookAccountOrDocument pertainsToPartyFinancialBusiness : Prop) : Prop :=
  bookAccountOrDocument ∧ pertainsToPartyFinancialBusiness

/-- E-2.2, s. 490: Bilingual common tiers in dollars from archive, leaving exact 50,000 unresolved. -/
def municipalPartyAuditReimbursementArchivedCap (population : Nat) : Option Nat :=
  if population < 50000 then some 2437 else if population = 50000 then none else if population < 100000 then some 3589 else some 7178

/-- E-2.2, s. 491: Chief Electoral Officer reimburses certain required merger audit costs. -/
def MunicipalMergerAuditReimbursementDutyTriggered (chiefRequiredCoveredMergerAudit : Prop) : Prop :=
  chiefRequiredCoveredMergerAudit

/-- E-2.2, s. 492: Official agent must file return within ninety days. -/
def MunicipalElectionExpenseReturnDeadlineSatisfied (officialAgentFiledReturnWithTreasurer : Prop) (daysAfterPoll : Nat) : Prop :=
  officialAgentFiledReturnWithTreasurer ∧ daysAfterPoll ≤ 90

/-- E-2.2, s. 492.1: Required signature and prescribed declaration. -/
def MunicipalElectionExpenseReturnSignatureAndDeclarationSatisfied (signedByLeaderOrIndependentCandidate prescribedDeclarationIncluded : Prop) : Prop :=
  signedByLeaderOrIndependentCandidate ∧ prescribedDeclarationIncluded

/-- E-2.2, s. 493: Return discloses source of election-fund amounts. -/
def MunicipalElectionExpenseReturnFundingSourceDisclosureSatisfied (indicatesSourceOfFundsIntoElectionFund : Prop) : Prop :=
  indicatesSourceOfFundsIntoElectionFund

/-- E-2.2, s. 494: Itemized statement for creditors who missed sixty-day deadline. -/
def MunicipalElectionExpenseReturnLateCreditorStatementSatisfied (itemizedStatement identifiesCoveredLateCreditors : Prop) : Prop :=
  itemizedStatement ∧ identifiesCoveredLateCreditors

/-- E-2.2, s. 495: Treasurer keeps remitted amounts in general fund. -/
def MunicipalElectionExpenseUnclaimedDebtAmountsKeptInGeneralFund (remittedToTreasurerForUnclaimedDebts : Prop) : Prop :=
  remittedToTreasurerForUnclaimedDebts

end QuebecLaw.MunicipalElections.Provisions561To600
