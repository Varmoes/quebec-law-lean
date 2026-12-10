namespace QuebecLaw.ProvincialElections.Provisions581To670

/-- Verify the applicable edition, any transition, and applicable supplementary rules. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

/-- E-3.3, s. 338. Ordinary admission after list, matching particulars and identification checks. -/
def ordinaryPollAdmission (law : Applicability)
    (hasNotVoted listedForSubdivision particularsCorrespond identificationUnder335_2Or337 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (hasNotVoted ∧ listedForSubdivision ∧ particularsCorrespond ∧ identificationUnder335_2Or337)

/-- E-3.3, s. 339. Oath route when another voter used elector’s name. -/
def priorNameUseOath (law : Applicability)
    (anotherPersonVotedUnderName prescribedOathMade : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (anotherPersonVotedUnderName ∧ prescribedOathMade)

/-- E-3.3, s. 340. Authorization and presentation gate for classified statutory grounds. -/
def pollAuthorizationUse (law : Applicability)
    (issuedByReturningOfficerOrAssistant prescribedForm qualifiedStatutoryGround presentedAndSworn : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (issuedByReturningOfficerOrAssistant ∧ prescribedForm ∧ qualifiedStatutoryGround ∧ presentedAndSworn)

/-- E-3.3, s. 341. Deputy gives authenticated and detached ballot to admitted elector. -/
def ballotDeliveryToAdmittedElector (law : Applicability)
    (admittedElector initialledByDeputy detachedFromCounterfoil : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (admittedElector ∧ initialledByDeputy ∧ detachedFromCounterfoil)

/-- E-3.3, s. 342. Booth, folding, inspection, stub disposal and deposit. -/
def ballotCastingSequence (law : Applicability)
    (boothMarkAndFold inspectionOpportunity stubRemittedAndDestroyed electorDepositedBallot : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (boothMarkAndFold ∧ inspectionOpportunity ∧ stubRemittedAndDestroyed ∧ electorDepositedBallot)

/-- E-3.3, s. 343. Mark in one circle with supplied pencil. -/
def ordinaryBallotMark (law : Applicability)
    (oneCircle pencilSuppliedWithBallot : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (oneCircle ∧ pencilSuppliedWithBallot)

/-- E-3.3, s. 344. Clerk immediately marks voter list. -/
def votingListNotation (law : Applicability)
    (voted entryMadeImmediatelyOnList : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (voted ∧ entryMadeImmediatelyOnList)

/-- E-3.3, s. 345. Cancel for mismatched initials and record. -/
def ballotInitialMismatchCancellation (law : Applicability)
    (initialsOnReverseNotDeputys : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (initialsOnReverseNotDeputys)

/-- E-3.3, s. 346. Spoiled ballot marked in each circle, cancelled and replaced. -/
def spoiledBallotReplacementProcess (law : Applicability)
    (inadvertentlyMarkedOrSpoiled allCirclesMarked originalCancelled replacementIssued : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (inadvertentlyMarkedOrSpoiled ∧ allCirclesMarked ∧ originalCancelled ∧ replacementIssued)

/-- E-3.3, s. 347. Assistance route on declaration of inability. -/
def assistedBallotMarking (law : Applicability)
    (electorDeclaresUnable qualifiedFamilyHelper qualifiedOtherHelperOrDeputy : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (electorDeclaresUnable ∧ (qualifiedFamilyHelper ∨ qualifiedOtherHelperOrDeputy))

/-- E-3.3, s. 348. Deputy supplies requested directive-compliant template. -/
def visualAccessibilityTemplateDuty (law : Applicability)
    (visuallyImpairedPerson requestsTemplate : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (visuallyImpairedPerson ∧ requestsTemplate)

/-- E-3.3, s. 349. Sign language assistance for covered elector. -/
def signLanguageInterpreterAssistance (law : Applicability)
    (electorInCoveredClass qualifiedSignInterpreter communicativeAssistance : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (electorInCoveredClass ∧ qualifiedSignInterpreter ∧ communicativeAssistance)

/-- E-3.3, s. 350. Specified actors may request prescribed pre-ballot oath. -/
def pollOathRequest (law : Applicability)
    (beforeBallotDelivery requestByAuthorizedPerson prescribedOath : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (beforeBallotDelivery ∧ requestByAuthorizedPerson ∧ prescribedOath)

/-- E-3.3, s. 351. Refusal of required oath bars ballot issue. -/
def oathRefusalBarsBallot (law : Applicability)
    (requiredOathRefused : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (requiredOathRefused)

/-- E-3.3, s. 352. Returning officer may remove prohibited publicity after request and failure. -/
def partisanPublicityRemoval (law : Applicability)
    (prohibitedPartisanPublicityOnDeemedPremises promotedPartyOrCandidateFailedToRemoveAfterRequest : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (prohibitedPartisanPublicityOnDeemedPremises ∧ promotedPartyOrCandidateFailedToRemoveAfterRequest)

/-- E-3.3, s. 353. Chief Electoral Officer may extend poll on listed disruptions. -/
def pollingHoursExtension (law : Applicability)
    (unableToOpenOnTime irresistibleForceInterruption unableToFinishForLackOfBallots : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (unableToOpenOnTime ∨ irresistibleForceInterruption ∨ unableToFinishForLackOfBallots)

/-- E-3.3, s. 354. Waiting electors present at statutory closing may vote. -/
def pollClosingQueueRight (law : Applicability)
    (eligibleAtPremisesIncludingQueueAtClosing hasNotVoted : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (eligibleAtPremisesIncludingQueueAtClosing ∧ hasNotVoted)

/-- E-3.3, s. 355. Voting is secret. -/
def votingSecrecy (law : Applicability)
    (voteKeptSecret : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (voteKeptSecret)

/-- E-3.3, s. 356. Elector may not indicate intended or actual vote on premises. -/
def voterDisclosureAtPollProhibited (law : Applicability)
    (electorOnPollingPremises indicatedCandidateVotedOrIntended : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (electorOnPollingPremises ∧ indicatedCandidateVotedOrIntended)

/-- E-3.3, s. 357. Specified actors cannot attempt to learn vote on premises. -/
def seekingVoteIdentityProhibited (law : Applicability)
    (candidateRepresentativeOrOfficer onPollingPremises attemptsToLearnVoteOrIntention : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (candidateRepresentativeOrOfficer ∧ onPollingPremises ∧ attemptsToLearnVoteOrIntention)

/-- E-3.3, s. 358. Confidentiality of assisted voter’s candidate choice. -/
def assistedVoteDisclosureBar (law : Applicability)
    (coveredPersonAssistedElector revealedChosenCandidate : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredPersonAssistedElector ∧ revealedChosenCandidate)

/-- E-3.3, s. 359. No compelled disclosure of voting choice. -/
def compelledVoteDisclosureBar (law : Applicability)
    (compelledToRevealVote : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (compelledToRevealVote)

/-- E-3.3, s. 360. Counting location classified by ballot receipt or returning officer designation. -/
def voteCountingLocation (law : Applicability)
    (locationQualifiedForReceiptOrDesignatedSpecialPoll : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (locationQualifiedForReceiptOrDesignatedSpecialPoll)

/-- E-3.3, s. 361. Post-close count with roles and attendance. -/
def ordinaryPostPollCount (law : Applicability)
    (pollClosed deputyCountsWithClerk candidateAndRepresentativeAttendancePermitted : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (pollClosed ∧ deputyCountsWithClerk ∧ candidateAndRepresentativeAttendancePermitted)

/-- E-3.3, s. 362. Pre-opening poll book entries. -/
def pollBookPreOpeningCounts (law : Applicability)
    (electorCountEntered ballotCategoryCountsEntered personnelAndRemunerationEntitlementEntered : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (electorCountEntered ∧ ballotCategoryCountsEntered ∧ personnelAndRemunerationEntitlementEntered)

/-- E-3.3, s. 363. Statutory tally sheet used by named actors. -/
def prescribedTallySheetUsed (law : Applicability)
    (tallySheetProvidedByChiefElectoralOfficer tallySheetUsedForCount : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (tallySheetProvidedByChiefElectoralOfficer ∧ tallySheetUsedForCount)

/-- E-3.3, s. 364. Individual ballot count and inspection. -/
def individualBallotInspection (law : Applicability)
    (deputyOpenedBox ballotsCountedOneByOne allPresentMayExamine : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deputyOpenedBox ∧ ballotsCountedOneByOne ∧ allPresentMayExamine)

/-- E-3.3, s. 365. Nine rejection grounds and missing-initials reconciliation exception. -/
def ordinaryBallotRejectionGround (law : Applicability)
    (notSupplied absenceOfDeputyInitials countsReconcile unmarked multipleCandidates noncandidate outsideCircles fancifulOrInjurious identifiesElector wrongPencil : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (notSupplied ∨ (absenceOfDeputyInitials ∧ ¬ countsReconcile) ∨ unmarked ∨ multipleCandidates ∨ noncandidate ∨ outsideCircles ∨ fancifulOrInjurious ∨ identifiesElector ∨ wrongPencil)

/-- E-3.3, s. 366. Unremoved stub or imperfect circle mark alone is insufficient. -/
def soleGroundNotBallotRejection (law : Applicability)
    (onlyUndetachedStubOrImperfectCircleMark : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (onlyUndetachedStubOrImperfectCircleMark)

/-- E-3.3, s. 367. Immediate determination and poll book entry. -/
def ballotObjectionResolved (law : Applicability)
    (candidateOrRepresentativeObjection decidedImmediately recordedWithDecision : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (candidateOrRepresentativeObjection ∧ decidedImmediately ∧ recordedWithDecision)

/-- E-3.3, s. 368. Signed statement and statistical rejection reasons. -/
def ordinaryCountStatement (law : Applicability)
    (deputyPreparedAndSignedStatement rejectionReasonsRecorded : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deputyPreparedAndSignedStatement ∧ rejectionReasonsRecorded)

/-- E-3.3, s. 369. Separate envelopes and placement of records in box. -/
def postCountEnvelopeProcedure (law : Applicability)
    (classifiedBallotsAndStatementSeparated sealedAndInitialled designatedRecordsBoxed : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (classifiedBallotsAndStatementSeparated ∧ sealedAndInitialled ∧ designatedRecordsBoxed)

/-- E-3.3, s. 370. Copies to candidate representatives and returning officer. -/
def ordinaryCountStatementDelivery (law : Applicability)
    (candidateRepresentativesAndReturningOfficerReceiveCopies : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (candidateRepresentativesAndReturningOfficerReceiveCopies)

/-- E-3.3, s. 370.1. Sealing and required initials. -/
def ordinaryCountBoxSealed (law : Applicability)
    (deputySealed requiredInitialsAffixed : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deputySealed ∧ requiredInitialsAffixed)

/-- E-3.3, s. 370.2. Returning officer or designee receives box. -/
def ordinaryCountBoxDelivered (law : Applicability)
    (deputyDeliveredToReturningOfficerOrDesignee : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deputyDeliveredToReturningOfficerOrDesignee)

/-- E-3.3, s. 370.3. Envelope verification scheduled after special revision ends. -/
def envelopeVerificationTiming (law : Applicability)
    (onChiefElectoralOfficerSchedule specialRevisionEnded : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (onChiefElectoralOfficerSchedule ∧ specialRevisionEnded)

/-- E-3.3, s. 370.4. Designation of one or more verifiers. -/
def envelopeVerifiersDesignation (law : Applicability)
    (atLeastOneVerifierDesignatedByChiefElectoralOfficer : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (atLeastOneVerifierDesignatedByChiefElectoralOfficer)

/-- E-3.3, s. 370.5. Five envelope checks. -/
def envelopeVerificationChecks (law : Applicability)
    (outsideMatchesRegistration correctDivision oneBallotIssued voterNotRemoved envelopeCountsMatch : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (outsideMatchesRegistration ∧ correctDivision ∧ oneBallotIssued ∧ voterNotRemoved ∧ envelopeCountsMatch)

/-- E-3.3, s. 370.6. Irregularity or missing envelope triggers cancellation, with §277 sole unsealed-envelope exception. -/
def envelopeBallotCancellation (law : Applicability)
    (classificationIrregular innerOrOuterEnvelopeMissing onlyUnsealedSection277Envelope : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((classificationIrregular ∨ innerOrOuterEnvelopeMissing) ∧ ¬ onlyUnsealedSection277Envelope)

/-- E-3.3, s. 370.7. A cancellation under §370.6 requires reasons. -/
def envelopeCancellationReasons (law : Applicability)
    (cancelledUnder370_6 reasonsGiven : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (cancelledUnder370_6 → reasonsGiven)

/-- E-3.3, s. 370.8. Sufficient stations and appointed duo per station. -/
def specialCountStations (law : Applicability)
    (numberOfStationsSufficient deputyAndClerkForEach : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (numberOfStationsSufficient ∧ deputyAndClerkForEach)

/-- E-3.3, s. 370.9. Special-count sole grounds insufficient to reject ballot. -/
def specialCountSoleGroundProtection (law : Applicability)
    (soleMisspellingWithClearIntent soleMissingInitialsWithCountReconciliation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (soleMisspellingWithClearIntent ∨ soleMissingInitialsWithCountReconciliation)

/-- E-3.3, s. 370.10. Division-specific statements and segregated ballot envelopes. -/
def specialCountStatements (law : Applicability)
    (signedStatementForEachDivision envelopesSeparatedByDivisionAndCategory : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (signedStatementForEachDivision ∧ envelopesSeparatedByDivisionAndCategory)

/-- E-3.3, s. 370.11. Sealed box and statement transfer to Chief Electoral Officer or designee. -/
def specialCountDelivery (law : Applicability)
    (deputySealedBox requiredInitialsAffixed boxAndStatementDeliveredToChiefElectoralOfficerOrDesignee : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deputySealedBox ∧ requiredInitialsAffixed ∧ boxAndStatementDeliveredToChiefElectoralOfficerOrDesignee)

/-- E-3.3, s. 370.12. Prompt results and copies to concerned officers. -/
def specialCountResultsTransmission (law : Applicability)
    (resultsCommunicatedImmediatelyToReturningOfficers correspondingStatementsSent : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (resultsCommunicatedImmediatelyToReturningOfficers ∧ correspondingStatementsSent)

/-- E-3.3, s. 371. Vote addition notice, place and attendance. -/
def voteAdditionSessionRequirements (law : Applicability)
    (candidateOrMandataryNotified mainReturningOffice openToSpecifiedAttendees : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (candidateOrMandataryNotified ∧ mainReturningOffice ∧ openToSpecifiedAttendees)

/-- E-3.3, s. 372. Subdivision aggregation and special result source hierarchy. -/
def voteAdditionSources (law : Applicability)
    (subdivisionStatementsUsed addedByCandidate specialStatementOrCommunicatedResultsUsedAsApplicable : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (subdivisionStatementsUsed ∧ addedByCandidate ∧ specialStatementOrCommunicatedResultsUsedAsApplicable)

/-- E-3.3, s. 373. Adjourn aggregation until missing material obtained. -/
def voteAdditionAdjournment (law : Applicability)
    (statementMissingFromBox ballotBoxNotReceived : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (statementMissingFromBox ∨ ballotBoxNotReceived)

/-- E-3.3, s. 374. Attendee may apply for re-addition upon demonstrated error. -/
def voteReAdditionApplication (law : Applicability)
    (personPresentAtAddition demonstratedImproperAddition : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (personPresentAtAddition ∧ demonstratedImproperAddition)

/-- E-3.3, s. 375. Declaration upon completed addition for leading candidate. -/
def highestVoteDeclaration (law : Applicability)
    (additionCompleted candidateHasMostVotes : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (additionCompleted ∧ candidateHasMostVotes)

/-- E-3.3, s. 376. Returning officer must apply for recount on tie. -/
def tieJudicialRecountDuty (law : Applicability)
    (tieVote : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (tieVote)

/-- E-3.3, s. 377. Declaration if recount deadline passes without application. -/
def declarationAfterRecountDeadline (law : Applicability)
    (noTimelyJudicialRecountApplication candidateHasMostVotes : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (noTimelyJudicialRecountApplication ∧ candidateHasMostVotes)

/-- E-3.3, s. 378. Complete return and polling records to Chief Electoral Officer. -/
def electionMaterialsReturn (law : Applicability)
    (completeReturnOfProceedings allStatutoryPollMaterialsTransmitted : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (completeReturnOfProceedings ∧ allStatutoryPollMaterialsTransmitted)

/-- E-3.3, s. 379. One-year retention clock by contested status. -/
def electionRecordsRetention (law : Applicability)
    (retainedOneYearFromTransferOrContestationDecision : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (retainedOneYearFromTransferOrContestationDecision)

/-- E-3.3, s. 380. Membership begins on secretary general’s receipt of list. -/
def membershipOnReceiptOfElectedList (law : Applicability)
    (candidateDeclaredElected secretaryGeneralReceivedElectedList : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (candidateDeclaredElected ∧ secretaryGeneralReceivedElectedList)

/-- E-3.3, s. 381. Detailed publicly accessible return and Assembly transmission. -/
def publicDetailedElectionReturn (law : Applicability)
    (madePublicAsSoonAsPossible includesStationResults sentToSecretaryGeneral : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (madePublicAsSoonAsPossible ∧ includesStationResults ∧ sentToSecretaryGeneral)

/-- E-3.3, s. 382. Any person may apply on reasonable grounds of specified errors. -/
def recountReasonableGrounds (law : Applicability)
    (reasonableGroundsForUnlawfulCountOrRejectionOrIncorrectStatement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (reasonableGroundsForUnlawfulCountOrRejectionOrIncorrectStatement)

/-- E-3.3, s. 383. Runner-up recount gate at one-thousandth or less. -/
def runnerUpNarrowMarginRecount (law : Applicability)
    (runnerUpOrMandatary : Prop)
    (margin totalVotesCast : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (runnerUpOrMandatary ∧ 0 < totalVotesCast ∧ 1000 * margin ≤ totalVotesCast)

/-- E-3.3, s. 384. Court of Québec venue where district overlaps division. -/
def judicialRecountVenue (law : Applicability)
    (judgeOfCourtOfQuebec districtOverlapsElectionDivision : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (judgeOfCourtOfQuebec ∧ districtOverlapsElectionDivision)

/-- E-3.3, s. 385. Recount application service, notice and four-day deadline excluding Saturdays and holidays. -/
def judicialRecountApplicationProcedure (law : Applicability)
    (requiredOfficersAndLeadingCandidatesServed requiredOtherCandidatesNotified filedInCourtOfQuebec : Prop)
    (countableDaysAfterAddition : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (requiredOfficersAndLeadingCandidatesServed ∧ requiredOtherCandidatesNotified ∧ filedInCourtOfQuebec ∧ countableDaysAfterAddition ≤ 4)

/-- E-3.3, s. 386. Recount starts within four days of grant, excluding Saturdays and holidays. -/
def judicialRecountStartDeadline (law : Applicability)
    (countableDaysAfterGrant : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (countableDaysAfterGrant ≤ 4)

/-- E-3.3, s. 387. Written notice and order to produce recount materials. -/
def judicialRecountNoticeAndDocuments (law : Applicability)
    (oneClearDaysWrittenNoticeToRecipients officersSummoned requiredMaterialsOrdered : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (oneClearDaysWrittenNoticeToRecipients ∧ officersSummoned ∧ requiredMaterialsOrdered)

/-- E-3.3, s. 388. Judicial examination, officer attendance and inspection rights. -/
def judicialRecountExamination (law : Applicability)
    (returningOfficerAndAssistantPresent judgeExaminesMaterials entitledPersonsMayInspect : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (returningOfficerAndAssistantPresent ∧ judgeExaminesMaterials ∧ entitledPersonsMayInspect)

/-- E-3.3, s. 389. Applies §§365, 366 and §370.9 final paragraph to recount validity. -/
def recountBallotValidityReferences (law : Applicability)
    (sectionNumber : Nat)
    (partOf370_9FinalParagraph : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (sectionNumber ∈ [365, 366] ∨ partOf370_9FinalParagraph)

/-- E-3.3, s. 390. Judge takes appropriate ascertainment measures excluding imprisonment. -/
def judgeMissingMaterialAuthority (law : Applicability)
    (boxOrRequiredDocumentsMissing ascertainmentMeasures imprisonmentOrdered : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (boxOrRequiredDocumentsMissing ∧ ascertainmentMeasures ∧ ¬ imprisonmentOrdered)

/-- E-3.3, s. 391. Judge retains recount material during proceeding. -/
def recountJudicialCustody (law : Applicability)
    (recountInProgress boxesContentsAndDocumentsInCustody : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (recountInProgress ∧ boxesContentsAndDocumentsInCustody)

/-- E-3.3, s. 392. Certification and distinct materials return destinations. -/
def recountCompletionRequirements (law : Applicability)
    (compiledVerifiedAndCertified boxesReturnedToReturningOfficer otherDocumentsReturnedToChiefElectoralOfficer : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (compiledVerifiedAndCertified ∧ boxesReturnedToReturningOfficer ∧ otherDocumentsReturnedToChiefElectoralOfficer)

/-- E-3.3, s. 393. Returning officer declares highest after recount. -/
def postRecountDeclaration (law : Applicability)
    (recountCompleted candidateHasMostVotes adapted377Requirements : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (recountCompleted ∧ candidateHasMostVotes ∧ adapted377Requirements)

/-- E-3.3, s. 394. New election, notice and two Monday timing rules. -/
def newElectionOnPersistentTie (law : Applicability)
    (tieAfterRecount requiredNoticeIssued nominationsBySecondMonday pollOnSecondSubsequentMonday : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (tieAfterRecount ∧ requiredNoticeIssued ∧ nominationsBySecondMonday ∧ pollOnSecondSubsequentMonday)

/-- E-3.3, s. 395. Unchanged result charges winning candidate’s costs to applicant except §383. -/
def recountApplicantCosts (law : Applicability)
    (outcomeUnchanged applicationUnder383 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (outcomeUnchanged ∧ ¬ applicationUnder383)

/-- E-3.3, s. 396. Collection follows ordinary Court of Québec costs. -/
def ordinaryRecountCostsRecovery (law : Applicability)
    (courtOfQuebecOrdinaryCostsProcedure : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (courtOfQuebecOrdinaryCostsProcedure)

/-- E-3.3, s. 396.1. Reimbursement of half costs up to verified cap, statutory baseline $20,000. -/
def candidateRecountReimbursement (law : Applicability)
    (candidateAppliedInPrescribedFormWithCostDetails : Prop)
    (eligibleCostCents indexedCapCents amountCents : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (candidateAppliedInPrescribedFormWithCostDetails ∧ amountCents ≤ indexedCapCents ∧ (2 * amountCents = eligibleCostCents ∨ (amountCents = indexedCapCents ∧ 2 * indexedCapCents ≤ eligibleCostCents)))

/-- E-3.3, s. 397. Application to compel recount compliance within four days. -/
def recountComplianceApplication (law : Applicability)
    (aggrievedByJudicialNoncompliance filedWithCourtOfAppeal : Prop)
    (daysAfterFailure : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (aggrievedByJudicialNoncompliance ∧ filedWithCourtOfAppeal ∧ daysAfterFailure ≤ 4)

/-- E-3.3, s. 398. Hearing order within eight days on prima facie basis. -/
def recountComplianceHearingOrder (law : Applicability)
    (applicationAppearsFounded interestedPartiesDirectedToAppear : Prop)
    (daysUntilHearing : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (applicationAppearsFounded ∧ interestedPartiesDirectedToAppear ∧ daysUntilHearing ≤ 8)

/-- E-3.3, s. 399. After hearing, judge orders what facts justify. -/
def courtOfAppealComplianceHearing (law : Applicability)
    (partiesPresentHeard orderJustifiedByFacts : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (partiesPresentHeard ∧ orderJustifiedByFacts)

/-- E-3.3, s. 400. Ordinary Court of Appeal costs recovery. -/
def appealCostsRecovery (law : Applicability)
    (ordinaryCourtOfAppealCostsProcedure : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ordinaryCourtOfAppealCostsProcedure)

/-- E-3.3, s. 401. Election period begins next day and runs through poll closing. -/
def electionExpensePeriod (law : Applicability)
    (fromDayAfterElectionOrder throughPollClosing : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (fromDayAfterElectionOrder ∧ throughPollClosing)

/-- E-3.3, s. 402. Goods/services costs used for covered campaign purpose during election period. -/
def primaFacieElectionExpense (law : Applicability)
    (costOfGoodsOrServicesUsedDuringElectionPeriod statutoryCampaignPurpose : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (costOfGoodsOrServicesUsedDuringElectionPeriod ∧ statutoryCampaignPurpose)

/-- E-3.3, s. 403. Mixed-use expense apportioned with frequency-based method. -/
def apportionmentOfMixedUseExpense (law : Applicability)
    (usedBeforeAndDuringElectionPeriod allocatedByRelativeFrequency : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (usedBeforeAndDuringElectionPeriod ∧ allocatedByRelativeFrequency)

/-- E-3.3, s. 404. Nomination meeting exclusion with $4,000 ceiling and no other publicity. -/
def nominationMeetingExpenseExclusion (law : Applicability)
    (necessaryNominationMeetingCosts noOtherPublicity : Prop)
    (costCents : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (necessaryNominationMeetingCosts ∧ noOtherPublicity ∧ costCents ≤ 400000)

/-- E-3.3, s. 405. Party expense agent is representative or designated agent with acceptance as required. -/
def partyOfficialAgentAppointment (law : Applicability)
    (officialRepresentativeDefault writtenDesignationByPartyLeader designatedAgentAcceptedInWriting : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (officialRepresentativeDefault ∨ (writtenDesignationByPartyLeader ∧ designatedAgentAcceptedInWriting))

/-- E-3.3, s. 406. Deputy expense authority within written cap and acceptance. -/
def deputyAgentExpenseAuthority (law : Applicability)
    (leaderApproved appointmentDeed writtenAcceptance : Prop)
    (authorizedCents incurredCents : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (leaderApproved ∧ appointmentDeed ∧ writtenAcceptance ∧ incurredCents ≤ authorizedCents)

/-- E-3.3, s. 407. Authorized agency incurs expenses within written cap. -/
def advertisingAgencyExpenseAuthority (law : Applicability)
    (writtenAgentAuthorization : Prop)
    (authorizedCents incurredCents : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (writtenAgentAuthorization ∧ incurredCents ≤ authorizedCents)

/-- E-3.3, s. 408. Candidate must have agent; §406 adapted. -/
def candidateOfficialAgentDuty (law : Applicability)
    (candidateHasOfficialAgent : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (candidateHasOfficialAgent)

/-- E-3.3, s. 408.1. Expense training within ten days of appointment. -/
def agentTrainingDeadline (law : Applicability)
    (isOfficialAgentOrDeputy trainingCompleted : Prop)
    (daysAfterAppointment : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (isOfficialAgentOrDeputy ∧ trainingCompleted ∧ daysAfterAppointment ≤ 10)

/-- E-3.3, s. 409. Ten-day return with vouchers for departing official agent. -/
def departingOfficialAgentReturn (law : Applicability)
    (resignedOrDismissed filedExpenseReturnAndVouchersToProperRecipient : Prop)
    (daysSinceDeparture : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (resignedOrDismissed ∧ filedExpenseReturnAndVouchersToProperRecipient ∧ daysSinceDeparture ≤ 10)

/-- E-3.3, s. 410. Replacement and written notification. -/
def candidateAgentReplacement (law : Applicability)
    (qualifyingVacancyOrDismissal candidateAppointedReplacement writtenNoticeToChiefElectoralOfficer : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingVacancyOrDismissal ∧ candidateAppointedReplacement ∧ writtenNoticeToChiefElectoralOfficer)

/-- E-3.3, s. 411. Replacement posted with poll notice and copies before poll. -/
def prePollAgentReplacementNotice (law : Applicability)
    (replacementBeforePollingDay postedWithPollNotice copiesToAllCandidatesOrMandataries : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (replacementBeforePollingDay ∧ postedWithPollNotice ∧ copiesToAllCandidatesOrMandataries)

/-- E-3.3, s. 412. Section 45 status bars appointment as agent or deputy. -/
def officialAgentOrDeputyDisqualified (law : Applicability)
    (withinSection45Class : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (withinSection45Class)

end QuebecLaw.ProvincialElections.Provisions581To670
