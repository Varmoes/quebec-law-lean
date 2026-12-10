namespace QuebecLaw.InuitNaskapiHealthServices.BoardElections

/-- Independently establish the applicability of the archived regulation to the election. -/
structure HistoricalApplicability where
  verifiedHistoricalApplicability : Prop

/-- S-4.2, r. 11, s. 1. Models the covered public institution board election. -/
def electionScope (law : HistoricalApplicability)
    (publicInstitution publicElectionUnderAct135 : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (publicInstitution ∧ publicElectionUnderAct135)

/-- S-4.2, r. 11, s. 2. Models initial location designation deadline and agency notice. -/
def initialPollingLocations (law : HistoricalApplicability)
    (daysBeforeElection : Nat)
    (agencyInformed : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (55 ≤ daysBeforeElection ∧ agencyInformed)

/-- S-4.2, r. 11, s. 3. Models appointment authority and initial deadline. -/
def returningOfficerAppointment (law : HistoricalApplicability)
    (daysBeforeElection : Nat)
    (appointedByAgencyExecutiveOrDesignee : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (50 ≤ daysBeforeElection ∧ appointedByAgencyExecutiveOrDesignee)

/-- S-4.2, r. 11, s. 4. Models deputy appointments when an institution election has multiple polling places. -/
def deputiesAtPollingLocations (law : HistoricalApplicability)
    (locations : Nat)
    (deputyAssignedToEveryLocation : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (1 < locations → deputyAssignedToEveryLocation)

/-- S-4.2, r. 11, s. 5. Models duties to receive and determine nomination papers. -/
def returningOfficerNominationRole (law : HistoricalApplicability)
    (receivesPapers determinesAcceptance : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (receivesPapers ∧ determinesAcceptance)

/-- S-4.2, r. 11, s. 6. Models forwarding by the deputy under the officer’s authority. -/
def deputyNominationForwarding (law : HistoricalApplicability)
    (receivesNomination sendsItToReturningOfficer : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (receivesNomination → sendsItToReturningOfficer)

/-- S-4.2, r. 11, s. 7. Models all three restrictions on an election officer. -/
def officerElectionDisqualification (law : HistoricalApplicability)
    (runsAsCandidate countersigns votes : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (¬ (runsAsCandidate ∨ countersigns ∨ votes))

/-- S-4.2, r. 11, s. 8. Models executive provision of technical and administrative support. -/
def executiveSupport (law : HistoricalApplicability)
    (technicalSupport administrativeSupport : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (technicalSupport ∧ administrativeSupport)

/-- S-4.2, r. 11, s. 9. Models deadline, media minimum and facility posting for notice. -/
def electionNoticeCore (law : HistoricalApplicability)
    (daysBeforeElection mediaCount : Nat)
    (regionalNewspaper postedAtEveryFacility : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (50 ≤ daysBeforeElection ∧ 2 ≤ mediaCount ∧ regionalNewspaper ∧ postedAtEveryFacility)

/-- S-4.2, r. 11, s. 10. Models nomination deadline, signature and two qualifying countersignatures. -/
def nominationPaperCore (law : HistoricalApplicability)
    (daysBeforeElection minutesAfterMidnight countersigners : Nat)
    (candidateSigned conformsScheduleI : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ ((30 < daysBeforeElection ∨ daysBeforeElection = 30 ∧ minutesAfterMidnight < 1020) ∧ minutesAfterMidnight < 1440 ∧ countersigners = 2 ∧ candidateSigned ∧ conformsScheduleI)

/-- S-4.2, r. 11, s. 11. Models optional candidate information sheet and statutory form. -/
def candidateInformationSheet (law : HistoricalApplicability)
    (candidateAgrees conformsScheduleII : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (candidateAgrees ∧ conformsScheduleII)

/-- S-4.2, r. 11, s. 12. Models prompt transmission with any information sheet. -/
def promptNominationForwarding (law : HistoricalApplicability)
    (receivedByDeputy promptlySentWithAnyInformationSheet : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (receivedByDeputy → promptlySentWithAnyInformationSheet)

/-- S-4.2, r. 11, s. 13. Models decision deadline and written notice. -/
def nominationDecisionNotice (law : HistoricalApplicability)
    (daysAfterReceipt : Nat)
    (writtenNoticeToFiler : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (daysAfterReceipt ≤ 2 ∧ writtenNoticeToFiler)

/-- S-4.2, r. 11, s. 14. Models election by acclamation where at least one valid candidate and no contested seat. -/
def acclamationGate (law : HistoricalApplicability)
    (candidates vacantSeats : Nat)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (0 < candidates ∧ candidates ≤ vacantSeats)

/-- S-4.2, r. 11, s. 15. Models zero valid candidates and transmission deadline. -/
def noElectionDeclarationGate (law : HistoricalApplicability)
    (validCandidates daysAfterNominations : Nat)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (validCandidates = 0 ∧ daysAfterNominations ≤ 3)

/-- S-4.2, r. 11, s. 16. Models contested election and candidate-list dispatch deadline. -/
def contestedElectionGate (law : HistoricalApplicability)
    (candidates vacantSeats daysAfterNominations : Nat)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (vacantSeats < candidates ∧ daysAfterNominations ≤ 3)

/-- S-4.2, r. 11, s. 17. Models notifying agency and public of chosen Schedule V procedure. -/
def candidateOutreachNotice (law : HistoricalApplicability)
    (agencyInformed publicInformedInPollingNotice : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (agencyInformed ∧ publicInformedInPollingNotice)

/-- S-4.2, r. 11, s. 18. Models period for implementing the chosen outreach procedures. -/
def outreachImplementationWindow (law : HistoricalApplicability)
    (pollingNoticePublished pollingDayBegun : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (pollingNoticePublished ∧ ¬ pollingDayBegun)

/-- S-4.2, r. 11, s. 19. Models payment allocation for classified procedure and other promotional expenses. -/
def advertisingCostAllocation (law : HistoricalApplicability)
    (isSection18Procedure paidByInstitution paidByCandidates : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ ((isSection18Procedure → paidByInstitution) ∧ (¬ isSection18Procedure → paidByCandidates ∧ ¬ paidByInstitution))

/-- S-4.2, r. 11, s. 20. Models the polling-day advertising bar and information-sheet exception. -/
def pollingPremisesAdvertisingBar (law : HistoricalApplicability)
    (pollingDay coveredPremises candidateAdvertising prescribedInformationSheet : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (pollingDay ∧ coveredPremises ∧ candidateAdvertising ∧ ¬ prescribedInformationSheet)

/-- S-4.2, r. 11, s. 21. Models representative appointment requirements. -/
def candidateRepresentativeAppointment (law : HistoricalApplicability)
    (written deliveredToOfficerBeforePolling : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (written ∧ deliveredToOfficerBeforePolling)

/-- S-4.2, r. 11, s. 22. Models minimum polling duration under force majeure. -/
def forceMajeurePollingDuration (law : HistoricalApplicability)
    (forceMajeureDelayedOrInterrupted : Prop)
    (pollingHours : Nat)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (forceMajeureDelayedOrInterrupted → 8 ≤ pollingHours)

/-- S-4.2, r. 11, s. 23. Models prohibition on proxy voting. -/
def proxyVotingBar (law : HistoricalApplicability)
    (voteByProxy : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (¬ voteByProxy)

/-- S-4.2, r. 11, s. 24. Models assistance on request. -/
def votingAssistanceGate (law : HistoricalApplicability)
    (electorRequested assistanceProvided : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (electorRequested → assistanceProvided)

/-- S-4.2, r. 11, s. 25. Models completion and prior delivery of elector declaration. -/
def preVoteDeclaration (law : HistoricalApplicability)
    (scheduleVIDeclarationCompleted deliveredToScrutineerBeforeVoting : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (scheduleVIDeclarationCompleted ∧ deliveredToScrutineerBeforeVoting)

/-- S-4.2, r. 11, s. 26. Models mandatory secret ballot. -/
def secretBallotRule (law : HistoricalApplicability)
    (votingBySecretBallot : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (votingBySecretBallot)

/-- S-4.2, r. 11, s. 27. Models scrutineer’s ballot issuance requirements. -/
def ballotDeliveryProcedure (law : HistoricalApplicability)
    (scheduleVIIForm initialedBeforeDelivery votingProcedureExplained : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (scheduleVIIForm ∧ initialedBeforeDelivery ∧ votingProcedureExplained)

/-- S-4.2, r. 11, s. 28. Models handling sequence to protect ballot secrecy. -/
def electorBallotHandling (law : HistoricalApplicability)
    (markedInBooth foldedBeforeInspection : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (markedInBooth ∧ foldedBeforeInspection)

/-- S-4.2, r. 11, s. 29. Models count timing and scrutineer presence. -/
def countOpeningConditions (law : HistoricalApplicability)
    (pollingPeriodEnded scrutineersPresent : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (pollingPeriodEnded ∧ scrutineersPresent)

/-- S-4.2, r. 11, s. 30. Models who may observe vote counting. -/
def candidateCountObservation (law : HistoricalApplicability)
    (candidateOrRepresentative wishesToAttend : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (candidateOrRepresentative ∧ wishesToAttend)

/-- S-4.2, r. 11, s. 31. Models eight rejection grounds and the count-equality exception to missing initials. -/
def ballotRejectionGround (law : HistoricalApplicability)
    (notFromScrutineer missingInitials declarationsMatchBoxCount unmarked tooManyChoices noncandidateChoice markedOutside designatedEntryImproper identifiesElector : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (notFromScrutineer ∨ (missingInitials ∧ ¬ declarationsMatchBoxCount) ∨ unmarked ∨ tooManyChoices ∨ noncandidateChoice ∨ markedOutside ∨ designatedEntryImproper ∨ identifiesElector)

/-- S-4.2, r. 11, s. 32. Models deadline and originals to transmit. -/
def deputyCountTransmission (law : HistoricalApplicability)
    (daysAfterCount : Nat)
    (originalReportDeclarationsAndBallotsSent : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (daysAfterCount ≤ 2 ∧ originalReportDeclarationsAndBallotsSent)

/-- S-4.2, r. 11, s. 33. Models when tied candidates outnumber available seats. -/
def tieDrawGate (law : HistoricalApplicability)
    (tiedCandidates remainingSeats : Nat)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (1 < tiedCandidates ∧ remainingSeats < tiedCandidates)

/-- S-4.2, r. 11, s. 34. Models request deadline, standing and form. -/
def recountRequestRequirements (law : HistoricalApplicability)
    (daysAfterPoll : Nat)
    (candidateOrRepresentative written justified : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (daysAfterPoll ≤ 5 ∧ candidateOrRepresentative ∧ written ∧ justified)

/-- S-4.2, r. 11, s. 35. Models deadline and agency documents. -/
def electionCertificateTransmission (law : HistoricalApplicability)
    (daysToTransmission : Nat)
    (certificateCopyAndElectedNominationCopiesSentToAgency : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (daysToTransmission ≤ 10 ∧ certificateCopyAndElectedNominationCopiesSentToAgency)

/-- S-4.2, r. 11, Schedule I. Models statutory form’s nominator attestations. -/
def nominatorAttestation (law : HistoricalApplicability)
    (isAdult worksForCoveredInstitutionOrCentre qualifyingPrincipalResidence : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (isAdult ∧ ¬ worksForCoveredInstitutionOrCentre ∧ qualifyingPrincipalResidence)

/-- S-4.2, r. 11, Schedule II. Models consent field for disclosure as part of election. -/
def candidateSheetConsent (law : HistoricalApplicability)
    (candidateAuthorizesDisclosureForElection : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (candidateAuthorizesDisclosureForElection)

/-- S-4.2, r. 11, Schedule III. Models relationship between the certified candidates and remaining positions. -/
def acclamationCertificateCounts (law : HistoricalApplicability)
    (acceptedCandidates unfilledPositions seatsToFill : Nat)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (acceptedCandidates + unfilledPositions = seatsToFill)

/-- S-4.2, r. 11, Schedule IV. Models enumerated reason fields for election not held. -/
def noElectionFormReasons (law : HistoricalApplicability)
    (noNominations noValidNominations : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (noNominations ∨ noValidNominations)

/-- S-4.2, r. 11, Schedule V. Models alternatives for candidate communication. -/
def candidateOutreachOptions (law : HistoricalApplicability)
    (publicMeetings newspaperPublications communicationMeans : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (publicMeetings ∨ newspaperPublications ∨ communicationMeans)

/-- S-4.2, r. 11, Schedule VI. Models age, principal residence and employment declarations. -/
def voterDeclarationAttestation (law : HistoricalApplicability)
    (age : Nat)
    (qualifyingPrincipalResidence worksForCoveredInstitutionOrCentre : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (18 ≤ age ∧ qualifyingPrincipalResidence ∧ ¬ worksForCoveredInstitutionOrCentre)

/-- S-4.2, r. 11, Schedule VII. Models candidate order and selected required template fields. -/
def ballotTemplateCore (law : HistoricalApplicability)
    (alphabeticCandidateOrder fieldsForInitialsAndDate : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (alphabeticCandidateOrder ∧ fieldsForInitialsAndDate)

/-- S-4.2, r. 11, Schedule VIII. Models reconciliation of per-location ballot subtotals. -/
def pollCountReportTotals (law : HistoricalApplicability)
    (valid rejected total : Nat)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (valid + rejected = total)

/-- S-4.2, r. 11, Schedule IX. Models aggregate ballot reconciliation and record of actual draws. -/
def compiledCountAndDrawForm (law : HistoricalApplicability)
    (valid rejected total : Nat)
    (drawHeld recordOfDrawCompleted : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (valid + rejected = total ∧ (drawHeld → recordOfDrawCompleted))

/-- S-4.2, r. 11, Schedule X. Models core election certificate declarations. -/
def certificateCore (law : HistoricalApplicability)
    (identifiedInstitution datedElection listsElectedCandidates authenticatedByReturningOfficer : Prop)
    : Prop :=
  law.verifiedHistoricalApplicability ∧ (identifiedInstitution ∧ datedElection ∧ listsElectedCandidates ∧ authenticatedByReturningOfficer)

end QuebecLaw.InuitNaskapiHealthServices.BoardElections
