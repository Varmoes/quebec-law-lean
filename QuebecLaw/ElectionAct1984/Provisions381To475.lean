namespace QuebecLaw.ElectionAct1984.Provisions381To475

/-- Applicability of the archived rule to the facts is supplied separately. -/
def inApplicableEdition (editionVerified rule : Prop) : Prop :=
  editionVerified ∧ rule

/-- E-3.2, s. 374. Contribution cheque or order is payable to authorized entity. -/
def contributionInstrumentPayee (payableToAuthorizedEntity : Prop) : Prop :=
  payableToAuthorizedEntity

/-- E-3.2, s. 375. Cashing triggers deemed payment and receipt. -/
def contributionDeemedReceived (instrumentCashed : Prop) : Prop :=
  instrumentCashed

/-- E-3.2, s. 376. Entity chooses institution with Québec office for deposits. -/
def contributionDepositInstitution (institutionHasQuebecOffice chosenByEntity : Prop) : Prop :=
  institutionHasQuebecOffice ∧ chosenByEntity

/-- E-3.2, s. 377. Returns unlawful contribution to known contributor or remits it to the Chief Electoral Officer. -/
def unlawfulContributionDisposition (identityKnown returnedToContributor remittedToChief : Prop) : Prop :=
  (identityKnown ∧ returnedToContributor) ∨ (¬ identityKnown ∧ remittedToChief)

/-- E-3.2, s. 378. Equitable free offers outside election to qualifying parties. -/
def freeMediaOutsideCampaign (outsideElectionPeriod authorizedPartyRecipient equitableOffersToRequiredParties : Prop) : Prop :=
  outsideElectionPeriod ∧ authorizedPartyRecipient ∧ equitableOffersToRequiredParties

/-- E-3.2, s. 379. Representative or written designee may incur entity expenses. -/
def entityExpenseAuthority (officialRepresentative writtenDesignation : Prop) : Prop :=
  officialRepresentative ∨ writtenDesignation

/-- E-3.2, s. 380. Payment of uncontested party invoices within six months. -/
def entityInvoicePaymentDeadline (uncontested : Prop) (monthsSinceReceipt : Nat) : Prop :=
  uncontested ∧ monthsSinceReceipt ≤ 6

/-- E-3.2, s. 381. Only official representative may borrow for entity. -/
def entityLoanAuthority (isOfficialRepresentativeOfAuthorizedEntity : Prop) : Prop :=
  isOfficialRepresentativeOfAuthorizedEntity

/-- E-3.2, s. 382. Required written terms for loan. -/
def loanWrittenParticulars (lenderIdentityAndAddress dateAmountTermAndRate repaymentTermsRecorded : Prop) : Prop :=
  lenderIdentityAndAddress ∧ dateAmountTermAndRate ∧ repaymentTermsRecorded

/-- E-3.2, s. 383. Pay due interest at least annually. -/
def loanInterestPaymentMinimum (paymentsOfDueInterestInYear : Nat) : Prop :=
  1 ≤ paymentsOfDueInterestInYear

/-- E-3.2, s. 384. Written leader authorization and recognized audit qualification. -/
def partyAuditorAppointment (leaderWrittenAuthorization lawfulPublicAuditingQualification : Prop) : Prop :=
  leaderWrittenAuthorization ∧ lawfulPublicAuditingQualification

/-- E-3.2, s. 385. Disqualifying status for party auditor. -/
def auditorIneligible (unqualifiedElector listedIncompatibleRole recentOrCurrentCandidate partnerOrEmployeeOfListedPerson : Prop) : Prop :=
  unqualifiedElector ∨ listedIncompatibleRole ∨ recentOrCurrentCandidate ∨ partnerOrEmployeeOfListedPerson

/-- E-3.2, s. 386. Duty to replace departed auditor and notify chief. -/
def replaceDepartingAuditor (auditorCeasedHoldingOffice replacementUnder384 chiefNotifiedImmediately : Prop) : Prop :=
  auditorCeasedHoldingOffice → (replacementUnder384 ∧ chiefNotifiedImmediately)

/-- E-3.2, s. 387. Certificate based on comparison with vouchers and deposits when warranted. -/
def auditorCertificateBasis (comparedReturnAgainstVouchersAndDeposits conditionsForAttestationMet : Prop) : Prop :=
  comparedReturnAgainstVouchersAndDeposits ∧ conditionsForAttestationMet

/-- E-3.2, s. 388. Auditor access to financial records of party. -/
def auditorAccessToPartyRecords (auditorOfParty financialBooksAccountsOrDocuments : Prop) : Prop :=
  auditorOfParty ∧ financialBooksAccountsOrDocuments

/-- E-3.2, s. 389. Exact half-cost agreement up to $4,000 for covered audit where representable in whole cents. -/
def ordinaryAuditReimbursementAmount (auditCostCents reimbursedCents : Nat) : Prop :=
  2 * reimbursedCents = min auditCostCents 800000

/-- E-3.2, s. 390. Annual party report deadline and core financial content. -/
def partyFinancialReportCore (byApril1 priorFiscalYearReport includesBalanceSheetAndFinancialStatements : Prop) : Prop :=
  byApril1 ∧ priorFiscalYearReport ∧ includesBalanceSheetAndFinancialStatements

/-- E-3.2, s. 391. General revenue statement and expense totals. -/
def revenueAndExpenseSummary (generalRevenueSummary totalExpenses : Prop) : Prop :=
  generalRevenueSummary ∧ totalExpenses

/-- E-3.2, s. 392. Financial institution and account-number disclosure. -/
def financialReportBankDetails (namesDepositoryInstitutions identifiesAccountNumbers : Prop) : Prop :=
  namesDepositoryInstitutions ∧ identifiesAccountNumbers

/-- E-3.2, s. 393. Ordinary annual party report requires auditor certificate. -/
def annualPartyReturnDeemedSubmitted (withSection387AuditCertificate : Prop) : Prop :=
  withSection387AuditCertificate

/-- E-3.2, s. 394. Prior-year party authority report due by April 1. -/
def partyAuthorityReportDeadline (byApril1 : Prop) : Prop :=
  byApril1

/-- E-3.2, s. 395. Year containing second anniversary of financial report filing. -/
def contributionRecordsRetention (reportFilingYear : Nat) : Nat :=
  reportFilingYear + 2

/-- E-3.2, s. 396. Deadline moved to 90 days after general election. -/
def extendedPartyDeadlineDuringCampaign (originalDeadlineInGeneralElectionPeriod : Prop) (daysAfterGeneralElection : Nat) : Prop :=
  originalDeadlineInGeneralElectionPeriod ∧ daysAfterGeneralElection ≤ 90

/-- E-3.2, s. 397. Deadline moved to 120 days after general election. -/
def extendedPartyDeadlineAfterCampaign (originalDeadlineWithinNinetyDaysAfterElection : Prop) (daysAfterGeneralElection : Nat) : Prop :=
  originalDeadlineWithinNinetyDaysAfterElection ∧ daysAfterGeneralElection ≤ 120

/-- E-3.2, s. 398. Adapted §§396–397 apply to party authority in affected division. -/
def partyAuthorityByElectionExtension (notGeneralElection partyAuthorityInAffectedDivision : Prop) : Prop :=
  notGeneralElection ∧ partyAuthorityInAffectedDivision

/-- E-3.2, s. 399. Independent candidate financial report due within 90 days. -/
def independentFinancialReportTiming (daysSincePoll : Nat) : Prop :=
  daysSincePoll ≤ 90

/-- E-3.2, s. 400. Further reporting trigger for independent candidate. -/
def independentFollowupReportTrigger (initialReportAndReturnFiled remainingElectionDebtOrFundAssets : Prop) : Prop :=
  initialReportAndReturnFiled ∧ remainingElectionDebtOrFundAssets

/-- E-3.2, s. 401. Year of December 31 remittance of remaining candidate fund. -/
def remainingFundRemittanceYear (electionYear : Nat) : Nat :=
  electionYear + 1

/-- E-3.2, s. 402. Elected independent cannot sit or vote until payment and report. -/
def independentMemberDisqualification (independentCandidate elected debtsUnpaidAtDecember31FollowingElection debtsNowPaid proofReportFiled : Prop) : Prop :=
  independentCandidate ∧ elected ∧ debtsUnpaidAtDecember31FollowingElection ∧ ¬ (debtsNowPaid ∧ proofReportFiled)

/-- E-3.2, s. 403. Public financial information subject to filing period restriction. -/
def financialRecordsPublicAfterDeadline (filingPeriodExpired prescribedFinancialInformation : Prop) : Prop :=
  filingPeriodExpired ∧ prescribedFinancialInformation

/-- E-3.2, s. 404. Sit-and-vote disqualification begins on day ten for specified officeholder. -/
def lateFinancialReportDisqualification (isSpecifiedOfficeholder reportStillUnfiled : Prop) (daysSinceDeadline : Nat) : Prop :=
  isSpecifiedOfficeholder ∧ reportStillUnfiled ∧ 10 ≤ daysSinceDeadline

/-- E-3.2, s. 405. Promotion or opposition branch of election-expense definition. -/
def campaignExpensePurposeGate (duringElectionPeriod promotesOrOpposesElection : Prop) : Prop :=
  duringElectionPeriod ∧ promotesOrOpposesElection

/-- E-3.2, s. 406. Pre-period production expense can be an election expense when used during period. -/
def prePeriodMaterialExpense (producedOrPurchasedBeforeCampaign usedDuringCampaign forSection405Purpose : Prop) : Prop :=
  producedOrPurchasedBeforeCampaign ∧ usedDuringCampaign ∧ forSection405Purpose

/-- E-3.2, s. 407. Ordinary publication exclusion branch. -/
def ordinaryEditorialPublicationException (coveredEditorialOrReporting sameOrdinaryMannerAndConditions : Prop) : Prop :=
  coveredEditorialOrReporting ∧ sameOrdinaryMannerAndConditions

/-- E-3.2, s. 408. Broader candidate class for division. -/
def extendedCandidateMeaning (isCandidate becomesCandidate couldBecomeCandidate : Prop) : Prop :=
  isCandidate ∨ becomesCandidate ∨ couldBecomeCandidate

/-- E-3.2, s. 409. Official representative acts by default for authorized party. -/
def defaultPartyOfficialAgent (officialRepresentative anotherDesignatedInWriting : Prop) : Prop :=
  officialRepresentative ∧ ¬ anotherDesignatedInWriting

/-- E-3.2, s. 410. Party agent’s deputy may incur expenses within written cap. -/
def deputyElectionExpenseAuthority (leaderApproves appointmentAuthorizes : Prop) (expenseCents limitCents : Nat) : Prop :=
  leaderApproves ∧ appointmentAuthorizes ∧ expenseCents ≤ limitCents

/-- E-3.2, s. 411. Written advertising-agency spending authority and cap. -/
def agencyElectionExpenseAuthority (officialAgentAuthorizesInWriting : Prop) (expenseCents limitCents : Nat) : Prop :=
  officialAgentAuthorizesInWriting ∧ expenseCents ≤ limitCents

/-- E-3.2, s. 412. Candidate designates official agent with nomination. -/
def candidateOfficialAgentDesignation (agentDesignatedAtNomination : Prop) : Prop :=
  agentDesignatedAtNomination

/-- E-3.2, s. 413. Immediate replacement and written notice trigger. -/
def candidateMustReplaceOfficialAgent (agentDied resigned unableToAct : Prop) : Prop :=
  agentDied ∨ resigned ∨ unableToAct

/-- E-3.2, s. 414. Pre-poll replacement notice must be posted. -/
def publishAgentReplacement (replacedBeforePollingDay : Prop) : Prop :=
  replacedBeforePollingDay

/-- E-3.2, s. 415. Representative qualification prerequisite for official agent. -/
def agentAppointmentQualification (qualifiedAsOfficialRepresentative : Prop) : Prop :=
  qualifiedAsOfficialRepresentative

/-- E-3.2, s. 416. Agent expenditure payments only from election fund. -/
def agentPaymentSource (agentOrDeputy paidFromElectionFund : Prop) : Prop :=
  agentOrDeputy ∧ paidFromElectionFund

/-- E-3.2, s. 417. Election-period authorization restricted to agent or deputy. -/
def statutoryElectionExpenseActors (duringElectionPeriod officialAgentOrDeputy : Prop) : Prop :=
  duringElectionPeriod ∧ officialAgentOrDeputy

/-- E-3.2, s. 418. Relevant pre-period materials require agent, deputy or authorized use. -/
def prePeriodGoodsUseAuthority (duringElectionPeriod section406Material agentDeputyOrAuthorized : Prop) : Prop :=
  (duringElectionPeriod ∧ section406Material) → agentDeputyOrAuthorized

/-- E-3.2, s. 419. Expense orders require statutory actor’s authorization. -/
def electionExpenseOrderAuthority (officialAgentOrAuthorizedDeputyOrAgency : Prop) : Prop :=
  officialAgentOrAuthorizedDeputyOrAgency

/-- E-3.2, s. 420. Ordinary price and no waiver or alternative compensation. -/
def ordinaryElectionPricing (ordinaryComparablePrice noAlternativeRemuneration paymentNotWaived : Prop) : Prop :=
  ordinaryComparablePrice ∧ noAlternativeRemuneration ∧ paymentNotWaived

/-- E-3.2, s. 421. Candidate self-paid personal non-publicity expenses up to $2,000. -/
def candidateSelfPaidExpenseCap (nonPublicityPersonalExpense : Prop) (amountCents : Nat) : Prop :=
  nonPublicityPersonalExpense ∧ amountCents ≤ 200000

/-- E-3.2, s. 422. Public service exclusion subject to F-3.1.1 §§10–11. -/
def publicServiceExclusion (serviceRenderedByPublicServant subjectToSections10And11 : Prop) : Prop :=
  serviceRenderedByPublicServant ∧ subjectToSections10And11

/-- E-3.2, s. 423. General-election pre-nomination authority within $3,000. -/
def generalElectionPreNominationSpending (eligibleAuthorizedActor noPartyCandidateFiled beforeNominationDeadline : Prop) (amountCents : Nat) : Prop :=
  eligibleAuthorizedActor ∧ noPartyCandidateFiled ∧ beforeNominationDeadline ∧ amountCents ≤ 300000

/-- E-3.2, s. 424. By-election pre-nomination authority within $3,000. -/
def byElectionPreNominationSpending (divisionPartyRepresentative noPartyCandidateFiled beforeNominationDeadline : Prop) (amountCents : Nat) : Prop :=
  divisionPartyRepresentative ∧ noPartyCandidateFiled ∧ beforeNominationDeadline ∧ amountCents ≤ 300000

/-- E-3.2, s. 425. Print attribution requirements. -/
def printElectionMaterialAttribution (printerNameAndAddress agentOrDeputyNameAndTitle : Prop) : Prop :=
  printerNameAndAddress ∧ agentOrDeputyNameAndTitle

/-- E-3.2, s. 426. Attribution alternatives for joint publicity. -/
def jointExpenseAdvertisementAttribution (eachAgentNamedAndTitled consentingPartyAgentNamedAndTitled : Prop) : Prop :=
  eachAgentNamedAndTitled ∨ consentingPartyAgentNamedAndTitled

/-- E-3.2, s. 427. Free media during campaign contingent on equivalent offers. -/
def campaignFreeMediaOffer (duringElectionPeriod equitableOffersToRequiredCandidates : Prop) : Prop :=
  duringElectionPeriod ∧ equitableOffersToRequiredCandidates

/-- E-3.2, s. 428. Itemized invoice threshold of $50. -/
def itemizedInvoiceRequired (amountCents : Nat) : Prop :=
  5000 ≤ amountCents

/-- E-3.2, s. 429. Initial 60-day creditor claim window. -/
def agentClaimWindow (daysSincePoll : Nat) : Prop :=
  0 < daysSincePoll ∧ daysSincePoll ≤ 60

/-- E-3.2, s. 430. General party spending cap at 25 cents per covered elector. -/
def generalPartyExpenseCap (electorsAcrossOfficialCandidateDivisions : Nat) : Nat :=
  25 * electorsAcrossOfficialCandidateDivisions

/-- E-3.2, s. 431. Party agent may incur no election expenses in by-election. -/
def authorizedPartyAgentByElectionExpenseBar (byElection officialAgentOfAuthorizedParty : Prop) : Prop :=
  byElection ∧ officialAgentOfAuthorizedParty

/-- E-3.2, s. 432. Ban on publicity expenses before day 29 where enumeration occurs. -/
def enumerationPublicityBar (enumerationDuringElection : Prop) (daysBeforePoll : Nat) : Prop :=
  enumerationDuringElection ∧ 29 < daysBeforePoll

/-- E-3.2, s. 433. Candidate agent’s 90-day return deadline. -/
def candidateExpenseReturnTiming (daysSincePoll : Nat) : Prop :=
  daysSincePoll ≤ 90

/-- E-3.2, s. 434. Returning officer copies and forwards filing and supporting documents. -/
def candidateReturnForwarding (returnReceived copiesPrepared forwardedReturnAndVouchers : Prop) : Prop :=
  returnReceived → (copiesPrepared ∧ forwardedReturnAndVouchers)

/-- E-3.2, s. 435. Publish candidate expense summary within 30 days. -/
def candidateSummaryPublicationDeadline (daysAfterReturnDeadline : Nat) : Prop :=
  daysAfterReturnDeadline ≤ 30

/-- E-3.2, s. 436. Party agent’s 120-day return deadline. -/
def partyExpenseReturnTiming (daysSincePoll : Nat) : Prop :=
  daysSincePoll ≤ 120

/-- E-3.2, s. 437. Publish party expense summary within 30 days. -/
def partySummaryPublicationDeadline (daysAfterReturnDeadline : Nat) : Prop :=
  daysAfterReturnDeadline ≤ 30

/-- E-3.2, s. 438. Year of first anniversary of receipt. -/
def returnDocumentRetentionAnniversary (receivedYear : Nat) : Nat :=
  receivedYear + 1

/-- E-3.2, s. 439. Official agent reports sources of election fund assets. -/
def expenseReturnFundSourceDisclosure (expensesAndSourcesOfFundDepositsDisclosed : Prop) : Prop :=
  expensesAndSourcesOfFundDepositsDisclosed

/-- E-3.2, s. 440. Return includes statement and funding for specified unfiled claims. -/
def lateClaimStatementAndRemittance (itemizedStatementProvided chequeCoversClaims : Prop) : Prop :=
  itemizedStatementProvided ∧ chequeCoversClaims

/-- E-3.2, s. 441. Chief holds late-claim remittance in trust. -/
def lateClaimsHeldInTrust (remittanceUnderSection440 : Prop) : Prop :=
  remittanceUnderSection440

/-- E-3.2, s. 442. Additional funding required for qualifying uncontested shortfall. -/
def lateClaimTopUpDuty (timelyClaimToChief remittanceInsufficient agentContests : Prop) : Prop :=
  timelyClaimToChief ∧ remittanceInsufficient ∧ ¬ agentContests

/-- E-3.2, s. 443. Party-linked election fund balance transfers to official representative. -/
def partyElectionFundBalanceTransfer (returnFiled partyOrPartyCandidateAgent : Prop) : Prop :=
  returnFiled ∧ partyOrPartyCandidateAgent

/-- E-3.2, s. 444. Assembly disqualification after ten days for covered failure. -/
def expenseReturnAssemblyDisqualification (coveredCandidateOrLeader requiredReturnOrStatementStillMissing : Prop) (daysSinceDeadline : Nat) : Prop :=
  coveredCandidateOrLeader ∧ requiredReturnOrStatementStillMissing ∧ 10 ≤ daysSinceDeadline

/-- E-3.2, s. 445. Judicial correction gate for inadvertent error. -/
def candidateReturnCorrectionPermission (candidateOrPartyLeader errorInadvertent : Prop) : Prop :=
  candidateOrPartyLeader ∧ errorInadvertent

/-- E-3.2, s. 446. Judicial relief for reasonable cause preventing report. -/
def judicialFilingReliefGround (candidateOrPartyLeader demonstratedReasonableCausePreventsFiling : Prop) : Prop :=
  candidateOrPartyLeader ∧ demonstratedReasonableCausePreventsFiling

/-- E-3.2, s. 447. Pre-filing claim discharge except identified disputes. -/
def claimsClearedBeforeFiling (timelyClaimsPaidOrIdentifiedAsDisputed : Prop) : Prop :=
  timelyClaimsPaidOrIdentifiedAsDisputed

/-- E-3.2, s. 448. Chief may refer contested claim to judge. -/
def referContestedElectionClaim (officialAgentContests : Prop) : Prop :=
  officialAgentContests

/-- E-3.2, s. 449. Qualifying post-filing payment automatically corrects expense return. -/
def postReturnCorrectionByPayment (officialRepresentativeMakesQualifyingPayment afterFiling : Prop) : Prop :=
  officialRepresentativeMakesQualifyingPayment ∧ afterFiling

/-- E-3.2, s. 450. At least three clear days’ notice of application. -/
def judicialElectionApplicationNotice (noticeToAllRequiredRecipients : Prop) (clearDays : Nat) : Prop :=
  noticeToAllRequiredRecipients ∧ 3 ≤ clearDays

/-- E-3.2, s. 451. Advance equals 35 percent of specified division maximum. -/
def candidateInitialAdvanceCalculation (divisionMaximumCents advanceCents : Nat) : Prop :=
  100 * advanceCents = 35 * divisionMaximumCents

/-- E-3.2, s. 452. Independent candidate advance only if authorized. -/
def independentAdvanceQualification (candidateIsIndependent candidateAuthorized : Prop) : Prop :=
  candidateIsIndependent → candidateAuthorized

/-- E-3.2, s. 453. Advance due after results if entitlement verified and no prior advance. -/
def postCountAdvanceTrigger (resultsOfAdditionReceived reimbursementEligibilityConfirmed advanceAlreadyReceived : Prop) : Prop :=
  resultsOfAdditionReceived ∧ reimbursementEligibilityConfirmed ∧ ¬ advanceAlreadyReceived

/-- E-3.2, s. 454. Audit compares advance with actual candidate expense return. -/
def candidateAdvanceAuditTrigger (receivedExpenseReturn advancePaid : Prop) : Prop :=
  receivedExpenseReturn ∧ advancePaid

/-- E-3.2, s. 455. Payment branch where reimbursement exceeds advance. -/
def candidateAdvanceBalancePayable (auditedReimbursementCents previousAdvanceCents : Nat) : Prop :=
  previousAdvanceCents < auditedReimbursementCents

/-- E-3.2, s. 456. Overpayment claim payable within 30 days of receipt. -/
def candidateAdvanceOverpaymentClaimTiming (reimbursementLessThanAdvance : Prop) (daysSinceClaimReceipt : Nat) : Prop :=
  reimbursementLessThanAdvance ∧ daysSinceClaimReceipt ≤ 30

/-- E-3.2, s. 457. Post-enumeration count governs advance calculation. -/
def electorCountForAdvance (enumerationCount : Nat) : Nat :=
  enumerationCount

/-- E-3.2, s. 458. Candidate eligibility branch at 20 percent of valid votes. -/
def candidateVoteShareReimbursementGate (votesFor validVotes : Nat) : Prop :=
  0 < validVotes ∧ votesFor ≤ validVotes ∧ 20 * validVotes ≤ 100 * votesFor

/-- E-3.2, s. 459. Greater count governs §§430 and 458. -/
def electorCountForExpenseLimits (enumerationCount revisionCount : Nat) : Nat :=
  max enumerationCount revisionCount

/-- E-3.2, s. 460. Title exclusion for specified Assembly staff. -/
def coveredAssemblyStaffExclusion (coveredByA23_1ChapterIVDivision3_1 : Prop) : Prop :=
  coveredByA23_1ChapterIVDivision3_1

/-- E-3.2, s. 461. Local standing and grounds to contest election. -/
def electionContestationStandingAndGround (localQualifiedElectorOrCandidate irregularElectionOrDeclaration corruptPracticeAllegedlyVoidsElection : Prop) : Prop :=
  localQualifiedElectorOrCandidate ∧ (irregularElectionOrDeclaration ∨ corruptPracticeAllegedlyVoidsElection)

/-- E-3.2, s. 462. Motion brought in Court of Québec with district nexus. -/
def electionContestationVenue (courtOfQuebec districtCoversWholeOrPartOfDivision : Prop) : Prop :=
  courtOfQuebec ∧ districtCoversWholeOrPartOfDivision

/-- E-3.2, s. 463. Thirty days from publication or qualifying conviction under applicable branch. -/
def electionContestationTiming (applicableTrigger : Prop) (daysSinceTrigger : Nat) : Prop :=
  applicableTrigger ∧ daysSinceTrigger ≤ 30

/-- E-3.2, s. 464. Pleading, affidavit and compulsory parties. -/
def electionContestationMotionRequirements (materialFactsStated affidavitSupports chiefAndReturningOfficerParties : Prop) : Prop :=
  materialFactsStated ∧ affidavitSupports ∧ chiefAndReturningOfficerParties

/-- E-3.2, s. 465. Three-judge hearing and judgment rule with special two-judge route. -/
def electionContestationJudgmentComposition (threeJudgeHearing majorityJudgment oneJudgeDiesOrCannotParticipate otherTwoAgreeAndPrepared : Prop) : Prop :=
  threeJudgeHearing ∧ (majorityJudgment ∨ (oneJudgeDiesOrCannotParticipate ∧ otherTwoAgreeAndPrepared))

/-- E-3.2, s. 466. Writ with contestation motion attached in lieu of declaration. -/
def electionContestationSummons (usesWrit section464MotionAttached : Prop) : Prop :=
  usesWrit ∧ section464MotionAttached

/-- E-3.2, s. 467. Ordinary civil procedure subject to hearing and decision priority. -/
def electionContestationPriority (ordinaryFormerC25Rules hearingAndDecisionByPreference : Prop) : Prop :=
  ordinaryFormerC25Rules ∧ hearingAndDecisionByPreference

/-- E-3.2, s. 468. Civil rules of proof govern. -/
def electionContestationCivilProof (usesCivilEvidenceRules : Prop) : Prop :=
  usesCivilEvidenceRules

end QuebecLaw.ElectionAct1984.Provisions381To475
