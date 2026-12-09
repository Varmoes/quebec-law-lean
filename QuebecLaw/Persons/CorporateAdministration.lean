namespace QuebecLaw.Persons

inductive CorporateBoardPower where
  | manageAffairs
  | createManagementPosition
  | createOtherOrgan
  | delegateSelectedPower
  | adoptAndImplementManagementBylaw

/-- Article 335. -/
def boardMayExerciseEnumeratedPower (_power : CorporateBoardPower) : Bool := true

def managementBylawRequiresApprovalAtNextGeneralMeeting : Bool := true

/-- Article 336. The caller supplies the applicable director-vote denominator. -/
def boardDecisionHasMajority (affirmativeVotes applicableDirectorVotes : Nat) : Bool :=
  decide (affirmativeVotes ≤ applicableDirectorVotes) &&
    decide (applicableDirectorVotes < 2 * affirmativeVotes)

inductive DirectorDecisionResponsibility where
  | ordinaryResponsibilityWithOtherDirectors
  | dissentException
  | presumedNotToHaveApproved
  deriving DecidableEq

/-- Article 337. The absence branch is a rebuttable presumption. -/
def directorDecisionResponsibility (absent requestedDissentRecorded : Bool) :
    DirectorDecisionResponsibility :=
  if absent then .presumedNotToHaveApproved
  else if requestedDissentRecorded then .dissentException
  else .ordinaryResponsibilityWithOtherDirectors

/-- Article 338. -/
def directorDesignationMeetsArticle338 (designatedByMembers expressConsent : Bool) : Bool :=
  designatedByMembers && expressConsent

/-- Article 339. -/
def ordinaryDirectorTermYears : Nat := 1

def directorTermContinuesAtExpiry (revoked : Bool) : Bool := !revoked

/-- Article 340. Vacancies alone do not prevent board action. -/
def directorsFillBoardVacancies : Bool := true

def remainingDirectorsMayConveneDespiteVacancies (remaining quorum : Nat) : Bool :=
  decide (0 < remaining) && decide (remaining < quorum)

inductive BlockedBoardAct where
  | conservatory
  | requiringImmediateAction
  | other

/-- Article 341. The supplied blockage must arise from an impediment or systematic opposition. -/
def remainingDirectorsMayActAlone
    (blockedRequiredVotingProportion : Bool) (kind : BlockedBoardAct)
    (courtAuthorized : Bool) : Bool :=
  blockedRequiredVotingProportion && match kind with
    | .conservatory => true
    | .requiringImmediateAction => courtAuthorized
    | .other => false

inductive CorporateBoardCourtRelief where
  | exemptVotingProportion
  | divideDuties
  | grantCastingVote
  | otherAppropriateOrder

def courtMayGrantBlockedBoardRelief
    (_kind : CorporateBoardCourtRelief)
    (blockagePersists administrationSeriouslyImpeded applicationByInterestedPerson : Bool) :
    Bool :=
  blockagePersists && administrationSeriouslyImpeded && applicationByInterestedPerson

inductive CorporateBoardRecord where
  | memberList
  | necessaryBook
  | necessaryRegister

/-- Article 342. -/
def CorporateBoardRecord.boardMustKeep (_record : CorporateBoardRecord) : Bool := true
def CorporateBoardRecord.belongsToLegalPerson (_record : CorporateBoardRecord) : Bool := true
def CorporateBoardRecord.memberMayAccess (_record : CorporateBoardRecord) : Bool := true

/-- Article 343. -/
def boardMayDesignateBooksAndRegistersCustodian : Bool := true

def custodianCopyProvesContents
    (issuedByBoardDesignatedCustodian copiedFromDepositedDocument contraryProof : Bool) : Bool :=
  issuedByBoardDesignatedCustodian && copiedFromDepositedDocument && !contraryProof

/-- Article 344. Participants must be able to communicate directly and immediately. -/
def boardMayParticipateThroughCommunicationMeans
    (allDirectorsAgree allParticipantsCanCommunicateDirectlyAndImmediately : Bool) : Bool :=
  allDirectorsAgree && allParticipantsCanCommunicateDirectlyAndImmediately

/-- Article 345. Calendar intervals are supplied as classified facts. -/
def annualGeneralMeetingConvocationMeetsArticle345
    (byBoardOrItsDirections withinSixMonthsAfterFinancialClose : Bool) : Bool :=
  byBoardOrItsDirections && withinSixMonthsAfterFinancialClose

def firstGeneralMeetingTimingMeetsArticle345 (heldWithinSixMonthsOfConstitution : Bool) : Bool :=
  heldWithinSixMonthsOfConstitution

structure CorporateAnnualMeetingNotice where
  dateTimeAndPlace : Bool
  includesAgenda : Bool
  sentToEachEligibleMember : Bool
  daysBeforeMeeting : Nat

/-- Article 346. Ordinary business need not be stated on the agenda. -/
def CorporateAnnualMeetingNotice.meetsArticle346 (facts : CorporateAnnualMeetingNotice) : Bool :=
  facts.dateTimeAndPlace && facts.includesAgenda && facts.sentToEachEligibleMember &&
    decide (10 ≤ facts.daysBeforeMeeting ∧ facts.daysBeforeMeeting ≤ 45)

/-- Article 347. -/
def annualGeneralMeetingNoticeHasRequiredFinancialStatements
    (balanceSheet precedingPeriodIncomeStatement debtsAndClaimsStatement : Bool) : Bool :=
  balanceSheet && precedingPeriodIncomeStatement && debtsAndClaimsStatement

/-- Article 348. A member's ability to raise an annual-meeting question is modeled separately. -/
def generalMeetingMayDeliberateOnBusiness
    (onAgenda allMembersEntitledToNoticePresent allThoseMembersConsent : Bool) : Bool :=
  onAgenda || (allMembersEntitledToNoticePresent && allThoseMembersConsent)

def memberMayRaiseQuestionOfInterestAtAnnualMeeting
    (annualMeeting questionOfInterestToLegalPersonOrMembers : Bool) : Bool :=
  annualMeeting && questionOfInterestToLegalPersonOrMembers

/-- Article 349 on facts where both the member and vote majorities are verified.
    The bilingual texts describe the denominator differently. -/
def quorumMeetsBothArticle349Formulations
    (eligibleMembers presentOrRepresentedMembers eligibleVotes presentOrRepresentedVotes : Nat) :
    Bool :=
  decide (presentOrRepresentedMembers ≤ eligibleMembers) &&
    decide (presentOrRepresentedVotes ≤ eligibleVotes) &&
    decide (eligibleMembers < 2 * presentOrRepresentedMembers) &&
    decide (eligibleVotes < 2 * presentOrRepresentedVotes)

/-- Article 350. -/
def memberMayBeRepresentedAtMeeting (writtenMandateForRepresentation : Bool) : Bool :=
  writtenMandateForRepresentation

/-- Article 351. -/
def generalMeetingDecisionHasMajority (affirmativeVotes votesCast : Nat) : Bool :=
  decide (affirmativeVotes ≤ votesCast) && decide (votesCast < 2 * affirmativeVotes)

inductive CorporateGeneralMeetingVoteMethod where
  | showOfHands
  | secretBallot
  deriving DecidableEq

def generalMeetingVoteMethod (secretBallotRequested : Bool) : CorporateGeneralMeetingVoteMethod :=
  if secretBallotRequested then .secretBallot else .showOfHands

/-- Article 352. Compare vote shares using exact integer arithmetic. -/
def membersMayRequireGeneralMeeting
    (membersVotes eligibleVotes : Nat) (writtenNoticeSpecifiesBusiness : Bool) : Bool :=
  decide (0 < eligibleVotes ∧ membersVotes ≤ eligibleVotes ∧ eligibleVotes ≤ 10 * membersVotes) &&
    writtenNoticeSpecifiesBusiness

def signatoryMayConveneRequestedGeneralMeeting
    (validRequest signatory failedToActWithin21DaysAfterReceipt : Bool) : Bool :=
  validRequest && signatory && failedToActWithin21DaysAfterReceipt

def legalPersonMustReimburseMeetingExpense
    (memberIncurredUsefulExpenseToHoldRequestedMeeting meetingDecidedOtherwise : Bool) : Bool :=
  memberIncurredUsefulExpenseToHoldRequestedMeeting && !meetingDecidedOtherwise

/-- Article 353. -/
def corporateMeetingNoticeWaived
    (expressWaiver present attendingToObjectToIrregularNotice : Bool) : Bool :=
  expressWaiver || (present && !attendingToObjectToIrregularNotice)

/-- Article 354. Applies to board, member and other organ resolutions. -/
def corporateWrittenResolutionEquivalentToMeetingResolution
    (inWriting signedByAllQualifiedVoters : Bool) : Bool :=
  inWriting && signedByAllQualifiedVoters

def corporateWrittenResolutionCopyMustBeKeptWithMinutes : Bool := true

end QuebecLaw.Persons
