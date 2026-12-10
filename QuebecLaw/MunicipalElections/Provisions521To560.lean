namespace QuebecLaw.MunicipalElections.Provisions521To560

/-- E-2.2, s. 435. Forwarding to official representative. -/
def delegateContributionForwardingComplete (allContributionsForwarded allReceiptDuplicatesForwarded : Prop) : Prop := allContributionsForwarded ∧ allReceiptDuplicatesForwarded

/-- E-2.2, s. 436. Permitted payment routes above $50, with account, payee and directives externally verified. -/
def largeMonetaryContributionPaymentComplies (amountDollars : Nat) (qualifyingSignedPaymentOrder directiveCompliantCardOrTransfer : Prop) : Prop := 50 < amountDollars → qualifyingSignedPaymentOrder ∨ directiveCompliantCardOrTransfer

/-- E-2.2, s. 438. Deemed payment by contributor and receipt by intended party or candidate. -/
def contributionDeemedPaidAndReceived (contributionCashed : Prop) : Prop := contributionCashed

/-- E-2.2, s. 439. Official representative deposit location. -/
def partyOrCandidateFundsDepositComplies (financialInstitutionBranchInQuebec : Prop) : Prop := financialInstitutionBranchInQuebec

/-- E-2.2, s. 440. Prompt remittance to treasurer upon learning of unlawful contribution. General fund and judicial compliance remain open. -/
def unlawfulContributionRemittanceRequired (contraryContributionKnown : Prop) : Prop := contraryContributionKnown

/-- E-2.2, s. 440.0.1. Written notice power for prescribed contrary contributions. -/
def chiefElectoralOfficerMayGiveExpiredContributionNotice (contributionContraryToChapter prescriptionExpired : Prop) : Prop := contributionContraryToChapter ∧ prescriptionExpired

/-- E-2.2, s. 440.1. Strict 3% threshold. Fiscal report timing, 30-day remittance and excess computation remain open. -/
def politicalActivityReceiptsExceedLimit (receipts totalContributions : Nat) : Prop := 3 * totalContributions < 100 * receipts

/-- E-2.2, s. 442. Equal free media rule outside election period. Chief electoral officer verification remains separate. -/
def freeMediaAllocationExcludedFromContribution (outsideElectionPeriod eligiblePublisherOrBroadcaster freeService equitableQualityAndQuantityToAllAuthorizedMunicipalParties : Prop) : Prop := outsideElectionPeriod ∧ eligiblePublisherOrBroadcaster ∧ freeService ∧ equitableQualityAndQuantityToAllAuthorizedMunicipalParties

/-- E-2.2, s. 442.1. $2.50 per eligible contribution dollar before caps. Population, filing period and candidate self-contribution exclusion remain external. -/
def uncappedMatchingAmountCents (eligibleContributionDollars : Nat) : Nat := 250 * eligibleContributionDollars

/-- E-2.2, s. 442.2. All mayor and borough mayor statutory tiers. Councillor tiers, eligibility and §442.3 limitation remain open. -/
def mayoralMatchingCapDollars (borough : Bool) (population : Nat) : Nat := if (borough && population < 20000) ∨ (20000 ≤ population && population < 50000) then 1000 else if 50000 ≤ population && population < 100000 then 2000 else if 100000 ≤ population && population < 200000 then 3000 else if 200000 ≤ population && population < 300000 then 3500 else if 300000 ≤ population && population < 400000 then 4000 else if 400000 ≤ population && population < 500000 then 4500 else if 500000 ≤ population && population < 1000000 then 5000 else 10000

/-- E-2.2, s. 442.3. Independent-candidate cap based on classified debt and attested personal contribution. Party cap and actual reported amounts remain separate. -/
def independentMatchingAmountWithinExpenseCap (claimed qualifyingDebt attestedPersonalContribution : Nat) : Prop := claimed ≤ qualifyingDebt + attestedPersonalContribution

/-- E-2.2, s. 442.4. Treasurer pays at same time as election expense reimbursement. Adapted §§477–478 remain open. -/
def matchingPaymentTimingCompliant (simultaneousWithElectionExpenseReimbursement : Prop) : Prop := simultaneousWithElectionExpenseReimbursement

/-- E-2.2, s. 442.5. Opt-out only outside statutory intervals via two-thirds resolution. Population continuation and dates remain external. -/
def municipalityMayOptOutOfMatching (outsideRestrictedElectionInterval hasTwoThirdsCouncilResolution : Prop) : Prop := outsideRestrictedElectionInterval ∧ hasTwoThirdsCouncilResolution

/-- E-2.2, s. 443. Two authorization routes. -/
def nonElectionExpenseMayBeIncurred (officialRepresentative designatedInWriting : Prop) : Prop := officialRepresentative ∨ designatedInWriting

/-- E-2.2, s. 444. Delegate’s district-limited expense power. Power to designate others and appointment proof remain external. -/
def delegateMayIncurPartyExpense (authorizedPartyDelegate withinAppointedDistrict : Prop) : Prop := authorizedPartyDelegate ∧ withinAppointedDistrict

/-- E-2.2, s. 445. Six-month duty for unchallenged invoices. -/
def mustPayUncontestedInvoiceWithinSixMonths (receivedInvoice contested : Prop) : Prop := receivedInvoice ∧ ¬ contested

/-- E-2.2, s. 446. Official representative exclusivity. Lender qualification and loan terms remain separate. -/
def mayContractLoanForPartyOrCandidate (officialRepresentative : Prop) : Prop := officialRepresentative

/-- E-2.2, s. 446.1. Payment-order and transfer alternatives. Financial institution and Québec office facts remain external. -/
def electorLoanPaymentMethodComplies (signedOrderOnQualifyingElectorAccount transferFromQualifyingAccountToOfficialRepresentativeAccount : Prop) : Prop := signedOrderOnQualifyingElectorAccount ∨ transferFromQualifyingAccountToOfficialRepresentativeAccount

/-- E-2.2, s. 447. Principal written loan details. Surety agreement and statutory declarations remain open. -/
def loanWritingCoreContents (lenderNameAndAddress dateAmountTermAndRate repaymentAndInterestTerms : Prop) : Prop := lenderNameAndAddress ∧ dateAmountTermAndRate ∧ repaymentAndInterestTerms

/-- E-2.2, s. 447.1. Combined $5,000 cap, across covered parties and candidates. Aggregate exposure remains externally verified. -/
def electorLoanAndSuretyWithinLimit (outstandingLoanPrincipal outstandingSuretyAmount : Nat) : Prop := outstandingLoanPrincipal + outstandingSuretyAmount ≤ 5000

/-- E-2.2, s. 448. Annual minimum payment frequency. -/
def contractedLoanInterestTimingCompliant (paidInterestDueAtLeastAnnually : Prop) : Prop := paidInterestDueAtLeastAnnually

/-- E-2.2, s. 449. Source restriction for covered loan principal and interest. Loan classification and tracing remain external. -/
def coveredElectionLoanRepaymentFundsAllowed (moneyCollectedInAccordanceWithChapter : Prop) : Prop := moneyCollectedInAccordanceWithChapter

/-- E-2.2, s. 449.1. Population thresholds and cents-per-elector amount. Continued participation, usage restrictions and allocation across eligible parties remain separate. -/
def archivedAllowanceAppropriationCents (population electorsFromLastGeneralElection : Nat) : Option Nat := if population < 20000 then none else some (electorsFromLastGeneralElection * (if population < 500000 then 77 else 108))

/-- E-2.2, s. 449.2. Seven-year retention after voucher receipt. Monthly 1/12 payment and voucher contents remain open. -/
def allowanceVoucherRetentionYears : Nat := 7

/-- E-2.2, s. 449.3. Effective opt-out following two-thirds resolution. Population continuation and effective date verification remain external. -/
def municipalityAllowanceOptOutGate (twoThirdsCouncilResolution januaryFirstOfFollowingYearReached : Prop) : Prop := twoThirdsCouncilResolution ∧ januaryFirstOfFollowingYearReached

/-- E-2.2, s. 450. Extended candidate definition for division. Additional expense and agent extensions for specified sections remain open. -/
def candidateDefinitionExtendedForDivision (currentlyCandidate laterBecomesCandidate indicatedIntention : Prop) : Prop := currentlyCandidate ∨ laterBecomesCandidate ∨ indicatedIntention

/-- E-2.2, s. 451. Political-purpose classification for election-period goods and services. Exceptions and exact classification remain external. -/
def electionExpensePurposeGate (goodsOrServicesUsedDuringElectionPeriod promotesOrOpposesElection promotesOrOpposesPolicy approvesOrDisapprovesCourseOrAct : Prop) : Prop := goodsOrServicesUsedDuringElectionPeriod ∧ (promotesOrOpposesElection ∨ promotesOrOpposesPolicy ∨ approvesOrDisapprovesCourseOrAct)

/-- E-2.2, s. 452. During-period use and total use for allocation. Zero-use cases, exact cost computation and rounding remain external. -/
def electionExpenseFrequencyShare (electionUses preElectionUses : Nat) : Nat × Nat := (electionUses, preElectionUses + electionUses)

/-- E-2.2, s. 453. Paragraph 1 regular publication branch. Classification and remaining exclusions remain open. -/
def ordinaryUnpaidPublicationExpenseExcluded (sameMannerAndRulesAsOutsidePeriod noRewardOrPromise publicationNotEstablishedForElection circulationAndFrequencyUnchanged : Prop) : Prop := sameMannerAndRulesAsOutsidePeriod ∧ noRewardOrPromise ∧ publicationNotEstablishedForElection ∧ circulationAndFrequencyUnchanged

/-- E-2.2, s. 454. Candidate convention/transport/personal expense exclusion. Proof and valuation remain external. -/
def unreimbursedConventionCostsExcluded (reasonableEligiblePersonalCosts reimbursed includesOtherPublicity : Prop) : Prop := reasonableEligiblePersonalCosts ∧ ¬ reimbursed ∧ ¬ includesOtherPublicity

/-- E-2.2, s. 455. Ordinary agent/deputy authority. §456 advertising classification and post-election duties remain open. -/
def personMayIncurElectionExpense (officialAgent authorizedDeputyWithinCap : Prop) : Prop := officialAgent ∨ authorizedDeputyWithinCap

/-- E-2.2, s. 456. Written agency authorization and amount ceiling. Amendments and reports remain open. -/
def advertisingAgencyExpenseWithinAuthorization (writtenAuthorization : Prop) (expense authorizedAmount : Nat) : Prop := writtenAuthorization ∧ expense ≤ authorizedAmount

/-- E-2.2, s. 457. Payment from electoral fund or statutory deeming. Classification of mixed-use expense remains external. -/
def electionExpenseCoveredByFundRule (paidFromElectionFund deemedUnderSection452 : Prop) : Prop := paidFromElectionFund ∨ deemedUnderSection452

/-- E-2.2, s. 458. Source restriction for electoral funds. Account location and otherwise permitted mixed-use payments remain open. -/
def moneyMayBePaidIntoElectionFund (officialRepresentativeCollectedUnderChapter : Prop) : Prop := officialRepresentativeCollectedUnderChapter

/-- E-2.2, s. 459. Authorization gate for §452 goods or services used during election period. Actual office, timing and authority remain external. -/
def mixedUseCampaignGoodsAuthorized (officialAgentOrDeputyUses authorizedByAgentOrDeputy : Prop) : Prop := officialAgentOrDeputyUses ∨ authorizedByAgentOrDeputy

/-- E-2.2, s. 460. Orders only through qualifying agent, deputy or agency. Identity and delegated authority remain external. -/
def electionExpenseOrderMayBeAccepted (givenOrAuthorizedByOfficialAgent givenOnAgentsBehalfByAuthorizedDeputyOrAgency : Prop) : Prop := givenOrAuthorizedByOfficialAgent ∨ givenOnAgentsBehalfByAuthorizedDeputyOrAgency

/-- E-2.2, s. 461. Ordinary regular-price and payment rule. §428(1) volunteer-work exception remains separate. -/
def ordinaryElectionGoodsPriceCompliant (sameAsRegularComparablePrice acceptsPayment : Prop) : Prop := sameAsRegularComparablePrice ∧ acceptsPayment

/-- E-2.2, s. 462. Attribution to eventual candidate before nomination cutoff. Fallback attribution if no candidate remains open. -/
def mayAuthorizeFutureCandidateExpense (authorizedPartyAgent noPartyCandidateFiledForOffice beforeNominationPeriodExpiry : Prop) : Prop := authorizedPartyAgent ∧ noPartyCandidateFiledForOffice ∧ beforeNominationPeriodExpiry

end QuebecLaw.MunicipalElections.Provisions521To560
