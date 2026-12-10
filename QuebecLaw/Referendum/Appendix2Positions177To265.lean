import QuebecLaw.Referendum.Provisions028To054

namespace QuebecLaw.Referendum.Appendix2Positions177To265

/-- Section 44 incorporates the applicable base text. Section 45 supplies the special-version
    context for identifying the base text and mapping the instructions. Printing is not a
    separate legal commencement condition. -/
def adaptedRuleApplies (referendumActApplies baseInForceAtReferendum supersededByReferendumAct
    compatibleBaseAndSpecialVersionMappingVerified : Prop) : Prop :=
  Provisions028To054.adaptedElectionActProvisionApplies referendumActApplies True
    baseInForceAtReferendum supersededByReferendumAct ∧ compatibleBaseAndSpecialVersionMappingVerified

/-- C-64.1 Appendix 2, E-3.3 412. Voting qualification for official agent, deputy or local agent. -/
def agentVotingQualification (qualifiedToVote : Prop) : Prop :=
  qualifiedToVote

/-- C-64.1 Appendix 2, E-3.3 413. Authorized agent class or non-affiliated elector’s publicity exception up to $1,000 in total. -/
def regulatedExpenseActorAllowed (officialDeputyOrLocalAgent authorizedNonAffiliatedElector publicityExpense : Prop) (nonAffiliatedTotalCents : Nat) : Prop :=
  officialDeputyOrLocalAgent ∨ (authorizedNonAffiliatedElector ∧ publicityExpense ∧ nonAffiliatedTotalCents ≤ 100000)

/-- C-64.1 Appendix 2, E-3.3 414. Agent payment from referendum fund, reusing C-64.1 §36 payment predicate. -/
def agentExpensePaidFromReferendumFund (applies officialDeputyOrLocalAgent isRegulatedExpense paidFromReferendumFund : Prop) : Prop :=
  Provisions028To054.regulatedExpensePaymentAllowed applies officialDeputyOrLocalAgent isRegulatedExpense paidFromReferendumFund

/-- C-64.1 Appendix 2, E-3.3 416. Authorization gate for accepting or executing regulated-expense order. -/
def regulatedExpenseOrderAuthorized (orderGivenOrAuthorizedByOfficialDeputyOrLocalAgent byAuthorizedAdvertisingAgency : Prop) : Prop :=
  orderGivenOrAuthorizedByOfficialDeputyOrLocalAgent ∨ byAuthorizedAdvertisingAgency

/-- C-64.1 Appendix 2, E-3.3 421.1. Strictly above $1,000 triggers named-agent attribution restriction. -/
def advertisementAttributionRestrictionApplies (coveredBy421 : Prop) (costCents : Nat) : Prop :=
  coveredBy421 ∧ 100000 < costCents

/-- C-64.1 Appendix 2, E-3.3 425. Sixty-day claim and late-payment bar for covered claims. -/
def claimsPresentedWithinWindow (coveredExpenseNotNonAffiliatedElectorExpense correctRecipient : Prop) (daysAfterPoll : Nat) : Prop :=
  coveredExpenseNotNonAffiliatedElectorExpense ∧ correctRecipient ∧ 0 < daysAfterPoll ∧ daysAfterPoll ≤ 60

/-- C-64.1 Appendix 2, E-3.3 426. One dollar per elector plus independently established supplement. -/
def nationalCommitteeSpendingCap (electors certifiedSupplementCents : Nat) : Nat :=
  100 * electors + certifiedSupplementCents

/-- C-64.1 Appendix 2, E-3.3 427. Greater of initial or revised electoral list count. -/
def referendumCountForCap (listOnWrit revisedList : Nat) : Nat :=
  max listOnWrit revisedList

/-- C-64.1 Appendix 2, E-3.3 434. Ninety-day expense return deadline for relevant agents. -/
def regulatedExpenseReturnWithinDeadline (daysAfterPoll : Nat) : Prop :=
  0 < daysAfterPoll ∧ daysAfterPoll ≤ 90

/-- C-64.1 Appendix 2, E-3.3 441. Permitted purposes for fund assets retained after filing. -/
def remainingFundUseAllowed (political religious scientific charitable : Prop) : Prop :=
  political ∨ religious ∨ scientific ∨ charitable

/-- C-64.1 Appendix 2, E-3.3 445. Limited avenues for official agent to pay contested claim. -/
def contestedClaimPaymentAllowed (officialAgent judgmentAfterHearing consentOrSettlement chiefAllows noCommitteeObjects goodFaithError : Prop) : Prop :=
  officialAgent ∧ ((judgmentAfterHearing ∧ ¬ consentOrSettlement) ∨ (chiefAllows ∧ noCommitteeObjects ∧ goodFaithError))

/-- C-64.1 Appendix 2, E-3.3 448. Chief Judge of Court of Québec and three clear days’ notice to required recipients. -/
def applicationHearingGate (chiefJudge recipientsNotified : Prop) (clearDays : Nat) : Prop :=
  chiefJudge ∧ recipientsNotified ∧ 3 ≤ clearDays

/-- C-64.1 Appendix 2, E-3.3 457.2. Individual elector or unincorporated natural-person group with majority qualified. -/
def neutralIntervenorEligibility (individualQualifiedElector unincorporatedNaturalPersonGroup : Prop) (qualifiedElectors members : Nat) : Prop :=
  individualQualifiedElector ∨ (unincorporatedNaturalPersonGroup ∧ qualifiedElectors ≤ members ∧ members < 2 * qualifiedElectors)

/-- C-64.1 Appendix 2, E-3.3 457.2. Only elector unable to join national committee may apply as non-affiliated elector. -/
def nonAffiliatedElectorEligibility (qualifiedElector cannotJoinNationalCommittee : Prop) : Prop :=
  qualifiedElector ∧ cannotJoinNationalCommittee

/-- C-64.1 Appendix 2, E-3.3 457.8. Returning officer’s list due by tenth day preceding polling day. -/
def authorizationListTiming (daysBeforePoll : Nat) : Prop :=
  10 ≤ daysBeforePoll

/-- C-64.1 Appendix 2, E-3.3 457.12. Covered private intervenors or representatives may not join or contribute to committee during period. -/
def committeeAffiliationProhibited (duringReferendum electorIntervenorOrIntervenorRepresentative joinsOrContributes : Prop) : Prop :=
  duringReferendum ∧ electorIntervenorOrIntervenorRepresentative ∧ joinsOrContributes

/-- C-64.1 Appendix 2, E-3.3 457.13. Expense within stated neutral purpose with no direct promotion or opposition. -/
def neutralIntervenorExpenseAllowed (withinApplicationPurpose directlyPromotesOrOpposesEitherOption : Prop) : Prop :=
  withinApplicationPurpose ∧ ¬ directlyPromotesOrOpposesEitherOption

/-- C-64.1 Appendix 2, E-3.3 457.13. Non-affiliated expenses must promote the declared option. -/
def nonAffiliatedExpensePurposeAllowed (promotesOptionStatedInApplication : Prop) : Prop :=
  promotesOptionStatedInApplication

/-- C-64.1 Appendix 2, E-3.3 563. Daily late fine for specified returns or reports. -/
def lateFilingFineDollars (daysLate : Nat) : Nat :=
  50 * daysLate

/-- C-64.1 Appendix 2, E-3.3 564. Fine range for substituted first paragraph. -/
def listedContraventionFineRange (dollars : Nat) : Prop :=
  500 ≤ dollars ∧ dollars ≤ 10000

/-- C-64.1 Appendix 2, E-3.3 Schedule II. Removes the five listed section references from the original schedule heading. -/
def oathScheduleReferenceRetained (originallyListed : Prop) (originalSectionNumber : Nat) : Prop :=
  originallyListed ∧ originalSectionNumber ∉ [481, 499, 509, 529, 534]

end QuebecLaw.Referendum.Appendix2Positions177To265
