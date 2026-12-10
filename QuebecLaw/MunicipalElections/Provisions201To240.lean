namespace QuebecLaw.MunicipalElections.Provisions201To240

/-- E-2.2, s. 162.1. -/
def publicityBreakdownRequired (chapterApplies : Prop) (expenseCents : Nat) : Prop :=
  chapterApplies ∧ 100000 < expenseCents

/-- E-2.2, s. 163. -/
def partyNominationLetterSatisfied
    (leaderSigned officialCandidateCertified isCoCandidate coCandidateCertified : Prop) : Prop :=
  leaderSigned ∧ officialCandidateCertified ∧ (isCoCandidate → coCandidateCertified)

/-- E-2.2, s. 164. -/
def independentAgentDesignationSatisfied
    (candidateSigned candidateDesignatesSelf agentConsents agentCountersigned : Prop) : Prop :=
  candidateSigned ∧ (¬ candidateDesignatesSelf → agentConsents ∧ agentCountersigned)

/-- E-2.2, s. 165. -/
def officerNominationAcceptanceGate
    (apparentCompliance documentsAttached addressInTerritory sufficientSignatures proofShowsFullAge listedIneligible : Prop) : Prop :=
  apparentCompliance ∧
    documentsAttached ∧ addressInTerritory ∧ sufficientSignatures ∧ proofShowsFullAge ∧ ¬ listedIneligible

/-- E-2.2, s. 166. -/
def nominationCopyEntitlement (requesterIsCandidate filingAccepted requestMade : Prop) : Prop :=
  requesterIsCandidate ∧ filingAccepted ∧ requestMade

/-- E-2.2, s. 166.1. -/
def newNominationRequired
    (recognitionLost affiliationChange independentBecomesRecognized officeChange : Prop) : Prop :=
  recognitionLost ∨ affiliationChange ∨ independentBecomesRecognized ∨ officeChange

/-- E-2.2, s. 167. -/
def withdrawalWritingSatisfied (candidateSigned sentToReturningOfficer : Prop) : Prop :=
  candidateSigned ∧ sentToReturningOfficer

/-- E-2.2, s. 167.1. -/
def coCandidateWithdrawalEffectTriggered (coCandidateWithdrew coCandidateDied : Prop) : Prop :=
  coCandidateWithdrew ∨ coCandidateDied

/-- E-2.2, s. 168. -/
def soleCandidateElectionRequired
    (atFilingCloseExactlyOne afterFilingBeforePollCloseSoleByWithdrawal mustRestart : Prop) : Prop :=
  ¬ mustRestart ∧ (atFilingCloseExactlyOne ∨ afterFilingBeforePollCloseSoleByWithdrawal)

/-- E-2.2, s. 168.1. -/
def councillorOfficeRenunciationAvailable
    (electedUnderSecondParagraph oathTaken signedWritingTransmitted : Prop) (daysAfterDeclaration : Nat) : Prop :=
  electedUnderSecondParagraph ∧ ¬ oathTaken ∧ signedWritingTransmitted ∧ daysAfterDeclaration ≤ 30

/-- E-2.2, s. 169. -/
def electionDeclarationFormSatisfied (officerSigned dateNameAddressAndOfficeIncluded : Prop) : Prop :=
  officerSigned ∧ dateNameAddressAndOfficeIncluded

/-- E-2.2, s. 170. -/
def electionDeclarationCopyTimely (daysAfterDeclaration : Nat) : Prop :=
  daysAfterDeclaration ≤ 3

/-- E-2.2, s. 171. -/
def pollPublicNoticeTimely (daysBeforePoll : Nat) : Prop :=
  10 ≤ daysBeforePoll

/-- E-2.2, s. 172. -/
def noticeNominationDetailsSatisfied
    (nameAndOfficeMatch affiliationDetailsMatch classifiedException : Prop) : Prop :=
  nameAndOfficeMatch ∧ (affiliationDetailsMatch ∨ classifiedException)

/-- E-2.2, s. 173. -/
def pollReminderRequired (population : Nat) : Prop :=
  20000 ≤ population

/-- E-2.2, s. 174. -/
def ordinaryAdvancePollScheduleSatisfied
    (sevenDaysBeforeHeld eightDayAuthorized eightDaysBeforeHeld : Prop) : Prop :=
  sevenDaysBeforeHeld ∧ (eightDayAuthorized → eightDaysBeforeHeld)

/-- E-2.2, s. 174.1. -/
def substituteReturningOfficeRecognized
    (officerDesignatesReplacement placeUsedForVoting : Prop) : Prop :=
  officerDesignatesReplacement ∧ placeUsedForVoting

/-- E-2.2, s. 175. -/
def ordinaryMobileVotingEligibility
    (mobilityOrHealthRestriction listedAsDomiciled timelyElectorOrCaregiverApplication : Prop) : Prop :=
  mobilityOrHealthRestriction ∧ listedAsDomiciled ∧ timelyElectorOrCaregiverApplication

/-- E-2.2, s. 176. -/
def ordinaryPollRuleAppliesAtAdvancePoll
    (relatesToPolling leaveOfAbsenceProvision consistent : Prop) : Prop :=
  relatesToPolling ∧ ¬ leaveOfAbsenceProvision ∧ consistent

/-- E-2.2, s. 177. -/
def advanceSubdivisionAssignmentRequired (multipleAdvanceStations : Prop) : Prop :=
  multipleAdvanceStations

/-- E-2.2, s. 177.1. -/
def presenceBarAtMobileOrOffice
    (coveredByChapterVDivisionV mobileOrOfficePollingInProgress : Prop) : Prop :=
  coveredByChapterVDivisionV ∧ mobileOrOfficePollingInProgress

/-- E-2.2, s. 178. -/
def advanceStationAccessibilitySatisfied
    (advanceStationAccessible returningOfficeAccessible : Prop) : Prop :=
  advanceStationAccessible ∧ returningOfficeAccessible

/-- E-2.2, s. 179. -/
def returningOfficeMinimumHours (opensMinute closesMinute : Nat) : Prop :=
  570 ≤ opensMinute ∧ opensMinute + 240 ≤ closesMinute ∧ closesMinute ≤ 1200

/-- E-2.2, s. 179.1. -/
def facilityIdentityConfirmationPermitted
    (qualifyingStaff domiciledAtFacility lacksProof adaptedProcedureMet : Prop) : Prop :=
  qualifyingStaff ∧ domiciledAtFacility ∧ lacksProof ∧ adaptedProcedureMet

/-- E-2.2, s. 180. -/
def nonRelativeBallotAssistanceSatisfied
    (mobileVoterDeclaresInability deputyAndClerkPresent qualifyingOath : Prop) : Prop :=
  mobileVoterDeclaresInability ∧ deputyAndClerkPresent ∧ qualifyingOath

/-- E-2.2, s. 182. -/
def firstAdvancePollBookEntrySatisfied
    (firstDayClosed voterCount enteredBallotCounts staffNamesRecorded : Prop) : Prop :=
  firstDayClosed → voterCount ∧ enteredBallotCounts ∧ staffNamesRecorded

/-- E-2.2, s. 183. -/
def laterAdvanceOpeningAttendanceSatisfied
    (beforeOpening pollClerkPresent representativesPresentAsRequired : Prop) : Prop :=
  beforeOpening ∧ pollClerkPresent ∧ representativesPresentAsRequired

/-- E-2.2, s. 184. -/
def advanceVoterListTransmissionSatisfied
    (pollClerkPreparedList promptlySentToOfficerOrDesignee : Prop) : Prop :=
  pollClerkPreparedList ∧ promptlySentToOfficerOrDesignee

/-- E-2.2, s. 185. -/
def advanceBallotCountStartSatisfied (pollingDay : Prop) (localMinute : Nat) : Prop :=
  pollingDay ∧ 1200 ≤ localMinute

/-- E-2.2, s. 186. -/
def pollingStationAssignmentSatisfied
    (eachSubdivisionCovered multipleStations votersAllocated relevantCandidatesAndGroupsNotified : Prop) : Prop :=
  eachSubdivisionCovered ∧
    (multipleStations → votersAllocated ∧ relevantCandidatesAndGroupsNotified)

/-- E-2.2, s. 187. -/
def electorPollingStationSatisfied
    (isSubdivisionStation severalStations assignedStation : Prop) : Prop :=
  isSubdivisionStation ∧ (severalStations → assignedStation)

/-- E-2.2, s. 188. -/
def ordinaryPollingSiteSatisfied
    (spacious convenientlyAccessible accessibleToDisabledPersons : Prop) : Prop :=
  spacious ∧ convenientlyAccessible ∧ accessibleToDisabledPersons

/-- E-2.2, s. 189. -/
def qualifyingInstitutionFacilityDuty (coveredInstitution premisesUsedForPolling : Prop) : Prop :=
  coveredInstitution ∧ premisesUsedForPolling

/-- E-2.2, s. 190. -/
def pollingPlaceArrangementSatisfied
    (identified arranged identityVerificationDoesNotHinderOrDelay : Prop) : Prop :=
  identified ∧ arranged ∧ identityVerificationDoesNotHinderOrDelay

/-- E-2.2, s. 192. -/
def ballotPrintingDutySatisfied (officerArrangedPrinting printerSuppliedNoOtherPerson : Prop) : Prop :=
  officerArrangedPrinting ∧ printerSuppliedNoOtherPerson

/-- E-2.2, s. 194. -/
def ballotPaperOpacitySatisfied (writingDoesNotShowThrough : Prop) : Prop :=
  writingDoesNotShowThrough

/-- E-2.2, s. 195. -/
def ballotNumberingSatisfied
    (counterfoilAndStub presentConsecutiveNumbering : Prop) (counterfoilBackNumber stubBackNumber : Nat) : Prop :=
  counterfoilAndStub ∧ presentConsecutiveNumbering ∧ counterfoilBackNumber = stubBackNumber

end QuebecLaw.MunicipalElections.Provisions201To240
