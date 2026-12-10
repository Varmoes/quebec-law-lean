import Std

namespace QuebecLaw.Cooperatives.BoardEligibilityAndDecisions

/-- Section 79. -/
def specialMeetingMayDeliberateOrDecide (matterMentionedInNotice : Prop) : Prop :=
  matterMentionedInNotice

def specialNoticeCoversRequisition (requisitionMade reproducesRequisitionMatters
    identifiesMattersForDeliberationAndDecision : Prop) : Prop :=
  requisitionMade → reproducesRequisitionMatters ∧ identifiesMattersForDeliberationAndDecision

/-- Section 79.1. Each pair gives a section and its decimal label. -/
def sectionsApplicableToSpecialMeetingsWithAdaptations : List (Nat × Nat) := [(76, 2), (76, 3)]

/-- Section 80. -/
def boardSizeComplies (directors : Nat) (determinedByBylaw : Prop) : Prop :=
  3 ≤ directors ∧ determinedByBylaw

/-- Section 81. The employee restriction concerns the specified member types
and does not apply across every cooperative form. -/
def memberBasedEligibility (memberOrRepresentativeOfMemberEntity
    coveredEmployeeMember bylawAllowsEmployeeMember : Prop) : Prop :=
  memberOrRepresentativeOfMemberEntity ∧ (coveredEmployeeMember → bylawAllowsEmployeeMember)

def groupRepresentativeEligibility (representsQualifiedEntity formsGroupUnderSection83 : Prop) :
    Prop :=
  representsQualifiedEntity ∧ formsGroupUnderSection83

def collectivityDirectorEligibility (belongsToCollectivity nonMember nonSolidarityCooperative
    articlesStateOperatedInCollectivityInterest : Prop) : Prop :=
  belongsToCollectivity ∧ nonMember ∧ nonSolidarityCooperative ∧
    articlesStateOperatedInCollectivityInterest

/-- Section 81.1. -/
def additionalCandidateEligibility (authorizedByBylaw recommendedByBoardToMeeting : Prop) : Prop :=
  authorizedByBylaw ∧ recommendedByBoardToMeeting

/-- Section 81.1.1. Count the specified directors together. -/
def specialCategoryPositionsWithinCap (positionsHeld totalDirectorPositions : Nat) : Prop :=
  3 * positionsHeld ≤ totalDirectorPositions

/-- Section 81.2. -/
def minorEligibleByCooperativeObject (isMinor cooperativeObjectConcernsMinor : Prop) : Prop :=
  isMinor ∧ cooperativeObjectConcernsMinor

/-- Section 81.3. -/
def civilCodeDisqualificationBarsCooperativeDirectorship (disqualifiedUnderCivilCode : Prop) :
    Prop :=
  disqualifiedUnderCivilCode

/-- Section 82. -/
inductive BylawIneligibilityGround where
  | unpaidShareInstalmentOrOtherDueAmount | priorYearBusinessThresholdNotMet
  | applicableWorkerCooperativeBusinessOrWorkThresholdNotMet

def section82BylawIneligibilityApplies (_ground : BylawIneligibilityGround)
    (member bylawProvidesForGround : Prop) : Prop :=
  member ∧ bylawProvidesForGround

/-- Section 83. -/
def groupedElectionsBylawComplies (establishesGroupOrDistrictFormation
    allocatesSeats specifiesNominationAndElectionModalities : Prop) : Prop :=
  establishesGroupOrDistrictFormation ∧ allocatesSeats ∧ specifiesNominationAndElectionModalities

/-- Section 84. -/
def directorTermLengthComplies (years : Nat) (bylawRotationEnsuresContinuity : Prop) : Prop :=
  years = 1 ∨ ((years = 2 ∨ years = 3) ∧ bylawRotationEnsuresContinuity)

def directorRemainsAfterTermExpiry (expired reelectedOrReplaced : Prop) : Prop :=
  expired ∧ ¬ reelectedOrReplaced

/-- Section 84.1. -/
def directorRenewalWithinBylawLimit (priorRenewals : Nat) (maximumRenewals : Option Nat) : Prop :=
  match maximumRenewals with
  | none => True
  | some limit => priorRenewals < limit

/-- Section 84.2. -/
def directorResignationEffectiveDate (writtenNoticeReceived : Nat)
    (laterDateStated : Option Nat) : Nat :=
  max writtenNoticeReceived (laterDateStated.getD writtenNoticeReceived)

/-- Section 85. -/
def directorsMayFillVacancy (quorum candidateEligible fillsUnexpiredTerm : Prop) : Prop :=
  quorum ∧ candidateEligible ∧ fillsUnexpiredTerm

def mayDirectSpecialMeetingForVacancies (remainingDirectorsLackQuorum
    directorOrTwoMembersOrMemberFederationBoard : Prop) : Prop :=
  remainingDirectorsLackQuorum ∧ directorOrTwoMembersOrMemberFederationBoard

/-- Section 86. Resignation from membership is distinct from director resignation. -/
def directorResignationNoticeComplies (writtenNoticeGivenToBoard : Prop) : Prop :=
  writtenNoticeGivenToBoard

def losesDirectorshipOnMemberResignation (directorResignedMembership : Prop) : Prop :=
  directorResignedMembership

/-- Section 87. -/
def decreasedBoardSizeEndsExistingDirectorTerm : Bool := false

/-- Section 88. -/
def boardChangeDeclarationComplies (daysSinceCompositionChanged : Nat)
    (filedAccordingToLegalPublicityAct : Prop) : Prop :=
  daysSinceCompositionChanged ≤ 15 ∧ filedAccordingToLegalPublicityAct

/-- Section 89. Thresholds apply to votes cast at the general meeting. -/
def borrowingOrSecurityAuthorizationComplies (votesCast votesInFavour : Nat)
    (authorizingBylaw : Prop) : Prop :=
  authorizingBylaw ∧ 0 < votesCast ∧ 2 * votesCast ≤ 3 * votesInFavour

def outsideOrdinaryCourseDispositionAuthorizationComplies (votesCast votesInFavour : Nat)
    (authorizingResolution : Prop) : Prop :=
  authorizingResolution ∧ 0 < votesCast ∧ 3 * votesCast ≤ 4 * votesInFavour

/-- Section 90. Selected substantive board duties. -/
def boardCoreResponsibilitiesCompliedWith (managerAppointedUnlessBylawsProvideOtherwise
    requiredInsuranceObtained signingRepresentativesDesignated accountedForManagementAndPresentedAnnualReport
    facilitatedAuditorWork : Prop) : Prop :=
  managerAppointedUnlessBylawsProvideOtherwise ∧ requiredInsuranceObtained ∧ signingRepresentativesDesignated ∧
    accountedForManagementAndPresentedAnnualReport ∧ facilitatedAuditorWork

/-- Section 91. -/
def mandataryDutyCompliedWith (prudent diligent honest loyal inCooperativesInterest : Prop) : Prop :=
  prudent ∧ diligent ∧ honest ∧ loyal ∧ inCooperativesInterest

/-- Section 92. -/
def boardMeetingConvocationComplies (noticeDays : Nat)
    (presidentOrTwoDirectorsCalled memberFederationBoardCalled
      compliesWithApplicableAlternativeBylaw : Prop) : Prop :=
  (presidentOrTwoDirectorsCalled ∨ memberFederationBoardCalled) ∧
    (5 ≤ noticeDays ∨ compliesWithApplicableAlternativeBylaw)

/-- Section 93. The denominator for quorum is the number prescribed by by-law. -/
def boardHasQuorum (directorsPrescribed directorsPresent : Nat) : Prop :=
  directorsPrescribed < 2 * directorsPresent

def boardMotionPassed (votesInFavour votesAgainst : Nat) (chairCastsTieBreakerInFavour : Prop) :
    Prop :=
  votesAgainst < votesInFavour ∨ (votesInFavour = votesAgainst ∧ chairCastsTieBreakerInFavour)

/-- Section 94. -/
def directorNoticeWaived (waivedInWriting attends attendedExpresslyToObjectToIrregularCall : Prop) :
    Prop :=
  waivedInWriting ∨ (attends ∧ ¬ attendedExpresslyToObjectToIrregularCall)

/-- Section 95. -/
def remoteBoardParticipationPermitted (compliesWithBylaws majorityAgrees
    allCanCommunicateWithEachOther : Prop) : Prop :=
  compliesWithBylaws ∧ majorityAgrees ∧ allCanCommunicateWithEachOther

def remoteVoteMethodComplies (canVerifyAfterwards secretBallotRequested secrecyProtected : Prop) :
    Prop :=
  canVerifyAfterwards ∧ (secretBallotRequested → secrecyProtected)

/-- Section 96. -/
def unanimousWrittenResolutionValid (inWriting signedByAllDirectors : Prop) : Prop :=
  inWriting ∧ signedByAllDirectors

/-- Section 97. -/
def presentDirectorDeemedToAcquiesce (presentWhenDecisionOrMeasureTaken
    requestedDissentRecorded gaveWrittenDissentToSecretaryBeforeClosingOrAdjournment : Prop) :
    Prop :=
  presentWhenDecisionOrMeasureTaken ∧ ¬ requestedDissentRecorded ∧
    ¬ gaveWrittenDissentToSecretaryBeforeClosingOrAdjournment

/-- Section 98. -/
def directorPresumedNotToApproveDuringAbsence (absentWhenResolutionOrMeasureTaken : Prop) : Prop :=
  absentWhenResolutionOrMeasureTaken

/-- Section 99. -/
def directorRemovalMeetingEligible (specialMeeting onlyEntitledElectorsCalled
    removalByEntitledElectors : Prop) : Prop :=
  specialMeeting ∧ onlyEntitledElectorsCalled ∧ removalByEntitledElectors

/-- Section 100. -/
def mayFillVacancyAtRemovalMeeting (removalResolutionPassed noticeMentionsConditionalElection :
    Prop) : Prop :=
  removalResolutionPassed ∧ noticeMentionsConditionalElection

/-- Section 101. -/
def dismissalNoticeComplies (written withinMeetingConvocationTime givesGroundsAndPlaceDateAndTime :
    Prop) : Prop :=
  written ∧ withinMeetingConvocationTime ∧ givesGroundsAndPlaceDateAndTime

/-- Section 102. -/
def directorExpenseReimbursementOwing (justifiableExpense incurredInPerformanceOfDuties : Prop) :
    Prop :=
  justifiableExpense ∧ incurredInPerformanceOfDuties

def outsideMeetingRepresentationMayBeRemunerated (representsCooperativeOutsideBoardMeetings
    underBoardMandate boardDecidesAndFixesAmount : Prop) : Prop :=
  representsCooperativeOutsideBoardMeetings ∧ underBoardMandate ∧ boardDecidesAndFixesAmount

/-- Section 102.1. Apply only for an employee-director attending on work
time and use the salary attributable to participation in the same unit. -/
def employeeDirectorAttendancePayment (allowance salaryForParticipation : Nat) : Nat :=
  allowance - salaryForParticipation

/-- Section 103. The civil damages exclusion is distinct from the ordinary
third-party defence duty. -/
def mustDefendCivilMandatary (directorOrMandatary thirdPartySuit
    actOrOmissionInOfficeOrExecutingMandate : Prop) : Prop :=
  directorOrMandatary ∧ thirdPartySuit ∧ actOrOmissionInOfficeOrExecutingMandate

def owesCivilDamages (civilDefenceDuty resultingDamages grossOrIntentionalFault : Prop) : Prop :=
  civilDefenceDuty ∧ resultingDamages ∧ ¬ grossOrIntentionalFault

def criminalOrPenalExpenseCondition (reasonableBeliefConductLawful dischargedOrAcquitted
    proceedingWithdrawnOrDismissed : Prop) : Prop :=
  reasonableBeliefConductLawful ∨ dischargedOrAcquitted ∨ proceedingWithdrawnOrDismissed

/-- Section 104. -/
def cooperativeOwesMandataryExpenses (cooperativeSuedForOfficialActOrOmission lost
    courtOrdersPayment : Prop) : Prop :=
  cooperativeSuedForOfficialActOrOmission ∧ lost ∧ courtOrdersPayment

def courtMaySetExpensesOnPartialSuccess (cooperativeSuedForOfficialActOrOmission partlySucceeded :
    Prop) : Prop :=
  cooperativeSuedForOfficialActOrOmission ∧ partlySucceeded

/-- Section 105. -/
def externalDirectorCoveredByDefenceRules (actedAtCooperativeRequest directorOfLegalPerson
    cooperativeIsShareholderOrCreditor : Prop) : Prop :=
  actedAtCooperativeRequest ∧ directorOfLegalPerson ∧ cooperativeIsShareholderOrCreditor

end QuebecLaw.Cooperatives.BoardEligibilityAndDecisions
