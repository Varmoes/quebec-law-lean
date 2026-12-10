namespace QuebecLaw.MunicipalElections.Provisions121To160

inductive CandidateListOffice where
  | mayor | councillorInDistrictOrWard | councillorInUndividedMunicipality

/-- Section 106. Free copies by office and district structure. -/
def freeElectorListCopyCap : CandidateListOffice → Nat
  | .mayor | .councillorInDistrictOrWard => 5
  | .councillorInUndividedMunicipality => 2


/-- Section 90.6. Public access to covered records and 30-day publication of contribution recovery request. -/
def coveredElectoralDocumentsAccessible
    (withinSpecifiedChaptersAndDivisions publicAccessGiven : Prop) : Prop :=
  withinSpecifiedChaptersAndDivisions → publicAccessGiven

/-- Section 91. Chief electoral officer may entrust specified statutory power or function to designated person. -/
def chiefElectoralDelegationAllowed
    (powerOrFunctionAssignedByAct specifiedByChiefElectoralOfficer recipientDesignated : Prop) : Prop :=
  powerOrFunctionAssignedByAct ∧ specifiedByChiefElectoralOfficer ∧ recipientDesignated

/-- Section 92. Representative for authorized party or recognized ticket at covered polling station. -/
def partyPollingRepresentativeAllowed
    (authorizedPartyOrRecognizedTicket stationAcceptsVoteForCandidate representativeGivenPowerOfAttorney : Prop) : Prop :=
  authorizedPartyOrRecognizedTicket ∧ stationAcceptsVoteForCandidate ∧ representativeGivenPowerOfAttorney

/-- Section 93. Independent candidate's representative at covered station. -/
def independentPollingRepresentativeAllowed
    (independentCandidate stationAcceptsVoteForCandidate representativeGivenPowerOfAttorney : Prop) : Prop :=
  independentCandidate ∧ stationAcceptsVoteForCandidate ∧ representativeGivenPowerOfAttorney

/-- Section 95. Candidate may attend, assist, replace, or act personally at permitted location. -/
def candidateMayActAtStation
    (representativeCouldActHere : Prop) : Prop :=
  representativeCouldActHere

/-- Section 96. Appointment by power of attorney for ordinary poll only. -/
def pollRunnerAppointmentAllowed
    (authorizedPartyOrRecognizedTicketOrIndependent coveredPollingPlace advancePoll grantsPeriodicListAuthority : Prop) : Prop :=
  authorizedPartyOrRecognizedTicketOrIndependent ∧ coveredPollingPlace ∧ ¬ advancePoll ∧ grantsPeriodicListAuthority

/-- Section 97. Five years from final conviction for specified corrupt practice. -/
def representativeOrRunnerDisqualified
    (qualifyingCorruptPracticeConviction judgmentFinal fiveYearsElapsed : Prop) : Prop :=
  qualifyingCorruptPracticeConviction ∧ judgmentFinal ∧ ¬ fiveYearsElapsed

/-- Section 98. Signature and presentation, distinct periods for representatives and poll runners. -/
def pollMandatePresentedCompliantly
    (signedByAuthorizedPrincipalOrWrittenDesignee presentedToDeputyReturningOfficer : Prop) : Prop :=
  signedByAuthorizedPrincipalOrWrittenDesignee ∧ presentedToDeputyReturningOfficer

/-- Section 99. Public election notice at least 44 days before poll and certified copy to chief electoral officer. -/
def electionNoticeCompliant
    (returningOfficerPublicNotice allStatutoryDetails includedCertifiedCopyTransmission : Prop) (daysBeforePoll : Nat) : Prop :=
  returningOfficerPublicNotice ∧ allStatutoryDetails ∧ includedCertifiedCopyTransmission ∧ 44 ≤ daysBeforePoll

/-- Section 100. Permanent list extract request and timely response obligations. -/
def electorListRequestCompliant
    (writtenRequest usesPrescribedManner statesQualificationDate describesTerritory statesDeliveryDateAndForm : Prop) : Prop :=
  writtenRequest ∧ usesPrescribedManner ∧ statesQualificationDate ∧ describesTerritory ∧ statesDeliveryDateAndForm

/-- Section 100.1. Transmit entries that cannot be updated, and list of addresses without entries after historical commencement. -/
def supplementaryElectorDataTransmissionCompliant
    (cannotUpdateSomeEntries informationOnThoseElectorsTransmitted : Prop) : Prop :=
  cannotUpdateSomeEntries → informationOnThoseElectorsTransmitted

/-- Section 101. Returning officer prepares municipal list at least 30 days before poll, adding eligible ownership and occupancy electors. -/
def municipalListPreparedCompliantly
    (includesPermanentListExtract addsEligibleOwnersAndOccupants : Prop) (daysBeforePoll : Nat) : Prop :=
  includesPermanentListExtract ∧ addsEligibleOwnersAndOccupants ∧ 30 ≤ daysBeforePoll

/-- Section 101.1. Municipal list aggregates applicable district and ward lists. -/
def districtElectorListsCompliant
    (divisionIntoDistrictsOrWards listsByDistrictOrWard municipalListAggregatesAll : Prop) : Prop :=
  divisionIntoDistrictsOrWards → listsByDistrictOrWard ∧ municipalListAggregatesAll

/-- Section 102. Geographic grouping and numerical order of civic or cadastral addresses. -/
def electorListOrderingCompliant
    (groupedByTerritorialSector followsAddressNumberIncludingUnitOrCadastre : Prop) : Prop :=
  groupedByTerritorialSector ∧ followsAddressNumberIncludingUnitOrCadastre

/-- Section 103. List fields and birth date if available. -/
def electorListEntryCompliant
    (name suppliedQualifyingAddress birthDateObtainable birthDateEntered : Prop) : Prop :=
  name ∧ suppliedQualifyingAddress ∧ (birthDateObtainable → birthDateEntered)

/-- Section 104. At most 500 electors per subdivision. -/
def pollingSubdivisionSizeCompliant
    (electorCount : Nat) : Prop :=
  electorCount ≤ 500

/-- Section 105. Completed list deposited at municipal office. -/
def electorListDepositCompliant
    (listCompleted depositedAtMunicipalOffice : Prop) : Prop :=
  listCompleted → depositedAtMunicipalOffice

/-- Section 106. Five copies for mayor or district councillor, two for councillor in undivided municipality. -/
def freeElectorListCopiesWithinLimit
    (eligibleCandidate requested free appropriateListScope : Prop) (office : CandidateListOffice) (count : Nat) : Prop :=
  eligibleCandidate ∧ requested ∧ free ∧ appropriateListScope ∧ count ≤ freeElectorListCopyCap office

/-- Section 108. Withdrawn candidate returns all free list copies. -/
def withdrawnCandidateReturnCompliant
    (nominationWithdrawn obtainedFreeListCopies returnedAllCopiesToReturningOfficer : Prop) : Prop :=
  nominationWithdrawn ∧ obtainedFreeListCopies → returnedAllCopiesToReturningOfficer

/-- Section 109. Free list copy sent at least 23 days before poll, return on loss of authorization or recognition. -/
def partyElectorListTransmissionCompliant
    (authorizedPartyOrRecognizedTicket sentOneFreeCopy : Prop) (daysBeforePoll : Nat) : Prop :=
  authorizedPartyOrRecognizedTicket → sentOneFreeCopy ∧ 23 ≤ daysBeforePoll

/-- Section 109.1. Agreed digital form replaces paper copy and same-form return required. -/
def digitalElectorListDeliveryAllowed
    (recipientEntitled agreementWithReturningOfficer computerReadableDelivery sameFormReturnAgreed : Prop) : Prop :=
  recipientEntitled ∧ agreementWithReturningOfficer ∧ computerReadableDelivery ∧ sameFormReturnAgreed

/-- Section 110. Mandatory poll revision and notice obligations when no revision or interrupted. -/
def electorListRevisionCompliant
    (pollRequired revisionConducted revisionInterruptedByDecision noRevisionOrInterrupted writtenNoticeToChiefWithoutDelay publicNoticeOfInterruptionPrompt : Prop) : Prop :=
  (pollRequired → revisionConducted) ∧ (noRevisionOrInterrupted → writtenNoticeToChiefWithoutDelay) ∧ (revisionInterruptedByDecision → publicNoticeOfInterruptionPrompt)

/-- Section 111. One or more revision boards established by returning officer. -/
def revisionBoardEstablishmentCompliant
    (returningOfficerEstablishedBoard : Prop) : Prop :=
  returningOfficerEstablishedBoard

/-- Section 112. Location fixed 22 days before poll, accessible as practicable. -/
def revisionLocationDecisionCompliant
    (locationFixed accessibilityPracticable locationAccessible : Prop) (daysBeforePoll : Nat) : Prop :=
  locationFixed ∧ 22 ≤ daysBeforePoll ∧ (accessibilityPracticable → locationAccessible)

/-- Section 113. Notice of location decision at least 22 days before poll. -/
def revisionLocationNotificationCompliant
    (allConcernedAuthorizedPartiesTicketsAndIndependentCandidatesInformed : Prop) (daysBeforePoll : Nat) : Prop :=
  allConcernedAuthorizedPartiesTicketsAndIndependentCandidatesInformed ∧ 22 ≤ daysBeforePoll

/-- Section 114. Three appointed members; returning officer can sit. -/
def revisorsBoardCompositionCompliant
    (revisorsAppointedByReturningOfficer : Prop) (boardSize : Nat) : Prop :=
  revisorsAppointedByReturningOfficer ∧ boardSize = 3

/-- Section 115. At threshold, appoint nominees from two highest ranked parties, using votes to resolve equal candidate counts. -/
def partyRevisorAppointmentsRequired
    (multipleAuthorizedPartiesElectedCandidates : Prop) (population : Nat) : Prop :=
  100000 ≤ population ∧ multipleAuthorizedPartiesElectedCandidates

/-- Section 116. Party recommendation form, signer and deadline, with reasonable refusal and new limit. -/
def revisorRecommendationCompliant
    (written signedByLeaderOrDesignee receivedWithinPrescribedTime : Prop) : Prop :=
  written ∧ signedByLeaderOrDesignee ∧ receivedWithinPrescribedTime

/-- Section 117. Returning officer directly appoints when the recommendation does not yield a valid nominee. -/
def returningOfficerChoiceRequired
    (recommendationLate nomineeUnqualifiedUnableOrRefuses partyNoLongerAuthorized : Prop) : Prop :=
  recommendationLate ∨ nomineeUnqualifiedUnableOrRefuses ∨ partyNoLongerAuthorized

/-- Section 118. Leadership roles, returning officer chair, party nominee chair ban and top-party vice-chair. -/
def revisionLeadershipAppointmentCompliant
    (leadersSelectedFromBoard officerSits chairIsReturningOfficer chairRecommendedByParty topPartyNomineeExists viceChairIsTopPartyNominee : Prop) : Prop :=
  leadersSelectedFromBoard ∧ (officerSits → chairIsReturningOfficer) ∧ ¬ chairRecommendedByParty ∧ (topPartyNomineeExists → viceChairIsTopPartyNominee)

/-- Section 119. Returning officer may appoint secretary for notices, support and decision recording. -/
def revisorsSecretaryAppointmentAllowed
    (returningOfficerAppointed secretaryForBoard : Prop) : Prop :=
  returningOfficerAppointed ∧ secretaryForBoard

/-- Section 120. Appoint needed revising officers for notifications and information gathering. -/
def revisingOfficerAppointmentAllowed
    (returningOfficerConsidersNecessary appointedByReturningOfficer : Prop) : Prop :=
  returningOfficerConsidersNecessary ∧ appointedByReturningOfficer

/-- Section 121. Two copies and relevant election data, with dates of birth omitted publicly. -/
def revisionBoardCopiesCompliant
    (providedBeforeWork revisorCopy publicExaminationCopy publicCopyOmitsBirthDates suppliedCompetentSection100OneData : Prop) : Prop :=
  providedBeforeWork ∧ revisorCopy ∧ publicExaminationCopy ∧ publicCopyOmitsBirthDates ∧ suppliedCompetentSection100OneData

/-- Section 122. Revision window, statutory qualification, 22-day notification and chair extension route. -/
def revisionBoardSittingScheduleCompliant
    (setByReturningOfficer withinPublicationThroughTenDaysBeforePoll respectsSection132 allConcernedActorsNotified : Prop) (noticeDaysBeforePoll : Nat) : Prop :=
  setByReturningOfficer ∧ withinPublicationThroughTenDaysBeforePoll ∧ respectsSection132 ∧ allConcernedActorsNotified ∧ 22 ≤ noticeDaysBeforePoll

/-- Section 123. Two-member quorum. -/
def revisionBoardHasQuorum
    (revisorsPresent : Nat) : Prop :=
  2 ≤ revisorsPresent

/-- Section 124. Majority and casting vote rules. -/
def revisionBoardDecisionByMajority
    (yesVotes votesCast : Nat) : Prop :=
  yesVotes ≤ votesCast ∧ votesCast < 2 * yesVotes

/-- Section 125. Public revision notice 22 days before poll including alternate application means. -/
def publicRevisionNoticeCompliant
    (publishedByReturningOfficer includesRequiredRevisionDetails : Prop) (daysBeforePoll : Nat) : Prop :=
  publishedByReturningOfficer ∧ includesRequiredRevisionDetails ∧ 22 ≤ daysBeforePoll

/-- Section 126. Targeted individual notices, no birth dates and five-day timing. -/
def personalRevisionNoticesCompliant
    (sentToListedElectorsAndRequiredUnlistedAddresses contentMatchesRecipientClass omitsBirthDates correctBoardParticulars : Prop) (daysBeforeApplicationsClose : Nat) : Prop :=
  sentToListedElectorsAndRequiredUnlistedAddresses ∧ contentMatchesRecipientClass ∧ omitsBirthDates ∧ correctBoardParticulars ∧ 5 ≤ daysBeforeApplicationsClose

/-- Section 90.6(1.1). A section 440 request is published with specified information at day 30. -/
def contributionRecoveryPublicationCompliant (publishedOnChiefElectoralWebsite
    includesAllStatutoryDetails : Prop) (elapsedDays : Nat) : Prop :=
  publishedOnChiefElectoralWebsite ∧ includesAllStatutoryDetails ∧ elapsedDays = 30

/-- Section 98. Representatives can act at their assigned station during polling and counting.
Poll runners' mandates cover the duration of polling. -/
def pollMandateTimingValid (representative assignedStation pollingOrCounting polling : Prop) :
    Prop :=
  (representative ∧ assignedStation ∧ pollingOrCounting) ∨ (¬ representative ∧ polling)

/-- Section 100.1(2). Validated YYYYMMDD date reflects the archive's commencement marker. -/
def emptyElectorAddressListTransmissionDue (date : Nat) (requestedTerritory : Prop) : Prop :=
  19981021 ≤ date ∧ requestedTerritory

/-- Section 109. When authorization or recognition is lost, return every free copy. -/
def partyElectorListReturnCompliant (lostAuthorizationOrRecognition obtainedCopies
    returnedAllCopies : Prop) : Prop :=
  lostAuthorizationOrRecognition ∧ obtainedCopies → returnedAllCopies

/-- Section 115. Equal numbers of successful candidates are ranked by aggregate votes. -/
def partyOutranksForRevisionAppointments (seats firstPartyVotes otherSeats otherPartyVotes :
    Nat) : Prop :=
  otherSeats < seats ∨ (seats = otherSeats ∧ otherPartyVotes < firstPartyVotes)

/-- Section 116. A reasonable refusal triggers a new recommendation deadline. -/
def revisorRefusalCompliant (reasonableGrounds newDeadlineFixed : Prop) : Prop :=
  reasonableGrounds ∧ newDeadlineFixed

/-- Section 124. The available chair has casting precedence over the vice-chair. -/
def revisionCastingVoteAvailable (tied chairAbsent actorIsChair actorIsViceChair : Prop) : Prop :=
  tied ∧ ((¬ chairAbsent ∧ actorIsChair) ∨ (chairAbsent ∧ actorIsViceChair))

end QuebecLaw.MunicipalElections.Provisions121To160
