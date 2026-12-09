namespace QuebecLaw.ProfessionalCode.HistoricalPracticalNurseElections

/-- Supply independently verified applicability. Dates use YYYYMMDD. -/
def historicallyApplicable (verified : Prop) (date : Nat) : Prop :=
  verified ∧ date < 20180531

private def regionalSeatCount : Nat → Option Nat
  | 3 => some 2
  | 8 => some 5
  | 13 => some 3
  | 1 | 2 | 4 | 5 | 6 | 7 | 9 | 10 | 11 | 12 => some 1
  | _ => none

private def electoralRegionForAdministrativeCode : Nat → Option Nat
  | 1 | 11 => some 1
  | 2 | 9 => some 2
  | 3 => some 3
  | 12 => some 4
  | 4 => some 5
  | 17 => some 6
  | 5 => some 7
  | 6 | 13 => some 8
  | 7 => some 9
  | 8 | 10 => some 10
  | 15 => some 11
  | 14 => some 12
  | 16 => some 13
  | _ => none

private def directorCycleBase : Nat → Option Nat
  | 8 | 9 | 10 | 11 | 12 | 13 => some 2017
  | 1 | 2 | 3 | 4 | 5 | 6 | 7 => some 2015
  | _ => none

/-- Section 1. Elections of the Order president and directors. -/
def rulesApply (verified : Prop) (date : Nat)
    (presidentialOrDirectorElectionOfOrder : Prop) : Prop :=
  historicallyApplicable verified date ∧ (presidentialOrDirectorElectionOfOrder)

/-- Section 3. Holiday deadline can be met on the next business day. -/
def holidayDeadlineSatisfied (verified : Prop) (date : Nat)
    (originalDeadlineHoliday onOriginalDate onNextBusinessDay : Prop) : Prop :=
  historicallyApplicable verified date ∧ ((originalDeadlineHoliday ∧ (onOriginalDate ∨ onNextBusinessDay)) ∨ (¬ originalDeadlineHoliday ∧ onOriginalDate))

/-- Section 3.1. Allocates seats to each of the thirteen electoral regions. -/
def regionalSeatCountMatches (verified : Prop) (date : Nat)
    (electoralRegion seats : Nat) : Prop :=
  historicallyApplicable verified date ∧ (regionalSeatCount electoralRegion = some seats)

/-- Section 3.1 identifies electoral regions by administrative-region code. -/
def regionalRepresentation (verified : Prop) (date administrativeCode electoralRegion seats : Nat) :
    Prop :=
  historicallyApplicable verified date ∧
    electoralRegionForAdministrativeCode administrativeCode = some electoralRegion ∧
    regionalSeatCount electoralRegion = some seats

/-- Section 4. Order secretary administers elections and supervises vote. -/
def electionSupervisionSatisfied (verified : Prop) (date : Nat)
    (orderSecretaryAppliesRules supervisesVoting : Prop) : Prop :=
  historicallyApplicable verified date ∧ (orderSecretaryAppliesRules ∧ supervisesVoting)

/-- Section 5. Candidate secretary alerts executive committee for designation of replacement. -/
def secretaryReplacementRequired (verified : Prop) (date : Nat)
    (secretaryIsElectionCandidate : Prop) : Prop :=
  historicallyApplicable verified date ∧ (secretaryIsElectionCandidate)

/-- Section 6. Nine scrutineers including three substitutes, all members outside employment and board. -/
def scrutineerCompositionValid (verified : Prop) (date : Nat)
    (total substitutes : Nat) (allOrderMembers noneEmployeesOrDirectors : Prop) : Prop :=
  historicallyApplicable verified date ∧ (total = 9 ∧ substitutes = 3 ∧ allOrderMembers ∧ noneEmployeesOrDirectors)

/-- Section 7. Named election officers take prescribed oath. -/
def electionOathRequired (verified : Prop) (date : Nat)
    (secretary replacement scrutineer section22Designee : Prop) : Prop :=
  historicallyApplicable verified date ∧ (secretary ∨ replacement ∨ scrutineer ∨ section22Designee)

/-- Section 8. Four-year presidential cycle from 1993 with May 1 close at 17:00. -/
def popularPresidentPollClose (verified : Prop) (date : Nat)
    (year month day hour : Nat) : Prop :=
  historicallyApplicable verified date ∧ (1993 ≤ year ∧ (year - 1993) % 4 = 0 ∧ month = 5 ∧ day = 1 ∧ hour = 17)

/-- Section 9. Board-elected president four-year cycle at first board meeting after director elections. -/
def boardPresidentElectionTiming (verified : Prop) (date : Nat)
    (year : Nat) (firstBoardMeetingAfterDirectorElection : Prop) : Prop :=
  historicallyApplicable verified date ∧ (1993 ≤ year ∧ (year - 1993) % 4 = 0 ∧ firstBoardMeetingAfterDirectorElection)

/-- Section 10. Two director election cycles anchored in 2015 and 2017. -/
def directorCycle (verified : Prop) (date : Nat)
    (electoralRegion year : Nat) : Prop :=
  historicallyApplicable verified date ∧ (∃ base, directorCycleBase electoralRegion = some base ∧ base ≤ year ∧ (year - base) % 4 = 0)

/-- Section 11. Secretary transmits election documents 90–120 days before close. -/
def electionNoticeTimely (verified : Prop) (date : Nat)
    (daysBeforeClose : Nat) : Prop :=
  historicallyApplicable verified date ∧ (90 ≤ daysBeforeClose ∧ daysBeforeClose ≤ 120)

/-- Section 12. Completed nomination delivered 45 or more days before close. -/
def nominationTimely (verified : Prop) (date : Nat)
    (daysBeforeClose : Nat) (complete deliveredToSecretary : Prop) : Prop :=
  historicallyApplicable verified date ∧ (45 ≤ daysBeforeClose ∧ complete ∧ deliveredToSecretary)

/-- Section 13. Director ballot inner envelope must show region name in addition to statutory marks. -/
def regionalInnerEnvelopeSatisfied (verified : Prop) (date : Nat)
    (regionNameShown : Prop) : Prop :=
  historicallyApplicable verified date ∧ (regionNameShown)

/-- Section 14. Secretary-addressed envelope must show voter member number. -/
def outerEnvelopeMembershipNumberShown (verified : Prop) (date : Nat)
    (memberNumberShown : Prop) : Prop :=
  historicallyApplicable verified date ∧ (memberNumberShown)

/-- Section 15. Presidential voting instructions and qualifying candidate biographies and photographs. -/
def presidentialVotingPacketSatisfied (verified : Prop) (date : Nat)
    (eligibleRecipient hasVotingInstructions includesQualifyingCandidateMaterials : Prop) : Prop :=
  historicallyApplicable verified date ∧ (eligibleRecipient ∧ hasVotingInstructions ∧ includesQualifyingCandidateMaterials)

/-- Section 16. Regional director voting instructions and qualifying candidate materials. -/
def directorVotingPacketSatisfied (verified : Prop) (date : Nat)
    (eligibleRegionalRecipient hasVotingInstructions includesQualifyingRegionalCandidateMaterials : Prop) : Prop :=
  historicallyApplicable verified date ∧ (eligibleRegionalRecipient ∧ hasVotingInstructions ∧ includesQualifyingRegionalCandidateMaterials)

/-- Section 17. Secretary certification and Schedule VI form analogy. -/
def presidentialBallotCertified (verified : Prop) (date : Nat)
    (certified scheduleSixLike : Prop) : Prop :=
  historicallyApplicable verified date ∧ (certified ∧ scheduleSixLike)

/-- Section 18. Secretary certification and Schedule VII form analogy. -/
def directorBallotCertified (verified : Prop) (date : Nat)
    (certified scheduleSevenLike : Prop) : Prop :=
  historicallyApplicable verified date ∧ (certified ∧ scheduleSevenLike)

/-- Section 19. Facsimile of secretary signature may certify ballots. -/
def facsimileCertificationPermitted (verified : Prop) (date : Nat)
    (facsimileOfSecretarySignature : Prop) : Prop :=
  historicallyApplicable verified date ∧ (facsimileOfSecretarySignature)

/-- Section 20. Certified replacement ballot on qualifying sworn attestation. -/
def replacementBallotRequired (verified : Prop) (date : Nat)
    (damagedSoiledAlteredLostOrUnreceived swornAttestation : Prop) : Prop :=
  historicallyApplicable verified date ∧ (damagedSoiledAlteredLostOrUnreceived ∧ swornAttestation)

/-- Section 21. Correct inner ballot envelope inside the secretary-addressed envelope. -/
def ballotEnvelopeReturnSatisfied (verified : Prop) (date : Nat)
    (correctInnerEnvelope insideSecretaryAddressedOuter : Prop) : Prop :=
  historicallyApplicable verified date ∧ (correctInnerEnvelope ∧ insideSecretaryAddressedOuter)

/-- Section 22. Timely envelopes recorded, stamped, authorized and placed in sealed box. -/
def timelyEnvelopeReceptionSatisfied (verified : Prop) (date : Nat)
    (receivedBeforeClose recordedVoter timestamped initialledOrFacsimile placedInSealedBox : Prop) : Prop :=
  historicallyApplicable verified date ∧ (receivedBeforeClose → (recordedVoter ∧ timestamped ∧ initialledOrFacsimile ∧ placedInSealedBox))

/-- Section 23. Secretary applies last seals at close if count delayed. -/
def lastSealsRequired (verified : Prop) (date : Nat)
    (countDelayed : Prop) : Prop :=
  historicallyApplicable verified date ∧ (countDelayed)

/-- Section 24. Headquarters count and three days’ written notice to scrutineers. -/
def countNoticeSatisfied (verified : Prop) (date : Nat)
    (daysBefore : Nat) (headquarters writtenNoticeToScrutineers : Prop) : Prop :=
  historicallyApplicable verified date ∧ (headquarters ∧ writtenNoticeToScrutineers ∧ 3 ≤ daysBefore)

/-- Section 25. Candidate or signed-proxy representative may attend and must swear oath. -/
def candidateCountAttendancePermitted (verified : Prop) (date : Nat)
    (candidate authorizedRepresentative hasTakenOath : Prop) : Prop :=
  historicallyApplicable verified date ∧ ((candidate ∨ authorizedRepresentative) ∧ hasTakenOath)

/-- Section 26. Reject noncompliance, non-membership at 45-day cutoff and later duplicates. -/
def outerEnvelopeRejected (verified : Prop) (date : Nat)
    (noncompliant notMemberAtCutoff sameVoterAndPost firstReceived : Prop) : Prop :=
  historicallyApplicable verified date ∧ (noncompliant ∨ notMemberAtCutoff ∨ (sameVoterAndPost ∧ ¬ firstReceived))

/-- Section 27. Open compliant outer envelopes and extract identified inner envelopes. -/
def properInnerEnvelopeExtracted (verified : Prop) (date : Nat)
    (outerCompliant matchingInnerBallotEnvelope : Prop) : Prop :=
  historicallyApplicable verified date ∧ (outerCompliant ∧ matchingInnerBallotEnvelope)

/-- Section 28. Enumerated ballot grounds. A mark running over or fewer valid marks than seats is insufficient by itself. -/
def ballotRejectionGround (verified : Prop) (date : Nat)
    (marks vacancies : Nat) (properEnvelope certified suppliedBySecretary identifiesVoter damagedSoiledOrAltered statutoryVotingMethod : Prop) : Prop :=
  historicallyApplicable verified date ∧ (¬ properEnvelope ∨ vacancies < marks ∨ ¬ certified ∨ ¬ suppliedBySecretary ∨ identifiesVoter ∨ marks = 0 ∨ damagedSoiledOrAltered ∨ ¬ statutoryVotingMethod)

/-- Section 29. Secretary decides ballot validity challenges immediately. -/
def challengeResolutionSatisfied (verified : Prop) (date : Nat)
    (challenge immediateDecision : Prop) : Prop :=
  historicallyApplicable verified date ∧ (challenge → immediateDecision)

/-- Section 30. Immediate drawing of lots on tie. -/
def tiedResultRequiresDraw (verified : Prop) (date : Nat)
    (tie : Prop) : Prop :=
  historicallyApplicable verified date ∧ (tie)

/-- Section 31. Separate sealed and initialled materials retained one year. -/
def electionMaterialsRetained (verified : Prop) (date : Nat)
    (months : Nat) (sorted sealed initialled : Prop) : Prop :=
  historicallyApplicable verified date ∧ (12 ≤ months ∧ sorted ∧ sealed ∧ initialled)

/-- Section 32. Result copies reach every candidate within 15 days of count. -/
def resultCopiesTimely (verified : Prop) (date : Nat)
    (daysSinceCount : Nat) (sentToAllCandidates : Prop) : Prop :=
  historicallyApplicable verified date ∧ (daysSinceCount ≤ 15 ∧ sentToAllCandidates)

/-- Section 33. Popular, elected director and unopposed routes begin at annual assembly close. -/
def popularOrUnopposedOfficeStarts (verified : Prop) (date : Nat)
    (coveredElectionMethod annualAssemblyConcluded : Prop) : Prop :=
  historicallyApplicable verified date ∧ (coveredElectionMethod ∧ annualAssemblyConcluded)

/-- Section 33.1. President resigns covered socio-economic association offices upon taking office. -/
def presidentResignationRequired (verified : Prop) (date : Nat)
    (assumesPresidency coveredAssociationOffice : Prop) : Prop :=
  historicallyApplicable verified date ∧ (assumesPresidency ∧ coveredAssociationOffice)

/-- Section 34. Ordinary president and director terms are four years. -/
def ordinaryTerm (verified : Prop) (date : Nat)
    (years : Nat) : Prop :=
  historicallyApplicable verified date ∧ (years = 4)

/-- Section 34.1. Two Montérégie directors elected in 2001. -/
def monteregie2001Seats (verified : Prop) (date : Nat)
    (year seats : Nat) : Prop :=
  historicallyApplicable verified date ∧ (year = 2001 ∧ seats = 2)

/-- Section 34.2. May 1, 2003 Montérégie replacement election with two-year term. -/
def monteregie2003Exception (verified : Prop) (date : Nat)
    (electionDate termYears : Nat) : Prop :=
  historicallyApplicable verified date ∧ (electionDate = 20030501 ∧ termYears = 2)

/-- Section 34.3. Québec incumbents represent Capitale-Nationale until 2015 successors take office. -/
def capitaleNationaleTransition (verified : Prop) (date : Nat)
    (quebecIncumbent electedIn2015TookOffice : Prop) : Prop :=
  historicallyApplicable verified date ∧ (quebecIncumbent ∧ ¬ electedIn2015TookOffice)

/-- Section 34.4. Combined electoral region and incumbent continue until May 1, 2015. -/
def laurentidesLanaudiereContinues (verified : Prop) (date : Nat)
    (preSplitIncumbent : Prop) : Prop :=
  historicallyApplicable verified date ∧ (date < 20150501 ∧ preSplitIncumbent)

/-- Section 34.5. Combined-region incumbent represents Lanaudière from May 1, 2015 until 2017 successor starts. -/
def lanaudiereTransition (verified : Prop) (date : Nat)
    (formerCombinedRegionIncumbent successorTookOffice : Prop) : Prop :=
  historicallyApplicable verified date ∧ (20150501 ≤ date ∧ formerCombinedRegionIncumbent ∧ ¬ successorTookOffice)

/-- Section 34.6. May 1, 2015 Laurentides election for a two-year term. -/
def laurentides2015Exception (verified : Prop) (date : Nat)
    (electionDate termYears : Nat) : Prop :=
  historicallyApplicable verified date ∧ (electionDate = 20150501 ∧ termYears = 2)

/-- Section 35. Replaces predecessor elections regulation D. 212-83. -/
def predecessorReplaced (verified : Prop) (date : Nat)
    (decree212Of1983 : Prop) : Prop :=
  historicallyApplicable verified date ∧ (decree212Of1983)

/-- Section 35.1. Revokes former electoral region regulation, R.R.Q. 1981, c. C-26, r. 121. -/
def formerRegionRegulationRevoked (verified : Prop) (date : Nat)
    (chapterC26R121 : Prop) : Prop :=
  historicallyApplicable verified date ∧ (chapterC26R121)

end QuebecLaw.ProfessionalCode.HistoricalPracticalNurseElections
