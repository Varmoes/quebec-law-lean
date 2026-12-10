namespace QuebecLaw.NursesAct.Provisions001To052

/-- Verify the archived version and applicable transition rules before application. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

/-- I-8, s. 1. Models Order membership as the statutory nurse definition. -/
def nurseDefined (law : Applicability)
    (memberOfOrder : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (memberOfOrder)

/-- I-8, s. 2. Models the qualified professional class constituting the Order. -/
def professionalOrderConstitution (law : Applicability)
    (nursesQualifiedToPractiseInQuebec : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (nursesQualifiedToPractiseInQuebec)

/-- I-8, s. 3. Models subordination of the Professional Code to the specific Nurses Act. -/
def professionalCodeGoverns (law : Applicability)
    (orderOrMember incompatibleSpecificNursesActRule : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (orderOrMember ∧ ¬ incompatibleSpecificNursesActRule)

/-- I-8, s. 4. Models Montréal default and regulatory relocation in Québec. -/
def headOfficeLocation (law : Applicability)
    (inMontreal elsewhereInQuebec boardRegulationUnderC26Section93f : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (inMontreal ∨ elsewhereInQuebec ∧ boardRegulationUnderC26Section93f)

/-- I-8, s. 5. Models board size and offices. -/
def boardComposition (law : Applicability)
    (otherDirectors : Nat)
    (hasPresident includesVicePresident includesTreasurer : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (otherDirectors = 15 ∧ hasPresident ∧ includesVicePresident ∧ includesTreasurer)

/-- I-8, s. 8. Models regular constitution despite the specified one-director reduction. -/
def presidentElectedByDirectorsVacancyRule (law : Applicability)
    (presidentElectedByDirectors decreasedByOneFromThatElection : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (presidentElectedByDirectors ∧ decreasedByOneFromThatElection)

/-- I-8, s. 9. Models the two circumstances requiring a meeting for officers’ elections. -/
def officerElectionMeeting (law : Applicability)
    (presidentNotElectedByGeneralVote electionOfVicePresidentOrTreasurer : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (presidentNotElectedByGeneralVote ∨ electionOfVicePresidentOrTreasurer)

/-- I-8, s. 10. Models alternative triggers for replacement by the vice-president. -/
def vicePresidentSubstitution (law : Applicability)
    (presidentAbsent presidentUnableToAct : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (presidentAbsent ∨ presidentUnableToAct)

/-- I-8, s. 11. Models financial grounds and board resolution threshold for the specified oversight powers. -/
def sectionFinancialIntervention (law : Applicability)
    (members yesVotes : Nat)
    (insufficientFunds unsuitableUseOfFunds : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ ((insufficientFunds ∨ unsuitableUseOfFunds) ∧ 0 < members ∧ yesVotes ≤ members ∧ 2 * members ≤ 3 * yesVotes)

/-- I-8, s. 11.1. Models three types of prohibited interference with a committee member performing statutory duties. -/
def inquiryObstructionOffence (law : Applicability)
    (coveredInquiryMember obstructed misledByConcealmentOrFalseStatement refusedRelevantInformationOrDocument : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredInquiryMember ∧ (obstructed ∨ misledByConcealmentOrFalseStatement ∨ refusedRelevantInformationOrDocument))

/-- I-8, s. 12. Models board regulatory duty for registration certificates. -/
def registrationRegulationDuty (law : Applicability)
    (boardRegulationSetsIssuanceConditions boardRegulationSetsIssuanceFormalities : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (boardRegulationSetsIssuanceConditions ∧ boardRegulationSetsIssuanceFormalities)

/-- I-8, s. 14. Models alternative financial grounds for abolishing a section by regulation. -/
def sectionAbolitionFinancialGrounds (law : Applicability)
    (insufficientFunds unsuitableUseOfFunds : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (insufficientFunds ∨ unsuitableUseOfFunds)

/-- I-8, s. 15. Models the cited incorporation scope for C-26, s. 95.2. -/
def professionalCodeRegulationReview (law : Applicability)
    (adoptedUnderSection7 adoptedUnder14cOrDOrE : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (adoptedUnderSection7 ∨ adoptedUnder14cOrDOrE)

/-- I-8, s. 17.1. Models statutory window for annual general meeting. -/
def annualGeneralMeetingDeadline (law : Applicability)
    (withinNineMonthsOfOrderFiscalYearEnd : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (withinNineMonthsOfOrderFiscalYearEnd)

/-- I-8, s. 18. Models selection actor and membership gate. -/
def orderSecretarySelection (law : Applicability)
    (chosenByBoard chosenFromOrderMembership : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (chosenByBoard ∧ chosenFromOrderMembership)

/-- I-8, s. 19. Models the secretary’s four institutional roles. -/
def secretaryFunctions (law : Applicability)
    (actsForOrder actsForBoard actsForExecutiveCommittee holdsOrderRecords : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (actsForOrder ∧ actsForBoard ∧ actsForExecutiveCommittee ∧ holdsOrderRecords)

/-- I-8, s. 20. Models alternative signatures conferring authenticity. -/
def certificateAuthenticity (law : Applicability)
    (signedBySecretary signedByAssistantSecretary : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (signedBySecretary ∨ signedByAssistantSecretary)

/-- I-8, s. 21. Models maximum number of territorial sections and boundary-setting method. -/
def territorialSectionCap (law : Applicability)
    (sectionCount : Nat)
    (boardRegulationFixesBoundaries : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (sectionCount ≤ 12 ∧ boardRegulationFixesBoundaries)

/-- I-8, s. 22. Models legal status and composition of each section. -/
def regionalSectionLegalPersonality (law : Applicability)
    (autonomousSeparateLegalPerson composedOfEnrolledNurses : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (autonomousSeparateLegalPerson ∧ composedOfEnrolledNurses)

/-- I-8, s. 22.1. Models both residence and professional domicile pathways. -/
def regionalEnrolmentRoute (law : Applicability)
    (orderMember mainResidenceInSection writtenNoticeOfResidence professionalDomicileInSection noMainResidenceInAnySection writtenNoticeOfBoth : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (orderMember ∧ (mainResidenceInSection ∧ writtenNoticeOfResidence ∨ professionalDomicileInSection ∧ noMainResidenceInAnySection ∧ writtenNoticeOfBoth))

/-- I-8, s. 23. Models statutory name template. -/
def regionalDesignation (law : Applicability)
    (hasStatutoryRegionalOrderName includesRegionNameOrNumber : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (hasStatutoryRegionalOrderName ∧ includesRegionNameOrNumber)

/-- I-8, s. 24. Models officers, regulatory count and eight-councillor maximum. -/
def sectionCouncilComposition (law : Applicability)
    (councillors : Nat)
    (president vicePresident councilCountSetByRegulation : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (councillors ≤ 8 ∧ president ∧ vicePresident ∧ councilCountSetByRegulation)

/-- I-8, s. 25. Models latest election date relative to the annual meeting. -/
def sectionCouncilElectionDeadline (law : Applicability)
    (daysBeforeOrderAnnualMeeting : Nat)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (30 ≤ daysBeforeOrderAnnualMeeting)

/-- I-8, s. 25.1. Models joint membership and enrolment threshold to vote or stand. -/
def sectionElectoralEligibility (law : Applicability)
    (orderMember enrolledInSection : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (orderMember ∧ enrolledInSection)

/-- I-8, s. 25.2. Models officer designation timing, secret vote and eligibility. -/
def sectionOfficerDesignation (law : Applicability)
    (daysBeforeOrderAnnualMeeting : Nat)
    (secretBallot chosenFromCouncil : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (30 ≤ daysBeforeOrderAnnualMeeting ∧ secretBallot ∧ chosenFromCouncil)

/-- I-8, s. 26. Models trigger and eligible office for casting vote. -/
def castingVoteOnTie (law : Applicability)
    (votesTied presidingOfficerAuthorized : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (votesTied ∧ presidingOfficerAuthorized)

/-- I-8, s. 27. Models alternate triggers to replace section president. -/
def sectionVicePresidentSubstitution (law : Applicability)
    (presidentAbsent presidentUnableToAct : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (presidentAbsent ∨ presidentUnableToAct)

/-- I-8, s. 28. Models by-law scope and competence exclusion. -/
def sectionBylawAuthority (law : Applicability)
    (managementPropertyOrGeneralMemberInterest withinOrderCompetence : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (managementPropertyOrGeneralMemberInterest ∧ ¬ withinOrderCompetence)

/-- I-8, s. 29. Models default entry into force on passage. -/
def sectionBylawDefaultCommencement (law : Applicability)
    (otherwiseOrdered passedToday : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ otherwiseOrdered ∧ passedToday)

/-- I-8, s. 30. Models copy requirement and ten-day deadline. -/
def certifiedBylawTransmission (law : Applicability)
    (daysSincePassage : Nat)
    (certifiedCopySentToOrderSecretary : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (daysSincePassage ≤ 10 ∧ certifiedCopySentToOrderSecretary)

/-- I-8, s. 31. Models common timing, notice and two-thirds vote requirements with denominator supplied. -/
def sectionBylawDisallowance (law : Applicability)
    (eligibleVotingDenominator yesVotes : Nat)
    (withinFourMonths priorNotice : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (withinFourMonths ∧ priorNotice ∧ 0 < eligibleVotingDenominator ∧ yesVotes ≤ eligibleVotingDenominator ∧ 2 * eligibleVotingDenominator ≤ 3 * yesVotes)

/-- I-8, s. 31.1. Models fixed section fiscal year end. -/
def sectionFiscalYearEnd (law : Applicability)
    (month day : Nat)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (month = 3 ∧ day = 31)

/-- I-8, s. 31.2. Models two annual section meeting requirements. -/
def sectionAnnualMeetingDuties (law : Applicability)
    (membersElectAuditors councilPresidentSubmitsReport : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (membersElectAuditors ∧ councilPresidentSubmitsReport)

/-- I-8, s. 31.3. Models yearly duty to audit books and accounts. -/
def sectionAnnualAudit (law : Applicability)
    (booksAudited accountsAudited : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (booksAudited ∧ accountsAudited)

/-- I-8, s. 32. Models events vesting section powers in the provincial board. -/
def sectionPowerVesting (law : Applicability)
    (placedUnderTrusteeship abolished : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (placedUnderTrusteeship ∨ abolished)

/-- I-8, s. 33. Models proof of registration by secretary’s certificate. -/
def registrationEvidence (law : Applicability)
    (certificateIssuedByOrderSecretary : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (certificateIssuedByOrderSecretary)

/-- I-8, s. 34. Models nursing student certificate eligibility. -/
def studentRegistrationEligibility (law : Applicability)
    (nursingStudent recognizedSecondaryDiploma satisfiesSection12Regulation : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (nursingStudent ∧ recognizedSecondaryDiploma ∧ satisfiesSection12Regulation)

/-- I-8, s. 35. Models requirement on board certificate revocation. -/
def registrationRevocationAuthority (law : Applicability)
    (revocationConformsToSection12Regulation : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (revocationConformsToSection12Regulation)

/-- I-8, s. 36. Models the legal classification on supplied facts. -/
def reservedActivityScope (law : Applicability)
    (withinSecondParagraphReservedActivityClass : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (withinSecondParagraphReservedActivityClass)

/-- I-8, s. 36.1. Models regulatory, specialty and conditions gates. -/
def specializedNurseAuthority (law : Applicability)
    (specializedNursePractitioner authorizedBySection14Regulation withinSpecialtyClass conditionsSatisfied : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (specializedNursePractitioner ∧ authorizedBySection14Regulation ∧ withinSpecialtyClass ∧ conditionsSatisfied)

/-- I-8, s. 38. Models the three operative entitlement gates for a nursing permit. -/
def nursingPermitEligibility (law : Applicability)
    (applied holdsRegistrationCertificate professionalCodeFormalitiesFulfilled : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (applied ∧ holdsRegistrationCertificate ∧ professionalCodeFormalitiesFulfilled)

/-- I-8, s. 40. Models authorized name alternatives for individual or partnered practice. -/
def professionalPracticeName (law : Applicability)
    (ownName nameOfOneOrMorePartners : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (ownName ∨ nameOfOneOrMorePartners)

/-- I-8, s. 41. Models legal alternatives permitting reserved activity. -/
def reservedActivityLegalGate (law : Applicability)
    (nurse rightExpresslyGrantedToOtherProfessional exemptOutOfQuebecEngagement authorizedUnderC26Section94h : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (nurse ∨ rightExpresslyGrantedToOtherProfessional ∨ exemptOutOfQuebecEngagement ∨ authorizedUnderC26Section94h)

/-- I-8, s. 42. Models trigger for applying Professional Code penalties per offence. -/
def reservedActivityPenaltyGate (law : Applicability)
    (contraventionOf41 : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (contraventionOf41)

end QuebecLaw.NursesAct.Provisions001To052
