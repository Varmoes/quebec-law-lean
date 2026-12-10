namespace QuebecLaw.SchoolElections.Provisions181To270

/-- Verify that the applicable edition and any governing legal overrides have been checked. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

/-- E-2.3, s. 96. Deputy returning officer's core conduct, secrecy and transfer duties. -/
def deputyPollingDuties (law : Applicability)
    (stationPrepared orderlySecretAccessiblePoll countedAndTransferred : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (stationPrepared ∧ orderlySecretAccessiblePoll ∧ countedAndTransferred)

/-- E-2.3, s. 97. Poll clerk records conduct and assists deputy. -/
def pollClerkDuties (law : Applicability)
    (recordedConduct assistedDeputy : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (recordedConduct ∧ assistedDeputy)

/-- E-2.3, s. 97.1. Three-member identity panel including chair. -/
def identityPanelComposition (law : Applicability)
    (members : Nat)
    (chairIncluded appointeesAuthorized : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (members = 3 ∧ chairIncluded ∧ appointeesAuthorized)

/-- E-2.3, s. 98. Returning officer may appoint information and order officer. -/
def informationOfficerAppointment (law : Applicability)
    (placeHasPollingStation returningOfficerAppoints : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (placeHasPollingStation ∧ returningOfficerAppoints)

/-- E-2.3, s. 98.1. Direction, orderly access and admission duties. -/
def informationOfficerAccessDuties (law : Applicability)
    (electorsDirected orderlyAccessMaintained lawfulAdmissionAndClosingApplied : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (electorsDirected ∧ orderlyAccessMaintained ∧ lawfulAdmissionAndClosingApplied)

/-- E-2.3, s. 99. Ballot printing by seat and opaque paper in prescribed form. -/
def ballotPrintingRequirements (law : Applicability)
    (scheduleIForm parentAndCommunitySeatBallots opaquePaper : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (scheduleIForm ∧ parentAndCommunitySeatBallots ∧ opaquePaper)

/-- E-2.3, s. 100. Matching consecutive numbers and attachment. -/
def ballotCounterfoilAndStub (law : Applicability)
    (attachedCounterfoilAndStub sameReverseNumber consecutivelyNumbered : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (attachedCounterfoilAndStub ∧ sameReverseNumber ∧ consecutivelyNumbered)

/-- E-2.3, s. 101. Ballot front identifies candidates, applicable ticket and mark circle. -/
def ballotObverseRequirements (law : Applicability)
    (candidateIdentifiable namesAlphabetical applicableTicketAndCircle : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (candidateIdentifiable ∧ namesAlphabetical ∧ applicableTicketAndCircle)

/-- E-2.3, s. 102. Ballot reverse particulars and reservation for initials. -/
def ballotReverseRequirements (law : Applicability)
    (matchingNumberAndInitialSpace centreAndDivisionOrProfile identifiedPollDateAndPrinter : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (matchingNumberAndInitialSpace ∧ centreAndDivisionOrProfile ∧ identifiedPollDateAndPrinter)

/-- E-2.3, s. 103. Addresses and order by lot for duplicate names in same contest. -/
def duplicateNameBallotHandling (law : Applicability)
    (sameNameForSameOffice addressesShown lotDrawnByReturningOfficer : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (sameNameForSameOffice ∧ addressesShown ∧ lotDrawnByReturningOfficer)

/-- E-2.3, s. 103.1. Nomination correspondence with ticket exception. -/
def ballotNominationCorrespondence (law : Applicability)
    (otherParticularsMatch ticketMatches statutoryTicketException : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (otherParticularsMatch ∧ (ticketMatches ∨ statutoryTicketException))

/-- E-2.3, s. 104. Printer supply to another person is prohibited. -/
def printerBallotRestriction (law : Applicability)
    (modelOrderedByReturningOfficer furnishedToAnotherPerson : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (modelOrderedByReturningOfficer ∧ furnishedToAnotherPerson)

/-- E-2.3, s. 105. Late candidate withdrawal corrections and notice; votes for withdrawn candidate are null. -/
def withdrawnCandidateBallotDuty (law : Applicability)
    (withdrawnTooLateToReprint particularsUniformlyCrossedOff electorInformed : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (withdrawnTooLateToReprint ∧ particularsUniformlyCrossedOff ∧ electorInformed)

/-- E-2.3, s. 105.1. Indelible removal of late-withdrawn ticket reference. -/
def withdrawnTicketBallotDuty (law : Applicability)
    (recognitionWithdrawnTooLate ticketUniformlyCrossedOffIndelibly : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (recognitionWithdrawnTooLate ∧ ticketUniformlyCrossedOffIndelibly)

/-- E-2.3, s. 105.2. One ballot-box supply duty per station. -/
def stationBallotBoxes (law : Applicability)
    (boxProvidedForEachStation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (boxProvidedForEachStation)

/-- E-2.3, s. 105.3. Statutory legal specifications for ballot box. -/
def ballotBoxDesign (law : Applicability)
    (durable materialAdmitsBallots blocksWithdrawalWhileClosed : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (durable ∧ materialAdmitsBallots ∧ blocksWithdrawalWhileClosed)

/-- E-2.3, s. 105.4. Contracting on centre's behalf for polling supplies. -/
def pollMaterialContractPower (law : Applicability)
    (actingForEnglishLanguageCentre requiredPollMaterials : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (actingForEnglishLanguageCentre ∧ requiredPollMaterials)

/-- E-2.3, s. 106. Pre-opening delivery at least one hour before opening. -/
def pollMaterialsDeliveryTiming (law : Applicability)
    (requiredMaterialsDelivered : Prop)
    (minutesBeforeOpening : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (requiredMaterialsDelivered ∧ 60 ≤ minutesBeforeOpening)

/-- E-2.3, s. 107. Deputy and clerk present one hour before poll. -/
def pollOfficerArrival (law : Applicability)
    (deputyAndClerkPresent : Prop)
    (minutesBeforeOpening : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (deputyAndClerkPresent ∧ 60 ≤ minutesBeforeOpening)

/-- E-2.3, s. 108. Candidate or representative observation right. -/
def candidateObservationRight (law : Applicability)
    (candidateOrRepresentative presentWithDeputyAndClerk : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (candidateOrRepresentative ∧ presentWithDeputyAndClerk)

/-- E-2.3, s. 109. Initial opening and inspection with clerk and directions. -/
def prePollInspection (law : Applicability)
    (clerkPresent deputyInspectsContents directionsFollowed : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (clerkPresent ∧ deputyInspectsContents ∧ directionsFollowed)

/-- E-2.3, s. 110. Opening empty-box verification and sealing. -/
def openingBallotBoxCheck (law : Applicability)
    (deputyAndClerkConfirmedEmpty sealedAndPlacedBeforeDeputy : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deputyAndClerkConfirmedEmpty ∧ sealedAndPlacedBeforeDeputy)

/-- E-2.3, s. 111. Ordinary 10:00–20:00 poll. -/
def ordinaryPollingHours (law : Applicability)
    (opening closing : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (opening = 10 ∧ closing = 20)

/-- E-2.3, s. 112. At least four consecutive polling hours, meals excluded, without penalty. -/
def employeeVotingLeave (law : Applicability)
    (consecutiveMinutesExcludingMeals : Nat)
    (withinOpenPollHours noWageDeductionOrPenalty : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (240 ≤ consecutiveMinutesExcludingMeals ∧ withinOpenPollHours ∧ noWageDeductionOrPenalty)

/-- E-2.3, s. 112.1. Trigger to direct elector to identity panel. -/
def identityPanelDirection (law : Applicability)
    (arrivedAtPollingPlace reportsLackingPrescribedIdentification : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (arrivedAtPollingPlace ∧ reportsLackingPrescribedIdentification)

/-- E-2.3, s. 112.2. Declaration, affidavit, documents/witness or health-authorization branches. -/
def panelIdentificationGate (law : Applicability)
    (declaredIdentityAndAddressEligibility signedAffidavit : Prop)
    (showsFace selfDocumentsQualify accompanyingWitnessQualifies validHealthAuthorization : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (declaredIdentityAndAddressEligibility ∧ signedAffidavit ∧ ((showsFace ∧ (selfDocumentsQualify ∨ accompanyingWitnessQualifies)) ∨ validHealthAuthorization))

/-- E-2.3, s. 112.3. Prohibition on recording panel document contents. -/
def panelDocumentRecordingProhibited (law : Applicability)
    (informationFromDocumentProducedUnder112_2 recorded : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (informationFromDocumentProducedUnder112_2 ∧ recorded)

/-- E-2.3, s. 112.4. Chair must certify valid identification. -/
def panelCertificateDuty (law : Applicability)
    (electorSatisfied112_2 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (electorSatisfied112_2)

/-- E-2.3, s. 113. One elector admitted at a polling station at once. -/
def simultaneousElectorLimit (law : Applicability)
    (electorsAdmittedAtOnce : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (electorsAdmittedAtOnce ≤ 1)

/-- E-2.3, s. 114. Required particulars and identification under the ordinary route. -/
def ordinaryPollingIdentification (law : Applicability)
    (nameAndAddressAndRequiredBirthDate : Prop)
    (showsFaceAndPrescribedIdentification : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (nameAndAddressAndRequiredBirthDate ∧ showsFaceAndPrescribedIdentification)

/-- E-2.3, s. 114.1. Prohibition on recording ordinary identification contents. -/
def pollDocumentRecordingProhibited (law : Applicability)
    (informationFromDocumentUnder114SecondParagraph recorded : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (informationFromDocumentUnder114SecondParagraph ∧ recorded)

/-- E-2.3, s. 115. All four ordinary admission checks. -/
def ordinaryVotingAdmission (law : Applicability)
    (notAlreadyVoted onStationList matchingRequiredParticulars qualifyingIdentity : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (notAlreadyVoted ∧ onStationList ∧ matchingRequiredParticulars ∧ qualifyingIdentity)

/-- E-2.3, s. 116. Issue eligible seat ballots with initialling and counterfoil removal. -/
def ballotDeliveryComplies (law : Applicability)
    (admittedElector parentAndApplicableCommunityBallots initialedBeforeDetachingCounterfoil : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (admittedElector ∧ parentAndApplicableCommunityBallots ∧ initialedBeforeDetachingCounterfoil)

/-- E-2.3, s. 117. Refusal of statutory oath on qualified request bars current election vote. -/
def requestedOathRefusalBarsVote (law : Applicability)
    (qualifiedRequestForOath oathRefused : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedRequestForOath ∧ oathRefused)

/-- E-2.3, s. 118. Sworn correction route for slight discrepancy. -/
def slightListDiscrepancyAdmission (law : Applicability)
    (slightDiscrepancy swornDeclarationEntryIntendedForElector : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (slightDiscrepancy ∧ swornDeclarationEntryIntendedForElector)

/-- E-2.3, s. 119. Marking and folding requirements. -/
def ballotMarkingProcess (law : Applicability)
    (inBoothWithoutUndueDelay suppliedPencil oneCircle folded : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (inBoothWithoutUndueDelay ∧ suppliedPencil ∧ oneCircle ∧ folded)

/-- E-2.3, s. 120. Initials inspection, stub and ballot deposit. -/
def ballotDepositProcedure (law : Applicability)
    (initialsAvailableForInspection stubRemovedAndDestroyed electorDepositsBallot : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (initialsAvailableForInspection ∧ stubRemovedAndDestroyed ∧ electorDepositsBallot)

/-- E-2.3, s. 121. Poll clerk immediately marks participation on list. -/
def votingListEntry (law : Applicability)
    (electorHasVoted : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (electorHasVoted)

/-- E-2.3, s. 122. Exception to cancellation allows correction of missing initials before deposit. -/
def missingInitialsBeforeDepositCorrection (law : Applicability)
    (noInitials ballotRecognizedWithoutUnfolding swornWrittenOmissionDeclaration : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (noInitials ∧ ballotRecognizedWithoutUnfolding ∧ swornWrittenOmissionDeclaration)

/-- E-2.3, s. 123. Replacement accompanied by cancellation. -/
def spoiledBallotReplacement (law : Applicability)
    (inadvertentlyMarkedOrSpoiled originalCancelled replacementGiven : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (inadvertentlyMarkedOrSpoiled ∧ originalCancelled ∧ replacementGiven)

/-- E-2.3, s. 124. Participation in one of three statutory assistance routes on sworn inability. -/
def assistedMarkingGate (law : Applicability)
    (swornInabilityToMark qualifyingHelperRoute : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (swornInabilityToMark ∧ qualifyingHelperRoute)

/-- E-2.3, s. 124.1. Requested accessible voting template. -/
def requestedTemplateDuty (law : Applicability)
    (visuallyImpairedElector requestsTemplate : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (visuallyImpairedElector ∧ requestsTemplate)

/-- E-2.3, s. 124.2. Sign interpretation for communications at polling. -/
def signLanguageAssistancePermitted (law : Applicability)
    (electorInCoveredClass capableSignInterpreter communicationWithOfficersOrRepresentatives : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (electorInCoveredClass ∧ capableSignInterpreter ∧ communicationWithOfficersOrRepresentatives)

/-- E-2.3, s. 125. Elector may vote after oath despite another person's prior use of name. -/
def priorUseOfNameVotingException (law : Applicability)
    (anotherPersonAlreadyVotedInElectorName section117Declaration : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (anotherPersonAlreadyVotedInElectorName ∧ section117Declaration)

/-- E-2.3, s. 126. Written authorization on one of three roll errors. -/
def writtenVotingAuthorizationGate (law : Applicability)
    (qualifyingOfficerIssued stationListOmissionWithCentralEntry incorrectRevisionTranscription mistakenRemoval : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingOfficerIssued ∧ (stationListOmissionWithCentralEntry ∨ incorrectRevisionTranscription ∨ mistakenRemoval))

/-- E-2.3, s. 128. Qualified polling disruption requires ten total hours. -/
def interruptedPollContinuation (law : Applicability)
    (qualifiedLateOpeningInterruptionOrBallotShortage : Prop)
    (totalPollingHours : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedLateOpeningInterruptionOrBallotShortage ∧ totalPollingHours = 10)

/-- E-2.3, s. 129. Qualified waiting electors may vote after scheduled close. -/
def closingQueueAdmission (law : Applicability)
    (entitledElectorInQueueOrOnPremisesAtClosing unableToVoteBeforeClosing : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (entitledElectorInQueueOrOnPremisesAtClosing ∧ unableToVoteBeforeClosing)

/-- E-2.3, s. 130. Counting waits for all stations at place to close. -/
def countingMayBegin (law : Applicability)
    (pollClosedAtAllStationsAtPlace : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (pollClosedAtAllStationsAtPlace)

/-- E-2.3, s. 131. Pre-opening poll book counts and personnel. -/
def preOpenPollBookEntries (law : Applicability)
    (votersCount recordedBallotCategoryCounts namedAssignedOfficialsAndRepresentatives : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (votersCount ∧ recordedBallotCategoryCounts ∧ namedAssignedOfficialsAndRepresentatives)

/-- E-2.3, s. 132. Individual counting with inspection opportunity. -/
def ballotCountingInspection (law : Applicability)
    (openedByDeputy countedOneAtATime allPresentAllowedInspection : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (openedByDeputy ∧ countedOneAtATime ∧ allPresentAllowedInspection)

/-- E-2.3, s. 133. Seven statutory rejection grounds. -/
def ballotRejectionGround (law : Applicability)
    (notSupplied blank multipleCandidates outsideCircle fancifulOrInjurious identifying wrongPencil : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (notSupplied ∨ blank ∨ multipleCandidates ∨ outsideCircle ∨ fancifulOrInjurious ∨ identifying ∨ wrongPencil)

/-- E-2.3, s. 134. Exception for missing initials at count if reconciliation, recognition and affidavit. -/
def missingInitialsAtCountCorrection (law : Applicability)
    (missingInitials countsReconcile ballotsRecognized swornSpecificOmission : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (missingInitials ∧ countsReconcile ∧ ballotsRecognized ∧ swornSpecificOmission)

/-- E-2.3, s. 135. Attached stub, extending mark or incomplete circle alone cannot justify rejection. -/
def soleGroundCannotRejectBallot (law : Applicability)
    (onlyStubAttachedOrMarkExtendsOrCircleIncomplete : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (onlyStubAttachedOrMarkExtendsOrCircleIncomplete)

/-- E-2.3, s. 136. Immediate decision and record of ballot objection. -/
def ballotObjectionHandling (law : Applicability)
    (decidedImmediatelyByDeputy objectionAndDecisionRecorded : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (decidedImmediatelyByDeputy ∧ objectionAndDecisionRecorded)

/-- E-2.3, s. 137. Statement preparation and copy distribution. -/
def statementOfVotesDistribution (law : Applicability)
    (statementPreparedAfterCount copiesToCandidatesOrRepresentatives copyForReturningOfficer : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (statementPreparedAfterCount ∧ copiesToCandidatesOrRepresentatives ∧ copyForReturningOfficer)

/-- E-2.3, s. 138. Separate envelopes, seals, initials and box contents. -/
def ballotEnvelopeHandling (law : Applicability)
    (categoriesSeparated envelopesSealedAndInitialed materialsPlacedInBox : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (categoriesSeparated ∧ envelopesSealedAndInitialed ∧ materialsPlacedInBox)

/-- E-2.3, s. 139. Seal and deliver counted box. -/
def countedBoxTransfer (law : Applicability)
    (boxSealedWithRequiredInitials deliveredToReturningOfficerOrDesignee : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (boxSealedWithRequiredInitials ∧ deliveredToReturningOfficerOrDesignee)

/-- E-2.3, s. 140. Time, office and access for aggregation. -/
def voteAdditionSession (law : Applicability)
    (timeFixedOnPollNight returningOfficerOffice candidatesAndElectorsMayAttend : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (timeFixedOnPollNight ∧ returningOfficerOffice ∧ candidatesAndElectorsMayAttend)

/-- E-2.3, s. 141. Candidate aggregation by station from statements. -/
def aggregateVotes (law : Applicability)
    (usesDeputyStatements compiledByCandidateAndStationOfDivision : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (usesDeputyStatements ∧ compiledByCandidateAndStationOfDivision)

/-- E-2.3, s. 142. Fallback to authorized statement after missing materials establish impossibility. -/
def missingItemAdditionFallback (law : Applicability)
    (boxOrStatementMissing impossibleToObtain authorizedAlternateStatementUsed : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (boxOrStatementMissing ∧ impossibleToObtain ∧ authorizedAlternateStatementUsed)

/-- E-2.3, s. 143. Returning officer declares aggregated result. -/
def additionResultsDeclaration (law : Applicability)
    (returningOfficerDeclaredAdditionResults : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (returningOfficerDeclaredAdditionResults)

/-- E-2.3, s. 144. Court application after first-place tie persists at second addition. -/
def persistentTieCourtReferral (law : Applicability)
    (firstPlaceTie persistsAfterNewAddition : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (firstPlaceTie ∧ persistsAfterNewAddition)

/-- E-2.3, s. 145. Candidate recount application on counting, rejection or statement error. -/
def recountForCountError (law : Applicability)
    (candidateOrRepresentative countOrRejectionOrStatementError : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (candidateOrRepresentative ∧ countOrRejectionOrStatementError)

/-- E-2.3, s. 146. Runner-up recount where margin at most five percent of votes cast. -/
def closeMarginRecount (law : Applicability)
    (runnerUpOrRepresentative : Prop)
    (majorityMargin totalVotesCast : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (runnerUpOrRepresentative ∧ 0 < totalVotesCast ∧ 100 * majorityMargin ≤ 5 * totalVotesCast)

/-- E-2.3, s. 147. Court of Québec and proper district based on race. -/
def recountVenue (law : Applicability)
    (courtOfQuebecJudge competentDistrictForSeat : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (courtOfQuebecJudge ∧ competentDistrictForSeat)

/-- E-2.3, s. 148. Application within four days of addition. -/
def recountApplicationTimely (law : Applicability)
    (daysAfterAddition : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (daysAfterAddition ≤ 4)

/-- E-2.3, s. 149. Recount starts within four days of application presentation. -/
def recountBeginsTimely (law : Applicability)
    (daysAfterPresentation : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (daysAfterPresentation ≤ 4)

/-- E-2.3, s. 150. Written notice and officer summons/production order. -/
def recountNoticeAndSummons (law : Applicability)
    (writtenNoticeAtLeastOneClearDayToRequiredRecipients requiredSummonsAndProductionOrder : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (writtenNoticeAtLeastOneClearDayToRequiredRecipients ∧ requiredSummonsAndProductionOrder)

/-- E-2.3, s. 151. Judge recounts on appointed day in officer presence. -/
def judicialRecountAttendance (law : Applicability)
    (judgeOnAppointedDay returningOfficerAndElectionClerkPresent : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (judgeOnAppointedDay ∧ returningOfficerAndElectionClerkPresent)

/-- E-2.3, s. 152. Applies ballot rules §§133 and 135 on judicial recount. -/
def recountValidityRule (law : Applicability)
    (sections133And135Applied : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (sections133And135Applied)

/-- E-2.3, s. 153. Judicial ascertainment of result when record missing, excluding imprisonment. -/
def missingBallotMaterialsJudicialPower (law : Applicability)
    (boxOrRequiredDocumentMissing appropriateAscertainmentMeasure imprisonment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (boxOrRequiredDocumentMissing ∧ appropriateAscertainmentMeasure ∧ ¬ imprisonment)

/-- E-2.3, s. 154. Custody of delivered recount material with judge. -/
def judicialRecountCustody (law : Applicability)
    (recountInProgress deliveredBoxesAndDocumentsInJudgesCustody : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (recountInProgress ∧ deliveredBoxesAndDocumentsInJudgesCustody)

/-- E-2.3, s. 155. Compilation, certification and material return. -/
def recountCompletionDuty (law : Applicability)
    (compiledByCandidate verifiedOrRectifiedStatements certifiedResult materialsReturned : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (compiledByCandidate ∧ verifiedOrRectifiedStatements ∧ certifiedResult ∧ materialsReturned)

/-- E-2.3, s. 156. Continuing tie requires new election for affected seat. -/
def newElectionOnRecountTie (law : Applicability)
    (tiePersistsAfterJudicialRecount : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (tiePersistsAfterJudicialRecount)

/-- E-2.3, s. 157. Applicant bears leading candidate costs where unchanged, except §146 applicant. -/
def recountApplicantCostDuty (law : Applicability)
    (electionResultUnchanged applicantUnder146 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (electionResultUnchanged ∧ ¬ applicantUnder146)

/-- E-2.3, s. 158. Ordinary Court of Québec cost recovery. -/
def recountCostsRecovery (law : Applicability)
    (ordinaryCourtOfQuebecCostsProcedure : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ordinaryCourtOfQuebecCostsProcedure)

/-- E-2.3, s. 159. Returning officer declares highest candidate elected without timely recount. -/
def highestCandidateDeclaration (law : Applicability)
    (noTimelyRecountApplication mostVotes : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (noTimelyRecountApplication ∧ mostVotes)

/-- E-2.3, s. 160. July 1 start and continuity subject to vacancy. -/
def boardMemberAssumptionAndContinuity (law : Applicability)
    (takesOfficeFollowingJuly1 staysUntilNewDeclarationOrVacancy : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (takesOfficeFollowingJuly1 ∧ staysUntilNewDeclarationOrVacancy)

/-- E-2.3, s. 160.1. Exceptional board sitting during classified election period. -/
def boardSittingDuringElectionRestriction (law : Applicability)
    (withinClassifiedRestrictionWindow interventionForFortuitousEventOrLegalObligation deliberationConfined : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (withinClassifiedRestrictionWindow ∧ interventionForFortuitousEventOrLegalObligation ∧ deliberationConfined)

/-- E-2.3, s. 161. Transmission and one-year retention window. -/
def electionDocumentRetention (law : Applicability)
    (documentsSentFollowingDeclaration retainedYearFromTransferOrContestationDecision : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (documentsSentFollowingDeclaration ∧ retainedYearFromTransferOrContestationDecision)

/-- E-2.3, s. 162. Minute book records winners and official results. -/
def electionMinuteBookEntry (law : Applicability)
    (electedNamesEntered officialResultsEntered : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (electedNamesEntered ∧ officialResultsEntered)

/-- E-2.3, s. 163. Prompt results notice names and seats. -/
def publicElectionResultNotice (law : Applicability)
    (issuedWithoutUndueDelay allNamesAndSeatsStated : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (issuedWithoutUndueDelay ∧ allNamesAndSeatsStated)

/-- E-2.3, s. 164. Oath within 30 days before qualified official and recorded. -/
def boardOathTimeliness (law : Applicability)
    (daysSinceTakingOffice : Nat)
    (requiredOathBeforeAuthorizedPerson recordedInMinutes : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (daysSinceTakingOffice ≤ 30 ∧ requiredOathBeforeAuthorizedPerson ∧ recordedInMinutes)

/-- E-2.3, s. 165. Voting secrecy. -/
def votingSecrecyDuty (law : Applicability)
    (votingKeptSecret : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (votingKeptSecret)

/-- E-2.3, s. 166. Prohibits public voting indications and inquiries by named actors. -/
def pollPremisesSecrecyViolation (law : Applicability)
    (coveredPremises publicVoterIndicationOrOfficialInquiry : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredPremises ∧ publicVoterIndicationOrOfficialInquiry)

/-- E-2.3, s. 167. Assistants may not reveal vote. -/
def assistedVoteDisclosureProhibited (law : Applicability)
    (coveredAssistant revealedCandidateVotedFor : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredAssistant ∧ revealedCandidateVotedFor)

/-- E-2.3, s. 168. Prohibition on compelled disclosure. -/
def compelledVoteDisclosureProhibited (law : Applicability)
    (compelledToDiscloseCandidateVotedFor : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (compelledToDiscloseCandidateVotedFor)

/-- E-2.3, s. 169. Returning officer can remove publicity at promoted ticket or candidate expense on failure after request. -/
def partisanPublicityRemovalAuthority (law : Applicability)
    (onDeemedPollingPremises prohibitedPartisanPublicity promotedTicketOrCandidateFailedToRemoveAfterRequest : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (onDeemedPollingPremises ∧ prohibitedPartisanPublicity ∧ promotedTicketOrCandidateFailedToRemoveAfterRequest)

/-- E-2.3, s. 170. Election officers may not perform partisan work after oath. -/
def officerPartisanWorkBar (law : Applicability)
    (electionOfficer swornIn engagedInPartisanWork : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (electionOfficer ∧ swornIn ∧ engagedInPartisanWork)

end QuebecLaw.SchoolElections.Provisions181To270
