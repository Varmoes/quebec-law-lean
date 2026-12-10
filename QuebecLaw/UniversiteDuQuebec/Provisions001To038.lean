namespace QuebecLaw.UniversiteDuQuebec.Provisions001To038

/-- U-1, s. 1. -/
def universityDefinedTermScope (verifiedApplicableVersion : Prop)
    (contextRequiresDifferentMeaning statutoryUniversityReference : Prop) : Prop :=
  verifiedApplicableVersion ∧ (¬ contextRequiresDifferentMeaning ∧ statutoryUniversityReference)

/-- U-1, s. 2. -/
def universiteDuQuebecEstablishment (verifiedApplicableVersion : Prop)
    (statutoryBodyNamedUniversiteDuQuebec : Prop) : Prop :=
  verifiedApplicableVersion ∧ (statutoryBodyNamedUniversiteDuQuebec)

/-- U-1, s. 3. -/
def universityObjects (verifiedApplicableVersion : Prop)
    (pursuesHigherEducationAndResearch respectsAcademicFreedomAndFreedomOfConscience participatesInTeacherTraining : Prop) : Prop :=
  verifiedApplicableVersion ∧ (pursuesHigherEducationAndResearch ∧ respectsAcademicFreedomAndFreedomOfConscience ∧ participatesInTeacherTraining)

/-- U-1, s. 4. -/
def universityAcademicCredentialPower (verifiedApplicableVersion : Prop)
    (universityConfersDegreeDiplomaOrCertificate : Prop) : Prop :=
  verifiedApplicableVersion ∧ (universityConfersDegreeDiplomaOrCertificate)

/-- U-1, s. 5. -/
def universityExpropriationGate (verifiedApplicableVersion : Prop)
    (governmentAuthorized immovableNecessaryForCoveredPurposes usedForReligiousOrEducationalPurpose : Prop) : Prop :=
  verifiedApplicableVersion ∧ (governmentAuthorized ∧ immovableNecessaryForCoveredPurposes ∧ ¬ usedForReligiousOrEducationalPurpose)

/-- U-1, s. 6. -/
def universityHeadOfficeTransferGate (verifiedApplicableVersion : Prop)
    (boardTransfersToPlaceInQuebec gazetteNoticePublished : Prop) (publicationDate effectiveDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (boardTransfersToPlaceInQuebec ∧ gazetteNoticePublished ∧ effectiveDate = publicationDate)

/-- U-1, s. 7. -/
def boardOfGovernorsResearchAndSchoolSeats (verifiedApplicableVersion : Prop)
    (governmentAppointmentOnMinisterRecommendation selectedAmongResearchOrSuperiorSchoolDirectors : Prop) (members termYears : Nat) : Prop :=
  verifiedApplicableVersion ∧ (governmentAppointmentOnMinisterRecommendation ∧ selectedAmongResearchOrSuperiorSchoolDirectors ∧ members ≤ 4 ∧ termYears = 3)

/-- U-1, s. 7.1. -/
def boardOfGovernorsPresidingOfficer (verifiedApplicableVersion : Prop)
    (universityPresidentPresides : Prop) : Prop :=
  verifiedApplicableVersion ∧ (universityPresidentPresides)

/-- U-1, s. 8. -/
def boardConsecutiveReappointmentLimit (verifiedApplicableVersion : Prop)
    (memberWithinSection7DThroughF : Prop) (consecutiveRenewals : Nat) : Prop :=
  verifiedApplicableVersion ∧ (memberWithinSection7DThroughF → consecutiveRenewals ≤ 1)

/-- U-1, s. 9. -/
def boardQualificationLossTermination (verifiedApplicableVersion : Prop)
    (coveredMember losesBylawQualifications ceasesToBeMember : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredMember ∧ losesBylawQualifications → ceasesToBeMember)

/-- U-1, s. 10. -/
def boardMeetingAbsenceTermination (verifiedApplicableVersion : Prop)
    (coveredMember meetsAbsenceThresholdFromBylaw termTerminates : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredMember ∧ meetsAbsenceThresholdFromBylaw → termTerminates)

/-- U-1, s. 11. -/
def boardMemberHoldover (verifiedApplicableVersion : Prop)
    (periodExpired terminatedUnderSection9Or10 successorAppointed continuesAsMember : Prop) : Prop :=
  verifiedApplicableVersion ∧ (periodExpired ∧ ¬ terminatedUnderSection9Or10 ∧ ¬ successorAppointed → continuesAsMember)

/-- U-1, s. 12. -/
def boardVacancyAppointmentRule (verifiedApplicableVersion : Prop)
    (coveredVacancy filledByAppointmentMethodForPredecessor : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredVacancy → filledByAppointmentMethodForPredecessor)

/-- U-1, s. 12.1. -/
def externalGovernorConflictDisclosureAndRecusal (verifiedApplicableVersion : Prop)
    (section7EOrFMember conflictingInterest writtenDisclosureToPresident abstainsFromRelatedDeliberationsDecisionsAndSittings : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section7EOrFMember ∧ conflictingInterest → writtenDisclosureToPresident ∧ abstainsFromRelatedDeliberationsDecisionsAndSittings)

/-- U-1, s. 12.2. -/
def personnelMemberMeetingWithdrawalDuty (verifiedApplicableVersion : Prop)
    (section7DPersonnelGovernor coveredCollectiveBargainingMatter coveredPersonnelMember personalSeparateInterest leftDuringDiscussionOrVote : Prop) : Prop :=
  verifiedApplicableVersion ∧ (((section7DPersonnelGovernor ∧ coveredCollectiveBargainingMatter) ∨ (coveredPersonnelMember ∧ personalSeparateInterest)) → leftDuringDiscussionOrVote)

/-- U-1, s. 13. -/
def universityPresidentAppointment (verifiedApplicableVersion : Prop)
    (appointedByGovernment uponMinisterRecommendation worksExclusivelyInOffice : Prop) (termYears : Nat) : Prop :=
  verifiedApplicableVersion ∧ (appointedByGovernment ∧ uponMinisterRecommendation ∧ worksExclusivelyInOffice ∧ termYears = 5)

/-- U-1, s. 13.1. -/
def universityActingPresidentDesignation (verifiedApplicableVersion : Prop)
    (presidentAbsentUnableOrOfficeVacant boardDesignatesVicePresidentToReplace : Prop) : Prop :=
  verifiedApplicableVersion ∧ (presidentAbsentUnableOrOfficeVacant → boardDesignatesVicePresidentToReplace)

/-- U-1, s. 14. -/
def additionalUniversityVicePresidentGate (verifiedApplicableVersion : Prop)
    (boardAppointsAdditionalVicePresident ministerApproval appropriateTitleAssigned : Prop) : Prop :=
  verifiedApplicableVersion ∧ (boardAppointsAdditionalVicePresident → ministerApproval ∧ appropriateTitleAssigned)

/-- U-1, s. 15. -/
def universityExecutiveCommitteeAdministration (verifiedApplicableVersion : Prop)
    (committeeHasOrdinaryAdministration exercisesOtherPowersAssignedByBylaw : Prop) : Prop :=
  verifiedApplicableVersion ∧ (committeeHasOrdinaryAdministration ∧ exercisesOtherPowersAssignedByBylaw)

/-- U-1, s. 16. -/
def universityExecutiveCommitteeComposition (verifiedApplicableVersion : Prop)
    (includesPresident additionalMembersChosenByBoardFromAmongGovernors : Prop) (additionalMembers : Nat) : Prop :=
  verifiedApplicableVersion ∧ (includesPresident ∧ additionalMembersChosenByBoardFromAmongGovernors ∧ 3 ≤ additionalMembers ∧ additionalMembers ≤ 6)

/-- U-1, s. 16.1. -/
def universityExpenditureDelegationBylawGate (verifiedApplicableVersion : Prop)
    (bylawAdopted eligibleDelegate statesJurisdictionAndSpendingLimit statesOtherApplicableConditions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (bylawAdopted ∧ eligibleDelegate ∧ statesJurisdictionAndSpendingLimit ∧ statesOtherApplicableConditions)

/-- U-1, s. 17. -/
def universityBoardGeneralBylawCommencement (verifiedApplicableVersion : Prop)
    (coveredGeneralBylaw publishedInGazette : Prop) (publicationDate effectiveDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredGeneralBylaw ∧ publishedInGazette ∧ effectiveDate = publicationDate)

/-- U-1, s. 18. -/
def academicCouncilInstitutionalRepresentation (verifiedApplicableVersion : Prop)
    (includesUniversityPresident includesConstituentPrincipalsOrRepresentatives includesInstitutionAndSchoolDirectorsOrRepresentatives : Prop) : Prop :=
  verifiedApplicableVersion ∧ (includesUniversityPresident ∧ includesConstituentPrincipalsOrRepresentatives ∧ includesInstitutionAndSchoolDirectorsOrRepresentatives)

/-- U-1, s. 19. -/
def academicCouncilBylawApprovalAndCommencement (verifiedApplicableVersion : Prop)
    (preparedByAcademicCouncil boardApproved gazettePublishedAfterApproval : Prop) (publicationDate effectiveDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (preparedByAcademicCouncil ∧ boardApproved ∧ gazettePublishedAfterApproval ∧ effectiveDate = publicationDate)

/-- U-1, s. 20. -/
def academicCouncilPresidingOfficer (verifiedApplicableVersion : Prop)
    (universityPresident presidentDesignatedOtherPerson : Prop) : Prop :=
  verifiedApplicableVersion ∧ (universityPresident ∨ presidentDesignatedOtherPerson)

/-- U-1, s. 21. -/
def universityPlanningCommitteeMandate (verifiedApplicableVersion : Prop)
    (studiesDevelopmentOfUniversityAndInstitutions recommendsToBoard appointedByBoard : Prop) : Prop :=
  verifiedApplicableVersion ∧ (studiesDevelopmentOfUniversityAndInstitutions ∧ recommendsToBoard ∧ appointedByBoard)

/-- U-1, s. 22. -/
def universityOtherCommitteesAuthority (verifiedApplicableVersion : Prop)
    (committeeEstablishedByBoard membersAppointedByBoard : Prop) : Prop :=
  verifiedApplicableVersion ∧ (committeeEstablishedByBoard → membersAppointedByBoard)

/-- U-1, s. 23. -/
def universityBudgetDeliveryDuty (verifiedApplicableVersion : Prop)
    (annualOperatingAndInvestmentBudgetDeliveredBeforeMinisterDate requestedEstimatesAndInvestmentPlansProvided : Prop) : Prop :=
  verifiedApplicableVersion ∧ (annualOperatingAndInvestmentBudgetDeliveredBeforeMinisterDate ∧ requestedEstimatesAndInvestmentPlansProvided)

/-- U-1, s. 23.1. -/
def universityInterimReportingDuty (verifiedApplicableVersion : Prop)
    (reportsProvidedInMinisterDeterminedFormAndDates includeConstituentUniversitiesInstitutesAndSchools : Prop) : Prop :=
  verifiedApplicableVersion ∧ (reportsProvidedInMinisterDeterminedFormAndDates ∧ includeConstituentUniversitiesInstitutesAndSchools)

/-- U-1, s. 24. -/
def universityFinancialStatementsDeadline (verifiedApplicableVersion : Prop)
    (forwardedToMinister includesConstituentUniversitiesInstitutesAndSchools : Prop) (daysAfterFiscalYearEnd : Nat) : Prop :=
  verifiedApplicableVersion ∧ (forwardedToMinister ∧ includesConstituentUniversitiesInstitutesAndSchools ∧ daysAfterFiscalYearEnd ≤ 90)

/-- U-1, s. 25. -/
def universityAnnualActivityReportDuty (verifiedApplicableVersion : Prop)
    (annualReportIncludesUniversityAndConstituentActivities sentToMinister ministerTablesForthwith : Prop) : Prop :=
  verifiedApplicableVersion ∧ (annualReportIncludesUniversityAndConstituentActivities ∧ sentToMinister ∧ ministerTablesForthwith)

/-- U-1, s. 27. -/
def constituentUniversityEstablishmentGate (verifiedApplicableVersion : Prop)
    (governmentIssuesLettersPatentUnderGreatSeal ministerRecommendation boardOfGovernorsAdviceObtained : Prop) : Prop :=
  verifiedApplicableVersion ∧ (governmentIssuesLettersPatentUnderGreatSeal ∧ ministerRecommendation ∧ boardOfGovernorsAdviceObtained)

/-- U-1, s. 28. -/
def constituentUniversityLettersPatentContents (verifiedApplicableVersion : Prop)
    (statesUniversityName statesHeadOfficePlace statesAppointmentOfFirstSixBoardMembers : Prop) : Prop :=
  verifiedApplicableVersion ∧ (statesUniversityName ∧ statesHeadOfficePlace ∧ statesAppointmentOfFirstSixBoardMembers)

/-- U-1, s. 29. -/
def constituentUniversitySupplementaryLettersPatentGate (verifiedApplicableVersion : Prop)
    (constituentBoardPetition ministerRecommendation boardOfGovernorsAdviceObtained : Prop) : Prop :=
  verifiedApplicableVersion ∧ (constituentBoardPetition ∧ ministerRecommendation ∧ boardOfGovernorsAdviceObtained)

/-- U-1, s. 29.1. -/
def constituentUniversityLettersPatentContinuity (verifiedApplicableVersion : Prop)
    (newLettersPatentReplaceCoveredPredecessor continuedCorporateExistence compatibleDecisionOrBylaw continuedCompatibleDecisionOrBylaw : Prop) : Prop :=
  verifiedApplicableVersion ∧ (newLettersPatentReplaceCoveredPredecessor → continuedCorporateExistence ∧ (compatibleDecisionOrBylaw → continuedCompatibleDecisionOrBylaw))

/-- U-1, s. 30. -/
def constituentUniversityObjects (verifiedApplicableVersion : Prop)
    (pursuesHigherEducationAndResearch participatesInTeacherTraining : Prop) : Prop :=
  verifiedApplicableVersion ∧ (pursuesHigherEducationAndResearch ∧ participatesInTeacherTraining)

/-- U-1, s. 31. -/
def constituentUniversityUnauthorizedContractEffect (verifiedApplicableVersion : Prop)
    (contractMade authorizationRequired authorizationObtained contractHasEffect : Prop) : Prop :=
  verifiedApplicableVersion ∧ (contractMade ∧ authorizationRequired ∧ ¬ authorizationObtained → ¬ contractHasEffect)

end QuebecLaw.UniversiteDuQuebec.Provisions001To038
