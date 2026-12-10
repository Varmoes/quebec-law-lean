import Std

namespace QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions151To200

/-- E-8.1, s. 151. -/
def singleWardCandidacy (verifiedHistoricalApplicability : Prop)
    (wardsContested : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (wardsContested ≤ 1)

/-- E-8.1, s. 152. -/
def candidateWithdrawal (verifiedHistoricalApplicability : Prop)
    (beforePollClose writtenSignedNoticeSentToReturningOfficer : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (beforePollClose ∧ writtenSignedNoticeSentToReturningOfficer)

/-- E-8.1, s. 153. -/
def restartWardElection (verifiedHistoricalApplicability : Prop)
    (diedAfterNominationBeforePollClose proceedingsImmediatelyRestarted publicNoticeWithDatesIssued : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (diedAfterNominationBeforePollClose → proceedingsImmediatelyRestarted ∧ publicNoticeWithDatesIssued)

/-- E-8.1, s. 154. -/
def unopposedElection (verifiedHistoricalApplicability : Prop)
    (nominationPeriodEnded declaredElected : Prop) (nominations : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (nominationPeriodEnded → nominations = 1 → declaredElected)

/-- E-8.1, s. 155. -/
def insufficientWardNominations (verifiedHistoricalApplicability : Prop)
    (insufficientWardsForQuorum notifiedMinister governmentAppointedQualifiedCommissionersOnRecommendation : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (insufficientWardsForQuorum → notifiedMinister ∧ governmentAppointedQualifiedCommissionersOnRecommendation)

/-- E-8.1, s. 156. -/
def unfilledWardAppointment (verifiedHistoricalApplicability : Prop)
    (vacantWard sufficientWardsForQuorum boardInformed qualifiedAppointee publicNotice : Prop) (daysAfterPoll : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (vacantWard → sufficientWardsForQuorum → boardInformed ∧ qualifiedAppointee ∧ daysAfterPoll ≤ 15 ∧ publicNotice)

/-- E-8.1, s. 157. -/
def contestedWardPoll (verifiedHistoricalApplicability : Prop)
    (pollOrdered : Prop) (nominations : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (1 < nominations → pollOrdered)

/-- E-8.1, s. 158. -/
def candidateAndPollNotice (verifiedHistoricalApplicability : Prop)
    (publicNotice requiredParticularsIncluded : Prop) (daysAfterNominationPeriod : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (publicNotice ∧ requiredParticularsIncluded ∧ daysAfterNominationPeriod ≤ 4)

/-- E-8.1, s. 159. -/
def candidateInformationPublication (verifiedHistoricalApplicability : Prop)
    (beforePoll underBoardBylaw equalConsideration : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (beforePoll ∧ underBoardBylaw ∧ equalConsideration)

/-- E-8.1, s. 160. -/
def candidateExpenseReimbursement (verifiedHistoricalApplicability : Prop)
    (vouchersProvided notHeldDueToOtherCandidatesWithdrawalOrDeath : Prop) (votesFor validVotes expense maximum : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (vouchersProvided ∧ expense ≤ maximum ∧ ((0 < validVotes ∧ 15 * validVotes ≤ 100 * votesFor) ∨ notHeldDueToOtherCandidatesWithdrawalOrDeath))

/-- E-8.1, s. 161. -/
def secretSchoolElectionVote (verifiedHistoricalApplicability : Prop)
    (secret : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (secret)

/-- E-8.1, s. 162. -/
def ordinaryPollHours (verifiedHistoricalApplicability : Prop)
    (extendedScheduleFixed : Bool) (openingHour closingHour : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ ((openingHour, closingHour) = (if extendedScheduleFixed then (8, 20) else (9, 19)))

/-- E-8.1, s. 163. -/
def voteAfterOrdinaryClose (verifiedHistoricalApplicability : Prop)
    (presentAtPollingPremises unableToVoteEarlier : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (presentAtPollingPremises ∧ unableToVoteEarlier)

/-- E-8.1, s. 164. -/
def pollingStationAssignments (verifiedHistoricalApplicability : Prop)
    (locationsDetermined electorListsDetermined over300CannotBeAvoided : Prop) (electors : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (locationsDetermined ∧ electorListsDetermined ∧ (300 < electors → over300CannotBeAvoided))

/-- E-8.1, s. 165. -/
def pollingStationOfficers (verifiedHistoricalApplicability : Prop)
    (deputyAppointed clerkAppointed : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (deputyAppointed ∧ clerkAppointed)

/-- E-8.1, s. 166. -/
def ballotBoxRequirements (verifiedHistoricalApplicability : Prop)
    (durable hasLockAndKey narrowBallotOpening : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (durable ∧ hasLockAndKey ∧ narrowBallotOpening)

/-- E-8.1, s. 167. -/
def printedBallotRequirements (verifiedHistoricalApplicability : Prop)
    (scheduleAForm opaquePaper matchingStubAndCounterfoil consecutivelyNumbered alphabeticalCandidates : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (scheduleAForm ∧ opaquePaper ∧ matchingStubAndCounterfoil ∧ consecutivelyNumbered ∧ alphabeticalCandidates)

/-- E-8.1, s. 168. -/
def printerIdentificationAndDesign (verifiedHistoricalApplicability : Prop)
    (printerNamed designNotFurnishedToOthers : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (printerNamed ∧ designNotFurnishedToOthers)

/-- E-8.1, s. 169. -/
def lateWithdrawalBallots (verifiedHistoricalApplicability : Prop)
    (tooLateToReprint pollContinues existingBallotsUsedWithNameStruckOut : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (tooLateToReprint → pollContinues → existingBallotsUsedWithNameStruckOut)

/-- E-8.1, s. 170. -/
def candidatePollingStationPresence (verifiedHistoricalApplicability : Prop)
    (isCandidate designatedRepresentativeInWriting : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (isCandidate ∨ designatedRepresentativeInWriting)

/-- E-8.1, s. 171. -/
def prepollInspectionAccess (verifiedHistoricalApplicability : Prop)
    (entitledToBePresentDuringPolling : Prop) (minutesBeforeOpening : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (entitledToBePresentDuringPolling ∧ 15 ≤ minutesBeforeOpening)

/-- E-8.1, s. 172. -/
def pollOpeningSequence (verifiedHistoricalApplicability : Prop)
    (officersOpenedBoxAtScheduledTime requiredPresence ensuredEmpty deputyLockedBeforeCallingVoters : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (officersOpenedBoxAtScheduledTime ∧ requiredPresence ∧ ensuredEmpty ∧ deputyLockedBeforeCallingVoters)

/-- E-8.1, s. 173. -/
def secureElectorAdmission (verifiedHistoricalApplicability : Prop)
    (deputySecuredAdmission ensuredNoObstructionOrMolestation : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (deputySecuredAdmission ∧ ensuredNoObstructionOrMolestation)

/-- E-8.1, s. 174. -/
def singleVoterAdmissionAndIdentification (verifiedHistoricalApplicability : Prop)
    (nameAndAddressDeclared ageRequested ageDeclared : Prop) (simultaneousVoters : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (simultaneousVoters ≤ 1 ∧ nameAndAddressDeclared ∧ (ageRequested → ageDeclared))

/-- E-8.1, s. 175. -/
def ordinaryAdmissionToVote (verifiedHistoricalApplicability : Prop)
    (notAlreadyVoted onStationsList particularsMatch : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (notAlreadyVoted ∧ onStationsList ∧ particularsMatch)

/-- E-8.1, s. 176. -/
def requestedQualificationDeclaration (verifiedHistoricalApplicability : Prop)
    (requiredByAuthorizedPerson madeDeclaration refusalRecorded lostVotingRight : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (requiredByAuthorizedPerson → (¬ madeDeclaration → refusalRecorded ∧ lostVotingRight))

/-- E-8.1, s. 177. -/
def ballotAlreadyCastUnderElectorName (verifiedHistoricalApplicability : Prop)
    (anotherPersonVotedInElectorName madeSection176Declaration : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (anotherPersonVotedInElectorName ∧ madeSection176Declaration)

/-- E-8.1, s. 178. -/
def privateBallotMarkAndFold (verifiedHistoricalApplicability : Prop)
    (markedInCompartment selectedOneCircle foldedBallot : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (markedInCompartment ∧ selectedOneCircle ∧ foldedBallot)

/-- E-8.1, s. 179. -/
def ballotMark (verifiedHistoricalApplicability : Prop)
    (providedPencil permittedCrossXCheckOrLine : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (providedPencil ∧ permittedCrossXCheckOrLine)

/-- E-8.1, s. 180. -/
def voterListAfterVoting (verifiedHistoricalApplicability : Prop)
    (electorVoted clerkImmediatelyMarkedElectorList : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (electorVoted → clerkImmediatelyMarkedElectorList)

/-- E-8.1, s. 181. -/
def wrongBallotInitials (verifiedHistoricalApplicability : Prop)
    (initialsNotThoseOfDeputy deputyCancelled pollClerkRecorded : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (initialsNotThoseOfDeputy → deputyCancelled ∧ pollClerkRecorded)

/-- E-8.1, s. 182. -/
def spoiledBallotReplacement (verifiedHistoricalApplicability : Prop)
    (inadvertentlyMarkedOrSpoiled replaced cancelledOriginal : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (inadvertentlyMarkedOrSpoiled → replaced ∧ cancelledOriginal)

/-- E-8.1, s. 183. -/
def assistedBallotEligibility (verifiedHistoricalApplicability : Prop)
    (swornOrAffirmedInability infirmityOrCannotRead qualifyingAssistant pollBookEntry : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (swornOrAffirmedInability ∧ infirmityOrCannotRead ∧ qualifyingAssistant ∧ pollBookEntry)

/-- E-8.1, s. 184. -/
def deputyPeaceJusticePowerScope (verifiedHistoricalApplicability : Prop)
    (inDischargeOfDeputyDuties : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (inDischargeOfDeputyDuties)

/-- E-8.1, s. 185. -/
def returningOfficerAssistanceScope (verifiedHistoricalApplicability : Prop)
    (assistanceForPeaceAndGoodOrder : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (assistanceForPeaceAndGoodOrder)

/-- E-8.1, s. 186. -/
def postpollCount (verifiedHistoricalApplicability : Prop)
    (afterPollClose requiredAttendance countedByDeputyAndTalliedByCandidate : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (afterPollClose ∧ requiredAttendance ∧ countedByDeputyAndTalliedByCandidate)

/-- E-8.1, s. 187. -/
def correctOmittedInitials (verifiedHistoricalApplicability : Prop)
    (omissionThroughOversightOrForgetfulness requiredAttendeesPresent declarationWrittenSignedAndAttestedBeforeInitials initialledPollBookNote declarationDeposited : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (omissionThroughOversightOrForgetfulness ∧ requiredAttendeesPresent ∧ declarationWrittenSignedAndAttestedBeforeInitials ∧ initialledPollBookNote ∧ declarationDeposited)

/-- E-8.1, s. 188. -/
def returnOfCount (verifiedHistoricalApplicability : Prop)
    (deputyReturnedCountToReturningOfficer prescribedScheduleCForm : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (deputyReturnedCountToReturningOfficer ∧ prescribedScheduleCForm)

/-- E-8.1, s. 189. -/
def electoralAggregation (verifiedHistoricalApplicability : Prop)
    (sumsFromDeputyReturns declaredCandidatesWithHighestTotals : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (sumsFromDeputyReturns ∧ declaredCandidatesWithHighestTotals)

/-- E-8.1, s. 190. -/
def tiedElectionProcedure (verifiedHistoricalApplicability : Prop)
    (tie recountHeld remainsTied newPollHeld noticeOfDates : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (tie → recountHeld ∧ (remainsTied → newPollHeld ∧ noticeOfDates))

/-- E-8.1, s. 191. -/
def candidateRequestedRecount (verifiedHistoricalApplicability : Prop)
    (defeatedCandidate requestedReturningOfficer : Prop) (daysAfterDeclaration : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (defeatedCandidate ∧ requestedReturningOfficer ∧ daysAfterDeclaration ≤ 4)

/-- E-8.1, s. 192. -/
def recountBallotDecisionReversal (verifiedHistoricalApplicability : Prop)
    (decisionConcernsAcceptanceOrRejection reversed onElectionContestation : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (decisionConcernsAcceptanceOrRejection → reversed → onElectionContestation)

/-- E-8.1, s. 193. -/
def postpollDeclarationAndNotice (verifiedHistoricalApplicability : Prop)
    (declaredElected gavePublicNoticeWithNamesAndWards : Prop) (daysAfterPoll : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (declaredElected ∧ gavePublicNoticeWithNamesAndWards ∧ daysAfterPoll ≤ 8)

/-- E-8.1, s. 194. -/
def commissionerTakesOffice (verifiedHistoricalApplicability : Prop)
    (declaredElected : Prop) (declarationDate officeStartDate : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (declaredElected ∧ officeStartDate = declarationDate)

/-- E-8.1, s. 195. -/
def contestSchoolElection (verifiedHistoricalApplicability : Prop)
    (candidateApplicant eligibleGroupOfFiveElectors statutoryGround : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ ((candidateApplicant ∨ eligibleGroupOfFiveElectors) ∧ statutoryGround)

/-- E-8.1, s. 196. -/
def immaterialElectionDefectBar (verifiedHistoricalApplicability : Prop)
    (principlesFollowed proceduralDefectNoImpact officerIncapacityNoImpact : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ ((principlesFollowed ∧ proceduralDefectNoImpact) ∨ officerIncapacityNoImpact)

/-- E-8.1, s. 197. -/
def contestElectionForum (verifiedHistoricalApplicability : Prop)
    (motion superiorCourt districtIncludesPartOfSchoolBoardTerritory : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (motion ∧ superiorCourt ∧ districtIncludesPartOfSchoolBoardTerritory)

/-- E-8.1, s. 198. -/
def contestMotionPresentedInTime (verifiedHistoricalApplicability : Prop)
    (presented : Prop) (daysAfterElectionNotice : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (presented ∧ daysAfterElectionNotice ≤ 30)

/-- E-8.1, s. 199. -/
def contestMotionAffidavit (verifiedHistoricalApplicability : Prop)
    (affidavitAttestsAccuracyOfAllegations : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (affidavitAttestsAccuracyOfAllegations)

/-- E-8.1, s. 200. -/
def serveElectionMotion (verifiedHistoricalApplicability : Prop)
    (motionServed appearanceDayNoticeServed everyContestedCommissionerAndReturningOfficerServed : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (motionServed ∧ appearanceDayNoticeServed ∧ everyContestedCommissionerAndReturningOfficerServed)

end QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions151To200
