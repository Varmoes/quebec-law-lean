namespace QuebecLaw.HistoricalMunicipalElections.Provisions001To048

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  eventDate : Nat
  historicalEditionVerified : Prop
  provisionApplicableAtEvent : String → Prop

def Context.sectionApplies (c : Context) (provision : String) : Prop :=
  c.eventDate < 19880101 ∧ c.historicalEditionVerified ∧ c.provisionApplicableAtEvent provision

/-- Section 1. Population-independent application of listed chapters and divisions. -/
def universalMunicipalChapterScope (c : Context) (qualifyingMunicipality coveredChapterOrDivision : Prop) : Prop :=
  c.sectionApplies "1" ∧
    (qualifyingMunicipality ∧ coveredChapterOrDivision)

/-- Section 1.1. Chapter VI division III applies except Montréal and Québec. -/
def ordinaryMunicipalDivisionScope (c : Context) (qualifyingMunicipality isMontrealOrQuebecCity : Prop) : Prop :=
  c.sectionApplies "1.1" ∧
    (qualifyingMunicipality ∧ ¬ isMontrealOrQuebecCity)

/-- Section 1.2. Population gate for Chapter VII and specified Chapter VI divisions. -/
def largerMunicipalityAdditionalScope (c : Context) (population : Nat) : Prop :=
  c.sectionApplies "1.2" ∧
    (20000 ≤ population)

/-- Section 1.3. Automatic application of Chapters II and III at 20,000 on prescribed January 1. -/
def automaticDistrictChapterScope (c : Context) (populationOnJanuaryFirstYearBeforeElection : Nat) : Prop :=
  c.sectionApplies "1.3" ∧
    (20000 ≤ populationOnJanuaryFirstYearBeforeElection)

/-- Section 1.4. Opt-in for municipalities from 1,000 to under 20,000 with two-thirds vote and in-force timing. -/
def optionalDistrictChapterScope (c : Context) (population councilMembers votesInFavour : Nat) (bylawInForceOnRequiredJanuaryFirst : Prop) : Prop :=
  c.sectionApplies "1.4" ∧
    (1000 ≤ population ∧ population < 20000 ∧ 0 < councilMembers ∧ votesInFavour ≤ councilMembers ∧ 2 * councilMembers ≤ 3 * votesInFavour ∧ bylawInForceOnRequiredJanuaryFirst)

/-- Section 1.5. Continuation of prior applicability after population falls. -/
def reducedPopulationContinuedScope (c : Context) (alreadySubject populationBelowApplicableThreshold cessationOrderUnderSectionOnePointSix : Prop) : Prop :=
  c.sectionApplies "1.5" ∧
    (alreadySubject ∧ populationBelowApplicableThreshold ∧ ¬ cessationOrderUnderSectionOnePointSix)

/-- Section 1.6. Ministerial exit order after decline below 1,000 and municipal request. -/
def exitDistrictChapterAuthority (c : Context) (population : Nat) (declined municipalRequest ministerOrder : Prop) : Prop :=
  c.sectionApplies "1.6" ∧
    (population < 1000 ∧ declined ∧ municipalRequest ∧ ministerOrder)

/-- Section 2. Selected definition of authorized-party candidate. -/
def authorizedPartyCandidate (c : Context) (designatedByAuthorizedParty nominationAcceptedByReturningOfficer : Prop) : Prop :=
  c.sectionApplies "2" ∧
    (designatedByAuthorizedParty ∧ nominationAcceptedByReturningOfficer)

/-- Section 3. District by-law adoption and commencement windows. -/
def districtBylawDates (c : Context) (adoptedInPrescribedPriorYear fromJanuaryFirst beforeJuneFirst inForceBeforeFollowingNovemberFirst : Prop) : Prop :=
  c.sectionApplies "3" ∧
    (adoptedInPrescribedPriorYear ∧ fromJanuaryFirst ∧ beforeJuneFirst ∧ inForceBeforeFollowingNovemberFirst)

/-- Section 3.1. Municipal Act procedure subject to special provisions. -/
def districtBylawGoverningProcedure (c : Context) (governingMunicipalActFollowed subjectSections32Through38 : Prop) : Prop :=
  c.sectionApplies "3.1" ∧
    (governingMunicipalActFollowed ∧ subjectSections32Through38)

/-- Section 3.2. Procedural prerequisite to ordinary division by-law. -/
def requiredDraftProcedure (c : Context) (adoptsDivisionBylaw compliesWithSections33Through38 : Prop) : Prop :=
  c.sectionApplies "3.2" ∧
    (adoptsDivisionBylaw → compliesWithSections33Through38)

/-- Section 3.3. Council adopts division draft by resolution. -/
def districtDraftAdoption (c : Context) (councilResolution draftDividesMunicipality : Prop) : Prop :=
  c.sectionApplies "3.3" ∧
    (councilResolution ∧ draftDividesMunicipality)

/-- Section 3.4. Draft notice within seven days in local newspaper with boundaries. -/
def districtDraftNoticePublication (c : Context) (localCirculationNewspaper objectAndBoundaries streetsWherePossible : Prop) (daysAfterDraftAdoption : Nat) : Prop :=
  c.sectionApplies "3.4" ∧
    (localCirculationNewspaper ∧ objectAndBoundaries ∧ streetsWherePossible ∧ daysAfterDraftAdoption ≤ 7)

/-- Section 3.5. Notice describes inspection place and written ten-day objection window. -/
def districtDraftNoticeObjectionInformation (c : Context) (examinationPlaceStated writtenObjectionToClerkAndTenDayDeadlineStated : Prop) : Prop :=
  c.sectionApplies "3.5" ∧
    (examinationPlaceStated ∧ writtenObjectionToClerkAndTenDayDeadlineStated)

/-- Section 3.6. Election Act listing or municipal roll-based natural-person routes to objector status. -/
def districtDraftElectorStatus (c : Context) (listedUnderHistoricalElectionAct qualifyingNaturalPersonRollEntry municipalListOrAnnexOrDurationException : Prop) : Prop :=
  c.sectionApplies "3.6" ∧
    (listedUnderHistoricalElectionAct ∨ (qualifyingNaturalPersonRollEntry ∧ municipalListOrAnnexOrDurationException))

/-- Section 3.7. Population-based objection threshold for mandatory council hearing. -/
def draftObjectionHearingThreshold (c : Context) (population qualifyingWrittenObjections : Nat) : Prop :=
  c.sectionApplies "3.7" ∧
    ((if population < 20000 then 20 else if population < 100000 then population / 1000 else 100) ≤ qualifyingWrittenObjections)

/-- Section 3.8. Three clear days of hearing notice in local newspaper where hearing required. -/
def districtDraftHearingNotice (c : Context) (hearingRequired localNewspaper meetingPlaceDayTimeAndPurpose : Prop) (clearDaysBeforeMeeting : Nat) : Prop :=
  c.sectionApplies "3.8" ∧
    (hearingRequired → localNewspaper ∧ meetingPlaceDayTimeAndPurpose ∧ 3 ≤ clearDaysBeforeMeeting)

/-- Section 3.9. Exception to sections 3.2–3.8 for changes implementing Commission recommendations. -/
def draftProcedureException (c : Context) (solelyGivesEffectToCommissionRecommendationsUnder8 : Prop) : Prop :=
  c.sectionApplies "3.9" ∧
    (solelyGivesEffectToCommissionRecommendationsUnder8)

/-- Section 3.10. Commencement procedure and section 11 approval exception. -/
def ordinaryDistrictBylawCommencementProcedure (c : Context) (governingMunicipalActFollowed sections4Through8Satisfied commissionApprovalRequired commissionApproved : Prop) : Prop :=
  c.sectionApplies "3.10" ∧
    (governingMunicipalActFollowed ∧ sections4Through8Satisfied ∧ (commissionApprovalRequired → commissionApproved))

/-- Section 4. Post-adoption notice and objection procedure where council held public hearing. -/
def districtBylawPostHearingProcedure (c : Context) (councilHearingHeldUnder37 procedureUnder5Through8Followed : Prop) : Prop :=
  c.sectionApplies "4" ∧
    (councilHearingHeldUnder37 → procedureUnder5Through8Followed)

/-- Section 5. Adopted by-law notice within seven days. -/
def districtAdoptedBylawNotice (c : Context) (localNewspaper summaryAndBoundaries streetNamesWherePossible : Prop) (daysAfterPassage : Nat) : Prop :=
  c.sectionApplies "5" ∧
    (localNewspaper ∧ summaryAndBoundaries ∧ streetNamesWherePossible ∧ daysAfterPassage ≤ 7)

/-- Section 6. Notice gives inspection place and ten-day written Commission objection route. -/
def adoptedBylawNoticeObjectionInformation (c : Context) (examinationPlaceStated writtenObjectionToCommissionAndTenDayDeadlineStated : Prop) : Prop :=
  c.sectionApplies "6" ∧
    (examinationPlaceStated ∧ writtenObjectionToCommissionAndTenDayDeadlineStated)

/-- Section 7. Commission advises municipality in writing of objections. -/
def commissionObjectionNotification (c : Context) (objectionReceived municipalityNotifiedInWriting : Prop) : Prop :=
  c.sectionApplies "7" ∧
    (objectionReceived → municipalityNotifiedInWriting)

/-- Section 8. Population-based threshold for mandatory Commission hearing. -/
def adoptedBylawObjectionHearingThreshold (c : Context) (population timelyQualifiedWrittenObjections : Nat) : Prop :=
  c.sectionApplies "8" ∧
    ((if population < 20000 then 20 else if population < 100000 then population / 1000 else 100) ≤ timelyQualifiedWrittenObjections)

/-- Section 9. Sections 4–8 excepted for solely implementing recommendations. -/
def postAdoptionProcedureException (c : Context) (amendmentOnlyImplementsCommissionRecommendations : Prop) : Prop :=
  c.sectionApplies "9" ∧
    (amendmentOnlyImplementsCommissionRecommendations)

/-- Section 10. Seven ordinary district count bands for populations below two million. -/
def ordinaryElectoralDistrictCount (c : Context) (populationAtAdoption districts : Nat) : Prop :=
  c.sectionApplies "10" ∧
    (let bounds := if populationAtAdoption < 20000 then (6, 8) else if populationAtAdoption < 50000 then (8, 12) else if populationAtAdoption < 100000 then (12, 16) else if populationAtAdoption < 250000 then (16, 24) else if populationAtAdoption < 500000 then (24, 36) else if populationAtAdoption < 1000000 then (36, 48) else (48, 96); populationAtAdoption < 2000000 ∧ bounds.1 ≤ districts ∧ districts ≤ bounds.2)

/-- Section 10.1. Ministerial authorization to exceed applicable district maximum. -/
def exceptionalAdditionalDistricts (c : Context) (municipalityApplied ministerAuthorized exceedsApplicableMaximum : Prop) : Prop :=
  c.sectionApplies "10.1" ∧
    (municipalityApplied ∧ ministerAuthorized ∧ exceedsApplicableMaximum)

/-- Section 11. Inclusive fifteen-percent district deviation using exact cross-multiplication. -/
def electoralDistrictNumericalBalance (c : Context) (totalElectors districtCount districtElectors : Nat) : Prop :=
  c.sectionApplies "11" ∧
    (0 < districtCount ∧ 85 * totalElectors ≤ 100 * districtCount * districtElectors ∧ 100 * districtCount * districtElectors ≤ 115 * totalElectors)

/-- Section 12. Delimitation seeks greatest possible socioeconomic homogeneity. -/
def electoralDistrictHomogeneity (c : Context) (highestPossibleSocioeconomicHomogeneity : Prop) : Prop :=
  c.sectionApplies "12" ∧
    (highestPossibleSocioeconomicHomogeneity)

/-- Section 13. Mandatory Commission substitution when municipality misses passage or amendment deadline. -/
def commissionSubstituteDivision (c : Context) (municipalMissedPassageDeadline municipalMissedOrderedAmendmentDeadline : Prop) : Prop :=
  c.sectionApplies "13" ∧
    (municipalMissedPassageDeadline ∨ municipalMissedOrderedAmendmentDeadline)

/-- Section 13.1. District division applies to first general election and intervening elections. -/
def districtDivisionElectionWindow (c : Context) (firstGeneralAfterCommencement interveningElectionBeforeSecondGeneral : Prop) : Prop :=
  c.sectionApplies "13.1" ∧
    (firstGeneralAfterCommencement ∨ interveningElectionBeforeSecondGeneral)

/-- Section 13.2. Protection against prosecution of Commission for good-faith official acts. -/
def commissionGoodFaithProtection (c : Context) (officialAct withinChapterDuties goodFaith : Prop) : Prop :=
  c.sectionApplies "13.2" ∧
    (officialAct ∧ withinChapterDuties ∧ goodFaith)

/-- Section 13.3. Archived bar on extraordinary or provisional recourse against Commission in course of duties. -/
def commissionExtraordinaryRecourseBar (c : Context) (withinChapterDuties extraordinaryOrProvisionalRecourse : Prop) : Prop :=
  c.sectionApplies "13.3" ∧
    (withinChapterDuties ∧ extraordinaryOrProvisionalRecourse)

/-- Section 13.4. Examine municipal records and obtain free copy. -/
def commissionMunicipalRecordAccess (c : Context) (withinChapterDuties municipalRecord : Prop) : Prop :=
  c.sectionApplies "13.4" ∧
    (withinChapterDuties ∧ municipalRecord)

/-- Section 13.5. Chair can assign Commission functions to designated member or members. -/
def commissionInternalAssignment (c : Context) (commissionMember chairDesignated assignedChapterDuties : Prop) : Prop :=
  c.sectionApplies "13.5" ∧
    (commissionMember ∧ chairDesignated ∧ assignedChapterDuties)

/-- Section 13.6. One percent of Class V minimum annual administrator salary per sitting day. -/
def commissionSittingPayPerDay (c : Context) (minimumAnnualSalaryCents dailyPayCents : Nat) : Prop :=
  c.sectionApplies "13.6" ∧
    (100 * dailyPayCents = minimumAnnualSalaryCents)

/-- Section 14. Mayor and one councillor per district after first general election following division. -/
def districtMunicipalCouncilComposition (c : Context) (firstGeneralFollowingDivision mayorIncluded : Prop) (districts councillors : Nat) : Prop :=
  c.sectionApplies "14" ∧
    (firstGeneralFollowingDivision ∧ mayorIncluded ∧ councillors = districts)

/-- Section 15. Municipal office incompatibility subject to June 18, 1980 grandfathering. -/
def legislatorMunicipalOfficeIncompatibility (c : Context) (legislatorOrParliamentarian grandfatheredContinuousHistoricalCase : Prop) : Prop :=
  c.sectionApplies "15" ∧
    (legislatorOrParliamentarian ∧ ¬ grandfatheredContinuousHistoricalCase)

/-- Section 15.1. Archived listed public-office incompatibility subject to employee and grandfathering exceptions. -/
def civilServiceMunicipalOfficeIncompatibility (c : Context) (listedBodyMemberOrCivilServant labourCodeEmployee grandfatheredContinuousMunicipalOffice : Prop) : Prop :=
  c.sectionApplies "15.1" ∧
    (listedBodyMemberOrCivilServant ∧ ¬ labourCodeEmployee ∧ ¬ grandfatheredContinuousMunicipalOffice)

/-- Section 15.2. Disqualification grounds under this Act supplement other legislation. -/
def cumulativeDisqualifications (c : Context) (disqualifiedUnder15Or15_1 disqualifiedUnderOtherAct : Prop) : Prop :=
  c.sectionApplies "15.2" ∧
    (disqualifiedUnder15Or15_1 ∨ disqualifiedUnderOtherAct)

/-- Section 16. Municipal electorate excludes legally deprived electors and artificial persons. -/
def municipalVoterEligibility (c : Context) (entitledUnderGoverningMunicipalAct legallyDeprived artificialPerson : Prop) : Prop :=
  c.sectionApplies "16" ∧
    (entitledUnderGoverningMunicipalAct ∧ ¬ legallyDeprived ∧ ¬ artificialPerson)

/-- Section 17. Archived 1978 general election fixed for November 12. -/
def ordinary1978GeneralElectionDate (c : Context) (electionDate : Nat) : Prop :=
  c.sectionApplies "17" ∧
    (electionDate = 19781112)

/-- Section 18. Chief electoral officer may make recommendations about returning officer duties. -/
def electoralOfficerRecommendations (c : Context) (chiefElectoralOfficer statutoryReturningOfficerDuties : Prop) : Prop :=
  c.sectionApplies "18" ∧
    (chiefElectoralOfficer ∧ statutoryReturningOfficerDuties)

/-- Section 19. Requested assistance with returning officer duties. -/
def electoralOfficerAssistance (c : Context) (requested assistanceForReturningOfficerDuties : Prop) : Prop :=
  c.sectionApplies "19" ∧
    (requested ∧ assistanceForReturningOfficerDuties)

/-- Section 19.1. General or special delegation of sections 18–19 powers. -/
def electoralOfficerDelegation (c : Context) (chiefDesignatedPerson recommendationsOrAssistancePower : Prop) : Prop :=
  c.sectionApplies "19.1" ∧
    (chiefDesignatedPerson ∧ recommendationsOrAssistancePower)

/-- Section 20. Candidate nomination follows municipal law subject to special division. -/
def nominationGoverningLaw (c : Context) (governingMunicipalActFollowed compliesWithNominationDivision : Prop) : Prop :=
  c.sectionApplies "20" ∧
    (governingMunicipalActFollowed ∧ compliesWithNominationDivision)

/-- Section 21. Nomination day is fourteenth day preceding poll. -/
def nominationDay (c : Context) (daysBeforePolling : Nat) : Prop :=
  c.sectionApplies "21" ∧
    (daysBeforePolling = 14)

/-- Section 21.1. Unpaid leave for campaigning or council duties and eight-year member limit. -/
def municipalElectionOfficeLeave (c : Context) (writtenRequest candidate councilMember campaignOrDuties : Prop) (totalMemberLeaveYears : Nat) : Prop :=
  c.sectionApplies "21.1" ∧
    (writtenRequest ∧ campaignOrDuties ∧ (candidate ∨ (councilMember ∧ totalMemberLeaveYears ≤ 8)))

end QuebecLaw.HistoricalMunicipalElections.Provisions001To048
