namespace QuebecLaw.NorthernVillages.Provisions109To144

/-- Section 99. Bars interference and attempts to discover voting choice at poll. -/
def PollingSecrecyInterferenceProhibited
    (interferesOrAttemptsDuringBallot seeksElectorChoiceAtPoll : Prop) : Prop :=
  interferesOrAttemptsDuringBallot ∨ seeksElectorChoiceAtPoll

/-- Section 100. Bars communicating elector’s choice learned at station. -/
def PollingChoiceDisclosureProhibited
    (communicatesVotingChoice learnedAtPollingStation : Prop) : Prop :=
  communicatesVotingChoice ∧ learnedAtPollingStation

/-- Section 101. Covered count attendees must maintain secrecy and avoid discovery. -/
def VoteCountingSecrecyDutySatisfied
    (coveredAttendee maintainsAndAidsSecrecy noAttemptToAscertainChoice : Prop) : Prop :=
  coveredAttendee → maintainsAndAidsSecrecy ∧ noAttemptToAscertainChoice

/-- Section 102. Protects voters from compelled disclosure in election challenges. -/
def VotingChoiceCompulsionProhibited
    (electionQuestionedInProceeding personVoted compelledToDiscloseChoice : Prop) : Prop :=
  electionQuestionedInProceeding ∧ personVoted ∧ compelledToDiscloseChoice

/-- Section 103. Disqualification of a signer does not invalidate election on that ground. -/
def NominationSignerDefectCannotInvalidateElection
    (nominationReceivedUnderChapter onlyGroundSignerDisqualification : Prop) : Prop :=
  nominationReceivedUnderChapter ∧ onlyGroundSignerDisqualification

/-- Section 104. Protects election from nonmaterial polling or counting defects when principles respected. -/
def PollingOrCountingDefectCannotInvalidateElection
    (pollOrCountDefect courtFindsElectionFollowedPrinciples resultAffected : Prop) : Prop :=
  pollOrCountDefect ∧ courtFindsElectionFollowedPrinciples ∧ ¬ resultAffected

/-- Section 105. Standing, covered office and ground. -/
def ElectorMayContestMunicipalElection
    (elector mayorOrCouncillorElection listedStatutoryGround : Prop) : Prop :=
  elector ∧ mayorOrCouncillorElection ∧ listedStatutoryGround

/-- Section 106. Notice filed within thirty days of publication. -/
def NorthernElectionNoticeOfContestationTimely
    (filedWithRegionalGovernment : Prop) (daysAfterProclamationPublished : Nat) : Prop :=
  filedWithRegionalGovernment ∧ daysAfterProclamationPublished ≤ 30

/-- Section 107. Regional Government meets elector and challenged officeholder. -/
def RegionalElectionInquiryMeetingRequired
    (noticeReceived : Prop) : Prop :=
  noticeReceived

/-- Section 108. Ninety-day intervention period and 120-day service limit, both measured from notice filing. -/
def NorthernElectionActionTimingSatisfied
    (electorConsidersInterventionUnsuccessful servedOnRegionAndChallengedOfficeholder : Prop) (daysBeforeAction daysBeforeService : Nat) : Prop :=
  electorConsidersInterventionUnsuccessful ∧ servedOnRegionAndChallengedOfficeholder ∧ 90 ≤ daysBeforeAction ∧ daysBeforeAction ≤ daysBeforeService ∧ daysBeforeService ≤ 120

/-- Section 109. Three consecutive qualifying absences end term. -/
def CouncilTermEndsForAbsences
    (qualifyingUnexcusedConsecutiveRegularAbsences : Nat) : Prop :=
  3 ≤ qualifyingUnexcusedConsecutiveRegularAbsences

/-- Section 110. Fifteen-day secret ballot for qualifying vacancy. -/
def CouncilVacancyReplacementElectionTimely
    (vacancyMoreThanSixMonthsBeforeGeneralElection qualifiedReplacement secretBallot : Prop) (daysAfterVacancy : Nat) : Prop :=
  vacancyMoreThanSixMonthsBeforeGeneralElection ∧ qualifiedReplacement ∧ secretBallot ∧ daysAfterVacancy ≤ 15

/-- Section 111. Three triggers for notice and new election. -/
def NewCouncilElectionRequired
    (electionMissingOrTooFewElected vacancyRemovesQuorum councilFailedToUseSection110 : Prop) : Prop :=
  electionMissingOrTooFewElected ∨ vacancyRemovesQuorum ∨ councilFailedToUseSection110

/-- Section 112. Regional Government forwards unaccepted recommendations to Minister. -/
def RegionalRecommendationsEscalated
    (section111ElectionMissingOrIncomplete recommendationsAccepted : Prop) : Prop :=
  section111ElectionMissingOrIncomplete ∧ ¬ recommendationsAccepted

/-- Section 113. Minister may fill vacant office until next general election. -/
def MinisterialVacancyAppointmentAvailable
    (receivedRegionalRecommendations vacantOffice : Prop) : Prop :=
  receivedRegionalRecommendations ∧ vacantOffice

/-- Section 114. Replacement term limited to remainder. -/
def ReplacementCouncilTermEndsWithPredecessorTerm
    (replacementElectedOrAppointed : Prop) (predecessorScheduledEnd replacementEnd : Nat) : Prop :=
  replacementElectedOrAppointed ∧ predecessorScheduledEnd = replacementEnd

/-- Section 115. Council sittings are public. -/
def NorthernCouncilSittingPublicitySatisfied
    (sittingPublic : Prop) : Prop :=
  sittingPublic

/-- Section 116. Rules for internal operations or maintaining order. -/
def NorthernCouncilProcedureRulemakingAvailable
    (internalOperationsOrSittingOrder : Prop) : Prop :=
  internalOperationsOrSittingOrder

/-- Section 116.1. Council may prohibit separate recordings if its videos meet access criteria. -/
def CouncilMayProhibitPersonalRecording
    (everyVideoFreeOnAuthorizedWebsite availableNextWorkingDay availableAtLeastFiveYears : Prop) : Prop :=
  everyVideoFreeOnAuthorizedWebsite ∧ availableNextWorkingDay ∧ availableAtLeastFiveYears

/-- Section 117. Majority of council members constitutes quorum. -/
def NorthernCouncilQuorumExists
    (members present : Nat) : Prop :=
  present ≤ members ∧ members < 2 * present

/-- Section 117.1. Remote participation subject to audibility, consent and attendance. -/
def NorthernCouncilRemoteParticipationAllowed
    (circumstancesJustify communicationMutuallyAudible majorityPhysicallyPresentConsent chairAndSecretaryPresent generalOrRegularSitting physicalQuorum : Prop) : Prop :=
  circumstancesJustify ∧ communicationMutuallyAudible ∧ majorityPhysicallyPresentConsent ∧ chairAndSecretaryPresent ∧ (generalOrRegularSitting → physicalQuorum)

/-- Section 118. Monthly ordinary sitting at by-law times. -/
def NorthernCouncilMonthlySittingDutySatisfied
    (ordinaryMeetingEachMonth scheduledByBylaw : Prop) : Prop :=
  ordinaryMeetingEachMonth ∧ scheduledByBylaw

/-- Section 119. Special sitting notice to each member at least 24 hours before. -/
def NorthernSpecialSittingNoticeTimely
    (eachMemberNotified : Prop) (hoursBeforeStart : Nat) : Prop :=
  eachMemberNotified ∧ 24 ≤ hoursBeforeStart

/-- Section 120. Only noticed matters unless all members are present and agree unanimously. -/
def NorthernSpecialSittingMatterMayBeConsidered
    (listedInNotice allMembersPresent unanimousConsent : Prop) : Prop :=
  listedInNotice ∨ (allMembersPresent ∧ unanimousConsent)

/-- Section 121. Ordinary majority of members present. Tie fails. -/
def NorthernOrdinaryCouncilVoteCarries
    (greaterThresholdApplies : Prop) (present affirmative : Nat) : Prop :=
  ¬ greaterThresholdApplies ∧ affirmative ≤ present ∧ present < 2 * affirmative

/-- Section 122. No vote on distinctive personal interest. -/
def NorthernCouncilMemberVotingDisqualified
    (distinctPersonalInterest : Prop) : Prop :=
  distinctPersonalInterest

/-- Section 123. Matter referred to Regional Government on majority conflict. -/
def NorthernCouncilMatterReferralRequired
    (majorityHavePersonalInterest : Prop) : Prop :=
  majorityHavePersonalInterest

/-- Section 124. Oral voting duty if eligible and minutes on request. -/
def NorthernCouncilVotingDutySatisfied
    (present personalInterest votedOrally recordRequested voteEnteredInMinutes : Prop) : Prop :=
  present ∧ ¬ personalInterest → votedOrally ∧ (recordRequested → voteEnteredInMinutes)

/-- Section 124.1. Verbal public question period at each sitting. -/
def NorthernCouncilPublicQuestionPeriodSatisfied
    (sittingHasPeriod forVerbalQuestionsFromPersonsPresent : Prop) : Prop :=
  sittingHasPeriod ∧ forVerbalQuestionsFromPersonsPresent

/-- Section 125. Public notice must be written. -/
def NorthernPublicNoticeFormSatisfied
    (isPublic written : Prop) : Prop :=
  isPublic → written

/-- Section 126. Office posting for public notice and alternative for written special notice. -/
def NorthernWrittenNoticeDeliverySatisfied
    (publicNotice postedAtMunicipalOffice personallyDeliveredByIssuer : Prop) : Prop :=
  (publicNotice → postedAtMunicipalOffice) ∧ (¬ publicNotice → postedAtMunicipalOffice ∨ personallyDeliveredByIssuer)

/-- Section 127. Attestation, issuer details and applicable municipality name. -/
def NorthernWrittenNoticeCoreContentSatisfied
    (attested identifiesPersonCapacityAndSignature officialOrCouncilMemberIssuer givesMunicipalityName : Prop) : Prop :=
  attested ∧ identifiesPersonCapacityAndSignature ∧ (officialOrCouncilMemberIssuer → givesMunicipalityName)

/-- Section 128. Certificate accompanies original and both are filed. -/
def NorthernWrittenNoticeFilingSatisfied
    (certificateAccompaniesOriginal originalAndCertificateFiledAtMunicipality : Prop) : Prop :=
  certificateAccompaniesOriginal ∧ originalAndCertificateFiledAtMunicipality

/-- Section 129. Certificate contents for posting or delivery. -/
def NorthernNoticeCertificateContentsSatisfied
    (issuerDetailsIncluded summaryOfDeliveryOrPosting placeDayAndHourIncluded : Prop) : Prop :=
  issuerDetailsIncluded ∧ summaryOfDeliveryOrPosting ∧ placeDayAndHourIncluded

/-- Section 130. Issuer affirmation substitutes for certificate when contested. -/
def NorthernVerbalNoticeAffirmationRequired
    (verbalSpecialNotice contested : Prop) : Prop :=
  verbalSpecialNotice ∧ contested

/-- Section 131. Acquiescence or sufficient knowledge bars reliance on notice defects. -/
def NorthernNoticeDefectCannotBeInvoked
    (acquiesced sufficientlyAcquaintedWithNotice : Prop) : Prop :=
  acquiesced ∨ sufficientlyAcquaintedWithNotice

end QuebecLaw.NorthernVillages.Provisions109To144
