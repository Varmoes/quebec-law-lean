namespace QuebecLaw.ProfessionalCode.FormerPhysiotherapyOrderGovernance

/-- Independently establish the former regulation’s applicability for the case and date. -/
structure HistoricalContext where
  verifiedApplicableVersion : Prop

/-- Section 1. Subject matter of the regulation. -/
def governanceScope (history : HistoricalContext) (boardElectionOrRegionalRepresentationOrOrderOrganization : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (boardElectionOrRegionalRepresentationOrOrderOrganization)

/-- Section 2. Replacement of secretary. -/
def secretaryReplacement (history : HistoricalContext) (secretaryUnavailableOrCandidate boardDesignatedSubstituteWithSecretaryRightsAndDuties : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (secretaryUnavailableOrCandidate → boardDesignatedSubstituteWithSecretaryRightsAndDuties)

/-- Section 3. Impartiality, restraint and oath. -/
def electionOfficerConduct (history : HistoricalContext) (impartial avoidsElectoralComments tookBoardFormOath : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (impartial ∧ avoidsElectoralComments ∧ tookBoardFormOath)

/-- Section 4. Trigger for next working day. -/
def dateDeferral (history : HistoricalContext) (holidayUnderCCP saturday : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (holidayUnderCCP ∨ saturday)

/-- Section 5. Board size by method of electing president. -/
def boardSize (history : HistoricalContext) (count : Nat) (electedByMembers : Bool) : Prop :=
  history.verifiedApplicableVersion ∧ (count = (if electedByMembers then 16 else 15))

/-- Section 6. Ordinary three-year term. -/
def ordinaryTerm (history : HistoricalContext) (years : Nat) : Prop :=
  history.verifiedApplicableVersion ∧ (years = 3)

/-- Section 7. Administrative-region codes grouped in statutory election-region order. -/
def physiotherapistRegions : List (List Nat) :=
  [[6], [16], [3, 4], [13, 14, 15], [1, 5, 11, 12, 17], [2, 7, 8, 9, 10]]

def technologistRegions : List (List Nat) :=
  [[6, 13], [5, 16, 17], [1, 2, 3, 11, 12], [4, 7, 8, 9, 10, 14, 15]]

def physiotherapistSeats : List Nat := [2, 1, 1, 1, 1, 1]

def technologistSeats : List Nat := [1, 1, 1, 1]

/-- Zero-based region index for verified historical code membership. -/
def representationRegion (history : HistoricalContext) (physiotherapist : Bool)
    (regionIndex administrativeCode : Nat) : Prop :=
  history.verifiedApplicableVersion ∧
    administrativeCode ∈ (if physiotherapist then physiotherapistRegions
      else technologistRegions)[regionIndex]?.getD []

/-- Section 8. Ordinary poll closing. -/
def ordinaryPollClosing (history : HistoricalContext) (hour : Nat) (secondWednesdayInMay : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (secondWednesdayInMay ∧ hour = 16)

/-- Section 9. Election date for directors and universally elected president. -/
def memberVoteElectionDate (history : HistoricalContext) (isCountDate : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (isCountDate)

/-- Section 10. Sector registration and permit. -/
def directorSectorEligibility (history : HistoricalContext) (holdsMatchingPermit registeredInMatchingCategory : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (holdsMatchingPermit ∧ registeredInMatchingCategory)

/-- Section 11. Nomination materials window. -/
def nominationDocuments (history : HistoricalContext) (daysBeforeClose : Nat) (electionNoticeAndNominationPaperSent : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (45 ≤ daysBeforeClose ∧ daysBeforeClose ≤ 60 ∧ electionNoticeAndNominationPaperSent)

/-- Section 12. Required endorsement counts. -/
def nominationSignatures (history : HistoricalContext) (signatures eligibleSameSectorRegionSignatures : Nat) (presidentialUniversal : Bool) : Prop :=
  history.verifiedApplicableVersion ∧ (if presidentialUniversal then 10 ≤ signatures else 5 ≤ eligibleSameSectorRegionSignatures)

/-- Section 13. Cap on signatures before cancellation. -/
def endorsementCap (history : HistoricalContext) (signaturesGiven regionalVacancies : Nat) : Prop :=
  history.verifiedApplicableVersion ∧ (signaturesGiven ≤ regionalVacancies)

/-- Section 14. Completed nomination receipt deadline. -/
def nominationDeadline (history : HistoricalContext) (receivedByFourOnThirtiethDayBeforeClose : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (receivedByFourOnThirtiethDayBeforeClose)

/-- Section 15. Grounds for final refusal. -/
def rejectNomination (history : HistoricalContext) (incompleteByDeadline incorrectOrIncompleteInformation ineligibleCandidate : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (incompleteByDeadline ∨ incorrectOrIncompleteInformation ∨ ineligibleCandidate)

/-- Section 16. Candidate conduct checks. -/
def candidateConduct (history : HistoricalContext) (avoidsMisleading timelyResponse avoidsAdvantage avoidsThirdPartyCampaign : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (avoidsMisleading ∧ timelyResponse ∧ avoidsAdvantage ∧ avoidsThirdPartyCampaign)

/-- Section 16.1. Permitted campaign message timing. -/
def campaignWindow (history : HistoricalContext) (atOrAfterCampaignStart beforePollOpening : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (atOrAfterCampaignStart ∧ beforePollOpening)

/-- Section 16.2. Campaign message content. -/
def campaignContent (history : HistoricalContext) (promotesPublicProtection dignifiedAndRespectful truthfulAndNonMisleading protectsConfidentialInformation noOrderImprimatur noOrderLogoOrSymbol : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (promotesPublicProtection ∧ dignifiedAndRespectful ∧ truthfulAndNonMisleading ∧ protectsConfidentialInformation ∧ noOrderImprimatur ∧ noOrderLogoOrSymbol)

/-- Section 16.3. Publication by the Order. -/
def orderPublication (history : HistoricalContext) (sentToSecretary section16Point2Compliant equalTreatment : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (sentToSecretary ∧ section16Point2Compliant ∧ equalTreatment)

/-- Section 16.4. Candidate account rule. -/
def candidateSocialMedia (history : HistoricalContext) (usesOwnAccount avoidsOrderAccounts : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (usesOwnAccount ∧ avoidsOrderAccounts)

/-- Section 16.5. Written warning for communication breach. -/
def warningRule (history : HistoricalContext) (secretaryFoundBreach writtenWarningSent : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (secretaryFoundBreach → writtenWarningSent)

/-- Section 17. Board selects authorized voting method. -/
def votingMethod (history : HistoricalContext) (boardSelected mailOrTechnology : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (boardSelected ∧ mailOrTechnology)

/-- Section 18. Notice and candidate information. -/
def voterMaterials (history : HistoricalContext) (daysBeforeClose : Nat) (noticeSent presentationMaterialsAccessibleThroughClose : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (15 ≤ daysBeforeClose ∧ noticeSent ∧ presentationMaterialsAccessibleThroughClose)

/-- Section 19. Certified ballot particulars. -/
def ballotContents (history : HistoricalContext) (secretaryCertified identifiesOrderAndYear statesClosingDateAndTime applicableCandidateAndRegionDetails : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (secretaryCertified ∧ identifiesOrderAndYear ∧ statesClosingDateAndTime ∧ applicableCandidateAndRegionDetails)

/-- Section 20. Vote record retention. -/
def votingDocumentRetention (history : HistoricalContext) (daysRetained : Nat) (secureSecretAndIntact challengePendingOrBrought retainedUntilFinalJudgment : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (secureSecretAndIntact ∧ (challengePendingOrBrought → retainedUntilFinalJudgment) ∧ (¬ challengePendingOrBrought → 60 ≤ daysRetained))

/-- Section 21. Transmission and tabling. -/
def electionStatement (history : HistoricalContext) (sentToEveryCandidate tabledAtNextGeneralMeetingAndBoardMeeting : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (sentToEveryCandidate ∧ tabledAtNextGeneralMeetingAndBoardMeeting)

/-- Section 22. Board-appointed scrutineer eligibility. -/
def scrutineerEligibility (history : HistoricalContext) (orderMember boardDirector orderEmployee : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (orderMember ∧ ¬ boardDirector ∧ ¬ orderEmployee)

/-- Section 23. Fresh ballot or envelope eligibility. -/
def replacementVotingMaterials (history : HistoricalContext) (eligibleVoter writtenAttestationOfAlterationLossOrNonReceipt : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (eligibleVoter ∧ writtenAttestationOfAlterationLossOrNonReceipt)

/-- Section 24. Sealing when postal count delayed. -/
def delayedCountSealing (history : HistoricalContext) (immediatelyCounted finalSealsAtClosing : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (¬ immediatelyCounted → finalSealsAtClosing)

/-- Section 25. Postal count deadline, presence and location. -/
def postalCount (history : HistoricalContext) (daysAfterClose : Nat) (scrutineersPresent authorizedLocation : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (daysAfterClose ≤ 10 ∧ scrutineersPresent ∧ authorizedLocation)

/-- Section 26. Finality of ballot validity decision. -/
def ballotDecision (history : HistoricalContext) (secretaryDecisionFinal : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (secretaryDecisionFinal)

/-- Section 27. Highest vote counts under postal route. -/
def postalResults (history : HistoricalContext) (declaresLeadingCandidatesForRelevantOffices : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (declaresLeadingCandidatesForRelevantOffices)

/-- Section 28. Post-declaration sealing. -/
def postalSealing (history : HistoricalContext) (classifiedMaterialsSeparated envelopesSealed secretaryAndScrutineersInitialled : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (classifiedMaterialsSeparated ∧ envelopesSealed ∧ secretaryAndScrutineersInitialled)

/-- Section 29. Website access rule. -/
def electronicVotingService (history : HistoricalContext) (electronicSystemAccessibleFromOrderSite : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (electronicSystemAccessibleFromOrderSite)

/-- Section 30. Credential distribution deadline. -/
def credentialNotice (history : HistoricalContext) (daysBeforeClose : Nat) (credentialsTransmittedToEligibleVoter : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (15 ≤ daysBeforeClose ∧ credentialsTransmittedToEligibleVoter)

/-- Section 31. Expert qualifications. -/
def independentExpert (history : HistoricalContext) (designatedExperts : Nat) (certifiedInInformationSecurity conflictFree relevantAnalysisExperience : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (1 ≤ designatedExperts ∧ certifiedInInformationSecurity ∧ conflictFree ∧ relevantAnalysisExperience)

/-- Section 32. Expert’s legal duties. -/
def expertOversight (history : HistoricalContext) (securitySecrecyIntegrityAssurance supervisesVotingAndLaterSteps managesAuthorizedAccessDuringPoll : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (securitySecrecyIntegrityAssurance ∧ supervisesVotingAndLaterSteps ∧ managesAuthorizedAccessDuringPoll)

/-- Section 33. Reporting, traceability and privacy duties. -/
def expertReportAndPrivacy (history : HistoricalContext) (prePollReport traceabilityAssured voterBallotUnlinkabilityPreserved : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (prePollReport ∧ traceabilityAssured ∧ voterBallotUnlinkabilityPreserved)

/-- Section 34. Statutory system assurances. -/
def systemAssurances (history : HistoricalContext) (systemUnmodified anonymity voterListIntegrity authenticVoteCompilation noPartialCount recountPossible : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (systemUnmodified ∧ anonymity ∧ voterListIntegrity ∧ authenticVoteCompilation ∧ noPartialCount ∧ recountPossible)

/-- Section 35. Pre-poll lists and checks. -/
def rollVerification (history : HistoricalContext) (currentEligibleVoterAndCandidateListsSuppliedBeforePoll concordanceCheckedAndAlterationsDetectable : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (currentEligibleVoterAndCandidateListsSuppliedBeforePoll ∧ concordanceCheckedAndAlterationsDetectable)

/-- Section 36. Electronic poll opening. -/
def electronicOpening (history : HistoricalContext) (daysBeforeClose hour : Nat) : Prop :=
  history.verifiedApplicableVersion ∧ (daysBeforeClose = 15 ∧ hour = 8)

/-- Section 37. Eligibility gate. -/
def votingEligibilityCheck (history : HistoricalContext) (identityAndEligibilityVerifiedBeforeBallotAccess : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (identityAndEligibilityVerifiedBeforeBallotAccess)

/-- Section 38. Vote deposit, confirmation and uniqueness. -/
def ballotRecording (history : HistoricalContext) (voteRecorded confirmationSent voterMarkedAsVoted onlyOneVote : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (voteRecorded ∧ confirmationSent ∧ voterMarkedAsVoted ∧ onlyOneVote)

/-- Section 39. Turnout information guarantees. -/
def turnoutStatistics (history : HistoricalContext) (statisticsAvailableOnSecretaryRequest accurate preservesAnonymity noEffectOnProcess : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (statisticsAvailableOnSecretaryRequest ∧ accurate ∧ preservesAnonymity ∧ noEffectOnProcess)

/-- Section 40. Expert report and secretary decision. -/
def irregularityReview (history : HistoricalContext) (irregularitiesFound expertImmediatelyReportedAndAssessedImpact secretaryDecidedValidityAndLoggedHandling : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (irregularitiesFound → expertImmediatelyReportedAndAssessedImpact ∧ secretaryDecidedValidityAndLoggedHandling)

/-- Section 41. Integrity control after closing. -/
def closingControl (history : HistoricalContext) (immediateIntegrityControlOnSystemAndVoterList : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (immediateIntegrityControlOnSystemAndVoterList)

/-- Section 42. Counting window and witnesses. -/
def electronicCount (history : HistoricalContext) (daysAfterClose boardDesignatedWitnesses : Nat) (expertParticipates : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (daysAfterClose ≤ 10 ∧ expertParticipates ∧ 3 ≤ boardDesignatedWitnesses)

/-- Section 43. Results attestation record. -/
def resultsReport (history : HistoricalContext) (expertReport secretaryAndWitnessesCountersigned transmittedToCandidates archived : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (expertReport ∧ secretaryAndWitnessesCountersigned ∧ transmittedToCandidates ∧ archived)

/-- Section 44. Highest vote counts under electronic route. -/
def electronicResults (history : HistoricalContext) (declaresLeadingCandidatesForRelevantOffices : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (declaresLeadingCandidatesForRelevantOffices)

/-- Section 45. Election by directors. -/
def boardPresidentialElection (history : HistoricalContext) (secretBallot nextBoardMeetingAfterDirectorElection : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (secretBallot ∧ nextBoardMeetingAfterDirectorElection)

/-- Section 46. Notice of presidential election by directors. -/
def boardElectionNotice (history : HistoricalContext) (daysPrior : Nat) (writtenToAllDirectors purposeLocationDateTimeIncluded : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (5 ≤ daysPrior ∧ writtenToAllDirectors ∧ purposeLocationDateTimeIncluded)

/-- Section 47. Entry into office by election method. -/
def entryIntoOffice (history : HistoricalContext) (byDirectorVote : Bool) (immediatelyOnElection nextBoardMeeting : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (if byDirectorVote then immediatelyOnElection else nextBoardMeeting)

/-- Section 48. Vacancy and remaining term. -/
def presidentialVacancy (history : HistoricalContext) (secretBallotByDirectors chosenFromElectedDirectors unexpiredTermOnly excludedFromTermCount : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (secretBallotByDirectors ∧ chosenFromElectedDirectors ∧ unexpiredTermOnly ∧ excludedFromTermCount)

/-- Section 49. Eligibility for attendance token. -/
def attendanceAllowance (history : HistoricalContext) (electedDirectorExceptPresident qualifyingAttendance : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (electedDirectorExceptPresident ∧ qualifyingAttendance)

/-- Section 50. President’s annual remuneration. -/
def presidentRemuneration (history : HistoricalContext) (annual boardSet itemizesDirectAndIndirect : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (annual ∧ boardSet ∧ itemizesDirectAndIndirect)

/-- Section 51. President’s housing allowance gate. -/
def housingAllowance (history : HistoricalContext) (distanceKm : Nat) (supportingDocuments reasonableBoardSetAllowance : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (75 < distanceKm ∧ supportingDocuments ∧ reasonableBoardSetAllowance)

/-- Section 52. General meeting notice particulars. -/
def generalMeetingNoticeContents (history : HistoricalContext) (dateTimePlaceAndProposedAgenda : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (dateTimePlaceAndProposedAgenda)

/-- Section 53. Notice period and recipients. -/
def generalMeetingNoticePeriod (history : HistoricalContext) (daysPrior : Nat) (sentByPostOrElectronicMeans membersAndAppointedDirectorsNotified : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (30 ≤ daysPrior ∧ sentByPostOrElectronicMeans ∧ membersAndAppointedDirectorsNotified)

/-- Section 54. Quorum of 50. -/
def generalMeetingQuorum (history : HistoricalContext) (membersPresent : Nat) : Prop :=
  history.verifiedApplicableVersion ∧ (50 ≤ membersPresent)

/-- Section 55. Location of head office. -/
def orderHeadOffice (history : HistoricalContext) (withinCityOfMontreal : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (withinCityOfMontreal)

/-- Section 56. 2018 transitional presidential mandate. -/
def presidentTerm2018 (history : HistoricalContext) (electionYear years : Nat) : Prop :=
  history.verifiedApplicableVersion ∧ (electionYear = 2018 ∧ years = 4)

/-- Section 57. 2018 transitional closing date. -/
def pollClosing2018 (history : HistoricalContext) (electionYear : Nat) (mayThirty : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (electionYear = 2018 ∧ mayThirty)

end QuebecLaw.ProfessionalCode.FormerPhysiotherapyOrderGovernance
