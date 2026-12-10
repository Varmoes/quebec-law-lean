namespace QuebecLaw.Referendum.Appendix2Positions001To088

/-- Verify the Election Act provision and its version in force for the
referendum, compatibility of the appendix adaptation with that version, and
any controlling Referendum Act rule. See C-64.1, ss. 44–45. -/
structure Applicability where
  verifiedCompatibleBaseAndReferendumApplicability : Prop

/-- Adapted s. 3. Domicile choice for a Member representing another division. -/
def memberDomicileChoice (law : Applicability)
    (memberRepresentsDifferentDivision : Prop)
    (subdivisionOfDomicile subdivisionOfMembersMainOfficeInRepresentedDivision : Prop) : Prop :=
  law.verifiedCompatibleBaseAndReferendumApplicability ∧ memberRepresentsDifferentDivision ∧
    (subdivisionOfDomicile ∨ subdivisionOfMembersMainOfficeInRepresentedDivision)

/-- Adapted s. 46. Written notice of resignation and the specified return deadline.
The applicable base edition and FR/EN wording govern the rest of the filing rule. -/
def officialAgentResignationProcess (law : Applicability)
    (writtenNoticeToNationalCommitteeChair regulatedExpensesReturnToNationalCommittee : Prop)
    (daysAfterResignation : Nat) : Prop :=
  law.verifiedCompatibleBaseAndReferendumApplicability ∧ writtenNoticeToNationalCommitteeChair ∧
    regulatedExpensesReturnToNationalCommittee ∧ daysAfterResignation ≤ 30

/-- Adapted s. 60. Collecting after polling day is limited to debt payment. -/
def contributionCollectionWindow (law : Applicability)
    (officialAgentOfNationalCommittee afterPollingDay payingRegulatedExpenseDebt : Prop) : Prop :=
  law.verifiedCompatibleBaseAndReferendumApplicability ∧ officialAgentOfNationalCommittee ∧
    (afterPollingDay → payingRegulatedExpenseDebt)

/-- Adapted s. 66. The chair promptly gives the Chief Electoral Officer written notice. -/
def chairResignationNotification (law : Applicability)
    (nationalCommitteeChairResigned promptWrittenNoticeToChiefElectoralOfficer : Prop) : Prop :=
  law.verifiedCompatibleBaseAndReferendumApplicability ∧
    (nationalCommitteeChairResigned → promptWrittenNoticeToChiefElectoralOfficer)

/-- Adapted s. 88. The retained exceptions require classification against the
verified base. Named substitutions are kept separate from those exceptions. -/
def referendumContribution (law : Applicability)
    (moneyGoodsOrServicesToNationalCommitteeForReferendumOption : Prop)
    (authorizedPartyLoanAtCurrentMarketRate equitableFreeMediaForAllNationalCommittees
      qualifyingFundTransfer otherRetainedException : Prop) : Prop :=
  law.verifiedCompatibleBaseAndReferendumApplicability ∧
    moneyGoodsOrServicesToNationalCommitteeForReferendumOption ∧
    ¬ (authorizedPartyLoanAtCurrentMarketRate ∨ equitableFreeMediaForAllNationalCommittees ∨
      qualifyingFundTransfer ∨ otherRetainedException)

/-- Adapted s. 91. The amount aggregates one elector's contributions to one
committee in one referendum. -/
def referendumContributionCap (law : Applicability) (aggregateCents : Nat) : Prop :=
  law.verifiedCompatibleBaseAndReferendumApplicability ∧ aggregateCents ≤ 300000

/-- Adapted s. 92. Verified rule for the authority relationship is supplied as
a fact because the paired wording joins the responsibility and designation
requirements differently. -/
def referendumSolicitationGate (law : Applicability)
    (authorityUnderAdaptedOfficialAgentRuleVerified : Prop) : Prop :=
  law.verifiedCompatibleBaseAndReferendumApplicability ∧ authorityUnderAdaptedOfficialAgentRuleVerified

/-- Adapted s. 94. Local agent exercises the powers in ss. 92, 93 and 96 in the
division of appointment. -/
def localAgentStatutoryPower (law : Applicability)
    (appointedForDivision : Prop) (sectionNumber : Nat) : Prop :=
  law.verifiedCompatibleBaseAndReferendumApplicability ∧ appointedForDivision ∧
    sectionNumber ∈ [92, 93, 96]

/-- Adapted s. 105. Loan principal and interest precede return transmission. -/
def loanPaidBeforeRegulatedExpensesReturn (law : Applicability)
    (principalPaid interestPaid beforeReturnSent : Prop) : Prop :=
  law.verifiedCompatibleBaseAndReferendumApplicability ∧ principalPaid ∧ interestPaid ∧ beforeReturnSent

/-- Adapted s. 146. Transmittal by the returning officer to the delegates and
computer-form transmittal by the Chief Electoral Officer to the committees. -/
def electorListsTransmission (law : Applicability)
    (daysBeforePolling : Nat) (allThreeListsSentToEachOfficialDelegate : Prop)
    (computerAndDuplicateCopies chiefElectoralOfficerSentComputerCopiesToCommittees : Prop) : Prop :=
  law.verifiedCompatibleBaseAndReferendumApplicability ∧ 27 ≤ daysBeforePolling ∧
    allThreeListsSentToEachOfficialDelegate ∧ computerAndDuplicateCopies ∧
    chiefElectoralOfficerSentComputerCopiesToCommittees

/-- Adapted s. 182. Returning officer communicates selected places to each class. -/
def selectedPlacesNotice (law : Applicability)
    (chiefElectoralOfficerInformed nationalCommitteesInformed officialDelegatesInformed : Prop) : Prop :=
  law.verifiedCompatibleBaseAndReferendumApplicability ∧ chiefElectoralOfficerInformed ∧
    nationalCommitteesInformed ∧ officialDelegatesInformed

/-- Adapted s. 184. Two revisors based on the two ranked committees' official
delegate recommendations and a calendar deadline. -/
def revisorsAppointmentRequirements (law : Applicability)
    (numberOfRevisors : Nat)
    (byWednesdayOfFourthWeekBeforePollWeek strongestCommitteeDelegateRecommendation
      secondCommitteeDelegateRecommendation : Prop) : Prop :=
  law.verifiedCompatibleBaseAndReferendumApplicability ∧ numberOfRevisors = 2 ∧
    byWednesdayOfFourthWeekBeforePollWeek ∧ strongestCommitteeDelegateRecommendation ∧
    secondCommitteeDelegateRecommendation

/-- Adapted s. 188. The recommendation of the largest committee identifies
the vice-chair of the board of revisors. -/
def revisorIsViceChair (law : Applicability)
    (revisorRecommendedByCommitteeWithMostMembers : Prop) : Prop :=
  law.verifiedCompatibleBaseAndReferendumApplicability ∧ revisorRecommendedByCommitteeWithMostMembers

/-- Adapted s. 189. Returning officer posts and distributes each board's list. -/
def appointedRevisorsListPublication (law : Applicability)
    (postedAtReturningOffice sentToChiefElectoralOfficer sentToCommittees
      sentToEachOfficialDelegate : Prop) : Prop :=
  law.verifiedCompatibleBaseAndReferendumApplicability ∧ postedAtReturningOffice ∧
    sentToChiefElectoralOfficer ∧ sentToCommittees ∧ sentToEachOfficialDelegate

/-- Adapted ss. 248–249. A covered employee requests unpaid leave from the writ
date. Leave starts on the requested date and ends 30 or 90 days after polling,
according to the employee's capacity. -/
inductive LeaveRole where
  | committeeChair
  | officialDelegate
  | officialAgent

def referendumEmploymentLeave (law : Applicability) (role : LeaveRole)
    (employeeInRole writtenRequestOnOrAfterWrit unpaid startsOnRequestedDate : Prop)
    (endsDaysAfterPoll : Nat) : Prop :=
  law.verifiedCompatibleBaseAndReferendumApplicability ∧ employeeInRole ∧
    writtenRequestOnOrAfterWrit ∧ unpaid ∧ startsOnRequestedDate ∧
    endsDaysAfterPoll = (match role with
      | .committeeChair | .officialDelegate => 30
      | .officialAgent => 90)

/-- Adapted s. 260. After receiving the writ the returning officer publishes a
notice with the question, advance and ordinary polling times and named roles. -/
def referendumPollNotice (law : Applicability)
    (publishedByReturningOfficerAfterReceipt questionStated advancePollingTimesStated
      pollingDayAndHoursStated committeeAndOfficialNamesStated : Prop) : Prop :=
  law.verifiedCompatibleBaseAndReferendumApplicability ∧
    publishedByReturningOfficerAfterReceipt ∧ questionStated ∧ advancePollingTimesStated ∧
    pollingDayAndHoursStated ∧ committeeAndOfficialNamesStated

end QuebecLaw.Referendum.Appendix2Positions001To088
