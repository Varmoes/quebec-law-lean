/-! Partial models for C-26, r. 135. -/

namespace QuebecLaw.ProfessionalCode.HistoricalDentalHygienistGovernance

structure HistoricalContext where
  date : Nat
  versionApplies : Prop

def HistoricalContext.applies (c : HistoricalContext) : Prop :=
  20120901 ≤ c.date ∧ c.date < 20180329 ∧ c.versionApplies

def extraordinaryBoardMeetingRequired (c : HistoricalContext) (presidentRequests : Prop)
    (members requesting : Nat) : Prop :=
  c.applies ∧ (presidentRequests ∨ members ≤ 4 * requesting)

def boardMinutesRequired (c : HistoricalContext) (lackPreventedStartWithinThirtyMinutes : Prop) :
    Prop := c.applies ∧ lackPreventedStartWithinThirtyMinutes

def boardDissentMustBeRecorded (c : HistoricalContext) (dissentingDirectorRequests : Prop) :
    Prop := c.applies ∧ dissentingDirectorRequests

def generalAssemblyMinutesAndRecallRequired (c : HistoricalContext)
    (lackPreventedStartWithinThirtyMinutes : Prop) : Prop :=
  c.applies ∧ lackPreventedStartWithinThirtyMinutes

/-- Vice-president substitutes when president absent or unable. -/
def vicePresidentExercisesFunctions (c : HistoricalContext) (absentOrUnable : Prop) : Prop :=
  c.applies ∧ absentOrUnable

/-- Order secretary is board secretary. -/
def secretaryIsBoardSecretary (c : HistoricalContext) : Prop :=
  c.applies

/-- Head office or venue designated by president. -/
def boardVenueAllowed (c : HistoricalContext) (headOffice presidentDesignated : Prop) : Prop :=
  c.applies ∧ (headOffice ∨ presidentDesignated)

/-- Remote meeting allows all to communicate orally. -/
def oralRemoteMeetingAllowed (c : HistoricalContext) (allParticipateOrally : Prop) : Prop :=
  c.applies ∧ allParticipateOrally

/-- Extraordinary meeting limited to transmitted agenda. -/
def boardTopicMayBeDiscussed (c : HistoricalContext) (ordinary onTransmittedAgenda : Prop) : Prop :=
  c.applies ∧ (ordinary ∨ onTransmittedAgenda)

/-- Required ordinary frequency and extraordinary meeting demand. -/
def ordinaryMeetingFrequency (c : HistoricalContext) (annualCount : Nat) (eachFourMonths interestsMet : Prop) : Prop :=
  c.applies ∧ 4 ≤ annualCount ∧ eachFourMonths ∧ interestsMet

/-- Majority quorum and thirty-minute minutes trigger. -/
def boardQuorumMet (c : HistoricalContext) (members present : Nat) : Prop :=
  c.applies ∧ members < 2 * present

/-- Five days or forty-eight hours according to type. -/
def boardNoticeTiming (c : HistoricalContext) (extraordinary : Bool) (daysBefore hoursBefore : Nat) : Prop :=
  c.applies ∧ (if extraordinary then 48 ≤ hoursBefore else 5 ≤ daysBefore)

/-- Every member attends in person or by telephone and waives notice. -/
def boardNoticeWaiver (c : HistoricalContext) (allPresentOrTelephonic allWaive : Prop) : Prop :=
  c.applies ∧ allPresentOrTelephonic ∧ allWaive

/-- Adoption and amendment require majority of participants. -/
def boardAgendaApproval (c : HistoricalContext) (participants approvals : Nat) : Prop :=
  c.applies ∧ participants < 2 * approvals

/-- Oath first at specified first meeting. -/
def secrecyOathFirst (c : HistoricalContext) (firstMeetingAfterDirectorOrUniversallyElectedPresidentStarts : Prop) : Prop :=
  c.applies ∧ firstMeetingAfterDirectorOrUniversallyElectedPresidentStarts

/-- Elective director selected when both chairs absent or leave. -/
def electedSubstituteChair (c : HistoricalContext) (bothAbsentOrLeaving electedDirectorSelected : Prop) : Prop :=
  c.applies ∧ bothAbsentOrLeaving ∧ electedDirectorSelected

/-- Motion requires a seconder. -/
def proposalMayBeDiscussed (c : HistoricalContext) (secondedByAnother : Prop) : Prop :=
  c.applies ∧ secondedByAnother

/-- Vote on subamendment, amendment, main motion in order. -/
def amendmentVotingOrder (c : HistoricalContext) (subAmendment amendment principal : Nat) : Prop :=
  c.applies ∧ subAmendment < amendment ∧ amendment < principal

/-- Secret ballot on majority request. -/
def secretBallotRequested (c : HistoricalContext) (present requesting : Nat) : Prop :=
  c.applies ∧ present < 2 * requesting

/-- Declaration as evidence absent secret ballot and dissent recorded on request. -/
def presidentDeclarationIsEvidence (c : HistoricalContext) (declared secretRequested : Prop) : Prop :=
  c.applies ∧ declared ∧ ¬ secretRequested

/-- Disclosure, abstention and withdrawal. -/
def conflictResponseCompliant (c : HistoricalContext) (conflict disclosed abstained withdrew : Prop) : Prop :=
  c.applies ∧ (conflict → disclosed ∧ abstained ∧ withdrew)

/-- President or designee speaks for Order. -/
def maySpeakForOrder (c : HistoricalContext) (isPresident authorizedByPresident : Prop) : Prop :=
  c.applies ∧ (isPresident ∨ authorizedByPresident)

/-- Director may express personal views with express qualification. -/
def directorMaySpeakPersonally (c : HistoricalContext) (director expressPersonalViewsDisclaimer : Prop) : Prop :=
  c.applies ∧ director ∧ expressPersonalViewsDisclaimer

/-- Closed meeting subject to majority-request exception. -/
def openOrGuestBoardMeeting (c : HistoricalContext) (present requesting : Nat) : Prop :=
  c.applies ∧ present < 2 * requesting

/-- Five members with president chairing and annual selection. -/
def executiveComposition (c : HistoricalContext) (total elected appointed : Nat) (presidentChairs annualElection designatedOfficersFromThree : Prop) : Prop :=
  c.applies ∧ total = 5 ∧ elected = 3 ∧ appointed = 1 ∧ presidentChairs ∧ annualElection ∧ designatedOfficersFromThree

/-- President chairs and coordinates executive and ensures continuity. -/
def presidentChairsAndCoordinatesExecutive (c : HistoricalContext) : Prop :=
  c.applies

/-- Vice-president substitutes on absence or inability. -/
def vicePresidentExercisesExecutiveFunctions (c : HistoricalContext) (absentOrUnable : Prop) : Prop :=
  c.applies ∧ absentOrUnable

/-- At least every six weeks, committee or president fixes arrangement. -/
def executiveMeetingInterval (c : HistoricalContext) (weeks : Nat) (fixedByExecutiveOrPresident : Prop) : Prop :=
  c.applies ∧ weeks ≤ 6 ∧ fixedByExecutiveOrPresident

/-- Lists incorporated board provisions. -/
def adaptedBoardRuleApplies (c : HistoricalContext) (n : Nat) : Prop :=
  c.applies ∧ (n = 5 ∨ n = 6 ∨ (8 ≤ n ∧ n ≤ 11) ∨ (13 ≤ n ∧ n ≤ 18) ∨ n = 21)

/-- Board sets general meeting agenda, place and time. -/
def boardSetsGeneralMeetingDetails (c : HistoricalContext) : Prop :=
  c.applies

/-- Extraordinary assembly follows written quorum demand topics. -/
def extraordinaryAssemblyTopicAllowed (c : HistoricalContext) (writtenQuorumDemand topicInDemand : Prop) : Prop :=
  c.applies ∧ writtenQuorumDemand ∧ topicInDemand

/-- Sixty-day or five-day notice, including appointed directors. -/
def mailedGeneralMeetingNotice (c : HistoricalContext) (extraordinary : Bool) (daysBefore : Nat) (compliantWrittenDelivery detailsAndDirectorsCovered : Prop) : Prop :=
  c.applies ∧ (if extraordinary then 5 ≤ daysBefore else 60 ≤ daysBefore) ∧ compliantWrittenDelivery ∧ detailsAndDirectorsCovered

/-- Alternate annual publication notice, 60-day and 150 cm² thresholds. -/
def annualPublicationNotice (c : HistoricalContext) (daysBefore areaCm2 : Nat) (publicationSentToMembers requiredBoxAndHeading directorsReceiveDocuments : Prop) : Prop :=
  c.applies ∧ 60 ≤ daysBefore ∧ 150 ≤ areaCm2 ∧ publicationSentToMembers ∧ requiredBoxAndHeading ∧ directorsReceiveDocuments

/-- Written member agenda request at least forty-five days before. -/
def memberAgendaRequest (c : HistoricalContext) (daysBefore : Nat) (member writtenAtHeadOfficeForSecretary : Prop) : Prop :=
  c.applies ∧ member ∧ writtenAtHeadOfficeForSecretary ∧ 45 ≤ daysBefore

/-- Twenty-member quorum and recall trigger. -/
def generalAssemblyQuorum (c : HistoricalContext) (membersPresent : Nat) : Prop :=
  c.applies ∧ 20 ≤ membersPresent

/-- Majority and presidential tie-break. -/
def generalAssemblyMotionPasses (c : HistoricalContext) (membersPresent yes no : Nat) (presidentCastsTieBreakerFor : Prop) : Prop :=
  c.applies ∧ (membersPresent < 2 * yes ∨ (yes = no ∧ presidentCastsTieBreakerFor))

/-- Head office in Montréal metropolitan community or other designated location. -/
def headOfficeLocationAllowed (c : HistoricalContext) (inMontrealCommunity boardDesignated : Prop) : Prop :=
  c.applies ∧ (inMontrealCommunity ∨ boardDesignated)

/-- Seal alone does not confer official status without authorized signature. -/
def sealedDocumentHasRequiredSignature (c : HistoricalContext) (boardAuthorizedSignature : Prop) : Prop :=
  c.applies ∧ boardAuthorizedSignature

/-- Order name and board-approved symbol on documents and correspondence. -/
def orderDocumentBrandingCompliant (c : HistoricalContext) (authorizedSymbol namePresent : Prop) : Prop :=
  c.applies ∧ authorizedSymbol ∧ namePresent

/-- Two of four authorized signers. -/
def bankingSignaturesSufficient (c : HistoricalContext) (authorizedSignatures : Nat) : Prop :=
  c.applies ∧ 2 ≤ authorizedSignatures

/-- Registered post when receipt proof may be needed. -/
def registeredPostRequired (c : HistoricalContext) (proofMayBeNeeded regulatoryException : Prop) : Prop :=
  c.applies ∧ 20160101 ≤ c.date ∧ proofMayBeNeeded ∧ ¬ regulatoryException

/-- Morin’s 1994 procedural rules apply with necessary adaptations as fallback. -/
def morinRulesApply (c : HistoricalContext) (codeOrRegulationSuppliesSolution : Prop) : Prop :=
  c.applies ∧ ¬ codeOrRegulationSuppliesSolution

/-- Former regulation under D. 1423-92 replaced. -/
def replacedDecision1423Of92 (c : HistoricalContext) : Prop :=
  c.applies

end QuebecLaw.ProfessionalCode.HistoricalDentalHygienistGovernance
