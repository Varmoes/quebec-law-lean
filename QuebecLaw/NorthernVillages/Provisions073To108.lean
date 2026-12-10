namespace QuebecLaw.NorthernVillages.Provisions073To108

def presidingOfficer67
    (firstElection secretaryTreasurer preConstitutionAdultMajorityChoice ministerApprovedMethod : Prop) : Prop :=
  (firstElection ∧ preConstitutionAdultMajorityChoice ∧ ministerApprovedMethod) ∨ (¬ firstElection ∧ secretaryTreasurer)

def electorListPreparation68
    (firstElection ordinaryDatesAndPublicDeposit firstElectionFourWeekPreparationAndDeposit : Prop) : Prop :=
  (firstElection → firstElectionFourWeekPreparationAndDeposit) ∧ (¬ firstElection → ordinaryDatesAndPublicDeposit)

def revisionBoard69
    (presidingOfficerOnBoard twoEligiblePersonsAppointed : Prop) : Prop :=
  presidingOfficerOnBoard ∧ twoEligiblePersonsAppointed

def correctionApplication70
    (eligibleApplicant disputesOmissionOrEntry writtenApplication withinApplicableWindow properDepositPlace : Prop) : Prop :=
  eligibleApplicant ∧ disputesOmissionOrEntry ∧ writtenApplication ∧ withinApplicableWindow ∧ properDepositPlace

def revisionDecision71
    (writtenApplicationConsidered partiesHeard necessaryEvidenceTakenOnOath : Prop) : Prop :=
  writtenApplicationConsidered ∧ partiesHeard ∧ necessaryEvidenceTakenOnOath

def clericalCorrection72
    (beforeListInForce clericalError : Prop) : Prop :=
  beforeListInForce ∧ clericalError

def authenticatedListChange73
    (entryErasureOrCorrection initialledByPresidingOfficer : Prop) : Prop :=
  entryErasureOrCorrection → initialledByPresidingOfficer

def electoralListInForce74
    (preparedAndRevisedUnderAct subsequentListPrepared : Prop) : Prop :=
  preparedAndRevisedUnderAct ∧ ¬ subsequentListPrepared

def informalityConsequences75
    (informality actualInjusticeResulted : Prop) : Prop :=
  informality ∧ actualInjusticeResulted

def electionNotice76
    (publishedOnRequiredDate specifiesNominationAdvancePollAndPollingDetails : Prop) : Prop :=
  publishedOnRequiredDate ∧ specifiesNominationAdvancePollAndPollingDetails

def nominationTiming77
    (firstElection ninthWednesdayAfterConstitution lastWednesdayOfOctober : Prop) (minuteOfDay : Nat) : Prop :=
  (firstElection ∧ ninthWednesdayAfterConstitution) ∨ (¬ firstElection ∧ lastWednesdayOfOctober ∧ 780 ≤ minuteOfDay ∧ minuteOfDay ≤ 1020)

def nominationSupport78
    (allNominatorsQualifiedAndListed : Prop) (nominatorCount : Nat) : Prop :=
  allNominatorsQualifiedAndListed ∧ nominatorCount = 3

def candidateNominationPaper79
    (declaresCanadianCitizenshipAndQualification nominatedPersonsWrittenConsent : Prop) : Prop :=
  declaresCanadianCitizenshipAndQualification ∧ nominatedPersonsWrittenConsent

def electionByAcclamation80
    (nominationClosed : Prop) (officesToFill candidates : Nat) : Prop :=
  nominationClosed ∧ 0 < officesToFill ∧ candidates = officesToFill

def withdrawal81
    (filedDeclarationWithPresidingOfficer beforePollCloses : Prop) : Prop :=
  filedDeclarationWithPresidingOfficer ∧ beforePollCloses

def electionAfterDeath82
    (requiredCandidateDiesBetweenNominationAndPollClose : Prop) : Prop :=
  requiredCandidateDiesBetweenNominationAndPollClose

def restartGround83
    (noOrInsufficientNominations allCandidatesWithdraw listNotInForceInTime : Prop) : Prop :=
  noOrInsufficientNominations ∨ allCandidatesWithdraw ∨ listNotInForceInTime

def appointmentAfterRestart84
    (officesStillUnfilledUnder83 notifiedRegionalGovernmentAndMinister ministerConsultsRegionalGovernment : Prop) : Prop :=
  officesStillUnfilledUnder83 ∧ notifiedRegionalGovernmentAndMinister ∧ ministerConsultsRegionalGovernment

def pollingAdministration85
    (pollNecessary stationPlanCorrespondsToVotersOrTerritory properStaffing promptPublicNotice suppliesSecretBallotMaterials : Prop) : Prop :=
  pollNecessary ∧ stationPlanCorrespondsToVotersOrTerritory ∧ properStaffing ∧ promptPublicNotice ∧ suppliesSecretBallotMaterials

def advancePollSchedule85_1
    (pollNecessary sundayBeforePollingDay mondayAlsoUsed officerAuthorizedMonday : Prop) : Prop :=
  pollNecessary ∧ sundayBeforePollingDay ∧ (mondayAlsoUsed → officerAuthorizedMonday)

def advancePollEligibility85_2
    (electionOfficer disabled reasonableCauseAbsentOrUnable : Prop) : Prop :=
  electionOfficer ∨ disabled ∨ reasonableCauseAbsentOrUnable

def advanceStationHours85_3
    (advanceStation : Prop) (openingHour closingHour : Nat) : Prop :=
  advanceStation ∧ openingHour = 12 ∧ closingHour = 20

def pollRuleAppliesAtAdvancePoll85_4
    (pollProvision section94 consistentWithAdvanceDivision : Prop) : Prop :=
  pollProvision ∧ ¬ section94 ∧ consistentWithAdvanceDivision

def pollHours86
    (laterClosingSetByBylaw : Prop) (openingHour closingHour : Nat) : Prop :=
  openingHour = 9 ∧ (closingHour = 18 ∨ (laterClosingSetByBylaw ∧ 18 < closingHour ∧ closingHour ≤ 20))

def attendanceWhilePollOpen87
    (presidingOrElectionOfficer candidate appointedCandidateRepresentative : Prop) (representativesForCandidate : Nat) : Prop :=
  presidingOrElectionOfficer ∨ candidate ∨ (appointedCandidateRepresentative ∧ representativesForCandidate ≤ 2)

def secretBallotControls88
    (secretBallot officerAuthenticatesBallotAndCounterfoil voterInstructed intentInquiryOnlyIfPermitted : Prop) : Prop :=
  secretBallot ∧ officerAuthenticatesBallotAndCounterfoil ∧ voterInstructed ∧ intentInquiryOnlyIfPermitted

def ballotProcessing89
    (privatePrescribedMark foldedForVerification matchedWithoutOpening counterfoilRemovedAndDestroyed depositedInView : Prop) : Prop :=
  privatePrescribedMark ∧ foldedForVerification ∧ matchedWithoutOpening ∧ counterfoilRemovedAndDestroyed ∧ depositedInView

def assistedVoting90
    (voterRequests unableToReadOrPhysicallyIncapacitated markedAsDirected soleAuthorizedPresence : Prop) : Prop :=
  voterRequests ∧ unableToReadOrPhysicallyIncapacitated ∧ markedAsDirected ∧ soleAuthorizedPresence

def noUndueDelay91
    (votesWithoutUndueDelay leavesAfterDeposit : Prop) : Prop :=
  votesWithoutUndueDelay ∧ leavesAfterDeposit

def electorMarkedVoted92
    (ballotDeposited officerPromptlyMarksVoted : Prop) : Prop :=
  ballotDeposited → officerPromptlyMarksVoted

def compelledAppearanceBar93
    (elector summonedBeforeQuebecJudgeOrCourt pollingDay : Prop) : Prop :=
  elector ∧ summonedBeforeQuebecJudgeOrCourt ∧ pollingDay

def employeeTimeToVote94
    (employeeElector pollingDay noSalaryDeduction : Prop) (hoursBeyondMiddayMeal : Nat) : Prop :=
  employeeElector ∧ pollingDay ∧ noSalaryDeduction ∧ 4 ≤ hoursBeyondMiddayMeal

def ballotReject95
    (notSuppliedByOfficer multipleVotes voterIdentifyingMark unmarkedOrUnclearIntent lacksOfficerInitials : Prop) : Prop :=
  notSuppliedByOfficer ∨ multipleVotes ∨ voterIdentifyingMark ∨ unmarkedOrUnclearIntent ∨ lacksOfficerInitials

def proclamation96
    (finalResultKnown electedAccordingToResultsOrPublicLot publicNoticeGiven copiedToMunicipalBooks : Prop) : Prop :=
  finalResultKnown ∧ electedAccordingToResultsOrPublicLot ∧ publicNoticeGiven ∧ copiedToMunicipalBooks

def recordsRetained97
    (heldAmongMunicipalArchives : Prop) (yearsAfterApplicableAnchor : Nat) : Prop :=
  heldAmongMunicipalArchives ∧ 1 ≤ yearsAfterApplicableAnchor

def prematureDisclosureBar98
    (coveredParticipant pollingStationAttendance beforePollClosure infoOnElectorBallotRequestOrVote : Prop) : Prop :=
  coveredParticipant ∧ pollingStationAttendance ∧ beforePollClosure ∧ infoOnElectorBallotRequestOrVote


def ordinaryListRevisionOctoberDays69 : Nat × Nat := (1, 15)

def firstElectionListRevisionWeeksAfterNotice69 : Nat × Nat := (5, 6)

def firstElectionNoticeTimely76 (daysAfterConstitution : Nat) : Prop :=
  daysAfterConstitution ≤ 7

def pollRequired80 (officesToFill candidates : Nat) : Prop :=
  0 < officesToFill ∧ officesToFill < candidates

def votesForWithdrawnCandidateNull81 (validWithdrawal : Prop) : Prop := validWithdrawal

def mayRestartOnlyOnce83 (previousRestarts : Nat) : Prop := previousRestarts = 0

def restartSchedule83 (noticeDaysAfterEvent nominationDaysAfterNotice : Nat)
    (pollRequired : Prop) (pollDaysAfterNomination : Nat) : Prop :=
  noticeDaysAfterEvent ≤ 2 ∧ nominationDaysAfterNotice = 7 ∧
    (pollRequired → pollDaysAfterNomination = 7)

def importedAdvancePollReferences85_4 : List Nat := [182, 183, 184, 185]

def spoiledBallotReplacement89 (inadvertentlySpoiledAndUnusable returnedToOfficer : Prop) : Prop :=
  inadvertentlySpoiledAndUnusable ∧ returnedToOfficer

def drawLotsForTie96 (tieRequiresResolution publicDrawing : Prop) : Prop :=
  tieRequiresResolution ∧ publicDrawing

def retentionAnchor97 (uncontestedStart : Nat) (contestTermination : Option Nat) : Nat :=
  contestTermination.getD uncontestedStart

end QuebecLaw.NorthernVillages.Provisions073To108
