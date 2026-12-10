namespace QuebecLaw.MunicipalTransitAuthorities.Provisions001To038

/-- S-30.1 was repealed on 2001-12-31. Verify that the archived wording of
    the specific section applies to the event before invoking its model. -/
def historicalApplicability (eventDate : Nat) (archivedWordingVerified : Prop) : Prop :=
  eventDate < 20011231 ∧ archivedWordingVerified

/-- Section 1. Bus definition includes equipped motor vehicles meeting eight-person threshold. -/
def busSeatCapacityGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (motorVehicleEquipped : Prop) (simultaneousPassengers : Nat) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (motorVehicleEquipped ∧ 8 ≤ simultaneousPassengers)

/-- Section 2. Municipality may request Government-ordered feasibility study by resolution to Minister. -/
def constitutionStudyRequestGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (municipality actsByResolution addressedToMinister : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (municipality ∧ actsByResolution ∧ addressedToMinister)

/-- Section 3. Ministerial advice and governmental order specifying name and jurisdictional territory. -/
def governmentConstitutionOrderGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (ministerAdvises governmentOrders statesNameAndTerritory : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (ministerAdvises ∧ governmentOrders ∧ statesNameAndTerritory)

/-- Section 4. Legal personality of constituted transit authority. -/
def transitAuthorityHasLegalPersonality
    (eventDate : Nat) (archivedWordingVerified : Prop) (constitutedUnderSection3 : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (constitutedUnderSection3)

/-- Section 5. Head office or transfer must stay in territory, by by-law with Gazette notice. -/
def headOfficeLocationGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (withinTerritory fixedByBylaw gazetteNoticePublished : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (withinTerritory ∧ fixedByBylaw ∧ gazetteNoticePublished)

/-- Section 6. Post-debt residual property vests in jurisdictional municipality or municipalities subject to applicable government allocation. -/
def dissolvedAuthorityVestingGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (authorityDissolved debtsPaid coveredTerritorialMunicipality applicableGovernmentAllocation : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (authorityDissolved ∧ debtsPaid ∧ coveredTerritorialMunicipality ∧ applicableGovernmentAllocation)

/-- Section 7. Municipal board comprises three municipal councillors designated by resolution. -/
def municipalDirectorComposition
    (eventDate : Nat) (archivedWordingVerified : Prop) (allMunicipalCouncillors designatedByMunicipalResolution : Prop) (members : Nat) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (allMunicipalCouncillors ∧ designatedByMunicipalResolution ∧ members = 3)

/-- Section 8. Two councillors per municipality ordinarily, one each from ten municipalities onward, appointed by resolutions. -/
def intermunicipalRepresentativesPerMunicipality
    (eventDate : Nat) (archivedWordingVerified : Prop) (designatedByResolutions qualifyingMunicipalCouncillors : Prop) (municipalities representatives : Nat) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (designatedByResolutions ∧ qualifyingMunicipalCouncillors ∧ representatives = (if 10 ≤ municipalities then 1 else 2))

/-- Section 9. Director gives address for communications in writing within 15 days of secretary appointment. -/
def directorAddressNoticeTimely
    (eventDate : Nat) (archivedWordingVerified : Prop) (writtenToSecretary : Prop) (daysSinceSecretaryAppointment : Nat) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (writtenToSecretary ∧ daysSinceSecretaryAppointment ≤ 15)

/-- Section 10. Initial appointment meeting within 30 days of publication with ministerial chairing. -/
def firstMeetingAppointmentGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (ministerOrDesigneeChairs electsChair appointsSecretary fixesSalary : Prop) (daysSinceOrderPublication : Nat) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (ministerOrDesigneeChairs ∧ electsChair ∧ appointsSecretary ∧ fixesSalary ∧ daysSinceOrderPublication ≤ 30)

/-- Section 11. Resolution on manager and salary requires two-thirds of members within 90 days of order publication. -/
def generalManagerAppointmentGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (resolutionDesignatesManagerAndFixesSalary : Prop) (daysSinceOrderPublication favorable members : Nat) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (resolutionDesignatesManagerAndFixesSalary ∧ daysSinceOrderPublication ≤ 90 ∧ 0 < members ∧ favorable ≤ members ∧ 2 * members ≤ 3 * favorable)

/-- Section 12. General manager may speak at discussions without vote. -/
def generalManagerBoardParticipation
    (eventDate : Nat) (archivedWordingVerified : Prop) (participatesInDiscussion votes : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (participatesInDiscussion ∧ ¬ votes)

/-- Section 13. Manager role incompatible with council membership within authority territory. -/
def generalManagerCouncilIncompatibility
    (eventDate : Nat) (archivedWordingVerified : Prop) (generalManager localCouncillorInAuthorityTerritory : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (generalManager ∧ localCouncillorInAuthorityTerritory)

/-- Section 14. Loss of municipal council membership ordinarily ends directorship, with reelection and oath exception at term expiry. -/
def directorshipLost
    (eventDate : Nat) (archivedWordingVerified : Prop) (ceasesDesignatingCouncilMembership reelectedAtNextElection timelyRequiredOath : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (ceasesDesignatingCouncilMembership ∧ ¬ (reelectedAtNextElection ∧ timelyRequiredOath))

/-- Section 15. Director resignation requires written notice and vacancy follows acceptance. -/
def directorResignationCreatesVacancy
    (eventDate : Nat) (archivedWordingVerified : Prop) (writtenNoticeFiledWithSecretary authorityAccepts : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (writtenNoticeFiledWithSecretary ∧ authorityAccepts)

/-- Section 16. Director vacancy filled within thirty days. -/
def fillDirectorVacancyDeadline
    (eventDate : Nat) (archivedWordingVerified : Prop) (elapsedDays : Nat) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (elapsedDays ≤ 30)

/-- Section 17. Secretary and manager terms may not exceed four years and may be renewed. -/
def secretaryOrManagerTermGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (years : Nat) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (years ≤ 4)

/-- Section 18. Secretary and manager swear faithful performance before chair before taking office. -/
def preOfficeOathGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (secretaryOrManager oathBeforeChair beforeTakingOffice : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (secretaryOrManager ∧ oathBeforeChair ∧ beforeTakingOffice)

/-- Section 19. Specified adapted Cities and Towns Act protections apply to non-Labour Code personnel meeting tenure or prior-role test. -/
def citiesAndTownsEmployeeProtectionGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (authorityOfficerOrEmployee labourCodeEmployee incumbentSixMonths priorCoveredPosition : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (authorityOfficerOrEmployee ∧ ¬ labourCodeEmployee ∧ (incumbentSixMonths ∨ priorCoveredPosition))

/-- Section 20. Public board meeting and two-thirds quorum. -/
def directorsMeetingQuorum
    (eventDate : Nat) (archivedWordingVerified : Prop) (present members : Nat) (publicMeeting : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (publicMeeting ∧ 0 < members ∧ present ≤ members ∧ 2 * members ≤ 3 * present)

/-- Section 21. Chair or designated replacement has casting vote on tie. -/
def castingVoteGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (tie chairPresent section22ReplacementPresides : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (tie ∧ (chairPresent ∨ section22ReplacementPresides))

/-- Section 22. Secretary presides temporarily until meeting appoints a director by resolution. -/
def replacementChairGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (chairAbsentOrUnable secretaryPresidesUntilDesignation memberChosenByMeetingResolution : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (chairAbsentOrUnable ∧ secretaryPresidesUntilDesignation ∧ memberChosenByMeetingResolution)

/-- Section 23. Four special request pathways, including written request of at least 250 users. -/
def requestedMeetingRequired
    (eventDate : Nat) (archivedWordingVerified : Prop) (chairRequests writtenMemberRequestReachesOneThird writtenUserRequest complaintsOfficeRequests : Prop) (usersRequesting : Nat) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (chairRequests ∨ writtenMemberRequestReachesOneThird ∨ (writtenUserRequest ∧ 250 ≤ usersRequesting) ∨ complaintsOfficeRequests)

/-- Section 23.1. Written matter request with at least 150 residents and at least ten days' lead time. -/
def residentAgendaRequestGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (writtenAndDeliveredToSecretary : Prop) (signingResidents daysBeforeMeeting : Nat) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (writtenAndDeliveredToSecretary ∧ 150 ≤ signingResidents ∧ 10 ≤ daysBeforeMeeting)

/-- Section 23.2. Ordinary one-hour maximum unless board decides otherwise. -/
def questionPeriodDurationGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (minutes : Nat) (boardDecidesOtherwise : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (minutes ≤ 60 ∨ boardDecidesOtherwise)

/-- Section 24. One vote per municipal transit authority director. -/
def municipalDirectorVoteCount
    (eventDate : Nat) (archivedWordingVerified : Prop) (municipalDirector : Prop) (votes : Nat) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (municipalDirector ∧ votes = 1)

/-- Section 25. Population-based vote allocation with another vote only for remainder over 500. -/
def intermunicipalDirectorVoteCount
    (eventDate : Nat) (archivedWordingVerified : Prop) (municipalPopulation votes : Nat) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (votes = municipalPopulation / 1000 + (if 500 < municipalPopulation % 1000 then 1 else 0))

/-- Section 26. Attending director must vote on division. -/
def attendingDirectorMustVote
    (eventDate : Nat) (archivedWordingVerified : Prop) (attendingDirector division : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (attendingDirector ∧ division)

/-- Section 28. Authority fixes and pays director remuneration with government approval. -/
def directorRemunerationGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (authorityFixes governmentApproves authorityPays : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (authorityFixes ∧ governmentApproves ∧ authorityPays)

/-- Section 29. Ordinary majority plus at least half of represented votes outside largest municipality for intermunicipal authorities with at least four municipalities. -/
def boardDecisionVoteGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (ordinaryRuleApplies : Prop) (castFor votesOfPresent : Nat) (largeIntermunicipalAuthority : Prop) (otherVotesFor otherVotesOfPresent : Nat) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (ordinaryRuleApplies ∧ castFor ≤ votesOfPresent ∧ votesOfPresent < 2 * castFor ∧ (largeIntermunicipalAuthority → otherVotesFor ≤ otherVotesOfPresent ∧ otherVotesOfPresent ≤ 2 * otherVotesFor))

/-- Section 30. Records of votes and proceedings entered, approved and signed. -/
def minutesPreparationGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (enteredBySecretary readAndApprovedAtNextMeeting signedByChair signedBySecretary : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (enteredBySecretary ∧ readAndApprovedAtNextMeeting ∧ signedByChair ∧ signedBySecretary)

/-- Section 31. Both signatures required for original authenticity. -/
def authenticOriginalGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (signedByChair signedBySecretary : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (signedByChair ∧ signedBySecretary)

/-- Section 32. Any person can inspect covered records during working hours. -/
def recordInspectionGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (authorityRecord withSecretary regularWorkingHours : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (authorityRecord ∧ withSecretary ∧ regularWorkingHours)

/-- Section 33. Secretary sends requested covered copy free to municipality in territory. -/
def municipalityDocumentCopyDuty
    (eventDate : Nat) (archivedWordingVerified : Prop) (municipalityWithinTerritory demanded documentInRecords : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (municipalityWithinTerritory ∧ demanded ∧ documentInRecords)

/-- Section 34. Board instrument changed only by another by-law, resolution or order. -/
def boardInstrumentChangeFormGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (boardBylawResolutionOrOrder repealedOrAmendedByAnotherCoveredInstrument : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (boardBylawResolutionOrOrder ∧ repealedOrAmendedByAnotherCoveredInstrument)

/-- Section 35. Default entry into force upon office posting where authorization not required. -/
def ordinaryBoardInstrumentCommencement
    (eventDate : Nat) (archivedWordingVerified : Prop) (postedAtAuthorityOffice authorizationRequired : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (postedAtAuthorityOffice ∧ ¬ authorizationRequired)

/-- Section 36. Copy of every adopted instrument forwarded to Minister without delay. -/
def boardInstrumentSentToMinister
    (eventDate : Nat) (archivedWordingVerified : Prop) (boardPassedInstrument copySentWithoutDelay : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (boardPassedInstrument → copySentWithoutDelay)


end QuebecLaw.MunicipalTransitAuthorities.Provisions001To038
