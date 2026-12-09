namespace QuebecLaw.ProfessionalCode.HistoricalHumanResourcesOrderGovernance

/-- This regulation was replaced effective December 20, 2018. Establish
historical applicability independently for the meeting or governance act. -/
structure VerifiedHistoricalApplicability where
  archivedVersionGovernsActivity : Prop
  verified : archivedVersionGovernsActivity

/-- Section 1. Partial model of the 18-member board. -/
def boardSize (_ : VerifiedHistoricalApplicability) (directors : Nat) : Prop :=
  directors = 18

/-- Section 2. Partial model of the substitute vice-president gate. -/
def vicePresidentSubstitution (_ : VerifiedHistoricalApplicability) (presidentAbsentOrUnable designatedVicePresident : Prop) : Prop :=
  presidentAbsentOrUnable ∧ designatedVicePresident

/-- Section 3. Partial model of the Order secretary serves the board. -/
def boardSecretary (_ : VerifiedHistoricalApplicability) (orderSecretary : Prop) : Prop :=
  orderSecretary

/-- Section 4. Partial model of the five-day ordinary board meeting notice. -/
def ordinaryBoardNotice (_ : VerifiedHistoricalApplicability) (days : Nat) (written agenda allMembers : Prop) : Prop :=
  5 ≤ days ∧ written ∧ agenda ∧ allMembers

/-- Section 5. Partial model of the 48-hour extraordinary board meeting notice and agenda restriction. -/
def specialBoardNotice (_ : VerifiedHistoricalApplicability) (hours : Nat) (written agenda allMembers onlyAgendaSubjects : Prop) : Prop :=
  48 ≤ hours ∧ written ∧ agenda ∧ allMembers ∧ onlyAgendaSubjects

/-- Section 5.1. Partial model of the remote board meeting conditions. -/
def effectiveRemoteParticipation (_ : VerifiedHistoricalApplicability) (canHearDirectly canParticipateEffectively : Prop) : Prop :=
  canHearDirectly ∧ canParticipateEffectively

/-- Section 6. Partial model of the board notice particulars. -/
def boardNoticeParticulars (_ : VerifiedHistoricalApplicability) (date time place : Prop) : Prop :=
  date ∧ time ∧ place

/-- Section 7. Partial model of the unanimous participation and notice waiver. -/
def waivedBoardNotice (_ : VerifiedHistoricalApplicability) (allParticipate allWaive : Prop) : Prop :=
  allParticipate ∧ allWaive

/-- Section 8. Partial model of the majority vote on ordinary agenda. -/
def ordinaryBoardAgendaMajority (_ : VerifiedHistoricalApplicability) (votes participating : Nat) : Prop :=
  votes ≤ participating ∧ participating < 2 * votes

/-- Section 9. Partial model of the vice-president chairing when president joins debate. -/
def alternateBoardChair (_ : VerifiedHistoricalApplicability) (presidentJoinsDebate statutoryVicePresident : Prop) : Prop :=
  presidentJoinsDebate ∧ statutoryVicePresident

/-- Section 10. Partial model of the board majority quorum. -/
def boardQuorum (_ : VerifiedHistoricalApplicability) (present total : Nat) : Prop :=
  present ≤ total ∧ total < 2 * present

/-- Section 12. Partial model of the request for secret board voting. -/
def boardSecretBallot (_ : VerifiedHistoricalApplicability) (presentMemberRequests : Prop) : Prop :=
  presentMemberRequests

/-- Section 13. Partial model of the closed-board default. -/
def boardClosedByDefault (_ : VerifiedHistoricalApplicability) (participatingMajorityDecidesOtherwise : Prop) : Prop :=
  ¬ participatingMajorityDecidesOtherwise

/-- Section 14. Partial model of the oath duty on election. -/
def boardDiscretionOath (_ : VerifiedHistoricalApplicability) (afterElection scheduleIIOathTaken : Prop) : Prop :=
  afterElection → scheduleIIOathTaken

/-- Section 17. Partial model of the disclosure, abstention and withdrawal on conflicts. -/
def boardConflictDuty (_ : VerifiedHistoricalApplicability) (conflict disclosed abstained withdrew : Prop) : Prop :=
  conflict → disclosed ∧ abstained ∧ withdrew

/-- Section 18. Partial model of the five-member executive committee. -/
def executiveSize (_ : VerifiedHistoricalApplicability) (members : Nat) : Prop :=
  members = 5

/-- Section 19. Partial model of the executive president functions. -/
def executivePresidentFunctions (_ : VerifiedHistoricalApplicability) (chairs coordinates ensuresContinuity : Prop) : Prop :=
  chairs ∧ coordinates ∧ ensuresContinuity

/-- Section 20. Partial model of the primary substitute gate. -/
def primaryExecutiveSubstitution (_ : VerifiedHistoricalApplicability) (designatedPrimaryVicePresident presidentAbsentUnableOrJoinsDebate : Prop) : Prop :=
  designatedPrimaryVicePresident ∧ presidentAbsentUnableOrJoinsDebate

/-- Section 21. Partial model of the five-day ordinary executive session notice. -/
def ordinaryExecutiveNotice (_ : VerifiedHistoricalApplicability) (days : Nat) (written agenda allMembers : Prop) : Prop :=
  5 ≤ days ∧ written ∧ agenda ∧ allMembers

/-- Section 22. Partial model of the 24-hour extraordinary session and topic restriction. -/
def specialExecutiveNotice (_ : VerifiedHistoricalApplicability) (hours : Nat) (authorizedConvener allMembers onlyCalledSubjects : Prop) : Prop :=
  24 ≤ hours ∧ authorizedConvener ∧ allMembers ∧ onlyCalledSubjects

/-- Section 22.1. Partial model of the remote executive session conditions. -/
def effectiveRemoteExecutiveParticipation (_ : VerifiedHistoricalApplicability) (canHearDirectly canParticipateEffectively : Prop) : Prop :=
  canHearDirectly ∧ canParticipateEffectively

/-- Section 23. Partial model of the executive notice particulars. -/
def executiveNoticeParticulars (_ : VerifiedHistoricalApplicability) (date time place : Prop) : Prop :=
  date ∧ time ∧ place

/-- Section 24. Partial model of the unanimous executive notice waiver and participation. -/
def waivedExecutiveNotice (_ : VerifiedHistoricalApplicability) (allParticipate allWaive : Prop) : Prop :=
  allParticipate ∧ allWaive

/-- Section 25. Partial model of the executive majority quorum. -/
def executiveQuorum (_ : VerifiedHistoricalApplicability) (present total : Nat) : Prop :=
  present ≤ total ∧ total < 2 * present

/-- Section 26. Partial model of the executive secret ballot trigger. -/
def executiveSecretBallot (_ : VerifiedHistoricalApplicability) (memberRequests : Prop) : Prop :=
  memberRequests

/-- Section 27. Partial model of the special general meeting agenda limits. -/
def requestedExtraordinaryAgenda (_ : VerifiedHistoricalApplicability) (containsRequestedSubjects discussedOnlyAgendaSubjects : Prop) : Prop :=
  containsRequestedSubjects ∧ discussedOnlyAgendaSubjects

/-- Section 28. Partial model of the ten-day written route or unanimous consent. -/
def generalAgendaRequest (_ : VerifiedHistoricalApplicability) (days : Nat) (written sentToSecretaryAtHeadOffice unanimousMembersPresent : Prop) : Prop :=
  (10 ≤ days ∧ written ∧ sentToSecretaryAtHeadOffice) ∨ unanimousMembersPresent

/-- Section 29. Partial model of the 30-day general meeting notice. -/
def generalMeetingNotice (_ : VerifiedHistoricalApplicability) (days : Nat) (written sentToEachMembersRollAddress : Prop) : Prop :=
  30 ≤ days ∧ written ∧ sentToEachMembersRollAddress

/-- Section 30. Partial model of the general meeting notice particulars. -/
def generalNoticeParticulars (_ : VerifiedHistoricalApplicability) (date time place draftAgenda : Prop) : Prop :=
  date ∧ time ∧ place ∧ draftAgenda

/-- Section 31. Partial model of the alternative general meeting notices. -/
def annualAlternativeNotice (_ : VerifiedHistoricalApplicability) (days : Nat) (publicNotice publicationToAllRollAddresses : Prop) : Prop :=
  30 ≤ days ∧ (publicNotice ∨ publicationToAllRollAddresses)

/-- Section 32. Partial model of the 40-member assembly quorum. -/
def generalMeetingQuorum (_ : VerifiedHistoricalApplicability) (membersPresent : Nat) : Prop :=
  40 ≤ membersPresent

/-- Section 33. Partial model of the minutes where quorum fails within 60 minutes. -/
def generalQuorumFailureMinutes (_ : VerifiedHistoricalApplicability) (noQuorumWithinSixtyMinutes recordsAdjournmentAndNames : Prop) : Prop :=
  noQuorumWithinSixtyMinutes → recordsAdjournmentAndNames

/-- Section 34. Partial model of the ordinary majority and casting-vote route. -/
def generalMeetingDecision (_ : VerifiedHistoricalApplicability) (votes membersPresent : Nat) (tied presidentCastingVoteFor : Prop) : Prop :=
  votes ≤ membersPresent ∧ (membersPresent < 2 * votes ∨ tied ∧ presidentCastingVoteFor)

/-- Section 35. Partial model of the Montréal head office. -/
def officeInMontreal (_ : VerifiedHistoricalApplicability) (headOfficeWithinMontreal : Prop) : Prop :=
  headOfficeWithinMontreal

/-- Section 37. Partial model of the symbol and name requirements. -/
def orderDocumentMarkings (_ : VerifiedHistoricalApplicability) (graphicSymbol name : Prop) : Prop :=
  graphicSymbol ∧ name

/-- Section 38. Partial model of the fallback to Montréal university assembly guide. -/
def assemblyGuideFallback (_ : VerifiedHistoricalApplicability) (noCodeOrRegulationRuleResolves : Prop) : Prop :=
  noCodeOrRegulationRuleResolves

end QuebecLaw.ProfessionalCode.HistoricalHumanResourcesOrderGovernance
