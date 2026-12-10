/-! Partial models for E-3.3 archive positions 491–580. -/

namespace QuebecLaw.ProvincialElections.Provisions491To580

/-- Section 290. Secrecy envelope and required outer information. -/
def mailBallotEnvelopeRequirementsMet (applies : Prop) (ballotInSealedUnidentifiedInnerEnvelope innerInsideSignedOuterEnvelope outerContainsNameAndLastQuebecDomicile : Prop) : Prop :=
  applies ∧ (ballotInSealedUnidentifiedInnerEnvelope ∧ innerInsideSignedOuterEnvelope ∧ outerContainsNameAndLastQuebecDomicile)

/-- Section 291. Mail ballot sent to Chief Electoral Officer. -/
def mailBallotRecipientCorrect (applies : Prop) (sentToChiefElectoralOfficer : Prop) : Prop :=
  applies ∧ (sentToChiefElectoralOfficer)

/-- Section 292. Reject unopened if signatures mismatch or elector struck off. -/
def mailEnvelopeMayBeRetainedUnopened (applies : Prop) (signatureMatchesAuthorizedSource electorStruckOff : Prop) : Prop :=
  applies ∧ (signatureMatchesAuthorizedSource ∧ ¬ electorStruckOff)

/-- Section 293. Only ballots received before close at the specified office may count. -/
def mailBallotCountTimingGate (applies : Prop) (receivedAtElectoralOfficerOffice strictlyBeforePollClosing : Prop) : Prop :=
  applies ∧ (receivedAtElectoralOfficerOffice ∧ strictlyBeforePollClosing)

/-- Section 294. Domicile presumed as at imprisonment. -/
def inmateDomicilePresumption (applies : Prop) (addressWasDomicileAtImprisonment : Prop) : Prop :=
  applies ∧ (addressWasDomicileAtImprisonment)

/-- Section 295. Facility registration required. -/
def inmateListVotingRequirementMet (applies : Prop) (registeredOnFacilityElectorList : Prop) : Prop :=
  applies ∧ (registeredOnFacilityElectorList)

/-- Section 296. Transmit confirmed list and original signatures at least sixteen days in advance. -/
def generalElectionFacilityListTimely (applies : Prop) (signedConfirmedEntriesAndListSent : Prop) (daysBeforePolling : Nat) : Prop :=
  applies ∧ (signedConfirmedEntriesAndListSent ∧ 16 ≤ daysBeforePolling)

/-- Section 297. Inmate notifies director in by-election. -/
def byElectionInmateIntentionTrigger (applies : Prop) (byElection electorInFacility notifiedDirectorIntendsToVote : Prop) : Prop :=
  applies ∧ (byElection ∧ electorInFacility ∧ notifiedDirectorIntendsToVote)

/-- Section 298. Prescribed form and adapted §§290–293. -/
def inmateBallotFormCompliant (applies : Prop) (scheduleIIIFormWithoutCounterfoilOrStub : Prop) : Prop :=
  applies ∧ (scheduleIIIFormWithoutCounterfoilOrStub)

/-- Section 299. Facilitation agreement with competent detention authorities. -/
def correctionalVotingAgreementPermitted (applies : Prop) (chiefElectoralOfficer withResponsibleAuthority facilitatesInmateVoting : Prop) : Prop :=
  applies ∧ (chiefElectoralOfficer ∧ withResponsibleAuthority ∧ facilitatesInmateVoting)

/-- Section 299.1. Adapted §§294–299 extend to temporary detention and covered youth custody. -/
def inmateVotingRulesExtend (applies : Prop) (elector temporaryDetention qualifyingYouthCustody : Prop) : Prop :=
  applies ∧ (elector ∧ (temporaryDetention ∨ qualifyingYouthCustody))

/-- Section 300. Set necessary advance stations at least 28 days in advance. -/
def advanceStationSetupTimely (applies : Prop) (requiredStationsSetInDivision : Prop) (daysBeforePolling : Nat) : Prop :=
  applies ∧ (requiredStationsSetInDivision ∧ 28 ≤ daysBeforePolling)

/-- Section 301. Advance poll time and place notice sent to addresses. -/
def advancePollingAddressNoticeCompliant (applies : Prop) (duringElectionPeriod sentToEachAddress includesTimeAndPlace : Prop) : Prop :=
  applies ∧ (duringElectionPeriod ∧ sentToEachAddress ∧ includesTimeAndPlace)

/-- Section 301.1. Adapted application of §§305, 307–317, 320–329, 331–332, 334 and 335.1–354. -/
def advancePollCrossReferenceApplies (applies : Prop) (listedProvision consistentWithAdvanceDivision : Prop) : Prop :=
  applies ∧ (listedProvision ∧ consistentWithAdvanceDivision)

/-- Section 301.2. Advance stations open 9:30 a.m.–8 p.m. -/
def ordinaryAdvanceStationDay (applies : Prop) (daysBeforePolling : Nat) : Prop :=
  applies ∧ (daysBeforePolling = 8 ∨ daysBeforePolling = 7)

/-- Section 301.3. First-day closing records and statutory custody. -/
def advanceFirstDayCloseRecordsCompliant (applies : Prop) (pollClerkMakesSection362Entries prescribedCustodyStepsCompleted : Prop) : Prop :=
  applies ∧ (pollClerkMakesSection362Entries ∧ prescribedCustodyStepsCompleted)

/-- Section 301.4. Second-day reopening prerequisites. -/
def advanceSecondDayOpeningCompliant (applies : Prop) (pollClerkAndAttendingRepresentativesPresent prescribedMaterialsRetrieved authorizedOfficial : Prop) : Prop :=
  applies ∧ (pollClerkAndAttendingRepresentativesPresent ∧ prescribedMaterialsRetrieved ∧ authorizedOfficial)

/-- Section 301.5. Daily list transmitted to candidates. -/
def dailyAdvanceVoterListSent (applies : Prop) (atEndOfEachDay returningOfficerSendsCandidatesList : Prop) : Prop :=
  applies ∧ (atEndOfEachDay ∧ returningOfficerSendsCandidatesList)

/-- Section 301.6. Station in each section 180 facility. -/
def facilityAdvanceStationRequired (applies : Prop) (section180Facility : Prop) : Prop :=
  applies ∧ (section180Facility)

/-- Section 301.7. Five facility poll days, local schedule and 2 p.m. -/
def facilityAdvancePollDay (applies : Prop) (daysBeforePolling : Nat) : Prop :=
  applies ∧ ([10, 9, 6, 5, 4].contains daysBeforePolling = true)

/-- Section 301.8. Fourteen-day facilities room and temporary resident routes. -/
def facilityRoomVoteEligible (applies : Prop) (facilityDomicile unableToMove registeredFacilitySubdivision requested : Prop) (daysBeforePolling : Nat) : Prop :=
  applies ∧ (facilityDomicile ∧ unableToMove ∧ registeredFacilitySubdivision ∧ requested ∧ 14 ≤ daysBeforePolling)

/-- Section 301.8. Fourteen-day facilities room and temporary resident routes. -/
def temporaryFacilityVotingRequestTimely (applies : Prop) (temporarilyLivingThere registeredDomicileSubdivision requested : Prop) (daysBeforePolling : Nat) : Prop :=
  applies ∧ (temporarilyLivingThere ∧ registeredDomicileSubdivision ∧ requested ∧ 14 ≤ daysBeforePolling)

/-- Section 301.9. Request list compiled and furnished. -/
def facilityRequestListSent (applies : Prop) (section3018Requests compiledList copySentToCandidates : Prop) : Prop :=
  applies ∧ (section3018Requests ∧ compiledList ∧ copySentToCandidates)

/-- Section 301.10. Returning officer appoints both station staff. -/
def facilityPollingStationStaffingCompliant (applies : Prop) (deputyAndClerk appointedByReturningOfficer : Prop) : Prop :=
  applies ∧ (deputyAndClerk ∧ appointedByReturningOfficer)

/-- Section 301.11. Both officials act as panel members under §§335.1–335.4 adapted. -/
def facilityStaffServeAsIdentityPanel (applies : Prop) (deputyReturningOfficer pollClerk : Prop) : Prop :=
  applies ∧ (deputyReturningOfficer ∨ pollClerk)

/-- Section 301.12. Temporary station pause for covered room visit. -/
def facilityRoomVisitMandatory (applies : Prop) (listedUnder3019 unableToMove appropriateTime : Prop) : Prop :=
  applies ∧ (listedUnder3019 ∧ unableToMove ∧ appropriateTime)

/-- Section 301.12. Temporary station pause for covered room visit. -/
def candidateRepresentativeRoomAdmissionBarred (applies : Prop) (candidateRepresentative electorRoomOrApartment : Prop) : Prop :=
  applies ∧ (candidateRepresentative ∧ electorRoomOrApartment)

/-- Section 301.13. Discretionary request-based visit notwithstanding prior filing requirement. -/
def facilityRoomVisitPermittedOnRequest (applies : Prop) (facilitySubdivisionElector unableToMove requested : Prop) : Prop :=
  applies ∧ (facilitySubdivisionElector ∧ unableToMove ∧ requested)

/-- Section 301.14. Operator facilitates access and cooperates with officials. -/
def facilityOperatorCooperationRequired (applies : Prop) (coveredResidentialFacility operatingPollingStation : Prop) : Prop :=
  applies ∧ (coveredResidentialFacility ∧ operatingPollingStation)

/-- Section 301.15. Covered facility categories, including no station requirement for specified facilities. -/
def mobileFacilitySubdivisionApplies (applies : Prop) (electorDomiciledOrLodged qualifyingFacility : Prop) : Prop :=
  applies ∧ (electorDomiciledOrLodged ∧ qualifyingFacility)

/-- Section 301.16. Mobile advance poll days and 2 p.m. -/
def mobileAdvancePollDay (applies : Prop) (daysBeforePolling : Nat) : Prop :=
  applies ∧ ([10, 9, 6, 5, 4].contains daysBeforePolling = true)

/-- Section 301.17. Fourteen-day request deadline and enrollment and mobility requirements. -/
def mobileFacilityVotingEligible (applies : Prop) (coveredElector requested registeredDomicileSubdivision unableToMove : Prop) (daysBeforePolling : Nat) : Prop :=
  applies ∧ (coveredElector ∧ requested ∧ registeredDomicileSubdivision ∧ unableToMove ∧ 14 ≤ daysBeforePolling)

/-- Section 301.18. Selected §§301.9–301.14 rules and cross-division §§269–280 applied with adaptations. -/
def mobileAdvancePollingCrossReference (applies : Prop) (mobileAdvanceStation listedFacilityRule : Prop) : Prop :=
  applies ∧ (mobileAdvanceStation ∧ listedFacilityRule)

/-- Section 301.18. Selected §§301.9–301.14 rules and cross-division §§269–280 applied with adaptations. -/
def mobileCrossDivisionVotingRule (applies : Prop) (mobileAdvanceStation domiciledOutsideDivision : Prop) : Prop :=
  applies ∧ (mobileAdvanceStation ∧ domiciledOutsideDivision)

/-- Section 301.19. Request, registration, health and oath requirements. -/
def domiciliaryVotingEligible (applies : Prop) (cannotMoveForHealth requested registeredDomicileSubdivision oathBeforeDeputy : Prop) (daysBeforePolling : Nat) : Prop :=
  applies ∧ (cannotMoveForHealth ∧ requested ∧ registeredDomicileSubdivision ∧ oathBeforeDeputy ∧ 14 ≤ daysBeforePolling)

/-- Section 301.20. Returning officer sets as many as necessary. -/
def domiciliaryStationsMustBeEstablished (applies : Prop) (neededDomiciliaryStations : Prop) : Prop :=
  applies ∧ (neededDomiciliaryStations)

/-- Section 301.21. Visits within section 263 period. -/
def domiciliaryVisitPermitted (applies : Prop) (electorOrCaregiverDomicile withinSection263Period : Prop) : Prop :=
  applies ∧ (electorOrCaregiverDomicile ∧ withinSection263Period)

/-- Section 301.22. Adapted §§301.9–301.11 and second paragraph of §301.12. -/
def domiciliaryFacilityRuleCrossReferenceApplies (applies : Prop) (domiciliaryPoll listedFacilityRule : Prop) : Prop :=
  applies ∧ (domiciliaryPoll ∧ listedFacilityRule)

/-- Section 301.23. Campus classification with listed Acts and directive designations. -/
def eligibleCampusInstitution (applies : Prop) (listedVocationalCentre listedPostSecondaryInstitution addedByChiefDirective : Prop) : Prop :=
  applies ∧ (listedVocationalCentre ∨ listedPostSecondaryInstitution ∨ addedByChiefDirective)

/-- Section 301.24. General-election campus stations unless seasonal decision. -/
def campusStationRequired (applies : Prop) (generalElection coveredCampus chiefSeasonalException : Prop) : Prop :=
  applies ∧ (generalElection ∧ coveredCampus ∧ ¬ chiefSeasonalException)

/-- Section 301.25. Eligible electors may vote at campus station. -/
def campusVotingPermitted (applies : Prop) (elector stationAtQualifyingCampus : Prop) : Prop :=
  applies ∧ (elector ∧ stationAtQualifyingCampus)

/-- Section 301.26. Special revisor board established for campus with station. -/
def campusSpecialRevisionBoardRequired (applies : Prop) (qualifyingCampus pollingStationEstablished : Prop) : Prop :=
  applies ∧ (qualifyingCampus ∧ pollingStationEstablished)

/-- Section 301.27. Ordinary campus days and hours, including 2 p.m. -/
def ordinaryCampusPollingDay (applies : Prop) (daysBeforePolling : Nat) : Prop :=
  applies ∧ ([10, 6, 5, 4].contains daysBeforePolling = true)

/-- Section 301.28. Different cross-division voting provisions apply. -/
def campusUsesCrossDivisionRules (applies : Prop) (campusPoll domiciledOutsideCampusDivision : Prop) : Prop :=
  applies ∧ (campusPoll ∧ domiciledOutsideCampusDivision)

/-- Section 302. Candidate notice deadline and shared station for fewer than fifty electors. -/
def pollLocationNoticeTimely (applies : Prop) (eachCandidateInformed : Prop) (daysBeforePolling : Nat) : Prop :=
  applies ∧ (eachCandidateInformed ∧ 12 ≤ daysBeforePolling)

/-- Section 302. Candidate notice deadline and shared station for fewer than fifty electors. -/
def smallSubdivisionSharedStationPermitted (applies : Prop) (nearestSubdivision : Prop) (electors : Nat) : Prop :=
  applies ∧ (nearestSubdivision ∧ electors < 50)

/-- Section 303. Grouped, convenient and accessible sites subject to specific exceptions. -/
def precinctStationSelectionCompliant (applies : Prop) (convenient grouped justifiedMultipleSites accessible accessibilityNotPossible authorizedByChief : Prop) : Prop :=
  applies ∧ (convenient ∧ (grouped ∨ justifiedMultipleSites) ∧ (accessible ∨ (accessibilityNotPossible ∧ authorizedByChief)))

/-- Section 305. Listed entities make premises available free; eligibility supplied. -/
def freePremisesProvisionRequired (applies : Prop) (listedEntity requestedForPollingStation : Prop) : Prop :=
  applies ∧ (listedEntity ∧ requestedForPollingStation)

/-- Section 306. Holiday for pupils in affected school. -/
def pollingDaySchoolHolidayRequired (applies : Prop) (schoolInElectoralDivisionWithElection : Prop) : Prop :=
  applies ∧ (schoolInElectoralDivisionWithElection)

/-- Section 307. Directives on arrangement and identification of polling places. -/
def pollingArrangementDirectivesAuthority (applies : Prop) (chiefElectoralOfficer directivesToReturningOfficer : Prop) : Prop :=
  applies ∧ (chiefElectoralOfficer ∧ directivesToReturningOfficer)

/-- Section 308. Returning officer appoints polling personnel. -/
def pollingStaffAppointmentAuthority (applies : Prop) (returningOfficer appointsCoveredPollingPersonnel : Prop) : Prop :=
  applies ∧ (returningOfficer ∧ appointsCoveredPollingPersonnel)

/-- Section 309. Information and order officer at each station location. -/
def infoOrderOfficerAppointmentRequired (applies : Prop) (placeHasPollingStation : Prop) : Prop :=
  applies ∧ (placeHasPollingStation)

/-- Section 312.1. Three-member panel including chair under ordinary route. -/
def ordinaryIdentityPanelCompositionMet (applies : Prop) (returningOfficerAppointed includesChair : Prop) (members : Nat) : Prop :=
  applies ∧ (returningOfficerAppointed ∧ includesChair ∧ members = 3)

/-- Section 313. Twelfth-day posting and transmission duty. -/
def pollingStaffListTransmissionCompliant (applies : Prop) (onTwelfthDayBeforePoll postedAtReturningOffice sentToEachCandidate : Prop) : Prop :=
  applies ∧ (onTwelfthDayBeforePoll ∧ postedAtReturningOffice ∧ sentToEachCandidate)

/-- Section 314. Duty to arrange station. -/
def deputyReturningOfficerArrangementDuty (applies : Prop) (deputyReturningOfficer assignedStation : Prop) : Prop :=
  applies ∧ (deputyReturningOfficer ∧ assignedStation)

/-- Section 315. Poll book entries. -/
def pollClerkRecordsRequired (applies : Prop) (pollClerk conductOfPollingParticulars : Prop) : Prop :=
  applies ∧ (pollClerk ∧ conductOfPollingParticulars)

/-- Section 316. Participation through attendance or proxy within authorized scope. -/
def candidateOrRepresentativeMayAttend (applies : Prop) (candidate orAuthorizedRepresentative pollingOperation : Prop) : Prop :=
  applies ∧ ((candidate ∨ orAuthorizedRepresentative) ∧ pollingOperation)

/-- Section 317. Authorized signature and presentation. -/
def representativeInstrumentCompliant (applies : Prop) (signedByCandidateOrMandatary presentedToAuthorizedOfficer : Prop) : Prop :=
  applies ∧ (signedByCandidateOrMandatary ∧ presentedToAuthorizedOfficer)

/-- Section 318. Designated polling-day collector. -/
def candidateMayDesignateListCollector (applies : Prop) (pollingDay personDesignatedForPollingLocation givenPowerOfAttorney : Prop) : Prop :=
  applies ∧ (pollingDay ∧ personDesignatedForPollingLocation ∧ givenPowerOfAttorney)

/-- Section 319. Separate poll runner authorization formality. -/
def pollRunnerInstrumentCompliant (applies : Prop) (signedByCandidateOrMandatary presentedToAuthorizedOfficer : Prop) : Prop :=
  applies ∧ (signedByCandidateOrMandatary ∧ presentedToAuthorizedOfficer)

/-- Section 320. Legal printing authority and standards. -/
def ballotPrintingMeetsLegalStandard (applies : Prop) (returningOfficerCausedPrinting scheduleIIIForm chiefDirectivesMet : Prop) : Prop :=
  applies ∧ (returningOfficerCausedPrinting ∧ scheduleIIIForm ∧ chiefDirectivesMet)

/-- Section 321. Identifies authorized paper providers. -/
def ballotPaperProvidedByAuthorizedOffice (applies : Prop) (byReturningOfficer byChiefElectoralOfficer : Prop) : Prop :=
  applies ∧ (byReturningOfficer ∨ byChiefElectoralOfficer)

/-- Section 322. Required compliance with Chief Electoral Officer directives. -/
def printingDirectiveComplianceRequired (applies : Prop) (printerOrPaperMaker : Prop) : Prop :=
  applies ∧ (printerOrPaperMaker)

/-- Section 323. Legal format finding supplied. -/
def ballotFormatComplianceGate (applies : Prop) (verifiedStatutoryFormatAndIdentification : Prop) : Prop :=
  applies ∧ (verifiedStatutoryFormatAndIdentification)

/-- Section 324. Candidate identification, order and party presentation. -/
def candidateOrderingAndIdentificationCompliant (applies : Prop) (clearIdentification matchesNominationSpelling orderedAlphabetically tieSortedByLotIfNeeded partyOrIndependentDetailsCompliant : Prop) : Prop :=
  applies ∧ (clearIdentification ∧ matchesNominationSpelling ∧ orderedAlphabetically ∧ tieSortedByLotIfNeeded ∧ partyOrIndependentDetailsCompliant)

/-- Section 325. Sufficiency and legal standards for official ballot boxes. -/
def officialBallotBoxSupplyCompliant (applies : Prop) (chiefElectoralOfficerCausedSupply sufficientByDivision verifiedStandards : Prop) : Prop :=
  applies ∧ (chiefElectoralOfficerCausedSupply ∧ sufficientByDivision ∧ verifiedStandards)

/-- Section 326. Custody from order until results notice. -/
def returningOfficerHasBallotBoxCustody (applies : Prop) (electionOrderIssued section380NoticePublished : Prop) : Prop :=
  applies ∧ (electionOrderIssued ∧ ¬ section380NoticePublished)

/-- Section 327. Materials delivered at least one hour in advance. -/
def deliveryToDeputyTimely (applies : Prop) (requiredMaterialsGiven : Prop) (minutesBeforeOpening : Nat) : Prop :=
  applies ∧ (requiredMaterialsGiven ∧ 60 ≤ minutesBeforeOpening)

/-- Section 328. Mandatory staff on site at least one hour before opening. -/
def stationOfficerAttendanceTimely (applies : Prop) (requiredOfficersPresent : Prop) (minutesBeforeOpening : Nat) : Prop :=
  applies ∧ (requiredOfficersPresent ∧ 60 ≤ minutesBeforeOpening)

/-- Section 329. Pre-poll examination and authorized participants. -/
def pollPreparationReviewCompliant (applies : Prop) (deputyReturningOfficer pollClerkPresent materialsAndDocumentsExaminedUnderDirectives : Prop) : Prop :=
  applies ∧ (deputyReturningOfficer ∧ pollClerkPresent ∧ materialsAndDocumentsExaminedUnderDirectives)

/-- Section 331. Poll place and officials identified under directive. -/
def pollIdentificationCompliant (applies : Prop) (placeAndOfficersIdentifiedAsDirected : Prop) : Prop :=
  applies ∧ (placeAndOfficersIdentifiedAsDirected)

/-- Section 332. Joint empty-box check at opening. -/
def openingVerificationCompliant (applies : Prop) (atOpening deputyAndClerkVerifiedBoxEmpty : Prop) : Prop :=
  applies ∧ (atOpening ∧ deputyAndClerkVerifiedBoxEmpty)

/-- Section 333. Ordinary polling hours from 9:30 a.m. -/
def ordinaryPollingHoursContain (applies : Prop) (localMinuteOfDay : Nat) : Prop :=
  applies ∧ (570 ≤ localMinuteOfDay ∧ localMinuteOfDay < 1200)

/-- Section 334. Accessibility of both officials during polling. -/
def electoralOfficialsAccessibleDuringPoll (applies : Prop) (pollingHours chiefAndReturningOfficerAccessibleToCandidatesAndMandataries : Prop) : Prop :=
  applies ∧ (pollingHours ∧ chiefAndReturningOfficerAccessibleToCandidatesAndMandataries)

/-- Section 335. Guarantees four consecutive hours during polling excluding meal time, without wage deduction or penalty. -/
def employeeVotingLeaveRequired (applies : Prop) (qualifiedEmployee : Prop) (consecutiveFreeHoursExcludingMeals : Nat) : Prop :=
  applies ∧ (qualifiedEmployee ∧ consecutiveFreeHoursExcludingMeals < 4)

/-- Section 335. Guarantees four consecutive hours during polling excluding meal time, without wage deduction or penalty. -/
def employeeVotingLeavePenaltyBarred (applies : Prop) (deductionOrPenaltyForVotingLeave : Prop) : Prop :=
  applies ∧ (deductionOrPenaltyForVotingLeave)

/-- Section 335.1. Official directs elector lacking prescribed ID to verification panel. -/
def identityPanelReferralRequired (applies : Prop) (electorIndicatesNoPrescribedDocument : Prop) : Prop :=
  applies ∧ (electorIndicatesNoPrescribedDocument)

/-- Section 335.2. Legal identity gates. -/
def panelIdentityRequirementsMet (applies : Prop) (declaration affidavit shownFaceOrAuthorizedHealthException qualifiedEvidenceOrCompanion : Prop) : Prop :=
  applies ∧ (declaration ∧ affidavit ∧ shownFaceOrAuthorizedHealthException ∧ qualifiedEvidenceOrCompanion)

/-- Section 335.3. Protects verification document information, with narrow anonymous type-only statistical exception. -/
def verificationDocumentRecordingBar (applies : Prop) (recordsDocumentInformation chiefRequestedAnonymousDocumentTypeOnly : Prop) : Prop :=
  applies ∧ (recordsDocumentInformation ∧ ¬ chiefRequestedAnonymousDocumentTypeOnly)

/-- Section 335.4. Panel chair certifies compliant identity. -/
def identityCertificateRequired (applies : Prop) (meetsSection3352 : Prop) : Prop :=
  applies ∧ (meetsSection3352)

/-- Section 336. One elector at a time per polling station. -/
def simultaneousElectorLimitMet (applies : Prop) (electorsAdmitted : Nat) : Prop :=
  applies ∧ (electorsAdmitted ≤ 1)

/-- Section 337. Ordinary identification gates. -/
def ordinaryElectorIdentificationMet (applies : Prop) (nameAndAddressDeclared requiredBirthDateIfAny faceShown prescribedIdentification : Prop) : Prop :=
  applies ∧ (nameAndAddressDeclared ∧ requiredBirthDateIfAny ∧ faceShown ∧ prescribedIdentification)

/-- Section 337.1. No recording of ordinary ID document contents, apart from anonymous document type for authorized statistics. -/
def ordinaryIDDocumentRecordingBar (applies : Prop) (recordsDocumentInformation chiefRequestedAnonymousDocumentTypeOnly : Prop) : Prop :=
  applies ∧ (recordsDocumentInformation ∧ ¬ chiefRequestedAnonymousDocumentTypeOnly)

end QuebecLaw.ProvincialElections.Provisions491To580
