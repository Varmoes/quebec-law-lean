namespace QuebecLaw.CreeInuitNaskapiEducation.Provisions701To750

/-- Verify archived edition and territorial and institutional applicability. -/
structure Applicability where
  verifiedArchivedEdition : Prop

/-- I-14, s. 590. Community education administrator hiring following local school committee recommendation. -/
def communityAdministratorHiringGate (law : Applicability)
    (boardHires : Prop)
    (communityElementaryOrHighSchoolCommitteeRecommended : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (boardHires ∧ communityElementaryOrHighSchoolCommitteeRecommended)

/-- I-14, s. 591. Coverage of expenses for official meetings outside community of residence. -/
def committeeExpenseReimbursementDuty (law : Applicability)
    (officialCommitteeMeetingOutsideCommunityOfResidence : Prop)
    (eligibleTravelLodgingOrMealExpenseUnderByLaw : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (officialCommitteeMeetingOutsideCommunityOfResidence ∧ eligibleTravelLodgingOrMealExpenseUnderByLaw)

/-- I-14, s. 592. Continuation tied to Agreement articles 16.0.22–16.0.25. -/
def agreementProgramsContinuation (law : Applicability)
    (classifiedProgramServiceObligationOrFunding : Prop)
    (continuationFollowsCitedAgreementArticles : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (classifiedProgramServiceObligationOrFunding ∧ continuationFollowsCitedAgreementArticles)

/-- I-14, s. 593. Board is not obliged to levy school taxes. -/
def noSchoolTaxLevyObligation (law : Applicability)
    (sectionBoard : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (sectionBoard)

/-- I-14, s. 594. Budget reflects geographical and population characteristics and statutory items. -/
def boardBudgetFeatures (law : Applicability)
    (locationAndPopulationConsidered : Prop)
    (applicableStatutoryBudgetItemsProvided : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (locationAndPopulationConsidered ∧ applicableStatutoryBudgetItemsProvided)

/-- I-14, s. 595. Annual capital and operating budget linked to Agreement financing. -/
def agreementBudgetFinancing (law : Applicability)
    (annualOperatingAndCapitalBudget : Prop)
    (financedAsProvidedInAgreement16_0_28 : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (annualOperatingAndCapitalBudget ∧ financedAsProvidedInAgreement16_0_28)

/-- I-14, s. 596. School board by-law and ministerial submission for school public notice rules despite §281. -/
def localPublicNoticeByLawGate (law : Applicability)
    (schoolBoardAdoptsSchoolNoticeByLaw : Prop)
    (submittedToMinisterForApproval : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (schoolBoardAdoptsSchoolNoticeByLaw ∧ submittedToMinisterForApproval)

/-- I-14, s. 597. Local bargaining and consultation with provincial reservation for basic salary, benefits and workload. -/
def localEmploymentNegotiation (law : Applicability)
    (boardEmployeeConditions : Prop)
    (reservedProvincialTerm : Prop)
    (ministerConsulted : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (boardEmployeeConditions ∧ ¬ reservedProvincialTerm ∧ ministerConsulted)

/-- I-14, s. 598. Government's power to amend compulsory attendance for covered persons by regulation. -/
def attendanceRegulatoryPower (law : Applicability)
    (personWithinCoveredClassAndBoardJurisdiction : Prop)
    (regulationAmendsCompulsoryAttendance : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (personWithinCoveredClassAndBoardJurisdiction ∧ regulationAmendsCompulsoryAttendance)

/-- I-14, s. 599. Posting, content and timing of public notice. -/
def localPublicPosting (law : Applicability)
    (postedInLocalPublicPlace : Prop)
    (purposeExplained : Prop)
    (postedWithinPrescribedPeriodOrAsSoonAsPossible : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (postedInLocalPublicPlace ∧ purposeExplained ∧ postedWithinPrescribedPeriodOrAsSoonAsPossible)

/-- I-14, s. 600. Classified definition links to V-6.1, C-67 and Québec north of the 55th parallel with the municipality-context qualification. -/
def partDefinitionScope (law : Applicability)
    (regionalGovernmentMunicipalityAgreementOrTerritory : Prop)
    (correspondsToStatutoryReferent : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (regionalGovernmentMunicipalityAgreementOrTerritory ∧ correspondsToStatutoryReferent)

/-- I-14, s. 601. Erection order effect on adoption or the specified later date. -/
def kativikErectionOrderEffect (law : Applicability)
    (governmentErectionOrder : Prop)
    (elapsedFromOrderOrLaterSpecifiedDate : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (governmentErectionOrder ∧ elapsedFromOrderOrLaterSpecifiedDate)

/-- I-14, s. 602. Establishment and qualified succession on erection of Kativik school municipality. -/
def kativikBoardSuccession (law : Applicability)
    (schoolMunicipalityErected : Prop)
    (successionSubjectTo676 : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (schoolMunicipalityErected ∧ successionSubjectTo676)

/-- I-14, s. 603. Kativik commissioner representation during valid community option. -/
def chisasibiInuitKativikRepresentation (law : Applicability)
    (chisasibiInuitCommunity : Prop)
    (optionForKativikMadeUnderMinisterInstructions : Prop)
    (optionContinues : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (chisasibiInuitCommunity ∧ optionForKativikMadeUnderMinisterInstructions ∧ optionContinues)

/-- I-14, s. 604. Kativik Part prevails on inconsistency with otherwise applicable Québec laws. -/
def kativikPartPriority (law : Applicability)
    (generalQuebecLawInconsistentWithPart : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (generalQuebecLawInconsistentWithPart)

/-- I-14, s. 605. Post-secondary agreements for persons in jurisdiction with annual budget approval. -/
def postSecondaryAgreementGate (law : Applicability)
    (beneficiariesWithinBoardJurisdiction : Prop)
    (ministerApprovedAnnualBudget : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (beneficiariesWithinBoardJurisdiction ∧ ministerApprovedAnnualBudget)

/-- I-14, s. 606. Council represents board and administers its affairs. -/
def councilRepresentsAndAdministers (law : Applicability)
    (councilRepresentsBoard : Prop)
    (councilAdministersAffairs : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (councilRepresentsBoard ∧ councilAdministersAffairs)

/-- I-14, s. 607. Enactments are passed by Council in session. -/
def boardEnactmentGate (law : Applicability)
    (ordinanceResolutionOrOtherEnactment : Prop)
    (passedByCouncilInSession : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (ordinanceResolutionOrOtherEnactment ∧ passedByCouncilInSession)

/-- I-14, s. 608. Municipal representation and separate regional councillor delegate. -/
def councilRepresentationComplies (law : Applicability)
    (oneCommissionerPerMunicipality : Prop)
    (regionalCouncilDelegatedOneCouncillorByResolution : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (oneCommissionerPerMunicipality ∧ regionalCouncilDelegatedOneCouncillorByResolution)

/-- I-14, s. 609. Council resolves Council and executive meeting locations. -/
def meetingPlaceDecision (law : Applicability)
    (councilResolution : Prop)
    (determinesCouncilAndExecutiveMeetingPlaces : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (councilResolution ∧ determinesCouncilAndExecutiveMeetingPlaces)

/-- I-14, s. 610. One vote per Council member and regional delegate subject to §181. -/
def ordinaryCouncilVote (law : Applicability)
    (coveredCouncilMemberOrRegionalDelegate : Prop)
    (subjectTo181 : Prop)
    (votes : Nat) : Prop :=
  law.verifiedArchivedEdition ∧ (coveredCouncilMemberOrRegionalDelegate ∧ subjectTo181 ∧ votes = 1)

/-- I-14, s. 611. Delegated interim exercise after consultation pending reorganization. -/
def interimAdministratorDelegation (law : Applicability)
    (noCommissionerQuorum : Prop)
    (boardNotReorganized : Prop)
    (regionalGovernmentConsulted : Prop)
    (ministerAppointedAdministratorAndDelegated : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (noCommissionerQuorum ∧ boardNotReorganized ∧ regionalGovernmentConsulted ∧ ministerAppointedAdministratorAndDelegated)

/-- I-14, s. 612. Four selected commissioners plus an ex officio regional councillor, designated officers. -/
def executiveComposition (law : Applicability)
    (appointedCommissioners : Nat)
    (regionalCouncillorExOfficio : Prop)
    (councilDesignatedPresidentAndVicePresident : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (appointedCommissioners = 4 ∧ regionalCouncillorExOfficio ∧ councilDesignatedPresidentAndVicePresident)

/-- I-14, s. 613. Three executive members for quorum. -/
def executiveQuorum (law : Applicability)
    (membersPresent : Nat) : Prop :=
  law.verifiedArchivedEdition ∧ (3 ≤ membersPresent)

/-- I-14, s. 613.1. Remote participation with majority consent, physical quorum, president and oral communication. -/
def remoteOrdinaryParticipationGate (law : Applicability)
    (majorityPresentConsents : Prop)
    (physicalQuorum : Prop)
    (presidentPhysicallyPresent : Prop)
    (allParticipantsCanCommunicateOrally : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (majorityPresentConsents ∧ physicalQuorum ∧ presidentPhysicallyPresent ∧ allParticipantsCanCommunicateOrally)

/-- I-14, s. 613.2. Emergency special remote meeting requirements. -/
def remoteEmergencyMeetingGate (law : Applicability)
    (emergencySpecialMeeting : Prop)
    (allCommissionersConsent : Prop)
    (allCanCommunicateOrally : Prop)
    (calledByDirectorGeneral : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (emergencySpecialMeeting ∧ allCommissionersConsent ∧ allCanCommunicateOrally ∧ calledByDirectorGeneral)

/-- I-14, s. 614. Full-time chair with exceptions for committee or regional council roles. -/
def executiveChairEmploymentRule (law : Applicability)
    (fullTimeForBoard : Prop)
    (otherRemunerativeRoleOrPublicOffice : Prop)
    (permittedCommitteeOrRegionalCouncillorRole : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (fullTimeForBoard ∧ (otherRemunerativeRoleOrPublicOffice → permittedCommitteeOrRegionalCouncillorRole))

/-- I-14, s. 615. Ordinary candidate eligibility and 36-month residence. -/
def ordinaryCommissionerEligibility (law : Applicability)
    (adultCanadianNaturalPersonWithoutDisqualification : Prop)
    (representsMunicipalityOfResidence : Prop)
    (monthsDomiciledOrOrdinarilyResidentInSchoolMunicipality : Nat) : Prop :=
  law.verifiedArchivedEdition ∧ (adultCanadianNaturalPersonWithoutDisqualification ∧ representsMunicipalityOfResidence ∧ 36 ≤ monthsDomiciledOrOrdinarilyResidentInSchoolMunicipality)

/-- I-14, s. 616. Disqualification grounds using classified consequences of convictions and disclosure. -/
def commissionerDisqualification (law : Applicability)
    (citedMunicipalClass qualifiedConviction holdsBoardMoney suretyForEmployee undisclosedDisqualifyingConsideration : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (citedMunicipalClass ∨ qualifiedConviction ∨ holdsBoardMoney ∨ suretyForEmployee ∨ undisclosedDisqualifyingConsideration)

/-- I-14, s. 617. Contract bar, continuing posting and classified exceptions. -/
def boardContractDisqualification (law : Applicability)
    (qualifyingBoardContract : Prop)
    (allContractDescriptionsContinuouslyPostedAtBothOffices : Prop)
    (teacherConsortOrShareholderException : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (qualifyingBoardContract ∧ ¬ allContractDescriptionsContinuouslyPostedAtBothOffices ∧ ¬ teacherConsortOrShareholderException)

/-- I-14, s. 618. Eligibility and continuous qualifications for office. -/
def officeQualification (law : Applicability)
    (eligible : Prop)
    (partQualificationsMaintained : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (eligible ∧ partQualificationsMaintained)

/-- I-14, s. 619. Effective electoral list and absence of disqualification throughout stated times. -/
def rightToVote (law : Applicability)
    (naturalPersonOnListUsedAtPoll : Prop)
    (noDisqualificationDuringPreparationAndVote : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (naturalPersonOnListUsedAtPoll ∧ noDisqualificationDuringPreparationAndVote)

/-- I-14, s. 620. Ordinary registration right after 12 months of residence or domicile. -/
def ordinaryElectoralListEligibility (law : Applicability)
    (adultCanadianCitizen : Prop)
    (monthsResidentOrDomiciledBeforeElection : Nat) : Prop :=
  law.verifiedArchivedEdition ∧ (adultCanadianCitizen ∧ 12 ≤ monthsResidentOrDomiciledBeforeElection)

/-- I-14, s. 621. Minister may change §620 periods for newly constituted municipality within twelve months. -/
def electorResidencePeriodChange (law : Applicability)
    (newMunicipality : Prop)
    (monthsFollowingConstitution : Nat) : Prop :=
  law.verifiedArchivedEdition ∧ (newMunicipality ∧ monthsFollowingConstitution ≤ 12)

/-- I-14, s. 622. First election date set by resolution within three months after erection. -/
def firstSchoolElectionComplies (law : Applicability)
    (newSchoolMunicipality : Prop)
    (dateFixedByCouncilResolution : Prop)
    (monthsAfterErection : Nat) : Prop :=
  law.verifiedArchivedEdition ∧ (newSchoolMunicipality ∧ dateFixedByCouncilResolution ∧ monthsAfterErection ≤ 3)

/-- I-14, s. 622.1. Board ordinance may change election procedure in §§623–647. -/
def electionProcedureOrdinanceScope (law : Applicability)
    (schoolBoardOrdinance : Prop)
    (amendsOrReplacesSections623To647Procedure : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (schoolBoardOrdinance ∧ amendsOrReplacesSections623To647Procedure)

/-- I-14, s. 623. Municipal secretary-treasurer presides. -/
def electionPresidingOfficerScope (law : Applicability)
    (municipalSecretaryTreasurer : Prop)
    (electionUnderPart : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (municipalSecretaryTreasurer ∧ electionUnderPart)

/-- I-14, s. 624. Preparation, public deposit, revision window and board composition. -/
def electoralListRevision (law : Applicability)
    (preparedBetweenJuly1AndAugust1 : Prop)
    (depositedAugust1 : Prop)
    (revisedBetweenAugust1And15 : Prop)
    (presidingOfficerAndTwoEligibleAppointees : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (preparedBetweenJuly1AndAugust1 ∧ depositedAugust1 ∧ revisedBetweenAugust1And15 ∧ presidingOfficerAndTwoEligibleAppointees)

/-- I-14, s. 625. Who may seek list changes, written application and filing window. -/
def electoralListApplication (law : Applicability)
    (qualifiedApplicantBelievesOmittedOrWrongfullyEntered : Prop)
    (writtenApplicationAtMunicipalOffice : Prop)
    (filedBetweenAugust1And15 : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (qualifiedApplicantBelievesOmittedOrWrongfullyEntered ∧ writtenApplicationAtMunicipalOffice ∧ filedBetweenAugust1And15)

/-- I-14, s. 626. Review, hearing and authentication of revised entries. -/
def revisionDecisionProcess (law : Applicability)
    (writtenApplicationConsidered : Prop)
    (partiesHeard : Prop)
    (listChangesInitialed : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (writtenApplicationConsidered ∧ partiesHeard ∧ listChangesInitialed)

/-- I-14, s. 627. Actual injustice necessary for invalidity caused by an informality. -/
def electoralListInformalityInvalidates (law : Applicability)
    (statutoryInformality : Prop)
    (actualInjusticeResults : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (statutoryInformality ∧ actualInjusticeResults)

/-- I-14, s. 628. Notice date and three required subjects. -/
def electionNoticeComplies (law : Applicability)
    (publishedOnJuly1 : Prop)
    (nominationPlaceDayAndHour : Prop)
    (pollDayIfHeld : Prop)
    (deputyAndClerkAppointments : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (publishedOnJuly1 ∧ nominationPlaceDayAndHour ∧ pollDayIfHeld ∧ deputyAndClerkAppointments)

/-- I-14, s. 629. Nomination window on last Wednesday of August, between 13:00 and 17:00. -/
def nominationHourWindow (law : Applicability)
    (lastWednesdayOfAugust : Prop)
    (hour : Nat) : Prop :=
  law.verifiedArchivedEdition ∧ (lastWednesdayOfAugust ∧ 13 ≤ hour ∧ hour ≤ 17)

/-- I-14, s. 630. Nomination group of three qualified listed electors. -/
def nominationElectorGroup (law : Applicability)
    (eligibleElectorsOnEffectiveList : Nat) : Prop :=
  law.verifiedArchivedEdition ∧ (eligibleElectorsOnEffectiveList = 3)

/-- I-14, s. 631. Candidate declaration and written consent. -/
def nominationPapersComply (law : Applicability)
    (candidateDeclaresCitizenshipAndQualification : Prop)
    (candidateWrittenConsentFiled : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (candidateDeclaresCitizenshipAndQualification ∧ candidateWrittenConsentFiled)

/-- I-14, s. 632. Single nominee at close elected by operation of law. -/
def unopposedElectionResult (law : Applicability)
    (nominationClosed : Prop)
    (nominees : Nat) : Prop :=
  law.verifiedArchivedEdition ∧ (nominationClosed ∧ nominees = 1)

/-- I-14, s. 633. Withdrawal by declaration before close. -/
def candidateWithdrawalGate (law : Applicability)
    (beforePollClose : Prop)
    (declarationFiledWithPresidingOfficer : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (beforePollClose ∧ declarationFiledWithPresidingOfficer)

/-- I-14, s. 634. Referral and recommendation trigger for Minister's appointment. -/
def commissionerAppointmentReferral (law : Applicability)
    (noNominationAtClose : Prop)
    (allNomineesWithdrawBeforePollClose : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (noNominationAtClose ∨ allNomineesWithdrawBeforePollClose)

/-- I-14, s. 635. Public notice, station, boxes and syllabic transcriptions on the ballot as prescribed. -/
def pollPreparationsComply (law : Applicability)
    (publicNotice : Prop)
    (stationAndNecessaryBoxes : Prop)
    (alphabetizedCandidatesWithSyllabicTranscriptions : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (publicNotice ∧ stationAndNecessaryBoxes ∧ alphabetizedCandidatesWithSyllabicTranscriptions)

/-- I-14, s. 636. Opens at 09:00, closes at 18:00 unless resolution sets later time up to 20:00. -/
def pollHoursComply (law : Applicability)
    (openHour closeHour : Nat)
    (laterClosingEstablishedByResolution : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (openHour = 9 ∧ (closeHour = 18 ∨ (18 < closeHour ∧ closeHour ≤ 20 ∧ laterClosingEstablishedByResolution)))

end QuebecLaw.CreeInuitNaskapiEducation.Provisions701To750
