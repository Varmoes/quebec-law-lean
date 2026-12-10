import QuebecLaw.ProvincialElections.Provisions001To080

namespace QuebecLaw.ProvincialElections.Provisions401To490

open QuebecLaw.ProvincialElections.Provisions001To080 (Context)

/-- Section 232. Elector may request removal of an ineligible entry from same division's outside-Québec list. -/
def requestOutsideQuebecListRemoval (c : Context) (requesterElector targetNotEntitled registeredOnOutsideListSameDivision : Prop) : Prop :=
  c.sectionApplies "232" ∧
    (requesterElector ∧ targetNotEntitled ∧ registeredOnOutsideListSameDivision)

/-- Section 233. Removal request forwarded to designated board for inquiries. -/
def outsideListRemovalReferral (c : Context) (removalRequestReceived forwardedToOutsideQuebecBoard relevantInquiriesMade : Prop) : Prop :=
  c.sectionApplies "233" ∧
    (removalRequestReceived → forwardedToOutsideQuebecBoard ∧ relevantInquiriesMade)

/-- Section 233.1. Attempt contact to allow observations before removal. -/
def outsideListPriorContact (c : Context) (beforeRemoval contactAttemptProvidedOpportunityToRespond : Prop) : Prop :=
  c.sectionApplies "233.1" ∧
    (beforeRemoval → contactAttemptProvidedOpportunityToRespond)

/-- Section 233.2. Change from outside list to proper domestic subdivision after entitlement finding. -/
def replaceOutsideRegistrationWithDomestic (c : Context) (revisorsDetermineEntitledInHomeSubdivision removedFromOutsideList enteredInHomeListAfterRemoval : Prop) : Prop :=
  c.sectionApplies "233.2" ∧
    (revisorsDetermineEntitledInHomeSubdivision → removedFromOutsideList ∧ enteredInHomeListAfterRemoval)

/-- Section 233.3. Written notice and Chief Electoral Officer transmission for removal. -/
def outsideListRemovalNotice (c : Context) (boardConcludesRemovalRequired personNotifiedInWriting decisionSentToChiefElectoralOfficer : Prop) : Prop :=
  c.sectionApplies "233.3" ∧
    (boardConcludesRemovalRequired → personNotifiedInWriting ∧ decisionSentToChiefElectoralOfficer)

/-- Section 233.4. Chief Electoral Officer removes domestic entry after newly acquired outside voting right. -/
def removeDomesticEntryAfterNewOutsideRight (c : Context) (outsideRightAcquiredSinceElectionOrder onDomesticSubdivisionList removedFromDomesticList : Prop) : Prop :=
  c.sectionApplies "233.4" ∧
    (outsideRightAcquiredSinceElectionOrder ∧ onDomesticSubdivisionList → removedFromDomesticList)

/-- Section 233.5. Application to board for elector wishing to return to ordinary domestic voting. -/
def requestDomesticPollFromOutsideList (c : Context) (hasOutsideVoteRight wishesToVoteInDomicileSubdivision14DaysBeforePoll registrationRequestToRevisors : Prop) : Prop :=
  c.sectionApplies "233.5" ∧
    (hasOutsideVoteRight ∧ wishesToVoteInDomicileSubdivision14DaysBeforePoll → registrationRequestToRevisors)

/-- Section 233.6. Revisors transmit abstract of outside voting list changes. -/
def returningOfficerOutsideListChanges (c : Context) (boardCompletedWork abstractSentToAllConcernedReturningOfficers : Prop) : Prop :=
  c.sectionApplies "233.6" ∧
    (boardCompletedWork → abstractSentToAllConcernedReturningOfficers)

/-- Section 233.7. Revised list and temporal scope forwarded for permanent register updating. -/
def outsideListPermanentUpdate (c : Context) (returningOfficerTransmittedRevisedList upcomingElectionEffectSpecifiedWhenApplicable : Prop) : Prop :=
  c.sectionApplies "233.7" ∧
    (returningOfficerTransmittedRevisedList ∧ upcomingElectionEffectSpecifiedWhenApplicable)

/-- Section 234. General qualification to be elected to National Assembly. -/
def generalCandidateQualification (c : Context) (elector : Prop) : Prop :=
  c.sectionApplies "234" ∧
    (elector)

/-- Section 235. Selected disqualifications from being elected. -/
def selectedCandidateDisqualifications (c : Context) (judgeOrChiefElectoralOfficerOrCommissionerOrReturningOfficer candidateOrPartyOfficialAgent : Prop) : Prop :=
  c.sectionApplies "235" ∧
    (judgeOrChiefElectoralOfficerOrCommissionerOrReturningOfficer ∨ candidateOrPartyOfficialAgent)

/-- Section 236. No simultaneous candidacy in multiple divisions. -/
def onlyOneDivisionCandidacy (c : Context) (simultaneousCandidacies : Nat) : Prop :=
  c.sectionApplies "236" ∧
    (simultaneousCandidacies ≤ 1)

/-- Section 237. Nomination close at 2 p.m. on day 18 or 16 before poll according to election route. -/
def nominationFilingWindow (c : Context) (fixedDateGeneralElection : Bool) (openedUnderApplicableRoute correctRecipient : Prop) (daysBeforePoll minuteOfDay : Nat) : Prop :=
  c.sectionApplies "237" ∧
    (openedUnderApplicableRoute ∧ correctRecipient ∧ (let cutoff := if fixedDateGeneralElection then 18 else 16; cutoff < daysBeforePoll ∨ (daysBeforePoll = cutoff ∧ minuteOfDay ≤ 840)))

/-- Section 237.1. Lapse of premature transmission or vacancy nomination superseded by general election. -/
def nominationPaperLapses (c : Context) (transmittedBeforeSection129_1Publication transmittedAfterMemberVacancy generalElectionOrderIssued : Prop) : Prop :=
  c.sectionApplies "237.1" ∧
    (transmittedBeforeSection129_1Publication ∨ (transmittedAfterMemberVacancy ∧ generalElectionOrderIssued))

/-- Section 238. Candidate may designate one or more mandataries. -/
def designationOfNominationMandataries (c : Context) (personSeekingCandidacy designatedAgent : Prop) : Prop :=
  c.sectionApplies "238" ∧
    (personSeekingCandidacy ∧ designatedAgent)

/-- Section 239. Nomination paper in prescribed form, signed with required particulars. -/
def prescribedNominationPaper (c : Context) (prescribedForm signedByCandidate requiredParticularsGiven : Prop) : Prop :=
  c.sectionApplies "239" ∧
    (prescribedForm ∧ signedByCandidate ∧ requiredParticularsGiven)

/-- Section 240. Candidate ordinary name use if commonly known and in good faith. -/
def ordinaryCandidateName (c : Context) (ordinaryGivenAndFamilyName commonlyKnownAsSuch goodFaith : Prop) : Prop :=
  c.sectionApplies "240" ∧
    (ordinaryGivenAndFamilyName ∧ commonlyKnownAsSuch ∧ goodFaith)

/-- Section 241. Selected required attachments to nomination. -/
def nominationAttachments (c : Context) (birthActOrPermittedIdentification applicablePartyRecognitionAttached otherApplicableAttachments : Prop) : Prop :=
  c.sectionApplies "241" ∧
    (birthActOrPermittedIdentification ∧ applicablePartyRecognitionAttached ∧ otherApplicableAttachments)

/-- Section 242. At least 100 qualifying division signatures with addresses collected by candidate or mandatary. -/
def minimumNominationSignatures (c : Context) (verifiedLocalElectorSignatures : Nat) (addressesIncluded collectedByCandidateOrMandatary : Prop) : Prop :=
  c.sectionApplies "242" ∧
    (100 ≤ verifiedLocalElectorSignatures ∧ addressesIncluded ∧ collectedByCandidateOrMandatary)

/-- Section 243. Each signature collector swears prescribed declaration before authorized officer. -/
def supportingSignatureCollectorOath (c : Context) (collectedSupportingSignatures swornToAuthorizedOfficer requiredDeclarationMade : Prop) : Prop :=
  c.sectionApplies "243" ∧
    (collectedSupportingSignatures → swornToAuthorizedOfficer ∧ requiredDeclarationMade)

/-- Section 244. Warnings for unlawful support printed on nomination form. -/
def nominationFormPenaltyWarnings (c : Context) (requiredWarningTextOnForm : Prop) : Prop :=
  c.sectionApplies "244" ∧
    (requiredWarningTextOnForm)

/-- Section 245. Verification of papers, attachments and electoral listings, followed by conformity notice and receipt. -/
def nominationVerification (c : Context) (properOfficer verifiedApparentCompliance verifiedAttachmentsAndVoterList issuedConformityNoticeAndReceipt : Prop) : Prop :=
  c.sectionApplies "245" ∧
    (properOfficer ∧ verifiedApparentCompliance ∧ verifiedAttachmentsAndVoterList ∧ issuedConformityNoticeAndReceipt)

/-- Section 245.1. New nomination paper when recognition or affiliation changes. -/
def newNominationForAffiliationChange (c : Context) (partyRecognitionCeases changesAuthorizedParty independentBecomesPartyCandidate newPaperFiled : Prop) : Prop :=
  c.sectionApplies "245.1" ∧
    ((partyRecognitionCeases ∨ changesAuthorizedParty ∨ independentBecomesPartyCandidate) → newPaperFiled)

/-- Section 246. Selected gates to discretionary inspection of nomination paper. -/
def nominationInspection (c : Context) (duringElectionPeriod requesterElector requestAtReturningOfficerOffice : Prop) : Prop :=
  c.sectionApplies "246" ∧
    (duringElectionPeriod ∧ requesterElector ∧ requestAtReturningOfficerOffice)

/-- Section 247. Declaration of single candidate at close and immediate notification. -/
def declareOnlyCandidateElected (c : Context) (nominationPeriodClosed oneNomination declaredElectedAndChiefOfficerImmediatelyNotified : Prop) : Prop :=
  c.sectionApplies "247" ∧
    (nominationPeriodClosed ∧ oneNomination → declaredElectedAndChiefOfficerImmediatelyNotified)

/-- Section 248. Unpaid leave for candidate or intending candidate after order upon written request. -/
def candidateUnpaidLeave (c : Context) (writtenRequest candidateOrIntendsToBeCandidate requestedFromElectionOrder unpaidLeaveGranted : Prop) : Prop :=
  c.sectionApplies "248" ∧
    (writtenRequest ∧ candidateOrIntendsToBeCandidate ∧ requestedFromElectionOrder → unpaidLeaveGranted)

/-- Section 249. Unpaid official-agent or deputy leave with separate initiating events. -/
def officialAgentUnpaidLeave (c : Context) (writtenRequest candidateAgentOrDeputy requestAfterNominationReceipt partyAgentOrDeputy requestFromElectionOrder leaveGranted : Prop) : Prop :=
  c.sectionApplies "249" ∧
    (writtenRequest ∧ ((candidateAgentOrDeputy ∧ requestAfterNominationReceipt) ∨ (partyAgentOrDeputy ∧ requestFromElectionOrder)) → leaveGranted)

/-- Section 250. Part-time requested leave specifies days and hours. -/
def partTimeElectoralLeave (c : Context) (partTimeLeave daysAndHoursSpecified : Prop) : Prop :=
  c.sectionApplies "250" ∧
    (partTimeLeave → daysAndHoursSpecified)

/-- Section 251. Employment benefits continue during covered leave except pay. -/
def electoralLeaveBenefits (c : Context) (coveredElectoralLeave benefitsExceptRemunerationContinued : Prop) : Prop :=
  c.sectionApplies "251" ∧
    (coveredElectoralLeave → benefitsExceptRemunerationContinued)

/-- Section 252. Optional continuation of plans if requested and premiums fully paid. -/
def contributePlansDuringElectoralLeave (c : Context) (writtenRequestAtStart paidAllPremiumsIncludingEmployerShare : Prop) : Prop :=
  c.sectionApplies "252" ∧
    (writtenRequestAtStart ∧ paidAllPremiumsIncludingEmployerShare)

/-- Section 253. Reinstatement on prior or more favorable applicable employment terms. -/
def reinstateAfterElectoralLeave (c : Context) (leaveExpired reinstatedOnRequiredOrMoreFavourableConditions : Prop) : Prop :=
  c.sectionApplies "253" ∧
    (leaveExpired → reinstatedOnRequiredOrMoreFavourableConditions)

/-- Section 254. Prohibits adverse employment treatment based on electoral leave. -/
def noElectoralLeaveAdverseTreatment (c : Context) (adverseAction becauseOfElectoralLeave : Prop) : Prop :=
  c.sectionApplies "254" ∧
    (¬ (adverseAction ∧ becauseOfElectoralLeave))

/-- Section 255. Employee may complain to Administrative Labour Tribunal. -/
def electoralLeaveComplaint (c : Context) (employeeBelievesDivisionContravention : Prop) : Prop :=
  c.sectionApplies "255" ∧
    (employeeBelievesDivisionContravention)

/-- Section 256. Withdrawal declaration signed by candidate and required local electors. -/
def candidateWithdrawalDeclaration (c : Context) (signedByCandidate filedWithProperOfficer authorizedPartyCandidate timelyPriorWrittenNoticeProven : Prop)
    (districtElectorSigners : Nat) : Prop :=
  c.sectionApplies "256" ∧
    (signedByCandidate ∧ filedWithProperOfficer ∧ 2 ≤ districtElectorSigners ∧
      (authorizedPartyCandidate → timelyPriorWrittenNoticeProven))

/-- Section 257. Omission from ballot after declaration within three days. -/
def withdrawnCandidateBallotOmission (c : Context) (declarationFiledWithReturningOfficer : Prop) (daysAfterNominationPeriod : Nat) : Prop :=
  c.sectionApplies "257" ∧
    (declarationFiledWithReturningOfficer ∧ daysAfterNominationPeriod ≤ 3)

/-- Section 258. Single remaining candidate declared elected after post-notice withdrawal. -/
def singleCandidateAfterWithdrawal (c : Context) (withdrawalAfterPollNotice oneCandidateRemains declaredAndNotifiedImmediately : Prop) : Prop :=
  c.sectionApplies "258" ∧
    (withdrawalAfterPollNotice ∧ oneCandidateRemains → declaredAndNotifiedImmediately)

/-- Section 259. Postponement upon authorized-party candidate death unless timely party exception. -/
def authorizedPartyCandidateDeathPostponement (c : Context) (partyCandidateDiedWithinPrescribedWindow partyLeaderTimelyWrittenException : Prop) : Prop :=
  c.sectionApplies "259" ∧
    (partyCandidateDiedWithinPrescribedWindow ∧ ¬ partyLeaderTimelyWrittenException)

/-- Section 259.1. Election Act controls restrictions on posters and billboards during election period. -/
def electionPosterExclusiveRule (c : Context) (duringElectionPeriod restrictionUnderElectionAct : Prop) : Prop :=
  c.sectionApplies "259.1" ∧
    (duringElectionPeriod → restrictionUnderElectionAct)

/-- Section 259.2. Permitted public nonbuilding property and special utility-pole poster route. -/
def electionDisplayPropertyScope (c : Context) (eligiblePublicNonbuildingProperty posterOnPublicUtilityPole : Prop) : Prop :=
  c.sectionApplies "259.2" ∧
    (eligiblePublicNonbuildingProperty ∨ posterOnPublicUtilityPole)

/-- Section 259.3. Traffic, signs and public safety protections. -/
def publicSafetyOfDisplays (c : Context) (doesNotHinderTraffic doesNotInterfereWithRoadSigns doesNotCompromiseSafetyOrSecurity : Prop) : Prop :=
  c.sectionApplies "259.3" ∧
    (doesNotHinderTraffic ∧ doesNotInterfereWithRoadSigns ∧ doesNotCompromiseSafetyOrSecurity)

/-- Section 259.4. No election displays on designated heritage locations. -/
def heritageDisplayProhibition (c : Context) (classifiedHeritageImmovable classifiedSite designatedNationalHeritageArea : Prop) : Prop :=
  c.sectionApplies "259.4" ∧
    (classifiedHeritageImmovable ∨ classifiedSite ∨ designatedNationalHeritageArea)

/-- Section 259.5. Prohibited objects and dedicated-space exception for bench or shelter. -/
def electionDisplayLocationProhibition (c : Context) (listedProhibitedObject publicBenchOrBusShelter dedicatedSpace : Prop) : Prop :=
  c.sectionApplies "259.5" ∧
    (listedProhibitedObject ∨ (publicBenchOrBusShelter ∧ ¬ dedicatedSpace))

/-- Section 259.6. Quality, maintenance and removability obligations. -/
def electionDisplayMaintenance (c : Context) (goodQuality safeAndMaintained easilyRemoved : Prop) : Prop :=
  c.sectionApplies "259.6" ∧
    (goodQuality ∧ safeAndMaintained ∧ easilyRemoved)

/-- Section 259.7. Utility-pole poster five-metre height ceiling. -/
def utilityPolePosterHeight (c : Context) (highestPointCentimetres : Nat) : Prop :=
  c.sectionApplies "259.7" ∧
    (highestPointCentimetres ≤ 500)

/-- Section 259.8. Remove election displays within fifteen days after polling. -/
def displayRemovalDeadline (c : Context) (removed : Prop) (daysAfterPollingDay : Nat) : Prop :=
  c.sectionApplies "259.8" ∧
    (removed ∧ daysAfterPollingDay ≤ 15)

/-- Section 259.9. Compliance duty attaches to party, candidate or private intervenor. -/
def electionDisplayComplianceDuty (c : Context) (partyCandidateOrPrivateIntervenor ensuresCompliance : Prop) : Prop :=
  c.sectionApplies "259.9" ∧
    (partyCandidateOrPrivateIntervenor → ensuresCompliance)

/-- Section 260. Public notice required for a contested poll after nomination closes. -/
def publicNoticeOfContestedPoll (c : Context) (filingPeriodEnded multipleNominationPapers publicNoticeMadeAvailable : Prop) : Prop :=
  c.sectionApplies "260" ∧
    (filingPeriodEnded ∧ multipleNominationPapers → publicNoticeMadeAvailable)

/-- Section 261. Local posting and copy to each candidate or mandatary. -/
def postAndTransmitPollNotice (c : Context) (postedAtReturningOfficerOffice copyToEachCandidateOrMandatary : Prop) : Prop :=
  c.sectionApplies "261" ∧
    (postedAtReturningOfficerOffice ∧ copyToEachCandidateOrMandatary)

/-- Section 262. Polling-day vote or statutory alternative mode. -/
def ordinaryOrAlternativeVoting (c : Context) (pollingDayVote permittedAlternativeVote : Prop) : Prop :=
  c.sectionApplies "262" ∧
    (pollingDayVote ∨ permittedAlternativeVote)

/-- Section 263. In-division returning officer office voting on days 10, 9, 6, 5 and 4 before poll. -/
def inDivisionOfficeVotingDay (c : Context) (officeInDomicileDivision : Prop) (daysBeforePoll : Nat) : Prop :=
  c.sectionApplies "263" ∧
    (officeInDomicileDivision ∧ (daysBeforePoll = 10 ∨ daysBeforePoll = 9 ∨ daysBeforePoll = 6 ∨ daysBeforePoll = 5 ∨ daysBeforePoll = 4))

/-- Section 264. Adapted cross-references for voting in domicile division. -/
def inDivisionAdaptedVotingProvisions (c : Context) (usesListedProvisionsWithNecessaryModifications noSpecificOverride : Prop) : Prop :=
  c.sectionApplies "264" ∧
    (usesListedProvisionsWithNecessaryModifications ∧ noSpecificOverride)

/-- Section 265. Special revisors constitute identity panel and chair carries over. -/
def identityVerificationPanel (c : Context) (specialRevisorsArePanel specialRevisorsChairIsPanelChair : Prop) : Prop :=
  c.sectionApplies "265" ∧
    (specialRevisorsArePanel ∧ specialRevisorsChairIsPanelChair)

/-- Section 266. Ballot issuance after admission with required initials and separation. -/
def officeBallotIssued (c : Context) (admittedToVote ballotGivenInitialledAndDetached : Prop) : Prop :=
  c.sectionApplies "266" ∧
    (admittedToVote → ballotGivenInitialledAndDetached)

/-- Section 267. Secure storage and sealing at close of each office voting day. -/
def officeVotingMaterialsSafeguard (c : Context) (endOfVotingDay boxAndEnvelopesSealed safelyStored : Prop) : Prop :=
  c.sectionApplies "267" ∧
    (endOfVotingDay → boxAndEnvelopesSealed ∧ safelyStored)

/-- Section 268. Votes counted in electoral district. -/
def inDivisionVoteCountLocation (c : Context) (votesCountedInElectoralDistrict : Prop) : Prop :=
  c.sectionApplies "268" ∧
    (votesCountedInElectoralDistrict)

/-- Section 269. Returning officer office route outside domicile division. -/
def returningOfficeVoteOutsideDivision (c : Context) (officeOutsideDomicileDivision isReturningOfficerMainOrBranch : Prop) : Prop :=
  c.sectionApplies "269" ∧
    (officeOutsideDomicileDivision ∧ isReturningOfficerMainOrBranch)

/-- Section 270. Adapted statutory provisions for out-of-division voting. -/
def outOfDivisionAdaptedVotingProvisions (c : Context) (usesListedProvisionsWithNecessaryModifications noSpecificOverride : Prop) : Prop :=
  c.sectionApplies "270" ∧
    (usesListedProvisionsWithNecessaryModifications ∧ noSpecificOverride)

/-- Section 272. Correct domicile registration on finding missing or wrong entry. -/
def outOfDivisionVoterRegistration (c : Context) (notRegistered registeredInIncorrectSubdivision revisorsRegisterInDomicileSubdivision : Prop) : Prop :=
  c.sectionApplies "272" ∧
    ((notRegistered ∨ registeredInIncorrectSubdivision) → revisorsRegisterInDomicileSubdivision)

/-- Section 274. Out-of-division voting on specified five days before poll. -/
def outOfDivisionOfficeVotingDay (c : Context) (daysBeforePoll : Nat) : Prop :=
  c.sectionApplies "274" ∧
    (daysBeforePoll = 10 ∨ daysBeforePoll = 9 ∨ daysBeforePoll = 6 ∨ daysBeforePoll = 5 ∨ daysBeforePoll = 4)

/-- Section 275. Specified ballot and domicile-division candidates and parties supplied. -/
def outOfDivisionBallotMaterials (c : Context) (registeredForOutOfDivisionVote scheduleIVBallot candidateAndPartyListProvided : Prop) : Prop :=
  c.sectionApplies "275" ∧
    (registeredForOutOfDivisionVote → scheduleIVBallot ∧ candidateAndPartyListProvided)

/-- Section 276. Written candidate given name and surname for out-of-division voting. -/
def outOfDivisionMarking (c : Context) (givenAndFamilyNameOfChosenCandidateWritten : Prop) : Prop :=
  c.sectionApplies "276" ∧
    (givenAndFamilyNameOfChosenCandidateWritten)

/-- Section 277. Use of unidentified envelope, sealing and depositing ballot. -/
def outOfDivisionBallotSealing (c : Context) (ballotPlacedInUnidentifiedEnvelope sealed depositedInDesignatedBox : Prop) : Prop :=
  c.sectionApplies "277" ∧
    (ballotPlacedInUnidentifiedEnvelope ∧ sealed ∧ depositedInDesignatedBox)

/-- Section 279. Sealing and secure storage at close of voting day. -/
def secureOutOfDivisionMaterials (c : Context) (endOfVotingDay boxesAndEnvelopesSealed materialsSafelyStored : Prop) : Prop :=
  c.sectionApplies "279" ∧
    (endOfVotingDay → boxesAndEnvelopesSealed ∧ materialsSafelyStored)

/-- Section 280. Returning officer sends boxes after out-of-division voting period. -/
def forwardOutOfDivisionBallotBoxes (c : Context) (periodForOutOfDivisionVoteEnded boxesSentAsChiefOfficerDetermined : Prop) : Prop :=
  c.sectionApplies "280" ∧
    (periodForOutOfDivisionVoteEnded → boxesSentAsChiefOfficerDetermined)

/-- Section 280.1. Special election officer voting route at office in work division. -/
def electionOfficerOfficeVoting (c : Context) (electionOfficer wishesToVote officeInDivisionWorkingOnPollingDay : Prop) : Prop :=
  c.sectionApplies "280.1" ∧
    (electionOfficer ∧ wishesToVote ∧ officeInDivisionWorkingOnPollingDay)

/-- Section 281. Registered outside elector deemed domiciled at Québec address. -/
def outsideQuebecDeemedDomicile (c : Context) (registeredToVoteOutsideQuebec addressOfQuebecDomicile : Prop) : Prop :=
  c.sectionApplies "281" ∧
    (registeredToVoteOutsideQuebec ∧ addressOfQuebecDomicile)

/-- Section 282. Outside voting after twelve-month domicile and temporary departure, with five-year limit and exemptions. -/
def outsideQuebecVotingDuration (c : Context) (temporaryDeparture withinFiveYears exemptFromFiveYearLimit : Prop) (priorQuebecDomicileMonths : Nat) : Prop :=
  c.sectionApplies "282" ∧
    (temporaryDeparture ∧ 12 ≤ priorQuebecDomicileMonths ∧ (withinFiveYears ∨ exemptFromFiveYearLimit))

/-- Section 283. Signed request with prescribed identification, domicile, departure and return information. -/
def requestOutsideQuebecRegistration (c : Context) (signed requiredIdentityAndAddress requiredDates otherRequiredParticulars : Prop) : Prop :=
  c.sectionApplies "283" ∧
    (signed ∧ requiredIdentityAndAddress ∧ requiredDates ∧ otherRequiredParticulars)

/-- Section 284. Entry of authorization information in permanent electors list. -/
def recordOutsideQuebecVotingAuthority (c : Context) (registeredOutsideQuebec appropriateInformationInPermanentList : Prop) : Prop :=
  c.sectionApplies "284" ∧
    (registeredOutsideQuebec → appropriateInformationInPermanentList)

/-- Section 285. Elector notifies chief officer after return. -/
def notifyReturnToQuebec (c : Context) (outsideElectorReturned chiefElectoralOfficerNotified : Prop) : Prop :=
  c.sectionApplies "285" ∧
    (outsideElectorReturned → chiefElectoralOfficerNotified)

/-- Section 286. Removal of outside-vote information on notified return or expiration absent section 282 exception. -/
def removeOutsideQuebecEntitlementEntry (c : Context) (returnedAndNotified beyondFiveYears statutoryException removeOutsideVoteInformation : Prop) : Prop :=
  c.sectionApplies "286" ∧
    ((returnedAndNotified ∨ (beyondFiveYears ∧ ¬ statutoryException)) → removeOutsideVoteInformation)

/-- Section 287. Required materials sent to timely qualifying outside voting applicants. -/
def sendOutsideQuebecVotingMaterial (c : Context) (compliantRegistrationRequest receivedByNineteenthDayBeforePoll materialsSent : Prop) : Prop :=
  c.sectionApplies "287" ∧
    (compliantRegistrationRequest ∧ receivedByNineteenthDayBeforePoll → materialsSent)

/-- Section 288. Candidate list sent by fourteenth day before polling. -/
def sendOutsideQuebecCandidateList (c : Context) (byFourteenthDayBeforePoll sentListToElectorsAndDesignatedPlaces : Prop) : Prop :=
  c.sectionApplies "288" ∧
    (byFourteenthDayBeforePoll ∧ sentListToElectorsAndDesignatedPlaces)

/-- Section 288.1. Exceptional domestic delivery of outside voting materials and information. -/
def exceptionalDomesticDeliveryOfOutsideMaterials (c : Context) (exceptionalDelivery applies287And288 chiefOfficerDeterminedMeans : Prop) : Prop :=
  c.sectionApplies "288.1" ∧
    (exceptionalDelivery ∧ applies287And288 ∧ chiefOfficerDeterminedMeans)

/-- Section 289. Written candidate given name and surname for outside-Québec voting. -/
def outsideQuebecMarking (c : Context) (givenAndFamilyNameOfChosenCandidateWritten : Prop) : Prop :=
  c.sectionApplies "289" ∧
    (givenAndFamilyNameOfChosenCandidateWritten)

end QuebecLaw.ProvincialElections.Provisions401To490
