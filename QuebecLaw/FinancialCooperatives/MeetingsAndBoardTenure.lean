namespace QuebecLaw.FinancialCooperatives.MeetingsAndBoardTenure

/-- C-67.3, s. 217. By-law procedure for elections to either board. -/
def electionProcedureComplies (coveredBoardElection followsCreditUnionByLaws : Prop) : Prop :=
  coveredBoardElection ∧ followsCreditUnionByLaws

/-- C-67.3, s. 217.1. Remote participation and vote conditions. -/
def remoteMeetingTermsAvailable (byLawsAuthorize federationAuthorizesEquipment instantCommunication votePossible : Prop) : Prop :=
  byLawsAuthorize ∧ federationAuthorizesEquipment ∧ instantCommunication ∧ votePossible

/-- C-67.3, s. 218. Special resolution and delegated board enactment. -/
def byLawEnactmentGrounds (generalMeetingSpecialResolution subjectsDelegatedByGeneralMeeting followsFederationStandards : Prop) : Prop :=
  generalMeetingSpecialResolution ∨ (subjectsDelegatedByGeneralMeeting ∧ followsFederationStandards)

/-- C-67.3, s. 219. Unanimous eligible signatures give meeting-equivalent force. -/
def generalResolutionHasMeetingForce (allEligibleMembersSigned : Prop) : Prop :=
  allEligibleMembersSigned

/-- C-67.3, s. 220. Prima facie evidence where no ballot is demanded. -/
def chairDeclarationPrimaFacieEvidence (ballotDemanded chairDeclaredCarried enteredInMinutes : Prop) : Prop :=
  ¬ ballotDemanded ∧ chairDeclaredCarried ∧ enteredInMinutes

/-- C-67.3, s. 221. Annual meeting’s four-month window. -/
def annualMeetingTimely (withinFourMonthsOfFiscalYearEnd : Prop) : Prop :=
  withinFourMonthsOfFiscalYearEnd

/-- C-67.3, s. 222. Statutory or by-law actor decides a special meeting is advisable. -/
def specialMeetingCallPower (permittedActor considersAdvisable : Prop) : Prop :=
  permittedActor ∧ considersAdvisable

/-- C-67.3, s. 223. Requisition threshold and statement of business. -/
def specialMeetingRequisitionComplies (thresholdMet specifiedMatters : Prop) : Prop :=
  thresholdMet ∧ specifiedMatters

/-- C-67.3, s. 223.1. Five classes of excluded business. -/
def requisitionBusinessExcluded (alreadyCalled outsideMemberPowers seeksPersonalRelief lacksSignificantConnection rejectedWithinPrecedingYear : Prop) : Prop :=
  alreadyCalled ∨ outsideMemberPowers ∨ seeksPersonalRelief ∨ lacksSignificantConnection ∨ rejectedWithinPrecedingYear

/-- C-67.3, s. 224. Thirty-day lapse and substitute callers. -/
def requisitionersMayCall (noCallWithinThirtyDays federationRequisition twoSigningMembers : Prop) : Prop :=
  noCallWithinThirtyDays ∧ (federationRequisition ∨ twoSigningMembers)

/-- C-67.3, s. 225. Special meeting restricted to noticed matters. -/
def specialMeetingMatterAllowed (includedInNotice : Prop) : Prop :=
  includedInNotice

/-- C-67.3, s. 226. Identifies the two organs apart from the general meeting. -/
def creditUnionHasSeparateBoardOrgan (directorsBoard supervisionBoard : Prop) : Prop :=
  directorsBoard ∨ supervisionBoard

/-- C-67.3, s. 227. Civil Code and offence bars and six additional grounds. -/
def candidateDisqualified (civilCodeDisqualified dishonestyConvictionWithoutPardon recentNonFounder auxiliaryMember disqualifyingEmployment sitsOnOtherBoard otherUnionOfficerOrEmployee dismissedWithinFiveYearsUnderCoveredProvision : Prop) : Prop :=
  civilCodeDisqualified ∨ dishonestyConvictionWithoutPardon ∨ recentNonFounder ∨ auxiliaryMember ∨ disqualifyingEmployment ∨ sitsOnOtherBoard ∨ otherUnionOfficerOrEmployee ∨ dismissedWithinFiveYearsUnderCoveredProvision

/-- C-67.3, s. 228. Continuation in office after expiration pending re-election or replacement. -/
def boardMemberHoldsOver (termExpired reelectedOrReplaced : Prop) : Prop :=
  termExpired ∧ ¬ reelectedOrReplaced

/-- C-67.3, s. 229. Board size reduction preserves the term of continuing members. -/
def boardSizeReductionPreservesTerm (boardSizeReduced remainsInOffice : Prop) : Prop :=
  boardSizeReduced ∧ remainsInOffice

/-- C-67.3, s. 230. Resignation by notice stating reasons. -/
def resignationNoticeComplies (noticeGiven includesReasons : Prop) : Prop :=
  noticeGiven ∧ includesReasons

/-- C-67.3, s. 231. Correct recipients for a resigning board member. -/
def resignationRecipientsComply (toCreditUnion federationMember toAuthority toFederation : Prop) : Prop :=
  toCreditUnion ∧ ((federationMember ∧ toFederation) ∨ (¬ federationMember ∧ toAuthority))

/-- C-67.3, s. 232. General meeting dismissal with timely written notice and reasons. -/
def generalMeetingDismissalGroundsMet (annualOrSpecialMeeting timelyWrittenNotice includesGroundsPlaceDateAndTime : Prop) : Prop :=
  annualOrSpecialMeeting ∧ timelyWrittenNotice ∧ includesGroundsPlaceDateAndTime

/-- C-67.3, s. 233. Minutes, delivery and copies in dismissal cases. -/
def dismissalRecordAndNoticeComply (minutesStateJustifyingFacts memberNoticeWithinFifteenDays reasonsAndProofOfReceipt federationCopyWithinFifteenDays : Prop) : Prop :=
  minutesStateJustifyingFacts ∧ memberNoticeWithinFifteenDays ∧ reasonsAndProofOfReceipt ∧ federationCopyWithinFifteenDays

/-- C-67.3, s. 234. Same-meeting vacancy election subject to notice and federation authority. -/
def dismissalVacancyElectionAvailable (dismissalMeeting noticeMentionsElection federationPowerBarsElection : Prop) : Prop :=
  dismissalMeeting ∧ noticeMentionsElection ∧ ¬ federationPowerBarsElection

/-- C-67.3, s. 235. Trigger for a special meeting request to fill vacancies. -/
def vacancyCallAvailable (quorumImpossibleDueToVacancies qualifyingCaller : Prop) : Prop :=
  quorumImpossibleDueToVacancies ∧ qualifyingCaller

/-- C-67.3, s. 236. Federation permission and standards for members other than the board president. -/
def federatedBoardRemunerationAllowed (boardPresident federationPermitsOffice remunerationFollowsStandards : Prop) : Prop :=
  boardPresident ∨ (federationPermitsOffice ∧ remunerationFollowsStandards)

/-- C-67.3, s. 236.1. A nonfederated credit union’s by-laws determine board remuneration. -/
def nonfederatedBoardRemunerationAllowed (nonFederatedUnion byLawsPermitOffice byLawsSpecifyAmount : Prop) : Prop :=
  nonFederatedUnion ∧ byLawsPermitOffice ∧ byLawsSpecifyAmount

/-- C-67.3, s. 237. Unanimous consent and simultaneous communication for deemed attendance. -/
def remoteBoardAttendanceDeemed (allMembersConsent communicatesInstantaneously participant : Prop) : Prop :=
  allMembersConsent ∧ communicatesInstantaneously ∧ participant

/-- C-67.3, s. 238. Written resolution signed by all eligible board voters. -/
def writtenBoardResolutionHasMeetingForce (written allEligibleBoardMembersSigned : Prop) : Prop :=
  written ∧ allEligibleBoardMembersSigned

/-- C-67.3, s. 239. Written waiver and attendance subject to express objection. -/
def boardNoticeWaived (writtenWaiver attended solelyObjectsToIrregularNotice : Prop) : Prop :=
  writtenWaiver ∨ (attended ∧ ¬ solelyObjectsToIrregularNotice)

/-- C-67.3, s. 240. Majority of votes cast and chair’s casting vote on tie. -/
def boardDecisionCarried (votesFor votesAgainst : Nat) (chairCastsDecisiveVoteFor : Prop) : Prop :=
  votesAgainst < votesFor ∨ (votesFor = votesAgainst ∧ chairCastsDecisiveVoteFor)

/-- C-67.3, s. 241. Presumption of consent and timely recorded dissent request. -/
def boardConsentDeemed (present coveredResolutionOrAction requestedDissentRecordedBeforeEnd : Prop) : Prop :=
  present ∧ coveredResolutionOrAction ∧ ¬ requestedDissentRecordedBeforeEnd

/-- C-67.3, s. 242. Delegation of management or oversight powers to authorized recipients. -/
def boardManagementDelegationAvailable (coveredManagementPower officerManagerOrBoardCommittee : Prop) : Prop :=
  coveredManagementPower ∧ officerManagerOrBoardCommittee

/-- C-67.3, s. 242.1. Implementation and objectives of board and committee policy. -/
def boardPolicyComplies (implemented fostersIndependence fostersCompetence fostersDiversity : Prop) : Prop :=
  implemented ∧ fostersIndependence ∧ fostersCompetence ∧ fostersDiversity

end QuebecLaw.FinancialCooperatives.MeetingsAndBoardTenure
