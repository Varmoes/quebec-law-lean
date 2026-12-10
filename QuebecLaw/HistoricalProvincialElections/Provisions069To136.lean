import Std

namespace QuebecLaw.HistoricalProvincialElections.Provisions069To136

/-- Historical applicability is independently established for the event and legal text. -/
structure Applicability where
  verifiedTextForEvent : Prop
  beforeReplacementOrVerifiedSaving : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.verifiedTextForEvent ∧ a.beforeReplacementOrVerifiedSaving

/-- Section 69. Director general issues instructions considered expedient to the returning officer. -/
def pollingPlaceDirections (a : Applicability) (judgedExpedient instructionsIssued : Prop) : Prop :=
  a.verified ∧ (judgedExpedient → instructionsIssued)

/-- Section 70. Polling officers must be electors of the electoral division. -/
def pollingOfficerResidence (a : Applicability) (pollingOfficer electorOfDivision : Prop) : Prop :=
  a.verified ∧ (pollingOfficer → electorOfDivision)

/-- Section 71. Appointment of information and order officer for one or more stations at a site. -/
def informationOfficerAppointment (a : Applicability) (hasPollingStation appointed : Prop) : Prop :=
  a.verified ∧ (hasPollingStation → appointed)

/-- Section 72. Eligible ordinary recommendation sources for the deputy returning officer. -/
def deputyAppointmentRecommendation (a : Applicability) (authorizedFirstPlaceCandidate renominatedElectedIndependent : Prop) : Prop :=
  a.verified ∧ (authorizedFirstPlaceCandidate ∨ renominatedElectedIndependent)

/-- Section 73. Trigger for director general determination of recommending candidates. -/
def recommendationException (a : Applicability) (newDivision changedBoundaries noSecondPlaceAuthorizedParty : Prop) : Prop :=
  a.verified ∧ (newDivision ∨ changedBoundaries ∨ noSecondPlaceAuthorizedParty)

/-- Section 74. Fallback appointment when recommendation is missing, late or unqualified. -/
def appointmentWithoutRecommendation (a : Applicability) (daysBeforePoll : Nat) (received qualified : Prop) : Prop :=
  a.verified ∧ (¬ (received ∧ 14 ≤ daysBeforePoll ∧ qualified))

/-- Section 75. Posting and dispatch of poll-officer list on the twelfth day before polling. -/
def postingAppointmentList (a : Applicability) (daysBeforePoll : Nat) (posted copiesSent : Prop) : Prop :=
  a.verified ∧ (daysBeforePoll = 12 ∧ posted ∧ copiesSent)

/-- Section 76. Selected deputy returning officer duties for voting and closeout. -/
def deputyPollingDuties (a : Applicability) (facilitatedVoting protectedSecrecy countedVotes transmittedResults surrenderedBox : Prop) : Prop :=
  a.verified ∧ (facilitatedVoting ∧ protectedSecrecy ∧ countedVotes ∧ transmittedResults ∧ surrenderedBox)

/-- Section 77. Selected poll-clerk recording and assistance duties. -/
def pollClerkDuties (a : Applicability) (recordedConduct assistedDeputy : Prop) : Prop :=
  a.verified ∧ (recordedConduct ∧ assistedDeputy)

/-- Section 78. Candidate designation by mandate before either of the named officers. -/
def candidateRepresentation (a : Applicability) (designated givenPowerOfAttorney beforeDeputy beforeInformationOfficer : Prop) : Prop :=
  a.verified ∧ (designated ∧ givenPowerOfAttorney ∧ (beforeDeputy ∨ beforeInformationOfficer))

/-- Section 79. Signature alternatives, presentation and duration of power of attorney. -/
def validPollingMandate (a : Applicability) (signedByCandidate signedByMandatary presentedToRelevantOfficer duringPolling : Prop) : Prop :=
  a.verified ∧ ((signedByCandidate ∨ signedByMandatary) ∧ presentedToRelevantOfficer ∧ duringPolling)

/-- Section 80. Candidate may be present where their representative may act. -/
def candidatePresence (a : Applicability) (representativeAuthorizedHere : Prop) : Prop :=
  a.verified ∧ (representativeAuthorizedHere)

/-- Section 81. Agent's prescribed oath about secrecy of candidate choice. -/
def agentSecrecyOath (a : Applicability) (sworn prescribedForm undertookSecrecy : Prop) : Prop :=
  a.verified ∧ (sworn ∧ prescribedForm ∧ undertookSecrecy)

/-- Section 82. Ballot printing model, directions and printer distribution limit. -/
def ballotPrintingCompliance (a : Applicability) (matchesScheduleC followsDirectives printerRestrictsSupply : Prop) : Prop :=
  a.verified ∧ (matchesScheduleC ∧ followsDirectives ∧ printerRestrictsSupply)

/-- Section 83. Provision and nondisclosure duties for security paper. -/
def ballotPaperSupply (a : Applicability) (providedByDirectorGeneral securityFeatureUndisclosed : Prop) : Prop :=
  a.verified ∧ (providedByDirectorGeneral ∧ securityFeatureUndisclosed)

/-- Section 84. Printer and paper maker each comply with prescribed standards. -/
def printerAndMakerStandards (a : Applicability) (printerComplies makerComplies : Prop) : Prop :=
  a.verified ∧ (printerComplies ∧ makerComplies)

/-- Section 85. Common number on detachable parts and consecutive ballot numbering. -/
def ballotNumbering (a : Applicability) (counterfoilNumber stubNumber : Nat) (consecutive : Prop) : Prop :=
  a.verified ∧ (counterfoilNumber = stubNumber ∧ consecutive)

/-- Section 86. Selected candidate layout and naming requirements. -/
def ballotCandidateListing (a : Applicability) (clearIdentification partyCandidatesFirst alphabeticalByGroup spelledAsNominated : Prop) : Prop :=
  a.verified ∧ (clearIdentification ∧ partyCandidatesFirst ∧ alphabeticalByGroup ∧ spelledAsNominated)

/-- Section 87. Sufficiency and statutory attributes of ballot boxes. -/
def ballotBoxSupply (a : Applicability) (sufficientPerDivision durable uniform hasOfficialEmblem : Prop) : Prop :=
  a.verified ∧ (sufficientPerDivision ∧ durable ∧ uniform ∧ hasOfficialEmblem)

/-- Section 88. Returning officer custody in the verified interval between writ and notice. -/
def returningOfficerCustody (a : Applicability) (betweenWritAndPublication : Prop) : Prop :=
  a.verified ∧ (betweenWritAndPublication)

/-- Section 89. Maximum number of ballots supplied to deputy returning officer. -/
def ballotSupplyCeiling (a : Applicability) (numberSupplied numberEntered : Nat) : Prop :=
  a.verified ∧ (numberSupplied ≤ numberEntered + 25)

/-- Section 90. One-hour advance presence checkpoint for required polling officers. -/
def advancePresence (a : Applicability) (minutesBeforeOpening : Nat) : Prop :=
  a.verified ∧ (60 ≤ minutesBeforeOpening)

/-- Section 91. Selected requirements of the preliminary examination. -/
def ballotBoxExamination (a : Applicability) (clerkPresent documentsExamined suppliesExamined followsDirections : Prop) : Prop :=
  a.verified ∧ (clerkPresent ∧ documentsExamined ∧ suppliesExamined ∧ followsDirections)

/-- Section 92. Prescribed identification of polling location and officers. -/
def prescribedIdentification (a : Applicability) (siteIdentified officersIdentified : Prop) : Prop :=
  a.verified ∧ (siteIdentified ∧ officersIdentified)

/-- Section 93. At opening, empty check, sealing and visibility. -/
def openingBallotBox (a : Applicability) (checkedEmpty sealed visibleToOfficers : Prop) : Prop :=
  a.verified ∧ (checkedEmpty ∧ sealed ∧ visibleToOfficers)

/-- Section 94. Ordinary opening and closing times, in minutes after midnight. -/
def ordinaryPollingInterval (a : Applicability) (opening closing : Nat) : Prop :=
  a.verified ∧ (opening = 600 ∧ closing = 1200)

/-- Section 95. Accessibility of both officials to candidates and mandataries during polling. -/
def accessibilityDuringPolling (a : Applicability) (directorGeneralAccessible returningOfficerAccessible : Prop) : Prop :=
  a.verified ∧ (directorGeneralAccessible ∧ returningOfficerAccessible)

/-- Section 96. Four consecutive non-meal hours and wage and penalty protection. -/
def employeeVotingLeave (a : Applicability) (consecutiveNonMealMinutes : Nat) (duringPolling deductedWages imposedPenalty : Prop) : Prop :=
  a.verified ∧ (240 ≤ consecutiveNonMealMinutes ∧ duringPolling ∧ ¬ deductedWages ∧ ¬ imposedPenalty)

/-- Section 97. One simultaneous voter at the polling station. -/
def votersAtPollingStation (a : Applicability) (count : Nat) : Prop :=
  a.verified ∧ (count ≤ 1)

/-- Section 98. Identification particulars including age if requested. -/
def electorIdentification (a : Applicability) (surnameGiven givenNameGiven addressGiven ageRequired ageGiven : Prop) : Prop :=
  a.verified ∧ (surnameGiven ∧ givenNameGiven ∧ addressGiven ∧ (ageRequired → ageGiven))

/-- Section 99. Ordinary admission based on no prior vote, list enrolment and matching details. -/
def ordinaryAdmission (a : Applicability) (alreadyVoted listedInSubdivision matchesRequiredDetails : Prop) : Prop :=
  a.verified ∧ (¬ alreadyVoted ∧ listedInSubdivision ∧ matchesRequiredDetails)

/-- Section 100. Selected elector casting and secrecy duties. -/
def castingBallot (a : Applicability) (markedInBooth folded allowedInitialInspection removedCounterfoil personallyDeposited : Prop) : Prop :=
  a.verified ∧ (markedInBooth ∧ folded ∧ allowedInitialInspection ∧ removedCounterfoil ∧ personallyDeposited)

/-- Section 101. Prescribed mark and alternative instruments. -/
def markedBallot (a : Applicability) (statutoryMark inkPen issuedPencil : Prop) : Prop :=
  a.verified ∧ (statutoryMark ∧ (inkPen ∨ issuedPencil))

/-- Section 102. Clerk indicates completed vote on electoral list. -/
def clerkRecordsVote (a : Applicability) (castVote indicatedOnElectoralList : Prop) : Prop :=
  a.verified ∧ (castVote → indicatedOnElectoralList)

/-- Section 103. Cancellation and poll-book entry on mismatched initials. -/
def incorrectInitials (a : Applicability) (wrongInitials cancelled recordedInPollBook : Prop) : Prop :=
  a.verified ∧ (wrongInitials → cancelled ∧ recordedInPollBook)

/-- Section 104. Replacement and cancellation duty for inadvertent marking or spoiling. -/
def inadvertentlySpoiledBallot (a : Applicability) (inadvertentlyMarked inadvertentSpoil replacementProvided cancelled : Prop) : Prop :=
  a.verified ∧ ((inadvertentlyMarked ∨ inadvertentSpoil) → replacementProvided ∧ cancelled)

/-- Section 105. Sworn inability and alternative authorized assistants. -/
def assistedVoting (a : Applicability) (swornInability officerInPresenceOfAgents sameDivisionElector sworeNoPriorAssistance sworeSecrecy : Prop) : Prop :=
  a.verified ∧ (swornInability ∧ (officerInPresenceOfAgents ∨ (sameDivisionElector ∧ sworeNoPriorAssistance ∧ sworeSecrecy)))

/-- Section 106. Common requested-template case. French expressly requires a request. English does not. -/
def visualAccommodation (a : Applicability) (visualDisability requested prescribedTemplate : Prop) : Prop :=
  a.verified ∧ (visualDisability ∧ prescribedTemplate ∧ requested)

/-- Section 107. Time and officers or agent entitled to demand the elector declaration. -/
def oathDemand (a : Applicability) (beforeBallot demandByDeputy demandByClerk demandByCandidateAgent : Prop) : Prop :=
  a.verified ∧ (beforeBallot ∧ (demandByDeputy ∨ demandByClerk ∨ demandByCandidateAgent))

/-- Section 108. Refusal to swear requires withholding and poll-book notation. -/
def oathRefusal (a : Applicability) (refusedOath ballotWithheld recordedInPollBook : Prop) : Prop :=
  a.verified ∧ (refusedOath → ballotWithheld ∧ recordedInPollBook)

/-- Section 109. Exception permitting admission where another voted under elector's name. -/
def voteAlreadyCastUnderName (a : Applicability) (anotherVotedUnderName prescribedOath : Prop) : Prop :=
  a.verified ∧ (anotherVotedUnderName ∧ prescribedOath)

/-- Section 110. Permission to obtain authorization upon mismatch between two lists. -/
def revisedListAuthorization (a : Applicability) (omittedFromPollingCopy onRevisedList authorizationByReturningOfficer authorizationByClerk : Prop) : Prop :=
  a.verified ∧ (omittedFromPollingCopy ∧ onRevisedList ∧ (authorizationByReturningOfficer ∨ authorizationByClerk))

/-- Section 111. Political-affiliation and support signs prohibited on polling premises. -/
def partisanSignProhibition (a : Applicability) (onPremises signOfAffiliation signOfSupport : Prop) : Prop :=
  a.verified ∧ (onPremises ∧ (signOfAffiliation ∨ signOfSupport))

/-- Section 112. Office and function limits on statutory powers of justice of peace. -/
def justiceOfPeacePowers (a : Applicability) (returningOfficer deputyReturningOfficer exercisingFunctions : Prop) : Prop :=
  a.verified ∧ ((returningOfficer ∨ deputyReturningOfficer) ∧ exercisingFunctions)

/-- Section 113. Ten actual hours when a listed interruption prevents the ordinary poll. -/
def extendedPollDuration (a : Applicability) (actualPollingMinutes : Nat) (delayedStart forceMajeure shortage : Prop) : Prop :=
  a.verified ∧ ((delayedStart ∨ forceMajeure ∨ shortage) ∧ actualPollingMinutes = 600)

/-- Section 114. Voting entitlement for eligible electors present at close unable to vote in time. -/
def votingAtClose (a : Applicability) (elector presentAtClose unableToVoteEarlier : Prop) : Prop :=
  a.verified ∧ (elector ∧ presentAtClose ∧ unableToVoteEarlier)

/-- Section 115. Counting after close by deputy with clerk assistance. -/
def countAfterClose (a : Applicability) (pollClosed countingByDeputy clerkAssists : Prop) : Prop :=
  a.verified ∧ (pollClosed ∧ countingByDeputy ∧ clerkAssists)

/-- Section 116. Pre-opening poll-book categories. -/
def preOpeningEntries (a : Applicability) (beforeOpening recordedVoterCount recordedBallotCounts recordedStaffAndAgents : Prop) : Prop :=
  a.verified ∧ (beforeOpening ∧ recordedVoterCount ∧ recordedBallotCounts ∧ recordedStaffAndAgents)

/-- Section 117. Use of director general's compiling sheet. -/
def compilingSheetUse (a : Applicability) (deputyUses clerkUses agentsUse directorGeneralProvided : Prop) : Prop :=
  a.verified ∧ (deputyUses ∧ clerkUses ∧ agentsUse ∧ directorGeneralProvided)

/-- Section 118. Individual ballot count and inspection by those present. -/
def countExamination (a : Applicability) (countedIndividually examinationPermitted : Prop) : Prop :=
  a.verified ∧ (countedIndividually ∧ examinationPermitted)

/-- Section 119. Eight rejection grounds. A mark cast in a circle that extends beyond it is addressed separately in section 120. -/
def rejectBallot (a : Applicability) (furnishedByDeputy hasDeputyInitials marked multipleCandidates noncandidate markedOutsideCircles fancifulOrInjurious electorIdentifying : Prop) : Prop :=
  a.verified ∧ (¬ furnishedByDeputy ∨ ¬ hasDeputyInitials ∨ ¬ marked ∨ multipleCandidates ∨ noncandidate ∨ markedOutsideCircles ∨ fancifulOrInjurious ∨ electorIdentifying)

/-- Section 120. Neither retained counterfoil nor a mark extending beyond its circle suffices to reject. -/
def protectedSoleBallotReason (a : Applicability) (retainedCounterfoil markExtendsOutsideCircle anotherRejectionGround : Prop) : Prop :=
  a.verified ∧ ((retainedCounterfoil ∨ markExtendsOutsideCircle) ∧ ¬ anotherRejectionGround)

/-- Section 121. Dispute decision and poll-book record. -/
def ballotObjection (a : Applicability) (candidateOrAgentRaised decidedImmediately objectionEntered decisionEntered : Prop) : Prop :=
  a.verified ∧ (candidateOrAgentRaised → decidedImmediately ∧ objectionEntered ∧ decisionEntered)

/-- Section 122. Selected post-count separation, sealing and placement duties. -/
def countMaterialsEnvelopes (a : Applicability) (scheduleDStatement separateEnvelopes sealed depositedWithPollBookAndList : Prop) : Prop :=
  a.verified ∧ (scheduleDStatement ∧ separateEnvelopes ∧ sealed ∧ depositedWithPollBookAndList)

/-- Section 123. Final sealing and initials of deputy, clerk and willing agents. -/
def sealedBallotBox (a : Applicability) (sealed deputyInitialled clerkInitialled willingAgentsInitialled : Prop) : Prop :=
  a.verified ∧ (sealed ∧ deputyInitialled ∧ clerkInitialled ∧ willingAgentsInitialled)

/-- Section 124. Form and recipients of statement of votes. -/
def statementOfVotesDelivery (a : Applicability) (scheduleEForm copyToEachCandidateAgent copyToReturningOfficer : Prop) : Prop :=
  a.verified ∧ (scheduleEForm ∧ copyToEachCandidateAgent ∧ copyToReturningOfficer)

/-- Section 125. Authorized recipients of the ballot box. -/
def ballotBoxRecipient (a : Applicability) (returningOfficer designatedRecipient : Prop) : Prop :=
  a.verified ∧ (returningOfficer ∨ designatedRecipient)

/-- Section 126. Selected addition-of-votes notice, location and attendance requirements. -/
def additionAtOfficialOffice (a : Applicability) (notifiedCandidatesOrMandataries officialOffice eligibleAttendeesAllowed : Prop) : Prop :=
  a.verified ∧ (notifiedCandidatesOrMandataries ∧ officialOffice ∧ eligibleAttendeesAllowed)

/-- Section 127. Use of polling statements and precedence of available section 63 abstract over communicated results. -/
def additionWithAdvanceResults (a : Applicability) (boxStatementsUsed usedSection63Abstract section63AbstractReceived usedCommunicatedResults : Prop) : Prop :=
  a.verified ∧ (boxStatementsUsed ∧ (section63AbstractReceived → usedSection63Abstract) ∧ (¬ section63AbstractReceived → usedCommunicatedResults))

/-- Section 128. Adjournment while a missing box or statement appears obtainable. -/
def adjournForMissingRecord (a : Applicability) (missingStatement missingBox appearedImpossibleToObtain : Prop) : Prop :=
  a.verified ∧ ((missingStatement ∨ missingBox) ∧ ¬ appearedImpossibleToObtain)

/-- Section 129. Declare the sole leader elected after completed addition, subject to tie rule. -/
def declareLeadingCandidate (a : Applicability) (additionComplete uniquelyGreatestVoteCount : Prop) : Prop :=
  a.verified ∧ (additionComplete ∧ uniquelyGreatestVoteCount)

/-- Section 130. Tie triggers application for recount under Title VI. -/
def recountOnTie (a : Applicability) (tied : Prop) : Prop :=
  a.verified ∧ (tied)

/-- Section 131. Trigger for post-addition return and transmission duties. -/
def returnAfterRecountDeadline (a : Applicability) (filingPeriodExpired timelyApplicationFiled : Prop) : Prop :=
  a.verified ∧ (filingPeriodExpired ∧ ¬ timelyApplicationFiled)

/-- Section 132. Retention during the pending contest and within one year from its decision, or from transmission in the ordinary case. -/
def documentRetention (a : Applicability) (elapsedFromTransmission elapsedFromDecision : Nat) (contested decisionRendered : Prop) : Prop :=
  a.verified ∧ ((contested ∧ (¬ decisionRendered ∨ elapsedFromDecision < 1)) ∨ (¬ contested ∧ elapsedFromTransmission < 1))

/-- Section 133. Register must include elected names and official results. -/
def electedCandidateRegister (a : Applicability) (electedNamesRecorded officialResultsRecorded : Prop) : Prop :=
  a.verified ∧ (electedNamesRecorded ∧ officialResultsRecorded)

/-- Section 134. Assembly membership begins upon publication of the statutory notice. -/
def membershipUponGazetteNotice (a : Applicability) (declaredElected noticePublished : Prop) : Prop :=
  a.verified ∧ (declaredElected ∧ noticePublished)

/-- Section 135. Selected detailed return contents and recipient. -/
def detailedElectionReturn (a : Applicability) (precinctResults subdivisionResults transmittedToSecretaryGeneral : Prop) : Prop :=
  a.verified ∧ (precinctResults ∧ subdivisionResults ∧ transmittedToSecretaryGeneral)

/-- Section 136. Requirement of secret voting. -/
def secretVote (a : Applicability) (secrecyPreserved : Prop) : Prop :=
  a.verified ∧ (secrecyPreserved)

end QuebecLaw.HistoricalProvincialElections.Provisions069To136
