namespace QuebecLaw.MunicipalElections.Provisions241To280

/-- E-2.2, s. 196. -/
def BallotFace196
    (candidateNamesInRequiredOrder partyOrTicketWhereApplicable equalCirclesAndSpacing identificationDisambiguatedWhereRequired : Prop) : Prop :=
  candidateNamesInRequiredOrder ∧
    partyOrTicketWhereApplicable ∧ equalCirclesAndSpacing ∧ identificationDisambiguatedWhereRequired

/-- E-2.2, s. 197. -/
def BallotReverse197
    (ballotNumberMatchesCounterfoilAndStub initialsSpace municipality officeMatchesNomination pollDate printerNameAndAddress : Prop) : Prop :=
  ballotNumberMatchesCounterfoilAndStub ∧
    initialsSpace ∧ municipality ∧ officeMatchesNomination ∧ pollDate ∧ printerNameAndAddress

/-- E-2.2, s. 198. -/
def LateCandidateWithdrawalNotice198
    (candidateWithdrew tooLateToUpdateBallots crossedOffUniformlyAndIndelibly recipientsInformed : Prop) : Prop :=
  candidateWithdrew ∧
    tooLateToUpdateBallots ∧ crossedOffUniformlyAndIndelibly ∧ recipientsInformed

/-- E-2.2, s. 199. -/
def LateRecognitionChange199
    (partyOrTicketLostStatus tooLateToUpdateBallots crossedReferenceOffUniformlyAndIndelibly : Prop) : Prop :=
  partyOrTicketLostStatus ∧ tooLateToUpdateBallots ∧ crossedReferenceOffUniformlyAndIndelibly

/-- E-2.2, s. 200. -/
def BallotBoxProcurement200 (oneBallotBoxForEveryPollingStation : Prop) : Prop :=
  oneBallotBoxForEveryPollingStation

/-- E-2.2, s. 201. -/
def SecureBallotBox201
    (durableMaterial topOpeningAcceptsBallots preventsExtractionThroughOpening : Prop) : Prop :=
  durableMaterial ∧ topOpeningAcceptsBallots ∧ preventsExtractionThroughOpening

/-- E-2.2, s. 202. -/
def PollMaterialsExemptFromSeizure202 (materialsStillRequiredForPoll : Prop) : Prop :=
  materialsStillRequiredForPoll

/-- E-2.2, s. 203. -/
def ReturningOfficerMaterialsContract203 (actsForMunicipality suppliesRequiredForPoll : Prop) : Prop :=
  actsForMunicipality ∧ suppliesRequiredForPoll

/-- E-2.2, s. 204. -/
def SealedBallotBoxDelivery204
    (sealedBoxMarkedByReturningOfficer necessaryContentsDelivered : Prop) (minutesBeforeOpening ballotsForOffice entitledElectors : Nat) : Prop :=
  sealedBoxMarkedByReturningOfficer ∧
    necessaryContentsDelivered ∧ 60 ≤ minutesBeforeOpening ∧ ballotsForOffice ≤ entitledElectors + 25

/-- E-2.2, s. 205. -/
def PollStaffArrival205
    (assignedElectionOfficer compliedWithEarlierDirectionIfAny : Prop) (minutesBeforeOpening : Nat) : Prop :=
  assignedElectionOfficer ∧ compliedWithEarlierDirectionIfAny ∧ 60 ≤ minutesBeforeOpening

/-- E-2.2, s. 206. -/
def RepresentativeMayAttend206 (assignedRepresentative withinAuthorizedPreOpeningHour : Prop) : Prop :=
  assignedRepresentative ∧ withinAuthorizedPreOpeningHour

/-- E-2.2, s. 207. -/
def BoxOpenedForPreparation207
    (inHourBeforeOpening deputyReturningOfficerOpens pollClerkPresent documentsExamined : Prop) : Prop :=
  inHourBeforeOpening ∧ deputyReturningOfficerOpens ∧ pollClerkPresent ∧ documentsExamined

/-- E-2.2, s. 208. -/
def ElectionOfficerIdentified208 (isElectionOfficer identifiedAsSuch : Prop) : Prop :=
  isElectionOfficer ∧ identifiedAsSuch

/-- E-2.2, s. 209. -/
def BoxReadyBeforePoll209
    (checkedImmediatelyBeforeOpening deputyAndClerkVerifiedEmpty : Prop) : Prop :=
  checkedImmediatelyBeforeOpening ∧ deputyAndClerkVerifiedEmpty

/-- E-2.2, s. 210. -/
def OrdinaryPollingTime210 (minutesAfterMidnight : Nat) : Prop :=
  600 ≤ minutesAfterMidnight ∧ minutesAfterMidnight < 1200

/-- E-2.2, s. 211. -/
def PollingExtension211
    (authorizedByReturningOfficer stationAffected : Prop) (extensionMinutes delayOrInterruptionMinutes : Nat) : Prop :=
  authorizedByReturningOfficer ∧ stationAffected ∧ extensionMinutes ≤ delayOrInterruptionMinutes

/-- E-2.2, s. 212. -/
def EndOfPollQueueAdmission212
    (electorOnPremisesIncludingQueueAtDeadline unableToVoteBeforeDeadline : Prop) : Prop :=
  electorOnPremisesIncludingQueueAtDeadline ∧ unableToVoteBeforeDeadline

/-- E-2.2, s. 213. -/
def VotingLeave213
    (employeeListed noWageDeductionOrPenalty : Prop) (consecutiveMinutesExcludingMeals : Nat) : Prop :=
  employeeListed ∧ noWageDeductionOrPenalty ∧ 240 ≤ consecutiveMinutesExcludingMeals

/-- E-2.2, s. 213.1. -/
def IdentityInformation213_1
    (electorArrives advisedOfIdentificationRequirement lacksPrescribedIdentification directedToPanel : Prop) : Prop :=
  electorArrives ∧
    advisedOfIdentificationRequirement ∧ (lacksPrescribedIdentification → directedToPanel)

/-- E-2.2, s. 213.2. -/
def OrdinaryIdentityPanel213_2
    (declaresListedIdentityAndAddress signsAffidavit showsFace qualifyingDocuments qualifyingAttestingAccompaniment : Prop) : Prop :=
  declaresListedIdentityAndAddress ∧
    signsAffidavit ∧ showsFace ∧ (qualifyingDocuments ∨ qualifyingAttestingAccompaniment)

/-- E-2.2, s. 213.3. -/
def PanelDocumentRecordingBar213_3 (recordsInformationFromDocumentProducedUnder213_2 : Prop) : Prop :=
  recordsInformationFromDocumentProducedUnder213_2

/-- E-2.2, s. 213.4. -/
def PanelCertificateRequired213_4 (section213_2ConditionsMet : Prop) : Prop :=
  section213_2ConditionsMet

/-- E-2.2, s. 214. -/
def ConcurrentElectors214 (twoBooths : Bool) (electors : Nat) : Prop :=
  electors ≤ (if twoBooths then 2 else 1)

/-- E-2.2, s. 215. -/
def OrdinaryIdentification215
    (nameAndAddressGiven birthDateGivenIfRequested faceShown producesPrescribedDocument : Prop) : Prop :=
  nameAndAddressGiven ∧ birthDateGivenIfRequested ∧ faceShown ∧ producesPrescribedDocument

/-- E-2.2, s. 215.1. -/
def PollDocumentRecordingBar215_1 (recordsInformationFromDocumentUnder215Paragraph3 : Prop) : Prop :=
  recordsInformationFromDocumentUnder215Paragraph3

/-- E-2.2, s. 216. -/
def OrdinaryPollAdmission216
    (alreadyVoted enteredOnStationList complyingIdentification matchesList slightErrorExplainedUnderOath : Prop) : Prop :=
  ¬ alreadyVoted ∧
    enteredOnStationList ∧ complyingIdentification ∧ (matchesList ∨ slightErrorExplainedUnderOath)

/-- E-2.2, s. 217. -/
def OathMayBeRequired217 (authorizedPollActor reasonsSpecified beforeAdmission : Prop) : Prop :=
  authorizedPollActor ∧ reasonsSpecified ∧ beforeAdmission

/-- E-2.2, s. 218. -/
def VoteDespiteImpersonation218
    (anotherPersonVotedUnderName swearsListedIdentityAndNotAlreadyVoted : Prop) : Prop :=
  anotherPersonVotedUnderName ∧ swearsListedIdentityAndNotAlreadyVoted

/-- E-2.2, s. 219. -/
def AdmissionOnAuthorization219
    (validAuthorizationPresented electorSwearsIdentityAsAuthorizationHolder : Prop) : Prop :=
  validAuthorizationPresented ∧ electorSwearsIdentityAsAuthorizationHolder

/-- E-2.2, s. 220. -/
def RefusalOfOathBarsAdmission220 (oathRequired refusesOath : Prop) : Prop :=
  oathRequired ∧ refusesOath

/-- E-2.2, s. 221. -/
def BallotIssued221
    (admittedElector everyEntitledBallotProvided deputyInitialled counterfoilsDetached pencilProvided : Prop) : Prop :=
  admittedElector ∧
    everyEntitledBallotProvided ∧ deputyInitialled ∧ counterfoilsDetached ∧ pencilProvided

/-- E-2.2, s. 222. -/
def MarkingBallot222 (marksCandidateCircleInBooth withProvidedPencil thenFoldsBallot : Prop) : Prop :=
  marksCandidateCircleInBooth ∧ withProvidedPencil ∧ thenFoldsBallot

/-- E-2.2, s. 223. -/
def DepositingBallot223
    (initialsAvailableForInspection electorDetachesStubInView officerDestroysStub electorDepositsBallot : Prop) : Prop :=
  initialsAvailableForInspection ∧
    electorDetachesStubInView ∧ officerDestroysStub ∧ electorDepositsBallot

/-- E-2.2, s. 224. -/
def UninitialledBallotCorrection224
    (lacksInitials ballotCountMatches recognizableWithoutUnfolding officerSignsSwornInadvertenceDeclaration : Prop) : Prop :=
  lacksInitials ∧
    ballotCountMatches ∧ recognizableWithoutUnfolding ∧ officerSignsSwornInadvertenceDeclaration

/-- E-2.2, s. 225. -/
def SpoiledBallotReplacement225
    (markedInadvertentlyOrSpoiled previousBallotCancelled replacementGiven choiceNotInvestigated : Prop) : Prop :=
  markedInadvertentlyOrSpoiled ∧
    previousBallotCancelled ∧ replacementGiven ∧ choiceNotInvestigated

/-- E-2.2, s. 226. -/
def VotingAssistance226
    (electorDeclaresUnableToMark assistantMeetsStatutoryConditions : Prop) : Prop :=
  electorDeclaresUnableToMark ∧ assistantMeetsStatutoryConditions

/-- E-2.2, s. 227. -/
def TemplateRequired227 (visuallyImpairedElectorRequestsTemplate : Prop) : Prop :=
  visuallyImpairedElectorRequestsTemplate

/-- E-2.2, s. 228. -/
def VoteMarkedOnList228 (electorVoted authorizedDespiteNotOnStationList : Prop) : Prop :=
  electorVoted ∧ ¬ authorizedDespiteNotOnStationList

/-- E-2.2, s. 228.1. -/
def AssociatedCandidaciesCountAsOne228_1
    (coCandidateAndAssociatedCandidate forCouncillorWithinDivision : Prop) : Prop :=
  coCandidateAndAssociatedCandidate ∧ forCouncillorWithinDivision

/-- E-2.2, s. 229. -/
def CountMayStart229 (allStationsAtPollingPlaceClosed deputyAssistedByPollClerk : Prop) : Prop :=
  allStationsAtPollingPlaceClosed ∧ deputyAssistedByPollClerk

end QuebecLaw.MunicipalElections.Provisions241To280
