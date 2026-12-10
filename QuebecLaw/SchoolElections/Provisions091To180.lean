/-! Partial models for E-2.3 archive positions 91–180. -/

namespace QuebecLaw.SchoolElections.Provisions091To180

/-- Section 35. Five-year disqualification after final conviction under listed Acts. -/
def electoralRepresentativeDisqualified (applies : Prop) (qualifyingFinalElectoralConviction : Prop) (yearsAfterFinality : Nat) : Prop :=
  applies ∧ (qualifyingFinalElectoralConviction ∧ yearsAfterFinality < 5)

/-- Section 36. Qualified signature and presentation. -/
def powerOfAttorneyCompliant (applies : Prop) (signedByLeaderOrIndependentOrWrittenDesignee presentedToDeputyReturningOfficer : Prop) : Prop :=
  applies ∧ (signedByLeaderOrIndependentOrWrittenDesignee ∧ presentedToDeputyReturningOfficer)

/-- Section 37. Representative authority includes assigned station counting. -/
def representativeAuthorityDuringCount (applies : Prop) (validPower assignedStation countingOrPolling : Prop) : Prop :=
  applies ∧ (validPower ∧ assignedStation ∧ countingOrPolling)

/-- Section 37. Representative authority includes assigned station counting. -/
def pollRunnerAuthority (applies : Prop) (validPower pollUnderway : Prop) : Prop :=
  applies ∧ (validPower ∧ pollUnderway)

/-- Section 38. Election notice deadline. -/
def electionPublicNoticeTimely (applies : Prop) (madeByReturningOfficer containsRequiredParticulars : Prop) (daysBeforePolling : Nat) : Prop :=
  applies ∧ (madeByReturningOfficer ∧ containsRequiredParticulars ∧ 44 ≤ daysBeforePolling)

/-- Section 39. Regular election list deadline. -/
def regularElectionListTransmissionTimely (applies : Prop) (requiredDocumentsSent : Prop) (daysBeforePolling : Nat) : Prop :=
  applies ∧ (requiredDocumentsSent ∧ 38 ≤ daysBeforePolling)

/-- Section 40. Two levels of elector list aggregation. -/
def territoryListConsolidationCorrect (applies : Prop) (sectorsFormDivisionLists divisionsFormCentreList : Prop) : Prop :=
  applies ∧ (sectorsFormDivisionLists ∧ divisionsFormCentreList)

/-- Section 41. Deposit at least 35 days in advance. -/
def divisionListDepositTimely (applies : Prop) (depositedAtCentreHeadOffice : Prop) (daysBeforePolling : Nat) : Prop :=
  applies ∧ (depositedAtCentreHeadOffice ∧ 35 ≤ daysBeforePolling)

/-- Section 43. Minister may appoint person on default. -/
def ministerMayAppointForDepositDefault (applies : Prop) (listNotDepositedOnDay28BeforePoll : Prop) : Prop :=
  applies ∧ (listNotDepositedOnDay28BeforePoll)

/-- Section 44. Poll triggers revision. -/
def listRevisionMandatory (applies : Prop) (pollMustBeHeld : Prop) : Prop :=
  applies ∧ (pollMustBeHeld)

/-- Section 45. Returning officer must establish revision board. -/
def revisionBoardRequired (applies : Prop) (returningOfficer : Prop) : Prop :=
  applies ∧ (returningOfficer)

/-- Section 46. Return officer determines accessible location unless exceptional circumstances. -/
def revisionSittingLocationCompliant (applies : Prop) (determinedByReturningOfficer accessible exceptionalCircumstances : Prop) : Prop :=
  applies ∧ (determinedByReturningOfficer ∧ (accessible ∨ exceptionalCircumstances))

/-- Section 47. Three revisors appointed by returning officer. -/
def revisionBoardAppointmentCompliant (applies : Prop) (appointedByReturningOfficer : Prop) (revisors : Nat) : Prop :=
  applies ∧ (appointedByReturningOfficer ∧ revisors = 3)

/-- Section 48. Chair and vice-chair drawn from membership; returning officer chairs own board. -/
def revisionBoardChairAppointmentCompliant (applies : Prop) (chairAndViceChairFromMembers appointedByReturningOfficer returningOfficerMember isChair : Prop) : Prop :=
  applies ∧ (chairAndViceChairFromMembers ∧ appointedByReturningOfficer ∧ (returningOfficerMember → isChair))

/-- Section 49. Discretionary appointment. -/
def revisionSecretaryAppointmentAvailable (applies : Prop) (returningOfficer boardOfRevisorsSecretary : Prop) : Prop :=
  applies ∧ (returningOfficer ∧ boardOfRevisorsSecretary)

/-- Section 50. Appointment of revising officer deemed necessary. -/
def revisingOfficerAppointmentAvailable (applies : Prop) (returningOfficer deemsNecessary : Prop) : Prop :=
  applies ∧ (returningOfficer ∧ deemsNecessary)

/-- Section 51. Public notice at least 29 days in advance. -/
def revisionPublicNoticeTimely (applies : Prop) (requiredNoticeGiven : Prop) (daysBeforePolling : Nat) : Prop :=
  applies ∧ (requiredNoticeGiven ∧ 29 ≤ daysBeforePolling)

/-- Section 52. Mailing deadline, content and date-of-birth safeguard. -/
def revisionMailingTimely (applies : Prop) (addressOrElectorNoticeSent omitsBirthDate containsRequiredRevisionAndPollDetails : Prop) (daysBeforePolling : Nat) : Prop :=
  applies ∧ (addressOrElectorNoticeSent ∧ omitsBirthDate ∧ containsRequiredRevisionAndPollDetails ∧ 29 ≤ daysBeforePolling)

/-- Section 54. Revision sitting window, subject to section 55. -/
def regularRevisionSittingWithinWindow (applies : Prop) (fixedByReturningOfficer : Prop) (daysBeforePolling : Nat) : Prop :=
  applies ∧ (fixedByReturningOfficer ∧ 15 ≤ daysBeforePolling ∧ daysBeforePolling ≤ 29)

/-- Section 55. At least two application days including evening of nineteenth day. -/
def revisionApplicationSittingMinimumMet (applies : Prop) (eveningOfDay19Included : Prop) (sittingDays : Nat) : Prop :=
  applies ∧ (eveningOfDay19Included ∧ 2 ≤ sittingDays)

/-- Section 56. Public copy omits specified particulars. -/
def publicRevisionListCopyCompliant (applies : Prop) (copyDepositedAtSitting omitsBirthDateSexAndSection112Particular : Prop) : Prop :=
  applies ∧ (copyDepositedAtSitting ∧ omitsBirthDateSexAndSection112Particular)

/-- Section 57. Ordinary in-person listing application. -/
def ordinaryUnlistedElectorApplication (applies : Prop) (eligibleElector missingName wishesToVote appliesInPersonToCompetentBoard : Prop) : Prop :=
  applies ∧ (eligibleElector ∧ missingName ∧ wishesToVote ∧ appliesInPersonToCompetentBoard)

/-- Section 58. Application to strike another elector's ineligible entry in same division. -/
def thirdPartyStrikingApplicationAvailable (applies : Prop) (applicantListedInDivision otherEntryInSameDivisionAndIneligible appliesInPersonToCompetentBoard : Prop) : Prop :=
  applies ∧ (applicantListedInDivision ∧ otherEntryInSameDivisionAndIneligible ∧ appliesInPersonToCompetentBoard)

/-- Section 58.1. Ordinary in-person correction of listed data. -/
def ordinaryElectorCorrectionApplication (applies : Prop) (coveredEntryError inPersonToCompetentBoard : Prop) : Prop :=
  applies ∧ (coveredEntryError ∧ inPersonToCompetentBoard)

/-- Section 58.2. Alternate submission window. -/
def returningOfficerRevisionFilingTimely (applies : Prop) (eligibleApplicationOrNotice filedWithReturningOfficerOrDesignee : Prop) (daysBeforePolling : Nat) : Prop :=
  applies ∧ (eligibleApplicationOrNotice ∧ filedWithReturningOfficerOrDesignee ∧ 19 ≤ daysBeforePolling ∧ daysBeforePolling ≤ 29)

/-- Section 58.3. Spouse, listed relative or cohabitant may apply. -/
def proxyRevisionApplicationPermitted (applies : Prop) (spouse statutoryRelative cohabitingPerson eligibleRevisionApplication : Prop) : Prop :=
  applies ∧ ((spouse ∨ statutoryRelative ∨ cohabitingPerson) ∧ eligibleRevisionApplication)

/-- Section 58.4. Oath and additional documents for local listing applications. -/
def revisionListingProofMeetsRequirements (applies : Prop) (applicationUnderOath eligibleTerritorialDomicile formerAddress identityAndBirthDateDocument identityAndDomicileDocument : Prop) : Prop :=
  applies ∧ (applicationUnderOath ∧ eligibleTerritorialDomicile ∧ formerAddress ∧ identityAndBirthDateDocument ∧ identityAndDomicileDocument)

/-- Section 58.5. Prompt examination and immediate disposal where possible. -/
def revisorPromptProcessingDutyMet (applies : Prop) (examinedUponReceipt immediateDecisionPossible decidedImmediately : Prop) : Prop :=
  applies ∧ (examinedUponReceipt ∧ (immediateDecisionPossible → decidedImmediately))

/-- Section 58.5.1. Alternative written route for covered facility residents. -/
def residentialFacilityWrittenApplicationAllowed (applies : Prop) (qualifyingFacilityDomicile filedInWritingWithReturningOfficer byLastApplicationDay requiredDocumentsEnclosed : Prop) : Prop :=
  applies ∧ (qualifyingFacilityDomicile ∧ filedInWritingWithReturningOfficer ∧ byLastApplicationDay ∧ requiredDocumentsEnclosed)

/-- Section 58.5.2. Referral of section 11.3 list case. -/
def returningOfficerMayReferListedCase (applies : Prop) (personOnSection113List : Prop) : Prop :=
  applies ∧ (personOnSection113List)

/-- Section 58.6. Eligibility inquiry authority. -/
def eligibilityInquiryPermitted (applies : Prop) (boardOrAuthorizedRevisor personListedOrApplying ascertainEligibility : Prop) : Prop :=
  applies ∧ (boardOrAuthorizedRevisor ∧ personListedOrApplying ∧ ascertainEligibility)

/-- Section 58.7. Own-initiative consequential change and separate notice when outside territory. -/
def consequentialListChangePermitted (applies : Prop) (entryOrRemovalDecision entailsChangeWithoutApplication : Prop) : Prop :=
  applies ∧ (entryOrRemovalDecision ∧ entailsChangeWithoutApplication)

/-- Section 58.8. One clear day and exceptions. -/
def priorNoticeMayBeOmitted (applies : Prop) (personPresent provenDisqualificationOrDeathForStrikingOff ineligibilityConfirmedToRevisingOfficer : Prop) : Prop :=
  applies ∧ (personPresent ∨ provenDisqualificationOrDeathForStrikingOff ∨ ineligibilityConfirmedToRevisingOfficer)

/-- Section 58.8. One clear day and exceptions. -/
def ordinaryPriorNoticeTimely (applies : Prop) (noticeRequired properlyTransmitted : Prop) (clearDays : Nat) : Prop :=
  applies ∧ (noticeRequired ∧ properlyTransmitted ∧ 1 ≤ clearDays)

/-- Section 58.9. Review or revocation on two specified grounds. -/
def revisionDecisionReviewAvailable (applies : Prop) (struckOffOrRefused qualifyingNewFact sufficientReasonCouldNotPresentObservations : Prop) : Prop :=
  applies ∧ (struckOffOrRefused ∧ (qualifyingNewFact ∨ sufficientReasonCouldNotPresentObservations))

/-- Section 58.10. Immediate written decision notice unless specified disqualification. -/
def writtenAbsentPersonNoticeRequired (applies : Prop) (decisionInAbsence disqualifiedByCivilCode288Judgment : Prop) : Prop :=
  applies ∧ (decisionInAbsence ∧ ¬ disqualifiedByCivilCode288Judgment)

/-- Section 58.11. Two-revisor quorum. -/
def revisionBoardQuorum (applies : Prop) (present : Nat) : Prop :=
  applies ∧ (2 ≤ present)

/-- Section 58.12. Majority decision and tie-breaker by chair or vice-chair in absence. -/
def revisorDecisionMajority (applies : Prop) (votesFor votesCast : Nat) : Prop :=
  applies ∧ (votesCast < 2 * votesFor)

/-- Section 58.12. Majority decision and tie-breaker by chair or vice-chair in absence. -/
def revisorTieBreakerAvailable (applies : Prop) (tie chairPresent viceChairPresent : Prop) : Prop :=
  applies ∧ (tie ∧ (chairPresent ∨ viceChairPresent))

/-- Section 58.13. Transmit decisions to competent and overlapping centre officers. -/
def revisionDecisionForwardingCompliant (applies : Prop) (sentUnderDirectivesToReturningOfficer anyIntersectingCentreOfficerNotified : Prop) : Prop :=
  applies ∧ (sentUnderDirectivesToReturningOfficer ∧ anyIntersectingCentreOfficerNotified)

/-- Section 58.14. Thirty-day transmission to chief electoral officer. -/
def electoralChangesTransmissionTimely (applies : Prop) (changesAndRequiredInformationSent : Prop) (daysAfterCompletionOrInterruption : Nat) : Prop :=
  applies ∧ (changesAndRequiredInformationSent ∧ daysAfterCompletionOrInterruption ≤ 30)

/-- Section 58.15. Automatic prompt free copies of revised list or abstract. -/
def candidatesReceiveRevisedListWithoutRequest (applies : Prop) (freeCopyToEachCandidate revisedListOrAbstract asSoonAsPracticable : Prop) : Prop :=
  applies ∧ (freeCopyToEachCandidate ∧ revisedListOrAbstract ∧ asSoonAsPracticable)

/-- Section 58.16. Abstract forms part of list until incorporation. -/
def changesAbstractFormsPartOfList (applies : Prop) (changesNotYetIncorporated : Prop) : Prop :=
  applies ∧ (changesNotYetIncorporated)

/-- Section 59. List commences at revision endpoint or nomination expiry if unrevised. -/
def electorListCommencement (applies : Prop) (revisionCompletedOrInterrupted noRevision nominationPeriodExpired : Prop) : Prop :=
  applies ∧ (revisionCompletedOrInterrupted ∨ (noRevision ∧ nominationPeriodExpired))

/-- Section 60. Copies due at least 35 days before poll. -/
def candidateListCopyTimely (applies : Prop) (freeCopyCorrectScopeAndForm : Prop) (daysBeforePolling : Nat) : Prop :=
  applies ∧ (freeCopyCorrectScopeAndForm ∧ 35 ≤ daysBeforePolling)

/-- Section 61.1. List remains in force until replacement takes effect. -/
def electorListContinues (applies : Prop) (replacementListInForce : Prop) : Prop :=
  applies ∧ (¬ replacementListInForce)

/-- Section 62. Fortieth through thirty-fifth day, with 5 p.m. -/
def nominationFilingWindowMet (applies : Prop) (properOffice openHours beforeClosingHourIfLastDay : Prop) (daysBeforePolling : Nat) : Prop :=
  applies ∧ (properOffice ∧ openHours ∧ beforeClosingHourIfLastDay ∧ 35 ≤ daysBeforePolling ∧ daysBeforePolling ≤ 40)

/-- Section 63. Candidates group in recognized tickets. -/
def candidateTicketGroupingAuthorized (applies : Prop) (recognizedByReturningOfficer : Prop) : Prop :=
  applies ∧ (recognizedByReturningOfficer)

/-- Section 65. Timely written application and ten elector supporters. -/
def ticketRecognitionApplicationMeetsSelectedRules (applies : Prop) (leaderFiling writtenWithRequiredParticulars qualifyingSupportList : Prop) (supporters daysBeforePolling : Nat) : Prop :=
  applies ∧ (leaderFiling ∧ writtenWithRequiredParticulars ∧ qualifyingSupportList ∧ 10 ≤ supporters ∧ 35 ≤ daysBeforePolling ∧ daysBeforePolling ≤ 44)

/-- Section 66. Recognition duty with name restrictions. -/
def ticketRecognitionRequired (applies : Prop) (applicationComplies nameIncludesIndependent misleadingTicketName : Prop) : Prop :=
  applies ∧ (applicationComplies ∧ ¬ nameIncludesIndependent ∧ ¬ misleadingTicketName)

/-- Section 67. Written application and name limits. -/
def ticketRenameEligibleForApproval (applies : Prop) (writtenByLeader includesIndependent misleading : Prop) : Prop :=
  applies ∧ (writtenByLeader ∧ ¬ includesIndependent ∧ ¬ misleading)

/-- Section 68. Withdrawal upon disqualifying name change. -/
def ticketRecognitionMustBeWithdrawn (applies : Prop) (changedName includesIndependent misleading : Prop) : Prop :=
  applies ∧ (changedName ∧ (includesIndependent ∨ misleading))

/-- Section 69. Required candidate particulars and affidavit. -/
def nominationPaperContentsMet (applies : Prop) (nameBirthDateAndAddress identifiedSeat eligibilityAffidavit : Prop) : Prop :=
  applies ∧ (nameBirthDateAndAddress ∧ identifiedSeat ∧ eligibilityAffidavit)

/-- Section 70. Nomination must state recognized-ticket candidacy. -/
def ticketCandidateIdentifiedOnNomination (applies : Prop) (recognizedTicketCandidate statesTicketCandidacy : Prop) : Prop :=
  applies ∧ (recognizedTicketCandidate ∧ statesTicketCandidacy)

/-- Section 71. Ten qualified supporters and addresses. -/
def nominationSignatureRequirements (applies : Prop) (candidateSigned supportersInCorrectTerritory addressesOnList : Prop) (supporters : Nat) : Prop :=
  applies ∧ (candidateSigned ∧ supportersInCorrectTerritory ∧ addressesOnList ∧ 10 ≤ supporters)

/-- Section 72. Identity proof and attestation. -/
def nominationSupportingProofMet (applies : Prop) (specifiedIdentityEvidence signedAttestationAboutWitnessingAndEligibility : Prop) : Prop :=
  applies ∧ (specifiedIdentityEvidence ∧ signedAttestationAboutWitnessingAndEligibility)

/-- Section 73. Ticket leader's certification for specific seat. -/
def officialTicketNominationLetterRequired (applies : Prop) (recognizedTicketCandidate signedByTicketLeader certifiesCandidacyForSeat : Prop) : Prop :=
  applies ∧ (recognizedTicketCandidate ∧ signedByTicketLeader ∧ certifiesCandidacyForSeat)

/-- Section 73.1. Discretionary refusal after correction opportunity and day 19 cutoff. -/
def candidateInformationDistributionRefusalAvailable (applies : Prop) (notInPrescribedForm reasonableCorrectionTimeGranted noCompliantMaterialByDay19 : Prop) : Prop :=
  applies ∧ (notInPrescribedForm ∧ reasonableCorrectionTimeGranted ∧ noCompliantMaterialByDay19)

/-- Section 74. Maximum one centre and one seat. -/
def candidacyMultiplicityAllowed (applies : Prop) (centres seats : Nat) : Prop :=
  applies ∧ (centres ≤ 1 ∧ seats ≤ 1)

/-- Section 75. Use of ordinary name subject to recognition and good faith. -/
def ordinaryNameCandidacyAllowed (applies : Prop) (nameOrdinarilyUsed commonlyKnownInQualifyingContext goodFaith : Prop) : Prop :=
  applies ∧ (nameOrdinarilyUsed ∧ commonlyKnownInQualifyingContext ∧ goodFaith)

/-- Section 76. Prompt receipt and acknowledgment as proof of nomination. -/
def nominationReceiptRequired (applies : Prop) (completePaper requiredDocuments : Prop) : Prop :=
  applies ∧ (completePaper ∧ requiredDocuments)

/-- Section 78. Free accepted nomination copy from returning officer. -/
def candidateCanGetFreeNominationCopy (applies : Prop) (requesterCandidate nominationAccepted : Prop) : Prop :=
  applies ∧ (requesterCandidate ∧ nominationAccepted)

/-- Section 79. Unopposed election trigger. -/
def candidateMayBeDeclaredElectedUnopposed (applies : Prop) (nominationPeriodEnded singleRemainingAcceptedCandidate : Prop) : Prop :=
  applies ∧ (nominationPeriodEnded ∧ singleRemainingAcceptedCandidate)

/-- Section 81. Signed withdrawal declaration may be filed at any time. -/
def candidateWithdrawalEffective (applies : Prop) (signedDeclaration filedWithReturningOfficer : Prop) : Prop :=
  applies ∧ (signedDeclaration ∧ filedWithReturningOfficer)

/-- Section 84. Restart grounds subject to section 84.2. -/
def returningOfficerMustRestart (applies : Prop) (noRemainingNominationByDeadline allCandidatesWithdrawBeforeClose candidateDiesInSpecifiedWindow allCandidateBallotsRejected statutoryRestartAvailable : Prop) : Prop :=
  applies ∧ (statutoryRestartAvailable ∧ (noRemainingNominationByDeadline ∨ allCandidatesWithdrawBeforeClose ∨ candidateDiesInSpecifiedWindow ∨ allCandidateBallotsRejected))

/-- Section 84.1. New Sunday poll set within 30 days. -/
def restartPollSetTimely (applies : Prop) (sundayWithinFourFollowingMonths : Prop) (daysAfterAscertainingGround : Nat) : Prop :=
  applies ∧ (sundayWithinFourFollowingMonths ∧ daysAfterAscertainingGround ≤ 30)

/-- Section 84.2. Second ground goes to Minister. -/
def ministerNotifiedOfSecondRestartGround (applies : Prop) (restartAlreadyOccurred newRestartGround : Prop) : Prop :=
  applies ∧ (restartAlreadyOccurred ∧ newRestartGround)

/-- Section 85. Poll notice for more than one nomination. -/
def contestedSeatPollNoticeRequired (applies : Prop) (eligibleSeat : Prop) (nominations : Nat) : Prop :=
  applies ∧ (eligibleSeat ∧ 1 < nominations)

/-- Section 86. Publication at least 15 days in advance. -/
def pollNoticePublicationTimely (applies : Prop) (noticePublished : Prop) (daysBeforePolling : Nat) : Prop :=
  applies ∧ (noticePublished ∧ 15 ≤ daysBeforePolling)

/-- Section 86.1. Ten-day mailing and equal space. -/
def pollReminderMailingCompliant (applies : Prop) (allEntitledElectors mailedWithCandidateInformation equalSpace : Prop) (daysBeforePolling : Nat) : Prop :=
  applies ∧ (allEntitledElectors ∧ mailedWithCandidateInformation ∧ equalSpace ∧ 10 ≤ daysBeforePolling)

/-- Section 87. At least one station per division with poll. -/
def advanceStationsMeetMinimum (applies : Prop) (divisionHoldingPoll : Prop) (stations : Nat) : Prop :=
  applies ∧ (divisionHoldingPoll ∧ 1 ≤ stations)

/-- Section 87.1. Personnel categories allowed at mobile poll station. -/
def mobileStationPersonnelAllowed (applies : Prop) (deputyReturningOfficer pollClerk : Prop) : Prop :=
  applies ∧ (deputyReturningOfficer ∨ pollClerk)

/-- Section 88. Adapted regular rules excluding §112 and mobile panel unanimity. -/
def advancePollRegularRulesApply (applies : Prop) (regularPollDivisionRule section112OrOtherException : Prop) : Prop :=
  applies ∧ (regularPollDivisionRule ∧ ¬ section112OrOtherException)

/-- Section 88. Adapted regular rules excluding §112 and mobile panel unanimity. -/
def mobilePanelDecisionCompliant (applies : Prop) (deputyChairs clerkMember unanimous : Prop) : Prop :=
  applies ∧ (deputyChairs ∧ clerkMember ∧ unanimous)

/-- Section 88.1. Requested room visit for immobile elector. -/
def mobileStationRoomVisitPermitted (applies : Prop) (visitingQualifyingFacility electorUnableToMove requestedVisit : Prop) : Prop :=
  applies ∧ (visitingQualifyingFacility ∧ electorUnableToMove ∧ requestedVisit)

/-- Section 89. Ordinary advance poll Sunday and hours. -/
def ordinaryAdvancePollSchedule (applies : Prop) (sundayOfWeekBefore noonToEight : Prop) : Prop :=
  applies ∧ (sundayOfWeekBefore ∧ noonToEight)

/-- Section 90. Facility resident application and ability requirements. -/
def mobileVotingEligible (applies : Prop) (qualifyingResidentialFacilityDomicile writtenRequest electorListed cannotMoveAbout : Prop) (daysBeforePolling : Nat) : Prop :=
  applies ∧ (qualifyingResidentialFacilityDomicile ∧ writtenRequest ∧ electorListed ∧ cannotMoveAbout ∧ 19 ≤ daysBeforePolling)

/-- Section 93. Statutory ballot records and custody. -/
def advancePollClosingRecordsCompliant (applies : Prop) (pollBookEntriesMade requiredEnvelopesSeparatedAndSealed boxProperlySealed deliveredToAuthorizedRecipient : Prop) : Prop :=
  applies ∧ (pollBookEntriesMade ∧ requiredEnvelopesSeparatedAndSealed ∧ boxProperlySealed ∧ deliveredToAuthorizedRecipient)

/-- Section 93.1. Advance voter list copies to candidates no later than three days before poll. -/
def advanceVoterListCopyTimely (applies : Prop) (copySentToEachCandidate : Prop) (daysBeforePolling : Nat) : Prop :=
  applies ∧ (copySentToEachCandidate ∧ 3 ≤ daysBeforePolling)

/-- Section 93.2. Counting from 7 p.m. -/
def advanceVoteCountRequirementsMet (applies : Prop) (pollingDay afterOrAt1900 designatedPlace authorizedOfficials applicableCountProcedure : Prop) : Prop :=
  applies ∧ (pollingDay ∧ afterOrAt1900 ∧ designatedPlace ∧ authorizedOfficials ∧ applicableCountProcedure)

/-- Section 93.3. Station allocation and candidate notice. -/
def sectorPollingAllocationCompliant (applies : Prop) (stationsSet electorsAssigned candidatesNotifiedPromptly : Prop) : Prop :=
  applies ∧ (stationsSet ∧ electorsAssigned ∧ candidatesNotifiedPromptly)

/-- Section 94. Convenient site, exceptions to single site and authorization for inaccessibility. -/
def pollingPlaceSelectionMeetsCoreRequirements (applies : Prop) (convenient onePlace specialCircumstances accessible accessibilityException chiefAuthorized : Prop) : Prop :=
  applies ∧ (convenient ∧ (onePlace ∨ specialCircumstances) ∧ (accessible ∨ (accessibilityException ∧ chiefAuthorized)))

/-- Section 95. Returning officer appoints station personnel and identity panels. -/
def pollingStaffAppointmentsMet (applies : Prop) (deputyAndClerkForEachStation identityPanelAppointed : Prop) : Prop :=
  applies ∧ (deputyAndClerkForEachStation ∧ identityPanelAppointed)

end QuebecLaw.SchoolElections.Provisions091To180
