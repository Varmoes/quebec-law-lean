namespace QuebecLaw.ProvincialElections.Provisions001To080

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 1. Qualified elector criteria, including age, citizenship, domicile and disqualification rules. -/
def qualifiedElector (c : Context) (age quebecDomicileMonths : Nat) (canadianCitizen disqualifiedByCivilCode288 deprivedOfElectionRights : Prop) : Prop :=
  c.sectionApplies "1" ∧
    (18 ≤ age ∧ 6 ≤ quebecDomicileMonths ∧ canadianCitizen ∧ ¬ disqualifiedByCivilCode288 ∧ ¬ deprivedOfElectionRights)

/-- Section 2. Polling-day qualification and list entry in fourteenth-day domicile subdivision. -/
def ordinaryVotingEligibility (c : Context) (qualifiedOnPollingDay listedInDomicileSubdivisionAtFourteenthDay : Prop) : Prop :=
  c.sectionApplies "2" ∧
    (qualifiedOnPollingDay ∧ listedInDomicileSubdivisionAtFourteenthDay)

/-- Section 3. Candidate division voting route despite domicile in another division. -/
def candidateDivisionVoting (c : Context) (nominationFiledUnder237 requestFiledOnRevisionDuringElectionPeriod votingInDivisionOfCandidacy : Prop) : Prop :=
  c.sectionApplies "3" ∧
    (nominationFiledUnder237 ∧ requestFiledOnRevisionDuringElectionPeriod ∧ votingInDivisionOfCandidacy)

/-- Section 4. Partisan work restriction for listed public officeholders. -/
def partisanWorkRestriction (c : Context) (coveredOfficeHolder engagesInPartisanWork : Prop) : Prop :=
  c.sectionApplies "4" ∧
    (coveredOfficeHolder → ¬ engagesInPartisanWork)

/-- Section 14. Archived 127-division requirement and delimitation principles. -/
def effectiveRepresentationDivisionCount (c : Context) (divisions : Nat) (effectiveRepresentation equalVoteWeightConsidered : Prop) : Prop :=
  c.sectionApplies "14" ∧
    (divisions = 127 ∧ effectiveRepresentation ∧ equalVoteWeightConsidered)

/-- Section 15. Electoral division represents a natural community using relevant factors. -/
def divisionNaturalCommunity (c : Context) (naturalCommunity demographicGeographicSociologicalFactorsConsidered : Prop) : Prop :=
  c.sectionApplies "15" ∧
    (naturalCommunity ∧ demographicGeographicSociologicalFactorsConsidered)

/-- Section 16. Inclusive 25-percent deviation from exact mean electorate. -/
def ordinaryDivisionSize (c : Context) (totalElectors divisions divisionElectors : Nat) : Prop :=
  c.sectionApplies "16" ∧
    (0 < divisions ∧ 3 * totalElectors ≤ 4 * divisions * divisionElectors ∧ 4 * divisions * divisionElectors ≤ 5 * totalElectors)

/-- Section 17. Commission may depart from size rule for exceptional reasons. -/
def exceptionalDivisionDeviation (c : Context) (exceptionalReasons ordinaryRuleInadequate writtenReasons : Prop) : Prop :=
  c.sectionApplies "17" ∧
    (exceptionalReasons ∧ ordinaryRuleInadequate ∧ writtenReasons)

/-- Section 18. Naming follows consultation with Commission de toponymie. -/
def nameElectoralDivision (c : Context) (commissionAssignedName commissionToponymieConsulted : Prop) : Prop :=
  c.sectionApplies "18" ∧
    (commissionAssignedName ∧ commissionToponymieConsulted)

/-- Section 19. New delimitation after second general election since previous delimitation. -/
def newDelimitationCycle (c : Context) (secondGeneralElectionAfterLastDelimitationOccurred : Prop) : Prop :=
  c.sectionApplies "19" ∧
    (secondGeneralElectionAfterLastDelimitationOccurred)

/-- Section 22. Preliminary delimitation report within twelve months after triggering election. -/
def preliminaryDelimitationReport (c : Context) (reportProposesNewBoundaries submittedToPresidentOrSecretaryGeneral : Prop) (monthsAfterTriggeringElection : Nat) : Prop :=
  c.sectionApplies "22" ∧
    (reportProposesNewBoundaries ∧ submittedToPresidentOrSecretaryGeneral ∧ monthsAfterTriggeringElection ≤ 12)

/-- Section 23. Commission takes steps for widest diffusion of proposed boundaries. -/
def proposedBoundariesPublicity (c : Context) (requiredStepsForBestPossibleDiffusion : Prop) : Prop :=
  c.sectionApplies "23" ∧
    (requiredStepsForBestPossibleDiffusion)

/-- Section 24. Regional public hearings with notice and representations within six months. -/
def initialBoundaryHearings (c : Context) (publicHearingsInRegions noticeGiven representativesHeard : Prop) (monthsAfterTabling : Nat) : Prop :=
  c.sectionApplies "24" ∧
    (publicHearingsInRegions ∧ noticeGiven ∧ representativesHeard ∧ monthsAfterTabling ≤ 6)

/-- Section 24.1. Discretionary further regional hearings after consultation and notice. -/
def additionalBoundaryHearings (c : Context) (initialConsultationsHeld commissionConsideredNecessary noticeGiven : Prop) : Prop :=
  c.sectionApplies "24.1" ∧
    (initialConsultationsHeld ∧ commissionConsideredNecessary ∧ noticeGiven)

/-- Section 25. Report and amendments go to Committee on the National Assembly. -/
def committeeReviewOfBoundaryReport (c : Context) (reportAndApplicableAmendmentsSubmitted toNationalAssemblyCommittee : Prop) : Prop :=
  c.sectionApplies "25" ∧
    (reportAndApplicableAmendmentsSubmitted ∧ toNationalAssemblyCommittee)

/-- Section 26. Commission supplies required information and documents for review. -/
def commissionCooperatesWithReportReview (c : Context) (committeeExamining providesRequiredInformationAndDocuments : Prop) : Prop :=
  c.sectionApplies "26" ∧
    (committeeExamining → providesRequiredInformationAndDocuments)

/-- Section 28. Five-hour cap, with five-day Assembly or ten-day committee window. -/
def boundaryReportDebate (c : Context) (assemblySitting requiredFormat : Prop) (daysAfterTabling debateHours : Nat) : Prop :=
  c.sectionApplies "28" ∧
    (requiredFormat ∧ debateHours ≤ 5 ∧ ((assemblySitting ∧ daysAfterTabling ≤ 5) ∨ (¬ assemblySitting ∧ daysAfterTabling ≤ 10)))

/-- Section 29. Final boundaries and names within ten days of debate. -/
def finalBoundaryNaming (c : Context) (boundariesEstablished namesAssigned : Prop) (daysAfterDebate : Nat) : Prop :=
  c.sectionApplies "29" ∧
    (boundariesEstablished ∧ namesAssigned ∧ daysAfterDebate ≤ 10)

/-- Section 30. Gazette publication as proof of list existence and content. -/
def gazetteProofOfElectoralList (c : Context) (listPublishedInQuebecGazette : Prop) : Prop :=
  c.sectionApplies "30" ∧
    (listPublishedInQuebecGazette)

/-- Section 31. Printing of map after Gazette publication. -/
def printDivisionMap (c : Context) (publishedListInGazette mapPrinted : Prop) : Prop :=
  c.sectionApplies "31" ∧
    (publishedListInGazette → mapPrinted)

/-- Section 32. Ordinary use of new list when Legislature ends after six-month period. -/
def newDivisionListAtLegislatureEnd (c : Context) (gazettePublished legislatureEndedUnderSection6 sixMonthPeriodExpired : Prop) : Prop :=
  c.sectionApplies "32" ∧
    (gazettePublished ∧ legislatureEndedUnderSection6 ∧ sixMonthPeriodExpired)

/-- Section 33. Assignments following Gazette publication and appointments to fill remaining divisions. -/
def assignReturningOfficers (c : Context) (gazettePublication assignedEveryIncumbent appointedForEveryUnassignedDivision : Prop) : Prop :=
  c.sectionApplies "33" ∧
    (gazettePublication → assignedEveryIncumbent ∧ appointedForEveryUnassignedDivision)

/-- Section 34. Precincts and subdivisions redrawn within six months of list publication. -/
def precinctBoundariesAfterPublication (c : Context) (chiefElectoralOfficerAndReturningOfficers establishedPrecinctAndSubdivisionBoundaries basedOnNewDivisions : Prop) (monthsAfterPublication : Nat) : Prop :=
  c.sectionApplies "34" ∧
    (chiefElectoralOfficerAndReturningOfficers ∧ establishedPrecinctAndSubdivisionBoundaries ∧ basedOnNewDivisions ∧ monthsAfterPublication ≤ 6)

/-- Section 35. Polling subdivision voter count limited by prescribed maximum. -/
def pollingSubdivisionMaximum (c : Context) (electors prescribedMaximum : Nat) : Prop :=
  c.sectionApplies "35" ∧
    (electors ≤ prescribedMaximum)

/-- Section 36. Chief electoral officer prepares thoroughfare index from boundaries. -/
def electoralThoroughfareIndex (c : Context) (basedOnPrecinctAndSubdivisionBoundaries indexPreparedByChiefElectoralOfficer : Prop) : Prop :=
  c.sectionApplies "36" ∧
    (basedOnPrecinctAndSubdivisionBoundaries ∧ indexPreparedByChiefElectoralOfficer)

/-- Section 37. Transmission of relevant boundaries and index to eligible requesters. -/
def boundaryAndIndexTransmission (c : Context) (authorizedPartyRequested authorizedDivisionAuthority authorizedIndependentMember descriptionsAndIndexSent : Prop) : Prop :=
  c.sectionApplies "37" ∧
    ((authorizedPartyRequested ∨ authorizedDivisionAuthority ∨ authorizedIndependentMember) → descriptionsAndIndexSent)

/-- Section 38. Optional map of electoral precincts and polling subdivisions. -/
def optionalPrecinctMap (c : Context) (mapOfDivision showsPrecinctsAndSubdivisions : Prop) : Prop :=
  c.sectionApplies "38" ∧
    (mapOfDivision ∧ showsPrecinctsAndSubdivisions)

/-- Section 38.1. Redelimited list to qualifying parties within thirty days after section 34 deadline. -/
def redelimitedElectorListTransmission (c : Context) (authorizedRepresentedParty authorizedRequestingParty listSent : Prop) (daysAfterSection34Deadline : Nat) : Prop :=
  c.sectionApplies "38.1" ∧
    ((authorizedRepresentedParty ∨ authorizedRequestingParty) → listSent ∧ daysAfterSection34Deadline ≤ 30)

/-- Section 38.2. Annual transmission in October 1 to November 1 window for qualifying parties. -/
def annualRedelimitedElectorList (c : Context) (authorizedRepresentedParty authorizedRequestingParty sentDuringOctoberNovemberWindow : Prop) : Prop :=
  c.sectionApplies "38.2" ∧
    ((authorizedRepresentedParty ∨ authorizedRequestingParty) → sentDuringOctoberNovemberWindow)

/-- Section 38.3. Member may request one overlapping new division list at statutory times. -/
def memberRequestsOneRedelimitedDivision (c : Context) (member requestedAtStatutoryTime oneOverlappingRedelimitedDivision : Prop) : Prop :=
  c.sectionApplies "38.3" ∧
    (member ∧ requestedAtStatutoryTime ∧ oneOverlappingRedelimitedDivision)

/-- Section 38.4. No same-year annual transmission after post-September 1 redelimitation transmission. -/
def suppressAnnualListAfterLateRedelimitation (c : Context) (section38_1SentAfterSeptember1 sameYearAnnualListSent : Prop) : Prop :=
  c.sectionApplies "38.4" ∧
    (section38_1SentAfterSeptember1 → ¬ sameYearAnnualListSent)

/-- Section 38.5. Adapted application of specified elector list provisions. -/
def adaptedElectorListCrossReferences (c : Context) (appliesLastParagraph40_38_1 applies40_38_2And40_38_3 necessaryModifications : Prop) : Prop :=
  c.sectionApplies "38.5" ∧
    (appliesLastParagraph40_38_1 ∧ applies40_38_2And40_38_3 ∧ necessaryModifications)

/-- Section 40.1. Two information components of permanent list. -/
def permanentListComposition (c : Context) (electorsRegisterInformation territoriesRegisterInformation : Prop) : Prop :=
  c.sectionApplies "40.1" ∧
    (electorsRegisterInformation ∧ territoriesRegisterInformation)

/-- Section 40.2. Base personal fields and applicable outside-Québec voting entries. -/
def registerOfElectorsBaseFields (c : Context) (name domiciliaryAddress sex dateOfBirth outsideQuebecVotingEntriesWhenApplicable : Prop) : Prop :=
  c.sectionApplies "40.2" ∧
    (name ∧ domiciliaryAddress ∧ sex ∧ dateOfBirth ∧ outsideQuebecVotingEntriesWhenApplicable)

/-- Section 40.3. Provincial election and referendum territory descriptions. -/
def provincialTerritoryRegisterFields (c : Context) (electoralDivisions electoralPrecincts pollingSubdivisions : Prop) : Prop :=
  c.sectionApplies "40.3" ∧
    (electoralDivisions ∧ electoralPrecincts ∧ pollingSubdivisions)

/-- Section 40.3.1. Qualified electors may be entered in permanent list. -/
def eligiblePermanentListEntry (c : Context) (qualifiedUnderSection1 : Prop) : Prop :=
  c.sectionApplies "40.3.1" ∧
    (qualifiedUnderSection1)

/-- Section 40.4. Legally recognized information sources for updates. -/
def authorizedUpdatesToElectorInformation (c : Context) (informationFromElectorsOrAuthorizedSources : Prop) : Prop :=
  c.sectionApplies "40.4" ∧
    (informationFromElectorsOrAuthorizedSources)

/-- Section 40.5. Elector responsibility to communicate changes. -/
def electorNotifiesInformationChange (c : Context) (changeInListedElectorData communicatedToChiefElectoralOfficer : Prop) : Prop :=
  c.sectionApplies "40.5" ∧
    (changeInListedElectorData → communicatedToChiefElectoralOfficer)

/-- Section 40.6. Two supporting documents for list requests with address and Public Curator exceptions. -/
def electorListRequestDocumentation (c : Context) (entryRemovalOrCorrectionRequest currentElectorAddressChange publicCuratorTutorshipEntry : Prop) (qualifyingDocuments : Nat) : Prop :=
  c.sectionApplies "40.6" ∧
    (entryRemovalOrCorrectionRequest ∧ (currentElectorAddressChange ∨ publicCuratorTutorshipEntry ∨ 2 ≤ qualifyingDocuments))

/-- Section 40.6.1. Elector may restrict entry to selected election purpose. -/
def restrictListUseToElectionPurpose (c : Context) (electorRequested onlySelectedProvincialMunicipalOrSchoolPurpose : Prop) : Prop :=
  c.sectionApplies "40.6.1" ∧
    (electorRequested ∧ onlySelectedProvincialMunicipalOrSchoolPurpose)

/-- Section 40.6.2. Before entry verify nonduplication and plausible domicile. -/
def vetNewListEntry (c : Context) (notAlreadyEntered transmittedAddressLikelyDomicile : Prop) : Prop :=
  c.sectionApplies "40.6.2" ∧
    (notAlreadyEntered ∧ transmittedAddressLikelyDomicile)

/-- Section 40.7. Authority for Québec health insurance registry change information. -/
def healthInsuranceDataUpdateAuthority (c : Context) (registeredElector changedNameAddressBirthDateOrSex : Prop) : Prop :=
  c.sectionApplies "40.7" ∧
    (registeredElector ∧ changedNameAddressBirthDateOrSex)

/-- Section 40.7.0.1. Electoral information from school service centres under E-2.3, s. 11.2. -/
def schoolCentreInformationAuthority (c : Context) (informationFromSchoolServiceCentres underSchoolElectionsSection11_2 : Prop) : Prop :=
  c.sectionApplies "40.7.0.1" ∧
    (informationFromSchoolServiceCentres ∧ underSchoolElectionsSection11_2)

/-- Section 40.7.1. Disqualification field transfer from Public Curator. -/
def publicCuratorDisqualificationInformation (c : Context) (judgmentUnderCivilCode288 votingDisqualified informationFromPublicCurator : Prop) : Prop :=
  c.sectionApplies "40.7.1" ∧
    (judgmentUnderCivilCode288 ∧ votingDisqualified ∧ informationFromPublicCurator)

/-- Section 40.7.2. Necessary federal register information for provincial list update. -/
def federalRegisterUpdateAuthority (c : Context) (requiredToUpdateProvincialPermanentList fromFederalChiefElectoralOfficer : Prop) : Prop :=
  c.sectionApplies "40.7.2" ∧
    (requiredToUpdateProvincialPermanentList ∧ fromFederalChiefElectoralOfficer)

/-- Section 40.8. Authorized identification data from federal department on new adult Canadian citizens domiciled in Québec. -/
def federalCitizenshipDataAuthority (c : Context) (adult domiciledQuebec newlyCanadian citizenshipDepartmentSource : Prop) : Prop :=
  c.sectionApplies "40.8" ∧
    (adult ∧ domiciledQuebec ∧ newlyCanadian ∧ citizenshipDepartmentSource)

/-- Section 40.9. Entry and written notice for adult newly identified citizen. -/
def newCitizenListEntry (c : Context) (adult qualifyingNewCitizenSource nameEntered writtenNotice : Prop) : Prop :=
  c.sectionApplies "40.9" ∧
    (adult ∧ qualifyingNewCitizenSource → nameEntered ∧ writtenNotice)

/-- Section 40.9.1. Notice and conditions for entry where elector reaches voting age. -/
def newlyAdultListEntryNotice (c : Context) (healthInsuranceAuthorityAgeNotice personNotifiedInWriting optedOutOrIneligible returnedUndelivered : Prop) : Prop :=
  c.sectionApplies "40.9.1" ∧
    (healthInsuranceAuthorityAgeNotice ∧ personNotifiedInWriting ∧ ¬ optedOutOrIneligible ∧ ¬ returnedUndelivered)

/-- Section 40.10. May contact elector to confirm local list revision before updating permanent list. -/
def confirmLocalListRevision (c : Context) (municipalOrSchoolElectionOrReferendumListChangedOnRevision beforePermanentListUpdate : Prop) : Prop :=
  c.sectionApplies "40.10" ∧
    (municipalOrSchoolElectionOrReferendumListChangedOnRevision ∧ beforePermanentListUpdate)

/-- Section 40.10.1. Mandatory removal on listed death or disqualification grounds. -/
def permanentListRemovalDuty (c : Context) (confirmedDeath deprivedUnderElectionOrReferendumAct disqualifiedUnderCivilCode288 removed : Prop) : Prop :=
  c.sectionApplies "40.10.1" ∧
    ((confirmedDeath ∨ deprivedUnderElectionOrReferendumAct ∨ disqualifiedUnderCivilCode288) → removed)

/-- Section 40.10.2. Maximum five-year retention following wrong-address removal pending confirmation. -/
def retainWrongAddressElectorData (c : Context) (revisorsConfirmedRemovalForWrongDomicile newAddressConfirmed : Prop) (elapsedYears : Nat) : Prop :=
  c.sectionApplies "40.10.2" ∧
    (revisorsConfirmedRemovalForWrongDomicile ∧ ¬ newAddressConfirmed ∧ elapsedYears ≤ 5)

/-- Section 40.11. Government verification order following parliamentary recommendation. -/
def governmentListVerification (c : Context) (parliamentaryCommitteeRecommended governmentOrdered authorizedVerificationMeans : Prop) : Prop :=
  c.sectionApplies "40.11" ∧
    (parliamentaryCommitteeRecommended ∧ governmentOrdered ∧ authorizedVerificationMeans)

/-- Section 40.12. Update territory information following boundary-description changes. -/
def territoryRegisterUpdates (c : Context) (changedTerritorialDescription matchingRegisterUpdates : Prop) : Prop :=
  c.sectionApplies "40.12" ∧
    (changedTerritorialDescription → matchingRegisterUpdates)

/-- Section 40.12.1. Permanent revision board within chief electoral office. -/
def establishPermanentRevisionBoard (c : Context) (establishedByChiefElectoralOfficer withinOffice forContinuousUpdates : Prop) : Prop :=
  c.sectionApplies "40.12.1" ∧
    (establishedByChiefElectoralOfficer ∧ withinOffice ∧ forContinuousUpdates)

/-- Section 40.12.2. Three members including chair appointed by chief electoral officer. -/
def permanentRevisionBoardSize (c : Context) (members : Nat) (chairAmongMembers appointedByChiefElectoralOfficer : Prop) : Prop :=
  c.sectionApplies "40.12.2" ∧
    (members = 3 ∧ chairAmongMembers ∧ appointedByChiefElectoralOfficer)

/-- Section 40.12.4. Substitute for absence or inability. -/
def appointPermanentRevisionSubstitute (c : Context) (memberAbsentOrUnable chiefElectoralOfficerAppointedSubstitute : Prop) : Prop :=
  c.sectionApplies "40.12.4" ∧
    (memberAbsentOrUnable → chiefElectoralOfficerAppointedSubstitute)

/-- Section 40.12.5. Five-year maximum term. -/
def permanentRevisionBoardTerm (c : Context) (termYears : Nat) : Prop :=
  c.sectionApplies "40.12.5" ∧
    (termYears ≤ 5)

/-- Section 40.12.6. Government regulation fixes remuneration and expenses tariff. -/
def permanentRevisionBoardTariff (c : Context) (remunerationAndExpenses establishedByGovernmentRegulation : Prop) : Prop :=
  c.sectionApplies "40.12.6" ∧
    (remunerationAndExpenses ∧ establishedByGovernmentRegulation)

/-- Section 40.12.7. Chair convenes when appropriate. -/
def permanentRevisionBoardConvocation (c : Context) (chairConsidersAppropriate chairConvenes : Prop) : Prop :=
  c.sectionApplies "40.12.7" ∧
    (chairConsidersAppropriate → chairConvenes)

/-- Section 40.12.8. Default Québec or Montréal office or authorized alternative venue. -/
def permanentRevisionBoardLocation (c : Context) (officeQuebecOrMontreal otherPlaceAuthorizedByChiefElectoralOfficer : Prop) : Prop :=
  c.sectionApplies "40.12.8" ∧
    (officeQuebecOrMontreal ∨ otherPlaceAuthorizedByChiefElectoralOfficer)

/-- Section 40.12.9. Two-member quorum. -/
def permanentRevisionBoardQuorum (c : Context) (present : Nat) : Prop :=
  c.sectionApplies "40.12.9" ∧
    (2 ≤ present)

/-- Section 40.12.10. Duty to abstain and withdraw if adapted recusal ground applies. -/
def permanentRevisionRecusal (c : Context) (adaptedRecusalGround abstainsFromDeliberationAndDecision withdrawsDuringDebateAndVote : Prop) : Prop :=
  c.sectionApplies "40.12.10" ∧
    (adaptedRecusalGround → abstainsFromDeliberationAndDecision ∧ withdrawsDuringDebateAndVote)

/-- Section 40.12.11. Personnel and needed teams of two revising officers after chair consultation. -/
def permanentRevisionBoardStaff (c : Context) (necessaryPersonnelMadeAvailable additionalTeamsNeeded consultsChair requestsReturningOfficerTeamsOfTwo : Prop) : Prop :=
  c.sectionApplies "40.12.11" ∧
    (necessaryPersonnelMadeAvailable ∧ (additionalTeamsNeeded → consultsChair ∧ requestsReturningOfficerTeamsOfTwo))

/-- Section 40.12.12. Referral jurisdiction of permanent revision board. -/
def permanentRevisionBoardDecidesReferrals (c : Context) (chiefElectoralOfficerReferral relatesToPermanentListUpdate boardDecides : Prop) : Prop :=
  c.sectionApplies "40.12.12" ∧
    (chiefElectoralOfficerReferral ∧ relatesToPermanentListUpdate → boardDecides)

/-- Section 40.12.13. Sections 209 and 212–216 apply with necessary modifications. -/
def adaptedPermanentRevisionProvisions (c : Context) (applies209And212Through216 necessaryModifications : Prop) : Prop :=
  c.sectionApplies "40.12.13" ∧
    (applies209And212Through216 ∧ necessaryModifications)

end QuebecLaw.ProvincialElections.Provisions001To080
