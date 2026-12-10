namespace QuebecLaw.MedicalAct.BoardOrganization

/-- The supplied date is YYYYMMDD. The archived rule was implicitly replaced on
    November 2, 2026. Verify the edition and any saving rule independently. -/
structure HistoricalContext where
  date : Nat
  verifiedArchivedRule : Nat → Prop
  verifiedSavings : Nat → Prop

def HistoricalContext.applies (c : HistoricalContext) (number : Nat) : Prop :=
  c.verifiedArchivedRule number ∧ (c.date < 20261102 ∨ c.verifiedSavings number)

inductive ElectoralRegion where
  | northeast | centre | south | northwest | metropolis
  deriving DecidableEq

def ElectoralRegion.seats : ElectoralRegion → Nat
  | .northeast => 1
  | .centre => 2
  | .south => 2
  | .northwest => 2
  | .metropolis => 4

/-- Section 6 also identifies the administrative regions making up each electoral region. -/
def ElectoralRegion.administrativeRegions : ElectoralRegion → List Nat
  | .northeast => [1, 2, 9, 10, 11]
  | .centre => [3, 4, 12, 17]
  | .south => [5, 16]
  | .northwest => [7, 8, 14, 15]
  | .metropolis => [6, 13]

/-- Section 1. Election of the president and other elected directors are within regulation purpose. -/
def electionRegulationScope (c : HistoricalContext) (presidentElection otherElectedDirectorElection : Prop) : Prop :=
  c.applies 1 ∧
    (presidentElection ∨ otherElectedDirectorElection)

/-- Section 2. Secretary administers regulation and oversees polling. -/
def secretarySupervisesElection (c : HistoricalContext) (secretaryAdministersRegulation overseesPolling : Prop) : Prop :=
  c.applies 2 ∧
    (secretaryAdministersRegulation ∧ overseesPolling)

/-- Section 3. Board appoints three members of election advisory committee. -/
def electionAdvisoryCommittee (c : HistoricalContext) (designatedByBoard : Prop) (people : Nat) : Prop :=
  c.applies 3 ∧
    (designatedByBoard ∧ people = 3)

/-- Section 4. Election officials take prescribed oath of discretion and impartiality. -/
def electionOfficerOath (c : HistoricalContext) (exercisesRegulatedElectionFunctions tookRequiredOath : Prop) : Prop :=
  c.applies 4 ∧
    (exercisesRegulatedElectionFunctions ∧ tookRequiredOath)

/-- Section 5. Saturday or legal holiday deadline automatically moves to next working day. -/
def nonworkingDayRollover (c : HistoricalContext) (holidayUnderCivilProcedureCode saturday : Prop) (scheduled nextWorkingDay actual : Nat) : Prop :=
  c.applies 5 ∧
    ((holidayUnderCivilProcedureCode ∨ saturday) ∧ scheduled < nextWorkingDay ∧ actual = nextWorkingDay)

/-- Section 6. Five electoral regions and corresponding director seats. -/
def regionalSeatAllocation (c : HistoricalContext) (region : ElectoralRegion) (seats : Nat) : Prop :=
  c.applies 6 ∧
    (seats = region.seats)

/-- Section 7. Voting closes at 16:00. -/
def pollClosesAt1600 (c : HistoricalContext) (minutesAfterMidnight : Nat) : Prop :=
  c.applies 7 ∧
    (minutesAfterMidnight = 16 * 60)

/-- Section 8. Current or recent College employment within the two-year lookback is one ground of ineligibility. -/
def recentCollegeEmploymentIneligibility (c : HistoricalContext) (member employedByCollegeWithinPriorTwoYears : Prop) : Prop :=
  c.applies 8 ∧
    (member ∧ employedByCollegeWithinPriorTwoYears)

/-- Section 9. Election notice sent to regional members 45–90 days before close. -/
def electionNoticeWindow (c : HistoricalContext) (memberDomiciledInElectoralRegion noticeSent : Prop) (daysBeforeClose : Nat) : Prop :=
  c.applies 9 ∧
    (memberDomiciledInElectoralRegion ∧ noticeSent ∧ 45 ≤ daysBeforeClose ∧ daysBeforeClose ≤ 90)

/-- Section 10. Nomination includes candidate name, current functions and permit number. -/
def nominationBasicCandidateInformation (c : HistoricalContext) (candidateName currentFunctions permitNumber : Prop) : Prop :=
  c.applies 10 ∧
    (candidateName ∧ currentFunctions ∧ permitNumber)

/-- Section 11. Completed nomination reaches secretary by verified cutoff at 16:00 on the 30th day before close. -/
def nominationFilingDeadline (c : HistoricalContext) (completedFormSentToSecretary : Prop) (sent cutoff : Nat) : Prop :=
  c.applies 11 ∧
    (completedFormSentToSecretary ∧ sent ≤ cutoff)

/-- Section 12. Secretary publishes candidate details after acknowledgment. -/
def nominationPublicationSequence (c : HistoricalContext) (receiptAcknowledged secretaryPublishesCandidateInformation : Prop) : Prop :=
  c.applies 12 ∧
    (receiptAcknowledged ∧ secretaryPublishesCandidateInformation)

/-- Section 13. Candidate must send accurate information. -/
def candidateInformationAccuracy (c : HistoricalContext) (submittedInformationAccurate : Prop) : Prop :=
  c.applies 13 ∧
    (submittedInformationAccurate)

/-- Section 14. Candidate personally bears own electoral expenses. -/
def candidateOwnElectionExpenses (c : HistoricalContext) (candidatePersonallyPaysAllElectionExpenses : Prop) : Prop :=
  c.applies 14 ∧
    (candidatePersonallyPaysAllElectionExpenses)

/-- Section 15. Campaign communications permitted from 16:00 on day 30 before close and prohibited when voting opens. -/
def campaignCommunicationWindow (c : HistoricalContext) (publicationTime campaignStart votingOpens : Nat) : Prop :=
  c.applies 15 ∧
    (campaignStart ≤ publicationTime ∧ publicationTime < votingOpens)

/-- Section 16. Electoral messages must be professional and compatible with professional honour and dignity. -/
def professionalCampaignCommunication (c : HistoricalContext) (professional compatibleWithProfessionalHonourAndDignity : Prop) : Prop :=
  c.applies 16 ∧
    (professional ∧ compatibleWithProfessionalHonourAndDignity)

/-- Section 17. If College disseminates messages it treats candidates for same position equally. -/
def equalCollegeCandidateTreatment (c : HistoricalContext) (collegePublishesCandidateMessages sameOfficeCandidatesTreatedEqually : Prop) : Prop :=
  c.applies 17 ∧
    (collegePublishesCandidateMessages ∧ sameOfficeCandidatesTreatedEqually)

/-- Section 18. Candidate may send video before polling opens, maximum two minutes. -/
def candidatePresentationVideoCap (c : HistoricalContext) (sentToSecretaryBeforeOpening : Prop) (durationSeconds : Nat) : Prop :=
  c.applies 18 ∧
    (sentToSecretaryBeforeOpening ∧ durationSeconds ≤ 120)

/-- Section 19. Election solicitation must avoid abusive frequency and respect opt-out. -/
def candidateSolicitationLimits (c : HistoricalContext) (frequencyNotAbusive recipientOptOutRespected : Prop) : Prop :=
  c.applies 19 ∧
    (frequencyNotAbusive ∧ recipientOptOutRespected)

/-- Section 20. Candidate identifies campaign website by own name. -/
def candidateWebsiteIdentification (c : HistoricalContext) (websiteUsedForCampaign candidateNamedAsUser : Prop) : Prop :=
  c.applies 20 ∧
    (websiteUsedForCampaign ∧ candidateNamedAsUser)

/-- Section 21. Candidate transmits electoral social media message from own account. -/
def candidateSocialAccount (c : HistoricalContext) (politicalMessageViaSocialMedia transmittedFromOwnAccount : Prop) : Prop :=
  c.applies 21 ∧
    (politicalMessageViaSocialMedia ∧ transmittedFromOwnAccount)

/-- Section 22. Candidate supplies electoral communication copy on secretary’s request. -/
def campaignCommunicationCopy (c : HistoricalContext) (secretaryRequests candidateSuppliesCopy : Prop) : Prop :=
  c.applies 22 ∧
    (secretaryRequests ∧ candidateSuppliesCopy)

/-- Section 23. Secretary issues written warning for a campaign communication breach. -/
def campaignRuleBreachWarning (c : HistoricalContext) (secretaryFindsCommunicationViolation writtenWarningSent : Prop) : Prop :=
  c.applies 23 ∧
    (secretaryFindsCommunicationViolation ∧ writtenWarningSent)

/-- Section 24. Board chooses postal or technological voting. -/
def boardSelectsVotingMethod (c : HistoricalContext) (boardSelected postal electronic : Prop) : Prop :=
  c.applies 24 ∧
    (boardSelected ∧ ((postal ∧ ¬ electronic) ∨ (electronic ∧ ¬ postal)))

/-- Section 25. Secretary establishes voter list containing professional domicile addresses. -/
def voterRegisterDomicile (c : HistoricalContext) (preparedBySecretary containsProfessionalDomiciles : Prop) : Prop :=
  c.applies 25 ∧
    (preparedBySecretary ∧ containsProfessionalDomiciles)

/-- Section 26. Voting procedure sent to each elector at least 15 days before close. -/
def votingNoticeDelivery (c : HistoricalContext) (secretarySendsEachVoterProcedure : Prop) (daysBeforeClose : Nat) : Prop :=
  c.applies 26 ∧
    (secretarySendsEachVoterProcedure ∧ 15 ≤ daysBeforeClose)

/-- Section 27. Ballot includes year, date and time of closing and electoral region. -/
def ballotCoreFields (c : HistoricalContext) (yearEntered closingDateTimeEntered electoralRegionIdentified : Prop) : Prop :=
  c.applies 27 ∧
    (yearEntered ∧ closingDateTimeEntered ∧ electoralRegionIdentified)

/-- Section 28. Secretary counts after close and no later than tenth day afterwards at selected location. -/
def voteCountingDeadline (c : HistoricalContext) (countedAfterClosing atSecretarySelectedPlace : Prop) (daysAfterClosing : Nat) : Prop :=
  c.applies 28 ∧
    (countedAfterClosing ∧ atSecretarySelectedPlace ∧ daysAfterClosing ≤ 10)

/-- Section 29. Secretary declares highest vote-getters for seats after count. -/
def topVoteDirectorDeclaration (c : HistoricalContext) (secretaryDeclaresAfterCounting receivedMostVotesForSeat : Prop) : Prop :=
  c.applies 29 ∧
    (secretaryDeclaresAfterCounting ∧ receivedMostVotesForSeat)

/-- Section 30. Ordinary record preservation at least 90 days after count under secrecy and integrity safeguards. -/
def ordinaryElectionRecordRetention (c : HistoricalContext) (secrecyAndIntegrityProtected electionChallengeApplicable : Prop) (daysAfterCount : Nat) : Prop :=
  c.applies 30 ∧
    (secrecyAndIntegrityProtected ∧ ¬ electionChallengeApplicable ∧ 90 ≤ daysAfterCount)

/-- Section 31. Board designates three postal-election scrutineers from College employees. -/
def postalScrutineerAppointment (c : HistoricalContext) (appointedByBoard fromCollegeStaff : Prop) (count : Nat) : Prop :=
  c.applies 31 ∧
    (appointedByBoard ∧ fromCollegeStaff ∧ count = 3)

/-- Section 32. Written voter attestation of damage, loss or nonreceipt entitles replacement ballot or envelope. -/
def replacementBallotOrEnvelope (c : HistoricalContext) (voterAttestsInWriting damagedLostOrNotReceived : Prop) : Prop :=
  c.applies 32 ∧
    (voterAttestsInWriting ∧ damagedLostOrNotReceived)

/-- Section 33. Secretary’s decision on ballot validity or envelope rejection is final. -/
def secretaryBallotDecisionFinality (c : HistoricalContext) (decisionOnBallotValidityOrEnvelopeRejection madeBySecretary : Prop) : Prop :=
  c.applies 33 ∧
    (decisionOnBallotValidityOrEnvelopeRejection ∧ madeBySecretary)

/-- Section 34. Secretary prepares count results statement and sends it to candidates. -/
def postalCountResultReport (c : HistoricalContext) (afterCounting secretaryCreatesVotingStatement copiesSentToCandidates : Prop) : Prop :=
  c.applies 34 ∧
    (afterCounting ∧ secretaryCreatesVotingStatement ∧ copiesSentToCandidates)

/-- Section 35. Technological vote uses an electronic voting system. -/
def technologicalVoteSystem (c : HistoricalContext) (technologicalVote usesElectronicVoteSystem : Prop) : Prop :=
  c.applies 35 ∧
    (technologicalVote ∧ usesElectronicVoteSystem)

/-- Section 36. Board designates at least one independent certified, experienced and conflict-free expert. -/
def independentVotingExpertMinimum (c : HistoricalContext) (boardDesignates certifiedExperiencedConflictFree : Prop) (experts : Nat) : Prop :=
  c.applies 36 ∧
    (boardDesignates ∧ certifiedExperiencedConflictFree ∧ 1 ≤ experts)

/-- Section 37. Expert verifies statutory safeguards and supervises election and count. -/
def expertSecretSecureVoteMandate (c : HistoricalContext) (expertEnsuresVerifiedSecrecySecurityIntegrity expertSupervisesElectionAndCount : Prop) : Prop :=
  c.applies 37 ∧
    (expertEnsuresVerifiedSecrecySecurityIntegrity ∧ expertSupervisesElectionAndCount)

/-- Section 38. Expert provides before-vote report covering required oversight topics. -/
def expertPriorReport (c : HistoricalContext) (providedToSecretary beforeVoting coversRequiredAuditTopics : Prop) : Prop :=
  c.applies 38 ∧
    (providedToSecretary ∧ beforeVoting ∧ coversRequiredAuditTopics)

/-- Section 39. Expert ensures action traceability and protection against linking voters to ballots. -/
def expertTraceabilityAndVoteSecrecy (c : HistoricalContext) (verifiedActionTraceability verifiedNoVoterBallotLink : Prop) : Prop :=
  c.applies 39 ∧
    (verifiedActionTraceability ∧ verifiedNoVoterBallotLink)

/-- Section 40. Secretary assures protection against modification and documented audit properties. -/
def secretaryAuditSafeguards (c : HistoricalContext) (verifiedNoModification verifiedAnonymity verifiedIntegrity verifiedNoPartialCount verifiedRecountAbility : Prop) : Prop :=
  c.applies 40 ∧
    (verifiedNoModification ∧ verifiedAnonymity ∧ verifiedIntegrity ∧ verifiedNoPartialCount ∧ verifiedRecountAbility)

/-- Section 41. Secretary provides voter list to independent expert. -/
def expertReceivesVoterList (c : HistoricalContext) (secretaryProvidesVoterListToIndependentExpert : Prop) : Prop :=
  c.applies 41 ∧
    (secretaryProvidesVoterListToIndependentExpert)

/-- Section 42. Opening control applies to voting system and candidate and voter lists. -/
def openingElectionIntegrityControl (c : HistoricalContext) (atOpening verifiedControlOverSystemCandidateAndVoterLists : Prop) : Prop :=
  c.applies 42 ∧
    (atOpening ∧ verifiedControlOverSystemCandidateAndVoterLists)

/-- Section 43. Electronic ballot access requires identification and verification of voter eligibility. -/
def electronicVoterQualification (c : HistoricalContext) (voterIdentifiedUnderPrescribedProcedure eligible : Prop) : Prop :=
  c.applies 43 ∧
    (voterIdentifiedUnderPrescribedProcedure ∧ eligible)

/-- Section 44. Submission, registration, confirmation and list update with single-vote requirement. -/
def electronicVoteRegistration (c : HistoricalContext) (choiceSubmitted voteRegistered confirmationSent voterListUpdated oneVotePerVoter : Prop) : Prop :=
  c.applies 44 ∧
    (choiceSubmitted ∧ voteRegistered ∧ confirmationSent ∧ voterListUpdated ∧ oneVotePerVoter)

/-- Section 45. Audited statistics available to secretary upon request while preserving anonymity and vote neutrality. -/
def electronicElectionStatistics (c : HistoricalContext) (verifiedStatisticsAvailableAtSecretaryRequest anonymityPreserved noEffectOnVote : Prop) : Prop :=
  c.applies 45 ∧
    (verifiedStatisticsAvailableAtSecretaryRequest ∧ anonymityPreserved ∧ noEffectOnVote)

/-- Section 46. Telephone assistance during normal office hours throughout voting. -/
def voterTelephoneSupport (c : HistoricalContext) (throughoutVoting duringNormalOfficeHours telephoneAssistanceAvailable : Prop) : Prop :=
  c.applies 46 ∧
    (throughoutVoting ∧ duringNormalOfficeHours ∧ telephoneAssistanceAvailable)

/-- Section 47. Expert promptly reports voting irregularities and secretary decides validity effect. -/
def electionIrregularityReporting (c : HistoricalContext) (irregularityFoundDuringVoting expertReportsImmediately secretaryDeterminesEffect : Prop) : Prop :=
  c.applies 47 ∧
    (irregularityFoundDuringVoting ∧ expertReportsImmediately ∧ secretaryDeterminesEffect)

/-- Section 48. Immediate closing control against later alteration of voting system content and list of electors who voted. -/
def closingIntegrityControl (c : HistoricalContext) (immediatelyAfterClose controlPreventsSubsequentModification : Prop) : Prop :=
  c.applies 48 ∧
    (immediatelyAfterClose ∧ controlPreventsSubsequentModification)

/-- Section 49. Electronic count by secretary with expert before at least two designated witnesses. -/
def electronicCountingWitnesses (c : HistoricalContext) (countedBySecretaryWithExpert witnessesDesignatedBySecretary : Prop) (witnesses : Nat) : Prop :=
  c.applies 49 ∧
    (countedBySecretaryWithExpert ∧ witnessesDesignatedBySecretary ∧ 2 ≤ witnesses)

/-- Section 50. Expert report countersigned by witnesses and retained 90 days. -/
def expertElectronicResultReport (c : HistoricalContext) (expertReportsInWriting witnessesCountersign : Prop) (retentionDays : Nat) : Prop :=
  c.applies 50 ∧
    (expertReportsInWriting ∧ witnessesCountersign ∧ retentionDays = 90)

/-- Section 51. Presidential election is first item on election meeting agenda. -/
def presidentialElectionFirstAgendaItem (c : HistoricalContext) (agendaPosition : Nat) : Prop :=
  c.applies 51 ∧
    (agendaPosition = 1)

/-- Section 52. Elected director nomination endorsed by director with objectives statement limited to 1,500 characters. -/
def presidentialNomination (c : HistoricalContext) (candidateElectedDirector endorsedByDirector formSubmittedToSecretary : Prop) (statementCharacters : Nat) : Prop :=
  c.applies 52 ∧
    (candidateElectedDirector ∧ endorsedByDirector ∧ formSubmittedToSecretary ∧ statementCharacters ≤ 1500)

/-- Section 53. Filing lies in verified period from 16:00 on the day after the poll closes to no later than 16:00 three days before the meeting. -/
def presidentialNominationWindow (c : HistoricalContext) (filed openingTime closingTime : Nat) : Prop :=
  c.applies 53 ∧
    (openingTime ≤ filed ∧ filed ≤ closingTime)

/-- Section 54. Email acknowledgment within 24 hours of completed nomination. -/
def presidentialNominationAcknowledgement (c : HistoricalContext) (completeFormReceived emailedCandidate : Prop) (elapsedHours : Nat) : Prop :=
  c.applies 54 ∧
    (completeFormReceived ∧ emailedCandidate ∧ elapsedHours ≤ 24)

/-- Section 55. Publish name and candidate list after acknowledgment. -/
def presidentialCandidatePublication (c : HistoricalContext) (acknowledgmentSent publishesNameAndCandidateList : Prop) : Prop :=
  c.applies 55 ∧
    (acknowledgmentSent ∧ publishesNameAndCandidateList)

/-- Section 56. Candidate may campaign among directors only after nomination period ends. -/
def presidentialCampaignStart (c : HistoricalContext) (nominationPeriodHasEnded : Prop) : Prop :=
  c.applies 56 ∧
    (nominationPeriodHasEnded)

/-- Section 57. Floor nomination after no applications, with presence and force-majeure exception for candidate. -/
def presidentialFloorNomination (c : HistoricalContext) (noNominationsReceived candidatePresent secretaryAcceptsForceMajeureAbsence nominatorPresent : Prop) : Prop :=
  c.applies 57 ∧
    (noNominationsReceived ∧ (candidatePresent ∨ secretaryAcceptsForceMajeureAbsence) ∧ nominatorPresent)

/-- Section 58. Secretary declares sole eligible elected-director candidate president. -/
def singlePresidentialCandidate (c : HistoricalContext) (candidateElectedDirector : Prop) (candidates : Nat) : Prop :=
  c.applies 58 ∧
    (candidateElectedDirector ∧ candidates = 1)

/-- Section 59. Multiple candidates may each show video of no more than 20 minutes at meeting. -/
def presidentialCandidateVideo (c : HistoricalContext) (multipleCandidates presentedAtMeeting : Prop) (minutes : Nat) : Prop :=
  c.applies 59 ∧
    (multipleCandidates ∧ presentedAtMeeting ∧ minutes ≤ 20)

/-- Section 60. Secretary conducts secret ballot among directors present. -/
def secretVoteByPresentDirectors (c : HistoricalContext) (secretaryConductsSecretBallot directorsPresent : Prop) : Prop :=
  c.applies 60 ∧
    (secretaryConductsSecretBallot ∧ directorsPresent)

/-- Section 61. Independent witness assists secretary with presidential count. -/
def presidentialCountIndependentWitness (c : HistoricalContext) (secretaryCounts independentWitnessAssists : Prop) : Prop :=
  c.applies 61 ∧
    (secretaryCounts ∧ independentWitnessAssists)

/-- Section 62. Absolute majority of votes elects president. -/
def presidentialAbsoluteMajority (c : HistoricalContext) (candidateVotes votesCast : Nat) : Prop :=
  c.applies 62 ∧
    (candidateVotes ≤ votesCast ∧ votesCast < 2 * candidateVotes)

/-- Section 63. Director elected after contest assumes office immediately. -/
def contestedDirectorImmediateAssumption (c : HistoricalContext) (electedAtContestedPoll : Prop) (electionDate starts : Nat) : Prop :=
  c.applies 63 ∧
    (electedAtContestedPoll ∧ starts = electionDate)

/-- Section 64. President elected by directors takes office immediately. -/
def presidentImmediateAssumption (c : HistoricalContext) (electedByDirectors : Prop) (elected starts : Nat) : Prop :=
  c.applies 64 ∧
    (electedByDirectors ∧ starts = elected)

/-- Section 65. Over twelve months remaining triggers ordinary election and date and time fixed within 30 days. -/
def longVacancyElection (c : HistoricalContext) (ordinarySectionsIIIAndIVProcedure : Prop) (remainingMonths deadlineFixedInDays : Nat) : Prop :=
  c.applies 65 ∧
    (12 < remainingMonths ∧ ordinarySectionsIIIAndIVProcedure ∧ deadlineFixedInDays ≤ 30)

/-- Section 66. Twelve months or less triggers secret board election and nomination call within ten days. -/
def shortVacancyElection (c : HistoricalContext) (secretVoteAmongDirectors : Prop) (remainingMonths callInDays : Nat) : Prop :=
  c.applies 66 ∧
    (remainingMonths ≤ 12 ∧ secretVoteAmongDirectors ∧ callInDays ≤ 10)

/-- Section 67. Vacancy winner assumes office immediately. -/
def vacancyWinnerImmediateAssumption (c : HistoricalContext) (electedToFillVacancy : Prop) (elected starts : Nat) : Prop :=
  c.applies 67 ∧
    (electedToFillVacancy ∧ starts = elected)

/-- Section 68. Annual general meeting notice sent at least 30 days in advance with particulars. -/
def annualGeneralMeetingNotice (c : HistoricalContext) (noticeSentToMembersAndAppointedDirectors containsDateTimePlaceAgenda : Prop) (daysBeforeMeeting : Nat) : Prop :=
  c.applies 68 ∧
    (noticeSentToMembersAndAppointedDirectors ∧ containsDateTimePlaceAgenda ∧ 30 ≤ daysBeforeMeeting)

/-- Section 69. General meeting quorum is 60 members. -/
def generalMeetingQuorum (c : HistoricalContext) (membersPresent : Nat) : Prop :=
  c.applies 69 ∧
    (60 ≤ membersPresent)

/-- Section 70. Elected non-president directors receive a board-set allowance for covered participation. -/
def boardParticipationAllowance (c : HistoricalContext) (electedDirector notPresident participatesInCoveredEvent amountFixedByBoard : Prop) : Prop :=
  c.applies 70 ∧
    (electedDirector ∧ notPresident ∧ participatesInCoveredEvent ∧ amountFixedByBoard)

/-- Section 71. Board may award and set enhanced allowance for committee or working-group chair. -/
def committeeChairEnhancedAllowance (c : HistoricalContext) (directorChairsCommitteeOrWorkingGroup boardGrantsAndSetsAmount : Prop) : Prop :=
  c.applies 71 ∧
    (directorChairsCommitteeOrWorkingGroup ∧ boardGrantsAndSetsAmount)

/-- Section 72. Board fixes annual president remuneration and allocates direct and indirect portions. -/
def presidentAnnualRemuneration (c : HistoricalContext) (fixedAnnuallyByBoard dividesDirectAndIndirectRemuneration : Prop) : Prop :=
  c.applies 72 ∧
    (fixedAnnuallyByBoard ∧ dividesDirectAndIndirectRemuneration)

/-- Section 73. Regulation originally replaced three rules on board elections, electoral regions, and meetings and remuneration. -/
def replacedRegulation (c : HistoricalContext) (formerRegulation : String) : Prop :=
  c.applies 73 ∧
    (formerRegulation = "M-9, r. 20.4" ∨ formerRegulation = "M-9, r. 30" ∨ formerRegulation = "M-9, r. 14.1")

end QuebecLaw.MedicalAct.BoardOrganization
