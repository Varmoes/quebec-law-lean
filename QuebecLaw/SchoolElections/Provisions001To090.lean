namespace QuebecLaw.SchoolElections

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 1. Statutory scope for English-language elections and French-language list updating. -/
def centreActScope (c : Context) (englishCentre parentOrCommunityElection frenchCentre permanentListUpdate : Prop) : Prop :=
  c.sectionApplies "1" ∧
    ((englishCentre ∧ parentOrCommunityElection) ∨ (frenchCentre ∧ permanentListUpdate))

/-- Section 1.1. Preservation of Charter language-of-instruction provisions. -/
def preserveLanguageOfInstructionLaw (c : Context) (wouldAmendCharterInstructionRules : Prop) : Prop :=
  c.sectionApplies "1.1" ∧
    (¬ wouldAmendCharterInstructionRules)

/-- Section 2. Ordinary three-year, first-Sunday-in-June schedule. -/
def ordinaryElectionSchedule (c : Context) (triennial firstSundayOfJune : Prop) : Prop :=
  c.sectionApplies "2" ∧
    (triennial ∧ firstSundayOfJune)

/-- Section 4. Government appointment of qualified representatives when election not held as scheduled. -/
def defaultAppointment (c : Context) (electionNotHeldOnPrescribedDate qualifiedCandidate governmentAppoints : Prop) : Prop :=
  c.sectionApplies "4" ∧
    (electionNotHeldOnPrescribedDate ∧ qualifiedCandidate ∧ governmentAppoints)

/-- Section 4.1. Division electorate for parent seats and entire centre for community seats. -/
def electoralConstituency (c : Context) (parentSeat communitySeat divisionElector electorateAcrossCentre : Prop) : Prop :=
  c.sectionApplies "4.1" ∧
    ((parentSeat ∧ divisionElector) ∨ (communitySeat ∧ electorateAcrossCentre))

/-- Section 5. Division of English-language centre territory for parent seats. -/
def parentSeatTerritoryDivision (c : Context) (englishCentre territoryDividedForParentSeats : Prop) : Prop :=
  c.sectionApplies "5" ∧
    (englishCentre → territoryDividedForParentSeats)

/-- Section 6. Eight-to-twelve divisions by verified electorate count. -/
def ordinaryDivisionCount (c : Context) (electors divisions : Nat) : Prop :=
  c.sectionApplies "6" ∧
    (divisions = (if electors < 30000 then 8 else if electors < 70000 then 9 else if electors < 150000 then 10 else if electors < 250000 then 11 else 12))

/-- Section 7. Minister may authorize one to five additional divisions on request. -/
def extraDivisionAuthority (c : Context) (additionalDivisions : Nat) (requested ministerAuthorized : Prop) : Prop :=
  c.sectionApplies "7" ∧
    (requested ∧ ministerAuthorized ∧ 1 ≤ additionalDivisions ∧ additionalDivisions ≤ 5)

/-- Section 7.1. Natural communities and socioeconomic homogeneity in delimitation. -/
def divisionDelimitationCriteria (c : Context) (respectsNaturalCommunitiesAsFarAsPossible maximizesSocioeconomicHomogeneity : Prop) : Prop :=
  c.sectionApplies "7.1" ∧
    (respectsNaturalCommunitiesAsFarAsPossible ∧ maximizesSocioeconomicHomogeneity)

/-- Section 7.2. Inclusive twenty-five percent deviation limit using exact cross-multiplication. -/
def ordinaryDivisionNumericalBalance (c : Context) (total divisions divisionElectors : Nat) : Prop :=
  c.sectionApplies "7.2" ∧
    (0 < divisions ∧ 3 * total ≤ 4 * divisions * divisionElectors ∧ 4 * divisions * divisionElectors ≤ 5 * total)

/-- Section 7.3. Data transmission by prescribed September 30 deadline. -/
def chiefElectoralOfficerDataTransmission (c : Context) (dataTransmitted bySeptember30SecondYearBeforeElection : Prop) : Prop :=
  c.sectionApplies "7.3" ∧
    (dataTransmitted ∧ bySeptember30SecondYearBeforeElection)

/-- Section 7.4. Director general prepares electoral count document with address-level data. -/
def electorCountDocument (c : Context) (preparedByDirectorGeneral electoralCountShown requiredAddressData : Prop) : Prop :=
  c.sectionApplies "7.4" ∧
    (preparedByDirectorGeneral ∧ electoralCountShown ∧ requiredAddressData)

/-- Section 7.5. Board proposal adoption within specified electoral-cycle window. -/
def divisionProposalAdoptionWindow (c : Context) (boardAdopted afterPrescribedSeptember30 byPrescribedFebruary1 : Prop) : Prop :=
  c.sectionApplies "7.5" ∧
    (boardAdopted ∧ afterPrescribedSeptember30 ∧ byPrescribedFebruary1)

/-- Section 7.6. Required boundary standards, thoroughfares and elector counts. -/
def divisionProposalDescription (c : Context) (boundariesMeetCommissionStandards thoroughfaresWherePossible electorCountsShown : Prop) : Prop :=
  c.sectionApplies "7.6" ∧
    (boundariesMeetCommissionStandards ∧ thoroughfaresWherePossible ∧ electorCountsShown)

/-- Section 9. Proposal notice within fifteen days in newspaper of general territorial circulation. -/
def proposalNoticePublication (c : Context) (territorialNewspaper noticeContents : Prop) (daysAfterAdoption : Nat) : Prop :=
  c.sectionApplies "9" ∧
    (territorialNewspaper ∧ noticeContents ∧ daysAfterAdoption ≤ 15)

/-- Section 9.1. Written proposal objection within fifteen days. -/
def objectionToDivisionProposal (c : Context) (elector wroteDirectorGeneral : Prop) (daysAfterPublication : Nat) : Prop :=
  c.sectionApplies "9.1" ∧
    (elector ∧ wroteDirectorGeneral ∧ daysAfterPublication ≤ 15)

/-- Section 9.2. Request electoral verification data when objection threshold reached on time. -/
def verifyObjectionElectors (c : Context) (requiredCountReceivedOnTime chiefElectoralOfficerDataRequested : Prop) : Prop :=
  c.sectionApplies "9.2" ∧
    (requiredCountReceivedOnTime → chiefElectoralOfficerDataRequested)

/-- Section 9.3. Threshold for mandatory board public hearing with full thousand-elector blocks. -/
def qualifyingBoardObjectionCount (c : Context) (electors onTimeObjections : Nat) : Prop :=
  c.sectionApplies "9.3" ∧
    ((if electors < 20000 then 100 else if electors < 100000 then 5 * (electors / 1000) else 500) ≤ onTimeObjections)

/-- Section 9.4. Board hearing public notice at least ten days before meeting. -/
def boardHearingNotice (c : Context) (generalCirculationNewspaper requiredMeetingContents : Prop) (daysBeforeMeeting : Nat) : Prop :=
  c.sectionApplies "9.4" ∧
    (generalCirculationNewspaper ∧ requiredMeetingContents ∧ 10 ≤ daysBeforeMeeting)

/-- Section 9.5. Director general and strict board majority attend hearing. -/
def publicHearingAttendance (c : Context) (boardMembers attendingMembers : Nat) (directorGeneralPresent : Prop) : Prop :=
  c.sectionApplies "9.5" ∧
    (attendingMembers ≤ boardMembers ∧ boardMembers < 2 * attendingMembers ∧ directorGeneralPresent)

/-- Section 9.6. Two-thirds vote and resolution adoption window. -/
def divisionResolutionVote (c : Context) (boardMembers votesInFavour : Nat) (afterApplicableObjectionOrHearingTrigger beforePrescribedAugust31 : Prop) : Prop :=
  c.sectionApplies "9.6" ∧
    (0 < boardMembers ∧ votesInFavour ≤ boardMembers ∧ 2 * boardMembers ≤ 3 * votesInFavour ∧ afterApplicableObjectionOrHearingTrigger ∧ beforePrescribedAugust31)

/-- Section 9.7. Conditional publication within fifteen days after adoption. -/
def divisionResolutionNotice (c : Context) (boardWasRequiredToHoldHearing noticePublished : Prop) (daysAfterResolution : Nat) : Prop :=
  c.sectionApplies "9.7" ∧
    (boardWasRequiredToHoldHearing → noticePublished ∧ daysAfterResolution ≤ 15)

/-- Section 9.8. Written objection to Commission within fifteen days. -/
def objectionToDivisionResolution (c : Context) (elector wroteCommission : Prop) (daysAfterNotice : Nat) : Prop :=
  c.sectionApplies "9.8" ∧
    (elector ∧ wroteCommission ∧ daysAfterNotice ≤ 15)

/-- Section 9.9. Written notice to centre of qualifying objection. -/
def commissionInformsCentre (c : Context) (objectionReceivedOnTime centreInformedInWriting : Prop) : Prop :=
  c.sectionApplies "9.9" ∧
    (objectionReceivedOnTime → centreInformedInWriting)

/-- Section 9.10. Commission hearing on sufficient timely objections. -/
def commissionHearingDuty (c : Context) (objectionsMeetSection93Threshold commissionHearingHeld : Prop) : Prop :=
  c.sectionApplies "9.10" ∧
    (objectionsMeetSection93Threshold → commissionHearingHeld)

/-- Section 9.11. Commission notice and copy at least ten days before hearing. -/
def commissionHearingNotice (c : Context) (publishedInGeneralCirculationPaper meetingDetails copyToCentre : Prop) (daysBeforeMeeting : Nat) : Prop :=
  c.sectionApplies "9.11" ∧
    (publishedInGeneralCirculationPaper ∧ meetingDetails ∧ copyToCentre ∧ 10 ≤ daysBeforeMeeting)

/-- Section 9.12. Right to be heard for centre and oral or documentary representations for attendees. -/
def commissionHearingRepresentations (c : Context) (commissionHearing schoolServiceCentre attendee : Prop) : Prop :=
  c.sectionApplies "9.12" ∧
    (commissionHearing ∧ (schoolServiceCentre ∨ attendee))

/-- Section 9.13. Ordinary November 1 commencement in year before election. -/
def ordinaryDivisionCommencement (c : Context) (commissionMustDivide : Prop) (electionYear effectYear effectMonth effectDay : Nat) : Prop :=
  c.sectionApplies "9.13" ∧
    (¬ commissionMustDivide ∧ effectYear + 1 = electionYear ∧ effectMonth = 11 ∧ effectDay = 1)

/-- Section 9.14. Mandatory Commission division where missed deadline or rejection after hearing. -/
def requiredCommissionDivision (c : Context) (boardMissedResolutionDeadline rejectedAfterPublicMeeting : Prop) : Prop :=
  c.sectionApplies "9.14" ∧
    (boardMissedResolutionDeadline ∨ rejectedAfterPublicMeeting)

/-- Section 9.15. Certified Commission decision supplied to centre. -/
def certifiedDivisionDecisionTransmission (c : Context) (commissionMadeDivision certifiedDecisionSentToCentre : Prop) : Prop :=
  c.sectionApplies "9.15" ∧
    (commissionMadeDivision → certifiedDecisionSentToCentre)

/-- Section 9.16. Publication of Commission decision and selected contents. -/
def publishDivisionDecisionNotice (c : Context) (generalCirculationNewspaper objectAndBoundaries decisionDate : Prop) : Prop :=
  c.sectionApplies "9.16" ∧
    (generalCirculationNewspaper ∧ objectAndBoundaries ∧ decisionDate)

/-- Section 9.17. Commission delimitation effective on notice publication. -/
def commissionDivisionCommencement (c : Context) (noticePublished : Prop) (publicationDate commencementDate : Nat) : Prop :=
  c.sectionApplies "9.17" ∧
    (noticePublished ∧ commencementDate = publicationDate)

/-- Section 9.18. Centre bears qualifying Commission division costs. -/
def commissionDivisionCosts (c : Context) (commissionDivisionUnder914 borneByCentre : Prop) : Prop :=
  c.sectionApplies "9.18" ∧
    (commissionDivisionUnder914 → borneByCentre)

/-- Section 10. Division applies to first general election and ensuing by-election window. -/
def divisionElectionUse (c : Context) (firstGeneralElectionAfterCommencement beforeNextGeneralElectionByElection : Prop) : Prop :=
  c.sectionApplies "10" ∧
    (firstGeneralElectionAfterCommencement ∨ beforeNextGeneralElectionByElection)

/-- Section 10.1. Document examination and free copy under Commission functions. -/
def commissionDocumentAccess (c : Context) (commissionOrAuthorizedMemberOrEmployee actingInFunctions documentHeldByCentre : Prop) : Prop :=
  c.sectionApplies "10.1" ∧
    (commissionOrAuthorizedMemberOrEmployee ∧ actingInFunctions ∧ documentHeldByCentre)

/-- Section 10.2. Chair may designate member for identified power or function. -/
def commissionDelegatedFunctions (c : Context) (commissionMember designatedByChair specifiedPowerOrFunction : Prop) : Prop :=
  c.sectionApplies "10.2" ∧
    (commissionMember ∧ designatedByChair ∧ specifiedPowerOrFunction)

/-- Section 10.3. Voting-sector descriptions transmitted by January 2 in general-election year. -/
def generalElectionSectorTransmission (c : Context) (sectorsIdentifiedForEachDivision descriptionsSentUnderParameters byJanuary2ElectionYear : Prop) : Prop :=
  c.sectionApplies "10.3" ∧
    (sectorsIdentifiedForEachDivision ∧ descriptionsSentUnderParameters ∧ byJanuary2ElectionYear)

/-- Section 11.0.1. Four-to-thirteen community seats equal divisions less staff seats. -/
def communitySeatCount (c : Context) (divisions staffSeats communitySeats : Nat) : Prop :=
  c.sectionApplies "11.0.1" ∧
    (4 ≤ communitySeats ∧ communitySeats ≤ 13 ∧ communitySeats + staffSeats = divisions)

/-- Section 11.0.2. Four-profile cycle in prescribed order, using zero-based indices. -/
def communitySeatProfileIndex (c : Context) (seatIndex profileIndex : Nat) : Prop :=
  c.sectionApplies "11.0.2" ∧
    (profileIndex = seatIndex % 4)

/-- Section 11.1. Annual parent details collection for elector list updating. -/
def annualParentListInformation (c : Context) (eligibleParent relevantDetailsCollectedAtLeastAnnually : Prop) : Prop :=
  c.sectionApplies "11.1" ∧
    (eligibleParent → relevantDetailsCollectedAtLeastAnnually)

/-- Section 11.2. Information transmission for permanent elector list updating with statutory classifications. -/
def permanentListInformationTransmission (c : Context) (transmittedToChiefElectoralOfficer onDeterminedDateAndManner classificationsIndicated : Prop) : Prop :=
  c.sectionApplies "11.2" ∧
    (transmittedToChiefElectoralOfficer ∧ onDeterminedDateAndManner ∧ classificationsIndicated)

/-- Section 11.3. Chief electoral officer sends list of unlocated electors to centres. -/
def unlocatedElectorListTransmission (c : Context) (unlocatedPermanentList forwardedToEachCentre : Prop) : Prop :=
  c.sectionApplies "11.3" ∧
    (unlocatedPermanentList → forwardedToEachCentre)

/-- Section 11.4. Centre may verify unlocated elector information and notify where applicable. -/
def unlocatedElectorVerification (c : Context) (centreReceivedList : Prop) : Prop :=
  c.sectionApplies "11.4" ∧
    (centreReceivedList)

/-- Section 12. Age, citizenship, domicile and selected disqualification restrictions on polling day. -/
def electorStatusRequirements (c : Context) (age yearsDisqualifyingConvictionElapsed quebecDomicileMonths : Nat) (canadianCitizen centreDomicile civilCodeJudgmentDisqualified qualifyingConviction : Prop) : Prop :=
  c.sectionApplies "12" ∧
    (18 ≤ age ∧ 6 ≤ quebecDomicileMonths ∧ canadianCitizen ∧ centreDomicile ∧ ¬ civilCodeJudgmentDisqualified ∧ (¬ qualifyingConviction ∨ 5 ≤ yearsDisqualifyingConvictionElapsed))

/-- Section 13. Elector status and listing at time of vote. -/
def voteEligibilityAtPoll (c : Context) (electorOfCentre onListAtTimeOfVote : Prop) : Prop :=
  c.sectionApplies "13" ∧
    (electorOfCentre ∧ onListAtTimeOfVote)

/-- Section 14. Listing in electoral division of domicile. -/
def electorListedByDomicile (c : Context) (enteredInDomicileDivision : Prop) : Prop :=
  c.sectionApplies "14" ∧
    (enteredInDomicileDivision)

/-- Section 15. Eligibility routes through current child, option or deemed option. -/
def schoolElectionOption (c : Context) (elector admittedEnglishChild noLocallyAdmittedChild choseEnglish formerlyEnglishAtSchoolCompletion : Prop) : Prop :=
  c.sectionApplies "15" ∧
    (elector ∧ (admittedEnglishChild ∨ (noLocallyAdmittedChild ∧ choseEnglish) ∨ formerlyEnglishAtSchoolCompletion))

/-- Section 17. Option made before alteration deadline to count for election. -/
def electionSpecificOptionTimeliness (c : Context) (optionBeforeListAlterationDeadline : Prop) : Prop :=
  c.sectionApplies "17" ∧
    (optionBeforeListAlterationDeadline)

/-- Section 18. Written voting-option notice to appropriate officer with details. -/
def sendVotingOptionNotice (c : Context) (written sentToCorrectOfficer requiredPersonalDetails : Prop) : Prop :=
  c.sectionApplies "18" ∧
    (written ∧ sentToCorrectOfficer ∧ requiredPersonalDetails)

/-- Section 18.1. Option deemed exercised for other English-language centre after relocation. -/
def relocatedOptionDeeming (c : Context) (optedForEnglishCentre domicileMovedToOtherEnglishCentre : Prop) : Prop :=
  c.sectionApplies "18.1" ∧
    (optedForEnglishCentre ∧ domicileMovedToOtherEnglishCentre)

/-- Section 19. One-year-absence deeming rule with government duties exception. -/
def domicileChangePresumption (c : Context) (leftQuebecPrincipalEstablishmentMoreThanOneYear dutiesForQuebecOrCanada : Prop) : Prop :=
  c.sectionApplies "19" ∧
    (leftQuebecPrincipalEstablishmentMoreThanOneYear ∧ ¬ dutiesForQuebecOrCanada)

/-- Section 20. Parent candidate eligibility on polling day including six months of territorial domicile. -/
def parentRepresentativeCandidacy (c : Context) (coveredAdmittedChild eligibleForList sitsAsParentRepresentative : Prop) (territoryDomicileMonths : Nat) : Prop :=
  c.sectionApplies "20" ∧
    (coveredAdmittedChild ∧ eligibleForList ∧ sitsAsParentRepresentative ∧ 6 ≤ territoryDomicileMonths)

/-- Section 20.1. Community candidate eligibility on polling day including seat profile and domicile. -/
def communityRepresentativeCandidacy (c : Context) (eligibleForList meetsRelevantProfile : Prop) (territoryDomicileMonths : Nat) : Prop :=
  c.sectionApplies "20.1" ∧
    (eligibleForList ∧ meetsRelevantProfile ∧ 6 ≤ territoryDomicileMonths)

/-- Section 21. Selected categories disqualified from elected office. -/
def selectedOfficeDisqualifications (c : Context) (legislatorOrMunicipalCouncillor courtJustice centreEmployeeOrElectionOfficer : Prop) : Prop :=
  c.sectionApplies "21" ∧
    (legislatorOrMunicipalCouncillor ∨ courtJustice ∨ centreEmployeeOrElectionOfficer)

/-- Section 21.1. Ineligibility while overdue report or return remains unfiled. -/
def outstandingElectionReportIneligibility (c : Context) (previousCandidate requiredReturnLate subsequentlyTransmitted : Prop) : Prop :=
  c.sectionApplies "21.1" ∧
    (previousCandidate ∧ requiredReturnLate ∧ ¬ subsequentlyTransmitted)

/-- Section 21.2. Four-year ineligibility for default, with early cure for elected candidate. -/
def unpaidElectionDebtsIneligibility (c : Context) (previousCandidate defaultUnder206_56 elected financialReportOfFullPaymentTransmitted : Prop) (yearsSinceDefault : Nat) : Prop :=
  c.sectionApplies "21.2" ∧
    (previousCandidate ∧ defaultUnder206_56 ∧ yearsSinceDefault < 4 ∧ ¬ (elected ∧ financialReportOfFullPaymentTransmitted))

/-- Section 21.3. Other-centre candidacy or office and duplicate office rule with exception. -/
def multipleBoardOfficesIneligibility (c : Context) (otherCentreOffice otherCentreCandidate currentBoardOffice currentOfficeOpenForNominationOrCeasesToExist : Prop) : Prop :=
  c.sectionApplies "21.3" ∧
    (otherCentreOffice ∨ otherCentreCandidate ∨ (currentBoardOffice ∧ ¬ currentOfficeOpenForNominationOrCeasesToExist))

/-- Section 21.4. Ineligibility after final judgment under Education Act section 176. -/
def educationActDisqualification (c : Context) (finalJudgment EducationAct176Disqualified : Prop) : Prop :=
  c.sectionApplies "21.4" ∧
    (finalJudgment ∧ EducationAct176Disqualified)

/-- Section 22. Ex officio returning officer and board-authorized replacement. -/
def returningOfficerDesignation (c : Context) (directorGeneral boardAuthorizedRefusal boardAppointedReplacement : Prop) : Prop :=
  c.sectionApplies "22" ∧
    ((directorGeneral ∧ ¬ boardAuthorizedRefusal) ∨ (boardAuthorizedRefusal ∧ boardAppointedReplacement))

/-- Section 23. Returning officer appoints clerk to assist through delegated duties. -/
def electionClerkRole (c : Context) (appointedByReturningOfficer delegatedDuties : Prop) : Prop :=
  c.sectionApplies "23" ∧
    (appointedByReturningOfficer ∧ delegatedDuties)

/-- Section 24. Clerk temporarily replaces incapacitated returning officer and informs board. -/
def electionClerkReplacesReturningOfficer (c : Context) (returningOfficerUnable clerkReplaced notifiedBoard : Prop) : Prop :=
  c.sectionApplies "24" ∧
    (returningOfficerUnable → clerkReplaced ∧ notifiedBoard)

/-- Section 25. Returning officer may appoint assistant and delegate in writing. -/
def returningOfficerAssistantDelegation (c : Context) (assistantAppointed delegationInWriting coveredPowerOrDuty : Prop) : Prop :=
  c.sectionApplies "25" ∧
    (assistantAppointed ∧ delegationInWriting ∧ coveredPowerOrDuty)

/-- Section 26. Temporary assistance as deemed necessary. -/
def returningOfficerTemporaryAssistance (c : Context) (officerConsideredPersonNecessary temporaryServices : Prop) : Prop :=
  c.sectionApplies "26" ∧
    (officerConsideredPersonNecessary ∧ temporaryServices)

/-- Section 27. Prior oath for covered election officers except returning officer. -/
def electionOfficerOath (c : Context) (coveredElectionOfficer returningOfficer priorStatutoryOath : Prop) : Prop :=
  c.sectionApplies "27" ∧
    (coveredElectionOfficer ∧ ¬ returningOfficer → priorStatutoryOath)

/-- Section 28.1. Five-year exclusion after final corrupt electoral or referendum practice conviction. -/
def electionOfficerCorruptPracticeExclusion (c : Context) (qualifyingConviction finalJudgment : Prop) (yearsFromFinalJudgment : Nat) : Prop :=
  c.sectionApplies "28.1" ∧
    (qualifyingConviction ∧ finalJudgment ∧ yearsFromFinalJudgment < 5)

/-- Section 28.2. Election officers administer statutory oaths without charge. -/
def electionOfficerOathAuthority (c : Context) (electionOfficer withinOfficialFunctions withoutCharge : Prop) : Prop :=
  c.sectionApplies "28.2" ∧
    (electionOfficer ∧ withinOfficialFunctions ∧ withoutCharge)

/-- Section 29. Returning officer dismissal grounds. -/
def electionOfficerDismissalGrounds (c : Context) (neglect partisanWork notQualified : Prop) : Prop :=
  c.sectionApplies "29" ∧
    (neglect ∨ partisanWork ∨ notQualified)

/-- Section 30. Centre tariff no greater than Election Act tariff. -/
def electionOfficerTariffCeiling (c : Context) (centreFixedTariff : Prop) (tariff electionActTariff : Nat) : Prop :=
  c.sectionApplies "30" ∧
    (centreFixedTariff ∧ tariff ≤ electionActTariff)

/-- Section 30.1. Protection against penalty for good-faith official acts, even outside election period. -/
def employeeElectionOfficerProtection (c : Context) (centreEmployee performedOfficialAct goodFaith penaltyImposed : Prop) : Prop :=
  c.sectionApplies "30.1" ∧
    (centreEmployee ∧ performedOfficialAct ∧ goodFaith → ¬ penaltyImposed)

/-- Section 30.1.1. N-1.1 exclusion for election officers. -/
def labourStandardsActExcluded (c : Context) (electionOfficer : Prop) : Prop :=
  c.sectionApplies "30.1.1" ∧
    (electionOfficer)

/-- Section 30.2. Recommendations and directives concerning returning officer duties. -/
def chiefElectoralOfficerRecommendations (c : Context) (regardingReturningOfficerDuties : Prop) : Prop :=
  c.sectionApplies "30.2" ∧
    (regardingReturningOfficerDuties)

/-- Section 30.3. Requested assistance to returning officer. -/
def chiefElectoralOfficerAssistance (c : Context) (assistanceRequested byReturningOfficerForDuties : Prop) : Prop :=
  c.sectionApplies "30.3" ∧
    (assistanceRequested ∧ byReturningOfficerForDuties)

/-- Section 30.4. Inquiry on initiative or request within listed chapters. -/
def chiefElectoralOfficerInquiry (c : Context) (concernsListedChapters : Prop) : Prop :=
  c.sectionApplies "30.4" ∧
    (concernsListedChapters)

/-- Section 30.5. Discretionary refusal or termination grounds. -/
def refuseElectoralInquiry (c : Context) (frivolous vexatious badFaith unnecessary : Prop) : Prop :=
  c.sectionApplies "30.5" ∧
    (frivolous ∨ vexatious ∨ badFaith ∨ unnecessary)

/-- Section 30.6. Requester is informed and receives written reasons for refusal. -/
def electoralInquiryRefusalReasons (c : Context) (requestRefused notifiedRequester reasonsWritten : Prop) : Prop :=
  c.sectionApplies "30.6" ∧
    (requestRefused → notifiedRequester ∧ reasonsWritten)

/-- Section 30.7. Incorporated public inquiry authority excluding imprisonment. -/
def electoralInquiryPowers (c : Context) (chiefOrDesignee publicInquiryPower ordersImprisonment : Prop) : Prop :=
  c.sectionApplies "30.7" ∧
    (chiefOrDesignee ∧ publicInquiryPower ∧ ¬ ordersImprisonment)

/-- Section 30.8. Temporary election adaptation with prior ministerial notice. -/
def emergencyElectionAdaptation (c : Context) (withinElectionPeriod errorEmergencyOrExceptionalCircumstance listedRuleInadequate achievesRuleObject ministerInformedFirst : Prop) : Prop :=
  c.sectionApplies "30.8" ∧
    (withinElectionPeriod ∧ errorEmergencyOrExceptionalCircumstance ∧ listedRuleInadequate ∧ achievesRuleObject ∧ ministerInformedFirst)

/-- Section 30.9. Access to electoral reports, returns and other covered records. -/
def publicElectoralInformationAccess (c : Context) (documentRelatesToListedChapters publicAccessGiven : Prop) : Prop :=
  c.sectionApplies "30.9" ∧
    (documentRelatesToListedChapters → publicAccessGiven)

/-- Section 30.10. Delegation of specified statutory powers or functions. -/
def delegateChiefElectoralOfficerFunction (c : Context) (personDesignated statutoryPowerOrFunctionIndicated : Prop) : Prop :=
  c.sectionApplies "30.10" ∧
    (personDesignated ∧ statutoryPowerOrFunctionIndicated)

/-- Section 31. Recognized ticket appoints polling-station representative. -/
def ticketPollingRepresentative (c : Context) (recognizedTicket pollingStationRelevant validPowerOfAttorney : Prop) : Prop :=
  c.sectionApplies "31" ∧
    (recognizedTicket ∧ pollingStationRelevant ∧ validPowerOfAttorney)

/-- Section 32. Independent candidate designates polling-station representative. -/
def independentPollingRepresentative (c : Context) (independentCandidate relevantPollingStation validPowerOfAttorney : Prop) : Prop :=
  c.sectionApplies "32" ∧
    (independentCandidate ∧ relevantPollingStation ∧ validPowerOfAttorney)

/-- Section 33. Candidate may attend, assist or replace representative, or act directly. -/
def candidateMayActAtPollingStation (c : Context) (representativeWouldBeAuthorized : Prop) : Prop :=
  c.sectionApplies "33" ∧
    (representativeWouldBeAuthorized)

/-- Section 34. Poll runner appointment excluding advance polls. -/
def pollRunnerDesignation (c : Context) (recognizedTicketOrIndependentCandidate eligiblePollingPlace powerOfAttorney advancePoll : Prop) : Prop :=
  c.sectionApplies "34" ∧
    (recognizedTicketOrIndependentCandidate ∧ eligiblePollingPlace ∧ powerOfAttorney ∧ ¬ advancePoll)

end QuebecLaw.SchoolElections
