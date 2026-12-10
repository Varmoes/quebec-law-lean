import QuebecLaw.Referendum.Appendix2Positions177To265

namespace QuebecLaw.Referendum.Appendix2SupplementFinanceAndAdministration

/-- Apply these amendments under the verified Election Act base and C-64.1 ss. 44–45. -/
abbrev adaptedRuleApplies := Appendix2Positions177To265.adaptedRuleApplies

/-- C-64.1 Appendix 2, E-3.3 s. 410. Dismissal requires written notice to returning officer. -/
def localAgentDismissalNoticeRequired (officialAgentDismissedLocalAgent : Prop) : Prop :=
  officialAgentDismissedLocalAgent

/-- C-64.1 Appendix 2, E-3.3 s. 411. Pre-poll local agent replacement requires notice and delivery to each official delegate. -/
def localAgentReplacementNotice (localAgentReplacedBeforePoll noticePostedWithPollingNotice sentToEachOfficialDelegate : Prop) : Prop :=
  localAgentReplacedBeforePoll → (noticePostedWithPollingNotice ∧ sentToEachOfficialDelegate)

/-- C-64.1 Appendix 2, E-3.3 s. 415. Use of regulated goods or services during referendum only by official agent, deputy, local agent or with their authorization. -/
def regulatedGoodsOrServicesUseAllowed (duringReferendum coveredBySection403 designatedAgentUses designatedAgentAuthorized : Prop) : Prop :=
  (duringReferendum ∧ coveredBySection403) → (designatedAgentUses ∨ designatedAgentAuthorized)

/-- C-64.1 Appendix 2, E-3.3 s. 417. Retains ordinary price and remuneration rule for regulated expenses with outside-referendum benchmark. -/
def regulatedExpensePriceRequirement (itemIsRegulatedExpense priceEqualsOrdinaryOutsidePeriod alteredRemuneration paymentWaived : Prop) : Prop :=
  itemIsRegulatedExpense → (priceEqualsOrdinaryOutsidePeriod ∧ ¬ alteredRemuneration ∧ ¬ paymentWaived)

/-- C-64.1 Appendix 2, E-3.3 s. 421. Permits local-agent attribution in each of the specified paragraphs. -/
def attributionIncludesLocalAgent (officialAgent deputy localAgent : Prop) : Prop :=
  officialAgent ∨ deputy ∨ localAgent

/-- C-64.1 Appendix 2, E-3.3 s. 422. Individual attribution branch for local agents who jointly incur covered publicity expenses. -/
def jointLocalAgentIndividualAttribution (coveredJointExpense eachLocalAgentIdentified : Prop) : Prop :=
  coveredJointExpense ∧ eachLocalAgentIdentified

/-- C-64.1 Appendix 2, E-3.3 s. 424. Itemized invoice threshold for regulated expense. -/
def regulatedExpenseInvoiceRequired (regulatedExpense : Prop) (amountCents : Nat) : Prop :=
  regulatedExpense ∧ 20000 ≤ amountCents

/-- C-64.1 Appendix 2, E-3.3 s. 429. First-week publicity restriction under adapted first paragraph. -/
def initialReferendumPublicityProhibited (isChiefElectoralOfficer referendumPublicity inCoveredMedium : Prop) (daysAfterWrit : Nat) : Prop :=
  ¬ isChiefElectoralOfficer ∧ referendumPublicity ∧ inCoveredMedium ∧ 0 < daysAfterWrit ∧ daysAfterWrit ≤ 7

/-- C-64.1 Appendix 2, E-3.3 s. 429.1. Polling-day publicity restriction adapted to referendum. -/
def pollingDayReferendumPublicityProhibited (isChiefElectoralOfficer pollingDay referendumPublicity inCoveredMedium : Prop) : Prop :=
  ¬ isChiefElectoralOfficer ∧ pollingDay ∧ referendumPublicity ∧ inCoveredMedium

/-- C-64.1 Appendix 2, E-3.3 s. 435. Summary of §434 regulated-expense returns within 90 days of filing deadline. -/
def summaryPublicationTiming (coversRegulatedExpenseReturnsUnder434 : Prop) (daysAfterFilingDeadline : Nat) : Prop :=
  coversRegulatedExpenseReturnsUnder434 ∧ daysAfterFilingDeadline ≤ 90

/-- C-64.1 Appendix 2, E-3.3 s. 436. After retention the chief returns vouchers at national committee chair’s request. -/
def supportingVoucherReturnRequired (section434Voucher retentionExpired chairRequests : Prop) : Prop :=
  section434Voucher ∧ retentionExpired ∧ chairRequests

/-- C-64.1 Appendix 2, E-3.3 s. 437. Section 434 reports include fund sources, institutions/accounts and all three financial totals. -/
def referendumFundReportDisclosures (regulatedExpenses sourceOfFunds institutionsAndAccountNumbers totalAtMost200 totalAbove200 authorizedPartyTransfersAndLoans : Prop) : Prop :=
  regulatedExpenses ∧ sourceOfFunds ∧ institutionsAndAccountNumbers ∧ totalAtMost200 ∧ totalAbove200 ∧ authorizedPartyTransfersAndLoans

/-- C-64.1 Appendix 2, E-3.3 s. 438. Late-claim statement and referendum-fund cheque accompany §434 return. -/
def lateClaimStatementCheque (section434Return prescribedItemizedLateClaimStatement chequeFromReferendumFund payableToChief : Prop) (amountCents totalClaimsCents : Nat) : Prop :=
  section434Return ∧ prescribedItemizedLateClaimStatement ∧ chequeFromReferendumFund ∧ payableToChief ∧ amountCents = totalClaimsCents

/-- C-64.1 Appendix 2, E-3.3 s. 440. Official agent must send additional referendum-fund amount for qualifying uncontested shortfall. -/
def additionalClaimFundingRequired (claimCoveredByFirstParagraph insufficientRemittance officialAgentContests : Prop) : Prop :=
  claimCoveredByFirstParagraph ∧ insufficientRemittance ∧ ¬ officialAgentContests

/-- C-64.1 Appendix 2, E-3.3 s. 443. Designated committee actor seeks leave to correct inadvertent post-deadline error. -/
def postDeadlineCorrectionApplicant (filingDeadlineExpired chairOrOfficialAgent inadvertentErrorEstablished : Prop) : Prop :=
  filingDeadlineExpired ∧ chairOrOfficialAgent ∧ inadvertentErrorEstablished

/-- C-64.1 Appendix 2, E-3.3 s. 444. Eligible committee applicant and §434-only extension within 30 days. -/
def reportExtensionEligible (section434Report chairOrOfficialAgent qualifyingCausePreventsCompletion : Prop) (extensionDays : Nat) : Prop :=
  section434Report ∧ chairOrOfficialAgent ∧ qualifyingCausePreventsCompletion ∧ extensionDays ≤ 30

/-- C-64.1 Appendix 2, E-3.3 s. 446. Chief can refer claim disputed by either type of agent. -/
def claimMayBeReferredToJudge (contestedByOfficialAgent contestedByLocalAgent : Prop) : Prop :=
  contestedByOfficialAgent ∨ contestedByLocalAgent

/-- C-64.1 Appendix 2, E-3.3 s. 447. Post-filing payment on specified grounds automatically corrects regulated-expense return. -/
def postFilingPaymentCorrectsReturn (paymentByAgent alreadyFiledRegulatedExpenseReturn chiefDecision section445Judgment section440Request : Prop) : Prop :=
  paymentByAgent ∧ alreadyFiledRegulatedExpenseReturn ∧ (chiefDecision ∨ section445Judgment ∨ section440Request)

/-- C-64.1 Appendix 2, E-3.3 s. 457.3. Revised purpose, option and declaration requirements, including neutral-only clause 7. -/
def individualIntervenorAmendedDeclarations
    (isNeutral : Bool)
    (statesPurpose declaresNoDirectOptionAdvocacy neutralOnlyClause7Satisfied
      statesSupportedOption explainsInabilityToJoin
      declaresNoCommitteeAssociationOrContribution declaresNoCommitteeAgency : Prop) : Prop :=
  declaresNoCommitteeAssociationOrContribution ∧ declaresNoCommitteeAgency ∧
    if isNeutral then
      statesPurpose ∧ declaresNoDirectOptionAdvocacy ∧ neutralOnlyClause7Satisfied
    else
      statesSupportedOption ∧ explainsInabilityToJoin

/-- C-64.1 Appendix 2, E-3.3 s. 457.4. Revised group purpose and declarations and representative’s non-affiliation declaration. -/
def groupIntervenorAmendedDeclarations (briefPurpose groupDeclaresNoDirectOptionAdvocacy groupDeclaresNoCommitteeAgency representativeDisclaimsAssociationAndContribution : Prop) : Prop :=
  briefPurpose ∧ groupDeclaresNoDirectOptionAdvocacy ∧ groupDeclaresNoCommitteeAgency ∧ representativeDisclaimsAssociationAndContribution

/-- C-64.1 Appendix 2, E-3.3 s. 457.7. Only official delegate may obtain a copy of granted authorization application. -/
def authorizedApplicationCopyRestricted (grantedApplication requesterOfficialDelegate : Prop) : Prop :=
  grantedApplication ∧ requesterOfficialDelegate

/-- C-64.1 Appendix 2, E-3.3 s. 457.9. One authorization per elector/group for same referendum period. -/
def singleAuthorizationDuringReferendum (authorizationsThisReferendumPeriod : Nat) : Prop :=
  authorizationsThisReferendumPeriod ≤ 1

/-- C-64.1 Appendix 2, E-3.3 s. 457.17. Itemized invoice threshold is inclusive $60. -/
def intervenorExpenseRequiresInvoice (electorIntervenorOrRepresentative : Prop) (expenseCents : Nat) : Prop :=
  electorIntervenorOrRepresentative ∧ 6000 ≤ expenseCents

end QuebecLaw.Referendum.Appendix2SupplementFinanceAndAdministration
