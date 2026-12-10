namespace QuebecLaw.FinancialCooperatives.FederationBoardGovernance

/-- C-67.3, s. 308. Two federation organs apart from the general meeting. -/
def federationHasSeparateBoardOrgan (directorsBoard ethicsAndProfessionalConductBoard : Prop) : Prop :=
  directorsBoard ∨ ethicsAndProfessionalConductBoard

/-- C-67.3, s. 309. General meeting pool, by-law election route and president exception. -/
def directorSelectionWithinSection309 (president selectedFromGeneralMeetingMembers electedUnderByLaws : Prop) : Prop :=
  president ∨ selectedFromGeneralMeetingMembers ∨ electedUnderByLaws

/-- C-67.3, s. 310. Continuation in office after a term expires. -/
def federationBoardMemberHoldsOver (termExpired reelectedOrReplaced : Prop) : Prop :=
  termExpired ∧ ¬ reelectedOrReplaced

/-- C-67.3, s. 311. Continuing term after a reduction in board size. -/
def federationBoardSizeReductionPreservesTerm (boardSizeReduced remainsInOffice : Prop) : Prop :=
  boardSizeReduced ∧ remainsInOffice

/-- C-67.3, s. 312. Special meeting request where vacancies prevent quorum. -/
def federationVacancySpecialMeetingRequestAvailable (quorumImpossibleDueToVacancies twoFederationMembers boardMember : Prop) : Prop :=
  quorumImpossibleDueToVacancies ∧ (twoFederationMembers ∨ boardMember)

/-- C-67.3, s. 313. Notice of resignation and reasons. -/
def federationResignationNoticeComplies (noticeGiven includesReasons : Prop) : Prop :=
  noticeGiven ∧ includesReasons

/-- C-67.3, s. 314. Resignation notice sent to both recipients. -/
def federationResignationRecipientsComply (toFederation toAuthority : Prop) : Prop :=
  toFederation ∧ toAuthority

/-- C-67.3, s. 315. Reasons and details in written notice before general meeting dismissal. -/
def federationDismissalNoticeComplies (written sameLeadTimeAsMeetingNotice groundsAndLocationDateTime : Prop) : Prop :=
  written ∧ sameLeadTimeAsMeetingNotice ∧ groundsAndLocationDateTime

/-- C-67.3, s. 316. Minutes, proof of receipt and fifteen-day notice and copy duties. -/
def federationDismissalRecordComplies (minutesStateJustifyingFacts memberNoticeWithinFifteenDays reasonsAndProofOfReceipt authorityCopyWithinFifteenDays : Prop) : Prop :=
  minutesStateJustifyingFacts ∧ memberNoticeWithinFifteenDays ∧ reasonsAndProofOfReceipt ∧ authorityCopyWithinFifteenDays

/-- C-67.3, s. 317. Same-meeting replacement after notice of a possible election or designation. -/
def federationDismissalVacancyMayBeFilled (atDismissalMeeting meetingNoticeMentionsElectionOrDesignation : Prop) : Prop :=
  atDismissalMeeting ∧ meetingNoticeMentionsElectionOrDesignation

/-- C-67.3, s. 318. Deemed attendance by simultaneous communication with unanimous consent. -/
def federationRemoteBoardAttendanceDeemed (allMembersConsent instantCommunication participated : Prop) : Prop :=
  allMembersConsent ∧ instantCommunication ∧ participated

/-- C-67.3, s. 319. Unanimous eligible signatures give meeting-equivalent force. -/
def federationResolutionHasMeetingForce (allEligibleMembersSigned : Prop) : Prop :=
  allEligibleMembersSigned

/-- C-67.3, s. 320. Written or attendance-based waiver with an objection exception. -/
def federationBoardNoticeWaived (writtenWaiver attended solelyObjectsToIrregularNotice : Prop) : Prop :=
  writtenWaiver ∨ (attended ∧ ¬ solelyObjectsToIrregularNotice)

/-- C-67.3, s. 321. Majority or favourable casting vote on tie. -/
def federationBoardDecisionCarried (votesFor votesAgainst : Nat) (castingVoteFor : Prop) : Prop :=
  votesAgainst < votesFor ∨ (votesFor = votesAgainst ∧ castingVoteFor)

/-- C-67.3, s. 322. Deemed approval absent timely request to enter dissent. -/
def federationBoardApprovalDeemed (present resolutionOrMeasure dissentRequestedBeforeEnd : Prop) : Prop :=
  present ∧ resolutionOrMeasure ∧ ¬ dissentRequestedBeforeEnd

/-- C-67.3, s. 323. Precondition and aggregate cap for attendance allowances. -/
def attendanceAllowanceWithinMaximum (aggregate maximum : Nat) (generalMeetingSetMaximum boardSetAllowance : Prop) : Prop :=
  generalMeetingSetMaximum ∧ boardSetAllowance ∧ aggregate ≤ maximum

/-- C-67.3, s. 324. Delegation to an officer, manager or committee. -/
def federationManagementDelegationAvailable (managementPower officerManagerOrBoardCommittee : Prop) : Prop :=
  managementPower ∧ officerManagerOrBoardCommittee

/-- C-67.3, s. 324.1. Implementation and three stated policy objectives. -/
def federationBoardPolicyComplies (implemented fostersIndependence fostersCompetence fostersDiversity : Prop) : Prop :=
  implemented ∧ fostersIndependence ∧ fostersCompetence ∧ fostersDiversity

/-- C-67.3, s. 325. Selected board duties for policy, personnel, records and access. -/
def federationBoardSelectedDutiesMet (soundManagementPolicy ethicsPersonnel certifiedCopyOnRequest preservesRegisters : Prop) : Prop :=
  soundManagementPolicy ∧ ethicsPersonnel ∧ certifiedCopyOnRequest ∧ preservesRegisters

/-- C-67.3, s. 326. Director minimum and majority excluding chief managers and by-law disqualifications for the majority count. -/
def federationBoardCompositionComplies (directors eligible : Nat) : Prop :=
  5 ≤ directors ∧ eligible ≤ directors ∧ directors < 2 * eligible

/-- C-67.3, s. 327. By-laws may establish selection process and board formation. -/
def federationByLawSubjectAllowed (directorSelectionProcedure boardFormation : Prop) : Prop :=
  directorSelectionProcedure ∨ boardFormation

/-- C-67.3, s. 328. Civil Code, offence and five further grounds. -/
def federationDirectorDisqualified (civilCodeDisqualified unpardonedDishonesty federationOrMemberUnionEmployeeOtherThanChiefManager ethicsBoardMember employeeOfficerOrManagerOfOtherFederation dismissedWithinFiveYearsUnderCoveredProvision byLawDisqualification : Prop) : Prop :=
  civilCodeDisqualified ∨ unpardonedDishonesty ∨ federationOrMemberUnionEmployeeOtherThanChiefManager ∨ ethicsBoardMember ∨ employeeOfficerOrManagerOfOtherFederation ∨ dismissedWithinFiveYearsUnderCoveredProvision ∨ byLawDisqualification

/-- C-67.3, s. 329. Election from the board in relation to organization and annual meetings. -/
def officerElectionComplies (duringOrAfterCoveredMeeting electedFromBoard compliesWithByLaws : Prop) : Prop :=
  duringOrAfterCoveredMeeting ∧ electedFromBoard ∧ compliesWithByLaws

/-- C-67.3, s. 330. By-law sets numbers of renewals across both patterns. -/
def renewalLimitByLawComplies (specifiesNumber coversConsecutiveAndNonconsecutive : Prop) : Prop :=
  specifiesNumber ∧ coversConsecutiveAndNonconsecutive

/-- C-67.3, s. 333. Notice and director names and addresses within thirty days. -/
def directorChangeNoticeComplies (toAuthority withinThirtyDays listIncludesNamesAndAddresses : Prop) : Prop :=
  toAuthority ∧ withinThirtyDays ∧ listIncludesNamesAndAddresses

/-- C-67.3, s. 334. Default majority quorum under section 334. -/
def defaultFederationQuorumMet (members present : Nat) : Prop :=
  members < 2 * present

/-- C-67.3, s. 335. Procedure under section 265 and requested or own-initiative personnel action. -/
def federationUnionPersonnelActionGrounds (procedure265 metSupervisionBoardRequest qualifyingEmployeeOrOfficer federationInitiative nonperformingOfficerOrManager : Prop) : Prop :=
  procedure265 ∧ ((metSupervisionBoardRequest ∧ qualifyingEmployeeOrOfficer) ∨ (federationInitiative ∧ nonperformingOfficerOrManager))

/-- C-67.3, s. 336. Requested intervention for conflict resolution or applying ethics or conduct rules. -/
def federationEthicsInterventionGrounds (supervisionBoardRequest conflictOfInterest appliesEthicsOrConductRule prescribedInterventionProcedure : Prop) : Prop :=
  supervisionBoardRequest ∧ (conflictOfInterest ∨ appliesEthicsOrConductRule) ∧ prescribedInterventionProcedure

end QuebecLaw.FinancialCooperatives.FederationBoardGovernance
