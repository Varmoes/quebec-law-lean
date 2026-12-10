namespace QuebecLaw.HistoricalProvincialElections.Provisions001To068

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  eventDate : Nat
  historicalEditionVerified : Prop
  provisionApplicableAtEvent : String → Prop
  postReplacementSavingVerified : String → Prop

def Context.sectionApplies (c : Context) (provision : String) : Prop :=
  c.historicalEditionVerified ∧ c.provisionApplicableAtEvent provision ∧
    (c.eventDate < 19850313 ∨ c.postReplacementSavingVerified provision)

/-- Section 1. Selected incorporation of former political financing definitions. -/
def financingDefinitionsIncorporated (c : Context) (coveredTerm historicalFinancingActMeaning contraryContext : Prop) : Prop :=
  c.sectionApplies "1" ∧
    (coveredTerm ∧ historicalFinancingActMeaning ∧ ¬ contraryContext)

/-- Section 2. Age 18, citizenship, twelve-month Québec domicile and no legal disqualification. -/
def historicElectorQualification (c : Context) (age domicileMonths : Nat) (canadianCitizen legallyDisqualified : Prop) : Prop :=
  c.sectionApplies "2" ∧
    (18 ≤ age ∧ 12 ≤ domicileMonths ∧ canadianCitizen ∧ ¬ legallyDisqualified)

/-- Section 3. Director general lacks vote and covered officeholders may not do partisan work. -/
def directorGeneralVoteAndPartisanship (c : Context) (directorGeneral coveredOfficeholder votes partisanWork : Prop) : Prop :=
  c.sectionApplies "3" ∧
    ((directorGeneral → ¬ votes) ∧ (coveredOfficeholder → ¬ partisanWork))

/-- Section 4. Deemed domicile change after absence with government function exception. -/
def deemedDomicileChange (c : Context) (leftPrincipalEstablishmentMoreThanOneYear governmentFunctionOutsideQuebec : Prop) : Prop :=
  c.sectionApplies "4" ∧
    (leftPrincipalEstablishmentMoreThanOneYear ∧ ¬ governmentFunctionOutsideQuebec)

/-- Section 5. Detention does not change domicile. -/
def detentionPreservesDomicile (c : Context) (detained retainsDomicileDespiteDetention : Prop) : Prop :=
  c.sectionApplies "5" ∧
    (detained → retainsDomicileDespiteDetention)

/-- Section 6. Archived sex- and marital-status-specific domicile provision. -/
def historicalSeparatedWomanDomicile (c : Context) (womanSeparatedDeFacto appliesUnmarriedDomicileRule : Prop) : Prop :=
  c.sectionApplies "6" ∧
    (womanSeparatedDeFacto → appliesUnmarriedDomicileRule)

/-- Section 7. Ordinary voter list and writ-day domicile subdivision. -/
def ordinaryListAndPollingSubdivision (c : Context) (onElectoralList pollingStationOfDomicileOnWritDay : Prop) : Prop :=
  c.sectionApplies "7" ∧
    (onElectoralList ∧ pollingStationOfDomicileOnWritDay)

/-- Section 8. Choice between domicile and temporary residence voting subdivision. -/
def temporaryRelocationVotingSubdivision (c : Context) (temporaryWorkStudyOrHospitalization domicileSubdivision temporaryResidenceSubdivision : Prop) : Prop :=
  c.sectionApplies "8" ∧
    (temporaryWorkStudyOrHospitalization ∧ (domicileSubdivision ∨ temporaryResidenceSubdivision))

/-- Section 9. Electors may generally be elected to National Assembly. -/
def generalCandidateQualification (c : Context) (elector : Prop) : Prop :=
  c.sectionApplies "9" ∧
    (elector)

/-- Section 10. Selected statutory candidacy disqualifications. -/
def selectedCandidateDisqualifications (c : Context) (judge officialAgentDuringElection federalParliamentMember : Prop) : Prop :=
  c.sectionApplies "10" ∧
    (judge ∨ officialAgentDuringElection ∨ federalParliamentMember)

/-- Section 11. No simultaneous candidacy in more than one division. -/
def oneConcurrentCandidacy (c : Context) (concurrentDivisions : Nat) : Prop :=
  c.sectionApplies "11" ∧
    (concurrentDivisions ≤ 1)

/-- Section 12. Former director general or Commission member needs three months out of office. -/
def formerOfficialCandidacy (c : Context) (heldFormerOffice : Prop) (monthsBeforeElectionInstituted : Nat) : Prop :=
  c.sectionApplies "12" ∧
    (heldFormerOffice → 3 ≤ monthsBeforeElectionInstituted)

/-- Section 13. Government writ specifies date and divisions. -/
def governmentElectionWrit (c : Context) (governmentWritToDirectorGeneral specifiesDateAndDivisions : Prop) : Prop :=
  c.sectionApplies "13" ∧
    (governmentWritToDirectorGeneral ∧ specifiesDateAndDivisions)

/-- Section 14. One date for all divisions at general election. -/
def uniformGeneralElectionDate (c : Context) (generalElection sameDateAllDivisions : Prop) : Prop :=
  c.sectionApplies "14" ∧
    (generalElection → sameDateAllDivisions)

/-- Section 15. Writ for Assembly vacancy within six months. -/
def vacancyElectionWritDeadline (c : Context) (assemblySeatVacancy writIssued : Prop) (monthsAfterVacancy : Nat) : Prop :=
  c.sectionApplies "15" ∧
    (assemblySeatVacancy → writIssued ∧ monthsAfterVacancy ≤ 6)

/-- Section 16. Fifth Monday after writ or next day on holiday. -/
def ordinaryElectionDayAfterWrit (c : Context) (fifthMondayHoliday onFifthMonday onFollowingDay : Prop) : Prop :=
  c.sectionApplies "16" ∧
    ((¬ fifthMondayHoliday ∧ onFifthMonday) ∨ (fifthMondayHoliday ∧ onFollowingDay))

/-- Section 17. Accessible office and communication on receiving writ. -/
def officialReturningOfficerOffice (c : Context) (receivedWritCopy immediatelyEstablishedAccessibleDivisionOffice notifiedRequiredRecipients : Prop) : Prop :=
  c.sectionApplies "17" ∧
    (receivedWritCopy → immediatelyEstablishedAccessibleDivisionOffice ∧ notifiedRequiredRecipients)

/-- Section 18. Publication of election calendar in Schedule A form. -/
def publishElectionCalendar (c : Context) (published usesScheduleA : Prop) : Prop :=
  c.sectionApplies "18" ∧
    (published ∧ usesScheduleA)

/-- Section 19. Advance voting notice and manual by twenty-second day before vote. -/
def advancePollingNotice (c : Context) (sentToEveryDwelling advancePlaceDatesHoursNotified manualIncluded : Prop) (daysBeforePoll : Nat) : Prop :=
  c.sectionApplies "19" ∧
    (sentToEveryDwelling ∧ advancePlaceDatesHoursNotified ∧ manualIncluded ∧ 22 ≤ daysBeforePoll)

/-- Section 20. Polling reminder and ballot details by second day preceding vote. -/
def ordinaryPollReminder (c : Context) (sentToEveryDwelling pollingDetailsAndBallotParticulars : Prop) (daysBeforePoll : Nat) : Prop :=
  c.sectionApplies "20" ∧
    (sentToEveryDwelling ∧ pollingDetailsAndBallotParticulars ∧ 2 ≤ daysBeforePoll)

/-- Section 21. Nomination at office by 2 p.m. on sixteenth day before polling. -/
def nominationFilingDeadline (c : Context) (filedAtReturningOfficerOffice : Prop) (daysBeforePoll minuteOfDay : Nat) : Prop :=
  c.sectionApplies "21" ∧
    (filedAtReturningOfficerOffice ∧ (16 < daysBeforePoll ∨ (daysBeforePoll = 16 ∧ minuteOfDay ≤ 840)))

/-- Section 22. Candidate aspirant may designate mandatary. -/
def candidateMandatary (c : Context) (seeksCandidacy designatedPersonToActInName : Prop) : Prop :=
  c.sectionApplies "22" ∧
    (seeksCandidacy ∧ designatedPersonToActInName)

/-- Section 23. Prescribed signed form with required candidate details. -/
def nominationFormAndSignature (c : Context) (requiredForm signedByAspirant requiredDetails : Prop) : Prop :=
  c.sectionApplies "23" ∧
    (requiredForm ∧ signedByAspirant ∧ requiredDetails)

/-- Section 24. Ordinary name allowed when commonly used in good faith. -/
def ordinaryCandidateName (c : Context) (ordinarySurnameOrGivenName commonlyKnown goodFaith : Prop) : Prop :=
  c.sectionApplies "24" ∧
    (ordinarySurnameOrGivenName ∧ commonlyKnown ∧ goodFaith)

/-- Section 25. Identification and conditional party recognition with required attachments. -/
def requiredNominationAttachments (c : Context) (birthActOrPrescribedID partyLetterWhenApplicable allOtherRequiredAttachments : Prop) : Prop :=
  c.sectionApplies "25" ∧
    (birthActOrPrescribedID ∧ partyLetterWhenApplicable ∧ allOtherRequiredAttachments)

/-- Section 26. Sixty local elector signatures with addresses collected by authorized persons. -/
def nominationSignatureMinimum (c : Context) (qualifyingDivisionSignatures : Nat) (addressesIncluded candidateOrMandataryCollected : Prop) : Prop :=
  c.sectionApplies "26" ∧
    (60 ≤ qualifyingDivisionSignatures ∧ addressesIncluded ∧ candidateOrMandataryCollected)

/-- Section 27. Collector oath on identity, signing presence and district elector status. -/
def signatureCollectorOath (c : Context) (knowsSignatories signedInCollectorsPresence believesDivisionElectors swornDeclaration : Prop) : Prop :=
  c.sectionApplies "27" ∧
    (knowsSignatories ∧ signedInCollectorsPresence ∧ believesDivisionElectors ∧ swornDeclaration)

/-- Section 28. Form states penalties for ineligible or out-of-division supporters. -/
def nominationFormPenaltyNotice (c : Context) (requiredPenaltyWarningsOnForm : Prop) : Prop :=
  c.sectionApplies "28" ∧
    (requiredPenaltyWarningsOnForm)

/-- Section 29. Complete nomination received immediately and receipt proves nomination. -/
def nominationReceipt (c : Context) (complete requiredDocumentsAttached immediatelyReceived receiptIssued : Prop) : Prop :=
  c.sectionApplies "29" ∧
    (complete ∧ requiredDocumentsAttached → immediatelyReceived ∧ receiptIssued)

/-- Section 30. Elector examination and candidate copy routes. -/
def inspectOrCopyNomination (c : Context) (elector examinationAtOfficialOffice candidate requestingCopy : Prop) : Prop :=
  c.sectionApplies "30" ∧
    ((elector ∧ examinationAtOfficialOffice) ∨ (candidate ∧ requestingCopy))

/-- Section 31. Unpaid leave upon request for candidate or official agent. -/
def historicCandidateOrAgentLeave (c : Context) (requested employeeCandidateOrOfficialAgent leaveGrantedWithoutPay : Prop) : Prop :=
  c.sectionApplies "31" ∧
    (requested ∧ employeeCandidateOrOfficialAgent → leaveGrantedWithoutPay)

/-- Section 32. Sole candidate declared elected after filing closes. -/
def singleCandidateElection (c : Context) (periodClosed onlyOneNomination declaredAndDirectorGeneralNotifiedImmediately : Prop) : Prop :=
  c.sectionApplies "32" ∧
    (periodClosed ∧ onlyOneNomination → declaredAndDirectorGeneralNotifiedImmediately)

/-- Section 33. Returning officer prepares proclamation when nomination closes. -/
def proclamationAfterNomination (c : Context) (filingPeriodEnded returningOfficerDrewProclamation : Prop) : Prop :=
  c.sectionApplies "33" ∧
    (filingPeriodEnded → returningOfficerDrewProclamation)

/-- Section 34. Schedule B proclamation particulars. -/
def proclamationContents (c : Context) (scheduleBForm candidateNameAddressAndApplicableAffiliation agentAndMandataryNamedWhereApplicable : Prop) : Prop :=
  c.sectionApplies "34" ∧
    (scheduleBForm ∧ candidateNameAddressAndApplicableAffiliation ∧ agentAndMandataryNamedWhereApplicable)

/-- Section 35. Posting and transmission of proclamation. -/
def postAndSendProclamation (c : Context) (postedAtOfficialOffice eachCandidateOrMandataryInformed : Prop) : Prop :=
  c.sectionApplies "35" ∧
    (postedAtOfficialOffice ∧ eachCandidateOrMandataryInformed)

/-- Section 36. Withdrawal delivered and signed by candidate and two local electors. -/
def withdrawCandidacy (c : Context) (deliveredToReturningOfficer signedByCandidate : Prop) (qualifyingDivisionElectorSigners : Nat) : Prop :=
  c.sectionApplies "36" ∧
    (deliveredToReturningOfficer ∧ signedByCandidate ∧ 2 ≤ qualifyingDivisionElectorSigners)

/-- Section 37. Early withdrawal leads to ballot name omission. -/
def withdrawnNameOmittedFromBallot (c : Context) (withdrawalFiled : Prop) (daysAfterNominationPeriod : Nat) : Prop :=
  c.sectionApplies "37" ∧
    (withdrawalFiled ∧ daysAfterNominationPeriod ≤ 3)

/-- Section 38. Remaining sole candidate returned and director general immediately informed. -/
def onlyCandidateAfterWithdrawal (c : Context) (oneCandidateRemains declaredAndDirectorGeneralNotifiedImmediately : Prop) : Prop :=
  c.sectionApplies "38" ∧
    (oneCandidateRemains → declaredAndDirectorGeneralNotifiedImmediately)

/-- Section 39. Postponement on candidate death in prescribed window and revised dates. -/
def postponePollForCandidateDeath (c : Context) (deathWithinPrescribedWindow pollPostponed revisedFilingAndPollDatesSet : Prop) : Prop :=
  c.sectionApplies "39" ∧
    (deathWithinPrescribedWindow → pollPostponed ∧ revisedFilingAndPollDatesSet)

/-- Section 40. Station and subdivision assignment before twenty-eighth day preceding polling. -/
def establishAdvancePollStations (c : Context) (sufficientStationsEstablished subdivisionsAssigned : Prop) (daysBeforePoll : Nat) : Prop :=
  c.sectionApplies "40" ∧
    (sufficientStationsEstablished ∧ subdivisionsAssigned ∧ 28 < daysBeforePoll)

/-- Section 41. Ordinary polling rules apply to advance polling with modifications. -/
def advancePollingAdaptedProcedure (c : Context) (specificException appliesSections66Through114Adapted : Prop) : Prop :=
  c.sectionApplies "41" ∧
    (¬ specificException → appliesSections66Through114Adapted)

/-- Section 42. 2–10 p.m. Sunday and Monday of preceding week. -/
def advancePollingHours (c : Context) (sundayOrMondayOfPrecedingWeek : Prop) (minuteOfDay : Nat) : Prop :=
  c.sectionApplies "42" ∧
    (sundayOrMondayOfPrecedingWeek ∧ 840 ≤ minuteOfDay ∧ minuteOfDay ≤ 1320)

/-- Section 43. Listed eligible classes for advance vote. -/
def historicAdvanceVotingEligibility (c : Context) (electionOfficer qualifyingDisability detained expectedAbsenceOrInability : Prop) : Prop :=
  c.sectionApplies "43" ∧
    (electionOfficer ∨ qualifyingDisability ∨ detained ∨ expectedAbsenceOrInability)

/-- Section 44. Prescribed affidavit before ballot for absence or inability route. -/
def advanceAbsenceAffidavit (c : Context) (absenceOrInabilityRoute beforeBallot signedAffidavitWithRequiredParticulars : Prop) : Prop :=
  c.sectionApplies "44" ∧
    (absenceOrInabilityRoute → beforeBallot ∧ signedAffidavitWithRequiredParticulars)

/-- Section 45. Record name and address of admitted elector in poll book. -/
def advancePollBookEntry (c : Context) (electorAdmitted clerkEnteredNameAndAddress : Prop) : Prop :=
  c.sectionApplies "45" ∧
    (electorAdmitted → clerkEnteredNameAndAddress)

/-- Section 46. Closing entries and separate ballot envelopes. -/
def firstAdvanceDayCloseSafeguard (c : Context) (firstDayClosed clerkEnteredRequiredDetails deputySeparatedBallotEnvelopes : Prop) : Prop :=
  c.sectionApplies "46" ∧
    (firstDayClosed → clerkEnteredRequiredDetails ∧ deputySeparatedBallotEnvelopes)

/-- Section 47. Resumption in presence of clerk and agents present. -/
def secondAdvanceDayResumption (c : Context) (secondDayBegins deputyResumesPossession withClerkAndPresentAgents : Prop) : Prop :=
  c.sectionApplies "47" ∧
    (secondDayBegins → deputyResumesPossession ∧ withClerkAndPresentAgents)

/-- Section 48. Reconstruct advance voter list from poll book. -/
def replaceLostAdvanceVoteList (c : Context) (markedElectoralListLostOrSpoiled returningOfficerReconstructsFromPollBook : Prop) : Prop :=
  c.sectionApplies "48" ∧
    (markedElectoralListLostOrSpoiled → returningOfficerReconstructsFromPollBook)

/-- Section 49. Advance vote count from 8 p.m. with clerk and attending agents. -/
def countOrdinaryAdvanceVotes (c : Context) (pollingDay atOfficialReturningOfficerOffice deputyAssistedByClerk agentsAllowed : Prop) (minuteOfDay : Nat) : Prop :=
  c.sectionApplies "49" ∧
    (pollingDay ∧ atOfficialReturningOfficerOffice ∧ deputyAssistedByClerk ∧ agentsAllowed ∧ 1200 ≤ minuteOfDay)

/-- Section 50. Candidates promptly receive list of advance voters. -/
def advanceElectorListToCandidates (c : Context) (returningOfficerImmediatelySentListToCandidates : Prop) : Prop :=
  c.sectionApplies "50" ∧
    (returningOfficerImmediatelySentListToCandidates)

/-- Section 51. Detention advance voting and count in domicile division. -/
def detentionAdvanceVote (c : Context) (detained generalElection listedAtFacility votesAtFacility countInDomicileDivision : Prop) : Prop :=
  c.sectionApplies "51" ∧
    (detained ∧ generalElection ∧ listedAtFacility ∧ votesAtFacility ∧ countInDomicileDivision)

/-- Section 52. Warden list and inquiry about inmates' wish to vote. -/
def detentionElectorList (c : Context) (wardenPrepared listIncludesRequiredDetails electorsAskedIfTheyWishToVote : Prop) : Prop :=
  c.sectionApplies "52" ∧
    (wardenPrepared ∧ listIncludesRequiredDetails ∧ electorsAskedIfTheyWishToVote)

/-- Section 53. Establishment of detention polling stations with warden. -/
def detentionPollingStations (c : Context) (returningOfficerOfFacilityDivision cooperatesWithWarden sufficientStationsEstablished : Prop) : Prop :=
  c.sectionApplies "53" ∧
    (returningOfficerOfFacilityDivision ∧ cooperatesWithWarden ∧ sufficientStationsEstablished)

/-- Section 54. Authorized party may designate agent under cross-referenced rules. -/
def authorizedPartyDetentionAgent (c : Context) (authorizedParty agentDesignatedUnderSections78Through81 : Prop) : Prop :=
  c.sectionApplies "54" ∧
    (authorizedParty ∧ agentDesignatedUnderSections78Through81)

/-- Section 55. Ballots and facility list sent to relevant returning officer. -/
def deliverDetentionBallotsAndList (c : Context) (directorGeneralSends ballotsForInmatesDomicileDivisions facilityElectorList properReturningOfficer : Prop) : Prop :=
  c.sectionApplies "55" ∧
    (directorGeneralSends ∧ ballotsForInmatesDomicileDivisions ∧ facilityElectorList ∧ properReturningOfficer)

/-- Section 56. Sealed and initialled transfer of required materials to deputy. -/
def detentionPollingMaterialsTransfer (c : Context) (requiredMaterials remitToDeputyInSealedBox sealsInitialled : Prop) : Prop :=
  c.sectionApplies "56" ∧
    (requiredMaterials ∧ remitToDeputyInSealedBox ∧ sealsInitialled)

/-- Section 57. Detention advance poll on preceding Monday, 10 a.m. to 8 p.m.. -/
def detentionAdvancePollingHours (c : Context) (mondayOfWeekBeforePoll : Prop) (minuteOfDay : Nat) : Prop :=
  c.sectionApplies "57" ∧
    (mondayOfWeekBeforePoll ∧ 600 ≤ minuteOfDay ∧ minuteOfDay ≤ 1200)

/-- Section 58. Adapted closure and transfer of box and voter list. -/
def detentionPollClosure (c : Context) (stationClosed section47ProcedureFollowed boxAndListDeliveredToDirectorOrDesignee : Prop) : Prop :=
  c.sectionApplies "58" ∧
    (stationClosed → section47ProcedureFollowed ∧ boxAndListDeliveredToDirectorOrDesignee)

/-- Section 59. Director general designates counters as election officers. -/
def detentionVotesCountingStaff (c : Context) (designatedByDirectorGeneral forCountingVotes : Prop) : Prop :=
  c.sectionApplies "59" ∧
    (designatedByDirectorGeneral ∧ forCountingVotes)

/-- Section 60. Detention advance votes counted separately by station after 8 p.m. polling day. -/
def countDetentionAdvanceVotes (c : Context) (pollingDay separateCountPerStation authorizedPartyAgentsPresent : Prop) (minuteOfDay : Nat) : Prop :=
  c.sectionApplies "60" ∧
    (pollingDay ∧ separateCountPerStation ∧ authorizedPartyAgentsPresent ∧ 1200 ≤ minuteOfDay)

/-- Section 61. Separate electoral division statements and ballot materials. -/
def detentionCountDivisionStatements (c : Context) (countedByDivision prescribedStatementForEach materialsSeparatedAsRequired : Prop) : Prop :=
  c.sectionApplies "61" ∧
    (countedByDivision ∧ prescribedStatementForEach ∧ materialsSeparatedAsRequired)

/-- Section 62. Per-station statement with prescribed copies and box remittance. -/
def detentionCountStationStatement (c : Context) (prescribedStatementForStation copiesToPartiesAndDirectorGeneral boxDelivered : Prop) : Prop :=
  c.sectionApplies "62" ∧
    (prescribedStatementForStation ∧ copiesToPartiesAndDirectorGeneral ∧ boxDelivered)

/-- Section 63. Immediate communication and statement abstract to each concerned returning officer. -/
def notifyReturningOfficersOfDetentionCount (c : Context) (resultsCommunicatedImmediately relevantAbstractSent : Prop) : Prop :=
  c.sectionApplies "63" ∧
    (resultsCommunicatedImmediately ∧ relevantAbstractSent)

/-- Section 64. Agreements to facilitate detention voting with statutory facility wardens. -/
def agreementForDetentionVoting (c : Context) (directorGeneral considersAgreementExpedient wardenOfStatutoryFacility : Prop) : Prop :=
  c.sectionApplies "64" ∧
    (directorGeneral ∧ considersAgreementExpedient ∧ wardenOfStatutoryFacility)

/-- Section 65. Polling station for each subdivision and candidate information by twelfth day before polling. -/
def ordinaryPollingStationsAndNotice (c : Context) (stationForEachSubdivision eachCandidateInformed : Prop) (daysBeforePoll : Nat) : Prop :=
  c.sectionApplies "65" ∧
    (stationForEachSubdivision ∧ eachCandidateInformed ∧ 12 ≤ daysBeforePoll)

/-- Section 66. One public place per precinct with geographic or covered facility exceptions. -/
def precinctStationGrouping (c : Context) (groupedInOnePublicPlace returningOfficerAreaException directorGeneralFacilityException : Prop) : Prop :=
  c.sectionApplies "66" ∧
    (groupedInOnePublicPlace ∨ returningOfficerAreaException ∨ directorGeneralFacilityException)

/-- Section 67. Covered institutions make premises available without charge. -/
def providePublicPremisesForPoll (c : Context) (coveredMunicipalityBoardOrInstitution premisesMadeAvailableFree : Prop) : Prop :=
  c.sectionApplies "67" ∧
    (coveredMunicipalityBoardOrInstitution → premisesMadeAvailableFree)

/-- Section 68. Holiday for public education sites in electoral division and leave for student electors. -/
def educationalInstitutionPollHoliday (c : Context) (publicInstitutionInVotingDivision pollingDayHoliday studentElectorsGrantedLeave : Prop) : Prop :=
  c.sectionApplies "68" ∧
    ((publicInstitutionInVotingDivision → pollingDayHoliday) ∧ studentElectorsGrantedLeave)

end QuebecLaw.HistoricalProvincialElections.Provisions001To068
