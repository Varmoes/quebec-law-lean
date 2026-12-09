namespace QuebecLaw.ProfessionalCode.HistoricalOccupationalTherapistElections

/-- Independently verify that the archived version applies. Dates use YYYYMMDD. -/
def historicallyApplicable (verified : Prop) (date : Nat) : Prop :=
  verified ∧ date < 20120726

/-- Section 1. Scope covers elections of the Order president and directors. -/
def electionRulesApply (verified : Prop) (date : Nat)
    (orderElection presidentialOrDirector : Prop) : Prop :=
  historicallyApplicable verified date ∧ (orderElection ∧ presidentialOrDirector)

/-- Section 2. Regions are those in C-26, r. 119. -/
def regionRecognized (verified : Prop) (date : Nat)
    (listedUnderR119 : Prop) : Prop :=
  historicallyApplicable verified date ∧ (listedUnderR119)

/-- Section 3. Historical Code of Civil Procedure sections 6–8 apply to non-juridical days. -/
def nonJuridicalDayRulesApply (verified : Prop) (date : Nat)
    (electionRegulationComputation : Prop) : Prop :=
  historicallyApplicable verified date ∧ (electionRegulationComputation)

/-- Section 4. Order secretary administers regulation and supervises vote. -/
def secretarySupervisionSatisfied (verified : Prop) (date : Nat)
    (administersRegulation supervisesVote : Prop) : Prop :=
  historicallyApplicable verified date ∧ (administersRegulation ∧ supervisesVote)

/-- Section 5. Substitute for covered secretary within the election window. -/
def secretarySubstitutionRequired (verified : Prop) (date : Nat)
    (relativeDay : Int) (candidate absentOrIllOrRefuses : Prop) : Prop :=
  historicallyApplicable verified date ∧ (-60 ≤ relativeDay ∧ relativeDay ≤ 10 ∧ (candidate ∨ absentOrIllOrRefuses))

/-- Section 6. Poll closes first Thursday of November at 14:00. -/
def pollClosesAt (verified : Prop) (date : Nat)
    (firstThursdayInNovember : Prop) (hour minute : Nat) : Prop :=
  historicallyApplicable verified date ∧ (firstThursdayInNovember ∧ hour = 14 ∧ minute = 0)

/-- Section 7. Election date for direct vote and first-board-meeting route for board-elected president. -/
def electionTimingSatisfied (verified : Prop) (date : Nat)
    (directorOrPopularPresidential firstThursdayInNovember directorElectedPresident firstBoardMeetingAfterClose : Prop) : Prop :=
  historicallyApplicable verified date ∧ ((directorOrPopularPresidential → firstThursdayInNovember) ∧ (directorElectedPresident → firstBoardMeetingAfterClose))

/-- Section 8. Elected directors and popularly elected president take office at first board meeting after close. -/
def termStartsAtBoardMeeting (verified : Prop) (date : Nat)
    (popularPresidentOrElectedDirector firstBoardMeetingAfterClose : Prop) : Prop :=
  historicallyApplicable verified date ∧ (popularPresidentOrElectedDirector ∧ firstBoardMeetingAfterClose)

/-- Section 9. President elected for three years. -/
def presidentialTerm (verified : Prop) (date : Nat)
    (years : Nat) : Prop :=
  historicallyApplicable verified date ∧ (years = 3)

/-- Section 10. Directors elected for three years. -/
def directorTerm (verified : Prop) (date : Nat)
    (years : Nat) : Prop :=
  historicallyApplicable verified date ∧ (years = 3)

/-- Section 11. Regional notice and Schedule I form sent 45–60 days before close. -/
def regionalNoticeSatisfied (verified : Prop) (date : Nat)
    (daysBeforeClose : Nat) (secretarySentNoticeAndNominationFormToAllRegionalMembers : Prop) : Prop :=
  historicallyApplicable verified date ∧ (45 ≤ daysBeforeClose ∧ daysBeforeClose ≤ 60 ∧ secretarySentNoticeAndNominationFormToAllRegionalMembers)

/-- Section 12. Universal presidential election notice and Schedule II nomination form go to all members. -/
def popularPresidentNoticeSatisfied (verified : Prop) (date : Nat)
    (popularElection secretarySentSection11NoticeAndScheduleTwoToAll : Prop) : Prop :=
  historicallyApplicable verified date ∧ (popularElection → secretarySentSection11NoticeAndScheduleTwoToAll)

/-- Section 13. Correct form, candidate signature and five Order member signatures, with regional professional domicile where applicable. -/
def nominationFormSatisfied (verified : Prop) (date : Nat)
    (signers : Nat) (candidateSigned properForm regionalDirectorElection signersDomiciledInRegion : Prop) : Prop :=
  historicallyApplicable verified date ∧ (signers = 5 ∧ candidateSigned ∧ properForm ∧ (regionalDirectorElection → signersDomiciledInRegion))

/-- Section 14. Complete nomination reaches secretary at least thirty days before close. -/
def nominationReceivedTimely (verified : Prop) (date : Nat)
    (daysBeforeClose : Nat) (complete deliveredToSecretary : Prop) : Prop :=
  historicallyApplicable verified date ∧ (30 ≤ daysBeforeClose ∧ complete ∧ deliveredToSecretary)

/-- Section 15. Additional voting materials go to eligible voters in relevant election. -/
def votingMaterialsDistributed (verified : Prop) (date : Nat)
    (sentToAllEligibleVoters : Prop) : Prop :=
  historicallyApplicable verified date ∧ (sentToAllEligibleVoters)

/-- Section 16. Presidential ballot form, certification, term and alphabetical names. -/
def presidentialBallotSatisfied (verified : Prop) (date : Nat)
    (scheduleFiveLike secretaryCertified termShown alphabeticCandidateNames : Prop) : Prop :=
  historicallyApplicable verified date ∧ (scheduleFiveLike ∧ secretaryCertified ∧ termShown ∧ alphabeticCandidateNames)

/-- Section 17. Director ballot form, certification, term, region and alphabetical names. -/
def directorBallotSatisfied (verified : Prop) (date : Nat)
    (scheduleSixLike secretaryCertified termShown regionShown alphabeticCandidateNames : Prop) : Prop :=
  historicallyApplicable verified date ∧ (scheduleSixLike ∧ secretaryCertified ∧ termShown ∧ regionShown ∧ alphabeticCandidateNames)

/-- Section 18. Replacement ballot upon appropriate sworn attestation. -/
def replacementBallotRequired (verified : Prop) (date : Nat)
    (damagedSoiledAlteredLostOrUnreceived swornAttestation : Prop) : Prop :=
  historicallyApplicable verified date ∧ (damagedSoiledAlteredLostOrUnreceived ∧ swornAttestation)

/-- Section 19. Voter seals inner and outer envelopes and signs outer envelope. -/
def returnEnvelopesSatisfied (verified : Prop) (date : Nat)
    (correspondingInnerEnvelope innerSealed outerSealed voterSigned : Prop) : Prop :=
  historicallyApplicable verified date ∧ (correspondingInnerEnvelope ∧ innerSealed ∧ outerSealed ∧ voterSigned)

/-- Section 20. Secretary logs voters and stamps receipt date and closing-day time. -/
def receivedEnvelopeHandlingSatisfied (verified : Prop) (date : Nat)
    (arrivedBeforeClose voterRecorded receiptDateAdded receivedOnClosingDay receiptTimeAdded : Prop) : Prop :=
  historicallyApplicable verified date ∧ (arrivedBeforeClose → (voterRecorded ∧ receiptDateAdded ∧ (receivedOnClosingDay → receiptTimeAdded)))

/-- Section 21. Secretary applies final seals at closing if count is delayed. -/
def closingSealRequired (verified : Prop) (date : Nat)
    (countNotImmediate : Prop) : Prop :=
  historicallyApplicable verified date ∧ (countNotImmediate)

/-- Section 22. Secretary, designated assistants and scrutineers take oath. -/
def electionOathRequired (verified : Prop) (date : Nat)
    (secretary designatedAssistant scrutineer : Prop) : Prop :=
  historicallyApplicable verified date ∧ (secretary ∨ designatedAssistant ∨ scrutineer)

/-- Section 23. Count at headquarters within ten days after close with scrutineers present. -/
def countTimely (verified : Prop) (date : Nat)
    (daysSinceClose : Nat) (atHeadquarters scrutineersPresent : Prop) : Prop :=
  historicallyApplicable verified date ∧ (daysSinceClose ≤ 10 ∧ atHeadquarters ∧ scrutineersPresent)

/-- Section 24. Reject unopened outer envelope on noncompliance or ineligible membership. -/
def outerEnvelopeRejected (verified : Prop) (date : Nat)
    (noncompliant notMemberAt45DayCutoff : Prop) : Prop :=
  historicallyApplicable verified date ∧ (noncompliant ∨ notMemberAt45DayCutoff)

/-- Section 25. Only first outer envelope accepted for same voter and position. -/
def duplicateEnvelopeRejected (verified : Prop) (date : Nat)
    (sameVoter samePosition firstReceived : Prop) : Prop :=
  historicallyApplicable verified date ∧ (sameVoter ∧ samePosition ∧ ¬ firstReceived)

/-- Section 26. Extract properly identified inner envelopes from compliant outer envelopes. -/
def innerEnvelopeExtracted (verified : Prop) (date : Nat)
    (outerCompliant correctInnerEnvelope : Prop) : Prop :=
  historicallyApplicable verified date ∧ (outerCompliant ∧ correctInnerEnvelope)

/-- Section 27. Enumerated rejection grounds, read with section 28. -/
def ballotRejectionGround (verified : Prop) (date : Nat)
    (marks seats : Nat) (certified secretaryProvided prohibitedMark whollyOutsideBox impermissibleVotingMethod damagedSoiledOrAltered : Prop) : Prop :=
  historicallyApplicable verified date ∧ (seats < marks ∨ ¬ certified ∨ ¬ secretaryProvided ∨ prohibitedMark ∨ whollyOutsideBox ∨ marks = 0 ∨ impermissibleVotingMethod ∨ damagedSoiledOrAltered)

/-- Section 28. Mark exceeding the box alone cannot justify rejection. -/
def overrunningMarkAloneInsufficient (verified : Prop) (date : Nat)
    (onlyReasonMarkExtendsBeyondBox : Prop) : Prop :=
  historicallyApplicable verified date ∧ (onlyReasonMarkExtendsBeyondBox)

/-- Section 29. Secretary immediately decides ballot validity challenge. -/
def challengeResolvedImmediately (verified : Prop) (date : Nat)
    (validityChallenged secretaryDecidesImmediately : Prop) : Prop :=
  historicallyApplicable verified date ∧ (validityChallenged → secretaryDecidesImmediately)

/-- Section 30. Secretary signs conforming post-count statement. -/
def countStatementSatisfied (verified : Prop) (date : Nat)
    (countCompleted signedScheduleNineLikeStatement : Prop) : Prop :=
  historicallyApplicable verified date ∧ (countCompleted ∧ signedScheduleNineLikeStatement)

/-- Section 31. Separate sealed envelopes with initials kept for six months. -/
def ballotRetentionSatisfied (verified : Prop) (date : Nat)
    (monthsRetained : Nat) (separateEnvelopes sealed initialsOfSecretaryAndScrutineers : Prop) : Prop :=
  historicallyApplicable verified date ∧ (6 ≤ monthsRetained ∧ separateEnvelopes ∧ sealed ∧ initialsOfSecretaryAndScrutineers)

/-- Section 32. Send results to candidates and submit at first board and annual general meetings. -/
def resultStatementDistributionSatisfied (verified : Prop) (date : Nat)
    (copyToEachCandidate firstBoardMeeting annualGeneralMeeting : Prop) : Prop :=
  historicallyApplicable verified date ∧ (copyToEachCandidate ∧ firstBoardMeeting ∧ annualGeneralMeeting)

/-- Section 32.1. Written designation permits assistance with listed tasks. -/
def writtenDesignatedAssistancePermitted (verified : Prop) (date : Nat)
    (secretaryDesignationInWriting listedActivity : Prop) : Prop :=
  historicallyApplicable verified date ∧ (secretaryDesignationInWriting ∧ listedActivity)

/-- Section 33. Predecessor election regulation under D. 1665-91. -/
def predecessorReplaced (verified : Prop) (date : Nat)
    (decree1665Of1991 : Prop) : Prop :=
  historicallyApplicable verified date ∧ (decree1665Of1991)

end QuebecLaw.ProfessionalCode.HistoricalOccupationalTherapistElections
