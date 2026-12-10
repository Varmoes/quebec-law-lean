namespace QuebecLaw.MunicipalElections.Provisions401To440

/-- E-2.2 s. 325. Term continuation when no application is brought in time. -/
def councillorTermContinuesWithoutApplication (noApplicationInPrescribedTime : Prop) : Prop :=
  noApplicationInPrescribedTime

/-- E-2.2 s. 326. Dismissal basis for a valid application. -/
def dismissalGroundForTermConfirmation
    (disqualificationNotManifest ordinarySection318RouteRequired : Prop) : Prop :=
  disqualificationNotManifest ∧ ordinarySection318RouteRequired

/-- E-2.2 s. 327. No appeal from the specified judicial decision.. -/
def termConfirmationAppealAvailable : Prop :=
  False

/-- E-2.2 s. 328. Continuation after dismissal. -/
def councillorTermContinuesOnDismissal (applicationDismissed : Prop) : Prop :=
  applicationDismissed

/-- E-2.2 s. 329. Application to unstarted term and exclusion of continuation sections from prevention.. -/
def electedCandidateTermBeginningPrevented
    (notYetStarted applicableRuleWithin318Through328Excluding325And328 : Prop) : Prop :=
  notYetStarted ∧ applicableRuleWithin318Through328Excluding325And328

/-- E-2.2 s. 330. Vacancy on date of oath default.. -/
def officeVacantOnOathDefault (electedPersonInDefaultOfRequiredOath : Prop) : Prop :=
  electedPersonInDefaultOfRequiredOath

/-- E-2.2 s. 331. Ordinary vacancy and replacement exception. -/
def ordinaryPrematureTerminationVacancyOccurs
    (termEndedPrematurely judgmentNamesReplacement specialSection318ProcedureApplies : Prop) : Prop
      :=
  termEndedPrematurely ∧ ¬ judgmentNamesReplacement ∧ ¬ specialSection318ProcedureApplies

/-- E-2.2 s. 332. Vacancy day based on section 318–328 date or incumbent term expiry. -/
def officeVacancyDateWhenTermCannotStart
    (fixedEndDate incumbentExpiryDate : Nat) (incumbentStillServing : Bool) : Nat := if
      incumbentStillServing then incumbentExpiryDate else fixedEndDate

/-- E-2.2 s. 333. Thirty-day ministerial notice after ascertainment. -/
def vacancyMinisterNoticeTimely (daysSinceAscertainment : Nat) (ministerNotified : Prop) : Prop :=
  ministerNotified ∧ daysSinceAscertainment ≤ 30

/-- E-2.2 s. 334. Chapter exception for specified inter-term gap.. -/
def vacancyChapterExcludedForSpecifiedGap
    (vacancyUnder314Para3Or3141 betweenPriorExpiryAndElectedTermBeginning : Prop) : Prop :=
  vacancyUnder314Para3Or3141 ∧ betweenPriorExpiryAndElectedTermBeginning

/-- E-2.2 s. 335. Mandatory earlier by-election and separate late discretionary period.. -/
def vacancyByElectionMandatory (moreThanTwelveMonthsUntilGeneralElection : Prop) : Prop :=
  moreThanTwelveMonthsUntilGeneralElection

/-- E-2.2 s. 336. Near-election mayoral vacancy without a by-election order. -/
def interimMayorElectionRequired
    (withinTwelveMonthsOfGeneralElection councilOrderedByElection : Prop) : Prop :=
  withinTwelveMonthsOfGeneralElection ∧ ¬ councilOrderedByElection

/-- E-2.2 s. 337. Near-election councillor vacancy and overrides.. -/
def councillorVacancyWaitsForGeneralElection
    (withinTwelveMonthsOfGeneralElection councilOrderedByElection ministerIntervened : Prop) : Prop
      :=
  withinTwelveMonthsOfGeneralElection ∧ ¬ councilOrderedByElection ∧ ¬ ministerIntervened

/-- E-2.2 s. 338. Adapted general rules and double-candidacy exclusion.. -/
def generalElectionRuleAppliesToByElection
    (consistentChapterVThroughXRule doubleCandidacyUnder146Para2 : Prop) : Prop :=
  consistentChapterVThroughXRule ∧ ¬ doubleCandidacyUnder146Para2

/-- E-2.2 s. 339. Ordinary setting deadline and Sunday window. -/
def ordinaryByElectionPollingDayFixed
    (daysUntilDateSet : Nat) (pollSundayWithinFourMonths : Prop) : Prop :=
  daysUntilDateSet ≤ 30 ∧ pollSundayWithinFourMonths

/-- E-2.2 s. 342. Same council and specified warden disqualifications. -/
def byElectionCandidatePassesOfficeHoldingRule
    (holdsOtherOfficeOnSameCouncil municipalCouncilMember runningForWardenUnder210292 : Prop) : Prop
      :=
  ¬ holdsOtherOfficeOnSameCouncil ∧ ¬ (municipalCouncilMember ∧ runningForWardenUnder210292)

/-- E-2.2 s. 343. Ninety-day reuse gate. -/
def existingListMayBeReused (daysBetweenPriorRevisionAndPoll : Nat) (priorListInForce : Prop) : Prop :=
  priorListInForce ∧ daysBetweenPriorRevisionAndPoll ≤ 90

/-- E-2.2 s. 344. New list preparation window.. -/
def newByElectionListPreparedTimely (afterOrOnNoticePublication : Prop) (daysBeforePoll : Nat) : Prop :=
  afterOrOnNoticePublication ∧ 30 ≤ daysBeforePoll

/-- E-2.2 s. 345. Written ministerial notice and enumerated failures. -/
def ministerElectionFailureNoticeRequired
    (exceptionApplies requiredElectionNotHeld electionIncomplete seatsUnfilled
      quorumLostThroughVacancies : Prop) : Prop :=
  ¬ exceptionApplies ∧ (requiredElectionNotHeld ∨ electionIncomplete ∨ seatsUnfilled ∨
    quorumLostThroughVacancies)

/-- E-2.2 s. 346. Appointment gate. -/
def ministerialVacancyAppointmentPermitted
    (section345Event appointmentCandidateEligible : Prop) : Prop :=
  section345Event ∧ appointmentCandidateEligible

/-- E-2.2 s. 346.1. Authority and emergency gate. -/
def electionSuspensionOrPostponementPermitted
    (returningOfficerRequested chiefElectoralOfficerInformed safetyThreatFromEmergency
      unforeseeableSevereDisruption : Prop) : Prop :=
  returningOfficerRequested ∧ chiefElectoralOfficerInformed ∧ (safetyThreatFromEmergency ∨
    unforeseeableSevereDisruption)

/-- E-2.2 s. 347. Candidate leave request and timing. -/
def candidateLeaveRequired
    (employeeMunicipalCandidate writtenRequest submittedAfterElectionNoticePublication : Prop) :
      Prop :=
  employeeMunicipalCandidate ∧ writtenRequest ∧ submittedAfterElectionNoticePublication

/-- E-2.2 s. 348. Council member leave and aggregate cap. -/
def councillorLeaveRequired
    (councilMember writtenRequest requestedAfterDeclaration withinLongerOfEightYearsOrTwoTerms :
      Prop) : Prop :=
  councilMember ∧ writtenRequest ∧ requestedAfterDeclaration ∧ withinLongerOfEightYearsOrTwoTerms

/-- E-2.2 s. 349. Agent or deputy leave request and timing. -/
def electionAgentLeaveRequired
    (qualifyingOfficialAgentOrDeputy writtenRequest submittedAfterElectionNoticePublication : Prop)
      : Prop :=
  qualifyingOfficialAgentOrDeputy ∧ writtenRequest ∧ submittedAfterElectionNoticePublication

/-- E-2.2 s. 350. Leave starts on later applicable date and separate advance notice rule applies to early ending. -/
def electionLeaveStart (statusStart requestedStart : Nat) : Nat := max statusStart requestedStart

/-- E-2.2 s. 351. Partial leave requires specified days or hours.. -/
def partTimeElectionLeaveRequestComplies (partTimeRequested specifiedDaysOrHours : Prop) : Prop :=
  partTimeRequested → specifiedDaysOrHours

/-- E-2.2 s. 352. Retains non-remuneration benefits during specified leave.. -/
def nonRemunerationBenefitContinues
    (candidateAgentOrDeputyLeave benefitAttachedToEmployment remuneration : Prop) : Prop :=
  candidateAgentOrDeputyLeave ∧ benefitAttachedToEmployment ∧ ¬ remuneration

/-- E-2.2 s. 353. Continued participation and full premiums.. -/
def leavePlanParticipationMayContinue
    (writtenRequestAtLeaveStart existingPlan fullPremiumsIncludingEmployerPortionPaid : Prop) : Prop
      :=
  writtenRequestAtLeaveStart ∧ existingPlan ∧ fullPremiumsIncludingEmployerPortionPaid

/-- E-2.2 s. 354. Reinstatement and accrued benefits. -/
def postLeaveReinstatementConditions
    (leaveExpired : Prop) (reinstatedUnderSameOrBetterConditions retainsBenefitsMaintainedOnLeave :
      Prop) : Prop :=
  leaveExpired → reinstatedUnderSameOrBetterConditions ∧ retainsBenefitsMaintainedOnLeave

/-- E-2.2 s. 355. Prohibition of leave-based adverse action. -/
def leaveBasedAdverseActionProhibited (becauseOfLeave coveredAdverseAction : Prop) : Prop :=
  becauseOfLeave ∧ coveredAdverseAction

/-- E-2.2 s. 356. Concurrent-remedy priority. -/
def arbitratorMustRefuseConcurrentGrievance
    (tribunalComplaintAndGrievanceInvokedConcurrently : Prop) : Prop :=
  tribunalComplaintAndGrievanceInvokedConcurrently

/-- E-2.2 s. 357. Sixty-day initial statement and separate disclosure threshold for qualifying loans. -/
def initialCouncilInterestStatementTimely
    (daysAfterDeclaration : Nat) (writtenStatementFiledWithCouncil : Prop) : Prop :=
  daysAfterDeclaration ≤ 60 ∧ writtenStatementFiledWithCouncil

/-- E-2.2 s. 358. Annual filing window. -/
def annualCouncilInterestStatementTimely
    (filedWithCouncil atPrecedingSittingOrThroughLastRegularSitting : Prop) : Prop :=
  filedWithCouncil ∧ atPrecedingSittingOrThroughLastRegularSitting

/-- E-2.2 s. 359. Loss from tenth day until filing. -/
def councilSittingAttendanceRightLost (daysAfterDeadline : Nat) (statementStillUnfiled : Prop) : Prop :=
  10 ≤ daysAfterDeadline ∧ statementStillUnfiled

/-- E-2.2 s. 360. Per-sitting forfeiture. -/
def sittingRemunerationForfeited (rightToAttendSittingLost : Prop) : Prop :=
  rightToAttendSittingLost

/-- E-2.2 s. 360.1. Notice within sixty days. -/
def significantInterestChangeNoticeTimely
    (daysAfterChange : Nat) (significantChange writtenNoticeToClerk : Prop) : Prop :=
  significantChange → writtenNoticeToClerk ∧ daysAfterChange ≤ 60

/-- E-2.2 s. 361. Disclosure, abstention and departure for non-public sittings. -/
def pecuniaryInterestSittingConductComplies
    (presentWithCoveredPecuniaryInterest disclosesBeforeDiscussion
      abstainsFromDiscussionVotingAndInfluence nonPublicSitting leavesDuringDiscussionAndVote :
      Prop) : Prop :=
  presentWithCoveredPecuniaryInterest → disclosesBeforeDiscussion ∧
    abstainsFromDiscussionVotingAndInfluence ∧ (nonPublicSitting → leavesDuringDiscussionAndVote)

/-- E-2.2 s. 335. Discretionary by-election order close to the general election. -/
def lateTermByElectionOrderMayBeMade
    (daysSinceNotice : Nat) (withinTwelveMonthsOfGeneralElection : Prop) : Prop :=
  withinTwelveMonthsOfGeneralElection ∧ daysSinceNotice ≤ 15

/-- E-2.2 s. 350. Advance notice for voluntary early termination. -/
def earlyElectionLeaveTerminationNoticeTimely
    (councilMemberLeave : Bool) (noticeDays : Nat) : Prop :=
  (if councilMemberLeave then 30 else 5) ≤ noticeDays

/-- E-2.2 s. 357. The balance of a qualifying loan must exceed two thousand dollars. -/
def qualifyingLoanDisclosable (balanceDollars : Nat) (qualifyingLoan : Prop) : Prop :=
  qualifyingLoan ∧ 2000 < balanceDollars

end QuebecLaw.MunicipalElections.Provisions401To440
