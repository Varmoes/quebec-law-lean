import Std

namespace QuebecLaw.PublicEducation.Provisions151To200

/-- I-13.3, s. 96.7.1. -/
def supportStudentPreventionGroup (verifiedApplicableVersion : Prop)
    (recommendedByTeam qualifyingStudentGroup principalSupports : Prop) : Prop :=
  verifiedApplicableVersion ∧ (recommendedByTeam → qualifyingStudentGroup → principalSupports)

/-- I-13.3, s. 96.8. -/
def appointSchoolPrincipal (verifiedApplicableVersion : Prop)
    (englishLanguageCentre commencementVerified appointedByDirectorGeneral compliesWithCriteria criteriaSetAfterBoardConsultation : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((englishLanguageCentre → commencementVerified) ∧ appointedByDirectorGeneral ∧ compliesWithCriteria ∧ criteriaSetAfterBoardConsultation)

/-- I-13.3, s. 96.9. -/
def appointVicePrincipal (verifiedApplicableVersion : Prop)
    (englishLanguageCentre commencementVerified appointmentByDirectorGeneral principalConsulted : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((englishLanguageCentre → commencementVerified) ∧ appointmentByDirectorGeneral ∧ principalConsulted)

/-- I-13.3, s. 96.10. -/
def vicePrincipalSubstitution (verifiedApplicableVersion : Prop)
    (englishLanguageCentre commencementVerified principalAbsentOrUnable actingVicePrincipalEligible : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((englishLanguageCentre → commencementVerified) ∧ principalAbsentOrUnable ∧ actingVicePrincipalEligible)

/-- I-13.3, s. 96.11. -/
def principalConflictForfeiture (verifiedApplicableVersion : Prop)
    (conflictingEnterpriseInterest acquiredByGiftOrSuccession promptlyRenouncedOrDisposed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (conflictingEnterpriseInterest ∧ ¬ (acquiredByGiftOrSuccession ∧ promptlyRenouncedOrDisposed))

/-- I-13.3, s. 96.12. -/
def principalEducationQuality (verifiedApplicableVersion : Prop)
    (underDirectorGeneral ensuresEducationalServicesMeetStandards : Prop) : Prop :=
  verifiedApplicableVersion ∧ (underDirectorGeneral ∧ ensuresEducationalServicesMeetStandards)

/-- I-13.3, s. 96.13. -/
def schoolProjectCoordination (verifiedApplicableVersion : Prop)
    (analysisCoordination developmentCoordination implementationCoordination periodicEvaluationCoordination : Prop) : Prop :=
  verifiedApplicableVersion ∧ (analysisCoordination ∧ developmentCoordination ∧ implementationCoordination ∧ periodicEvaluationCoordination)

/-- I-13.3, s. 96.14. -/
def individualEducationPlan (verifiedApplicableVersion : Prop)
    (coveredStudent adaptedPlan parentsAndServiceStaffAssist studentAble studentAssists : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredStudent → adaptedPlan ∧ parentsAndServiceStaffAssist ∧ (studentAble → studentAssists))

/-- I-13.3, s. 96.15. -/
def schoolLocalProgramApproval (verifiedApplicableVersion : Prop)
    (teachersProposed conformsToGoverningBoardPolicies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (teachersProposed ∧ conformsToGoverningBoardPolicies)

/-- I-13.3, s. 96.16. -/
def extraLocalProgramCredits (verifiedApplicableVersion : Prop)
    (aboveBasicRegulation ministerAuthorized : Prop) : Prop :=
  verifiedApplicableVersion ∧ (aboveBasicRegulation → ministerAuthorized)

/-- I-13.3, s. 96.17. -/
def exceptionalPreschoolAdmission (verifiedApplicableVersion : Prop)
    (childInterest objectivesUnmet parentalConsent teacherConsulted meetsRegulatoryConditions otherwiseEligibleForElementaryAdmission : Prop) : Prop :=
  verifiedApplicableVersion ∧ (childInterest ∧ objectivesUnmet ∧ parentalConsent ∧ teacherConsulted ∧ meetsRegulatoryConditions ∧ otherwiseEligibleForElementaryAdmission)

/-- I-13.3, s. 96.18. -/
def exceptionalAdditionalElementaryYear (verifiedApplicableVersion : Prop)
    (studentInterest atMandatoryPromotionPoint objectivesOrCompulsoryContentUnmet parentalConsent teacherConsulted meetsRegulatoryConditions reasonablyNecessaryForAcademicProgress : Prop) : Prop :=
  verifiedApplicableVersion ∧ (studentInterest ∧ atMandatoryPromotionPoint ∧ objectivesOrCompulsoryContentUnmet ∧ parentalConsent ∧ teacherConsulted ∧ meetsRegulatoryConditions ∧ reasonablyNecessaryForAcademicProgress)

/-- I-13.3, s. 96.19. -/
def annualExceptionalAdmissionReport (verifiedApplicableVersion : Prop)
    (reportsCountsSeparately toCentre inDeterminedFormAndDate : Prop) : Prop :=
  verifiedApplicableVersion ∧ (reportsCountsSeparately ∧ toCentre ∧ inDeterminedFormAndDate)

/-- I-13.3, s. 96.20. -/
def staffingNeedsNotice (verifiedApplicableVersion : Prop)
    (staffConsulted centreInformedOfNeedsByCategoryAndDevelopment inRequiredFormAndDate : Prop) : Prop :=
  verifiedApplicableVersion ∧ (staffConsulted ∧ centreInformedOfNeedsByCategoryAndDevelopment ∧ inRequiredFormAndDate)

/-- I-13.3, s. 96.21. -/
def schoolStaffAssignment (verifiedApplicableVersion : Prop)
    (followsApplicableAgreementsOrRegulations applicableUniversityAgreementsRespected : Prop) : Prop :=
  verifiedApplicableVersion ∧ (followsApplicableAgreementsOrRegulations ∧ applicableUniversityAgreementsRespected)

/-- I-13.3, s. 96.21.1. -/
def schoolReligiousLeaveAccommodation (verifiedApplicableVersion : Prop)
    (coveredReligiousAccommodationAbsence servicesUncompromised : Prop) (grantedDays employmentDays : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredReligiousAccommodationAbsence → servicesUncompromised ∧ grantedDays ≤ employmentDays)

/-- I-13.3, s. 96.22. -/
def schoolPhysicalNeedsNotice (verifiedApplicableVersion : Prop)
    (boardConsulted centreInformedOfPhysicalNeeds : Prop) : Prop :=
  verifiedApplicableVersion ∧ (boardConsulted ∧ centreInformedOfPhysicalNeeds)

/-- I-13.3, s. 96.23. -/
def physicalResourcesManagement (verifiedApplicableVersion : Prop)
    (followsCentreStandardsAndDecisions accountRenderedToCentre : Prop) : Prop :=
  verifiedApplicableVersion ∧ (followsCentreStandardsAndDecisions ∧ accountRenderedToCentre)

/-- I-13.3, s. 96.24. -/
def principalAnnualBudgetDuties (verifiedApplicableVersion : Prop)
    (prepared submittedToBoard administered accountRenderedToBoard : Prop) : Prop :=
  verifiedApplicableVersion ∧ (prepared ∧ submittedToBoard ∧ administered ∧ accountRenderedToBoard)

/-- I-13.3, s. 96.25. -/
def participateInCentrePlansAndRules (verifiedApplicableVersion : Prop)
    (successPlan policies bylaws : Prop) : Prop :=
  verifiedApplicableVersion ∧ (successPlan ∧ policies ∧ bylaws)

/-- I-13.3, s. 96.26. -/
def principalDelegatedFunctions (verifiedApplicableVersion : Prop)
    (delegatedByBoard exercised directorGeneralRequestsOtherFunctions performsOtherFunctions : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((delegatedByBoard → exercised) ∧ (directorGeneralRequestsOtherFunctions → performsOtherFunctions))

/-- I-13.3, s. 96.27. -/
def schoolSuspensionDecision (verifiedApplicableVersion : Prop)
    (principalConsidersNecessaryForStatutoryPurpose bestInterestsConsidered seriousnessConsidered previousMeasuresConsidered : Prop) : Prop :=
  verifiedApplicableVersion ∧ (principalConsidersNecessaryForStatutoryPurpose ∧ bestInterestsConsidered ∧ seriousnessConsidered ∧ previousMeasuresConsidered)

/-- I-13.3, s. 97. -/
def vocationalCentreMission (verifiedApplicableVersion : Prop)
    (suppliesServicesUnderBasicVocationalTrainingRegulation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (suppliesServicesUnderBasicVocationalTrainingRegulation)

/-- I-13.3, s. 97.1. -/
def centreProjectContent (verifiedApplicableVersion : Prop)
    (contextAndChallenges specificPolicies objectivesAndTargets indicators evaluationIntervals : Prop) : Prop :=
  verifiedApplicableVersion ∧ (contextAndChallenges ∧ specificPolicies ∧ objectivesAndTargets ∧ indicators ∧ evaluationIntervals)

/-- I-13.3, s. 97.2. -/
def centreProjectPeriod (verifiedApplicableVersion : Prop)
    (harmonizedWithCommitmentPlan compliesWithPrescribedTerms : Prop) : Prop :=
  verifiedApplicableVersion ∧ (harmonizedWithCommitmentPlan ∧ compliesWithPrescribedTerms)

/-- I-13.3, s. 98. -/
def adultCentreGeneralEducation (verifiedApplicableVersion : Prop)
    (centreRequested qualifyingVocationalProgram generalEducationProvided : Prop) : Prop :=
  verifiedApplicableVersion ∧ (centreRequested → qualifyingVocationalProgram → generalEducationProvided)

/-- I-13.3, s. 99. -/
def vocationalCentreDeemedSchool (verifiedApplicableVersion : Prop)
    (studentEntitledUnderSectionOne : Prop) : Prop :=
  verifiedApplicableVersion ∧ (studentEntitledUnderSectionOne)

/-- I-13.3, s. 100. -/
def centreEstablishmentDeed (verifiedApplicableVersion : Prop)
    (establishedByServiceCentre statesNameAndAddress identifiesPremises identifiesCentreType : Prop) : Prop :=
  verifiedApplicableVersion ∧ (establishedByServiceCentre ∧ statesNameAndAddress ∧ identifiesPremises ∧ identifiesCentreType)

/-- I-13.3, s. 101. -/
def amendCentreDeed (verifiedApplicableVersion : Prop)
    (boardConsulted boardRequested conformsToThreeYearPlan : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((boardConsulted ∨ boardRequested) ∧ conformsToThreeYearPlan)

/-- I-13.3, s. 101.1. -/
def centrePremisesReligiousUseCompliance (verifiedApplicableVersion : Prop)
    (placedAtCentreDisposal usedForReligiousPracticesInFactOrAppearance : Prop) : Prop :=
  verifiedApplicableVersion ∧ (placedAtCentreDisposal → ¬ usedForReligiousPracticesInFactOrAppearance)

/-- I-13.3, s. 102. -/
def centreBoardMembershipMaximum (verifiedApplicableVersion : Prop)
    (governingBoardEstablished : Prop) (members : Nat) : Prop :=
  verifiedApplicableVersion ∧ (governingBoardEstablished ∧ members ≤ 20)

/-- I-13.3, s. 103. -/
def centreBoardRepresentation (verifiedApplicableVersion : Prop)
    (groupsConsulted : Prop) (staffSeats otherSeats : Nat) : Prop :=
  verifiedApplicableVersion ∧ (groupsConsulted ∧ staffSeats ≤ otherSeats)

/-- I-13.3, s. 105. -/
def centrePrincipalAtBoard (verifiedApplicableVersion : Prop)
    (participates votes : Prop) : Prop :=
  verifiedApplicableVersion ∧ (participates ∧ ¬ votes)

/-- I-13.3, s. 106. -/
def centreBoardShortfallRule (verifiedApplicableVersion : Prop)
    (formationBlockedSolelyByGroupShortfall : Prop) : Prop :=
  verifiedApplicableVersion ∧ (¬ formationBlockedSolelyByGroupShortfall)

/-- I-13.3, s. 107. -/
def centreBoardChairEligibility (verifiedApplicableVersion : Prop)
    (fromSection102GroupsThreeToFive serviceCentrePersonnel : Prop) : Prop :=
  verifiedApplicableVersion ∧ (fromSection102GroupsThreeToFive ∧ ¬ serviceCentrePersonnel)

/-- I-13.3, s. 107.1. -/
def centreBoardQuorum (verifiedApplicableVersion : Prop)
    (membersInOffice present : Nat) : Prop :=
  verifiedApplicableVersion ∧ (membersInOffice < 2 * present)

/-- I-13.3, s. 108. -/
def centreBoardProceduralSections (verifiedApplicableVersion : Prop)
    (sectionNumber : Nat) : Prop :=
  verifiedApplicableVersion ∧ ((57 ≤ sectionNumber ∧ sectionNumber ≤ 60) ∨ (62 ≤ sectionNumber ∧ sectionNumber ≤ 73))

/-- I-13.3, s. 109. -/
def centreBoardEducationalProject (verifiedApplicableVersion : Prop)
    (situationAnalyzed centreCommitmentPlanConsidered projectAdopted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (situationAnalyzed ∧ centreCommitmentPlanConsidered ∧ projectAdopted)

/-- I-13.3, s. 109.1. -/
def centreProjectPublication (verifiedApplicableVersion : Prop)
    (sentToCentre publiclyReleased : Prop) (daysAfterSending : Nat) : Prop :=
  verifiedApplicableVersion ∧ (sentToCentre ∧ publiclyReleased ∧ daysAfterSending ≤ 30)

/-- I-13.3, s. 110. -/
def centreBoardAdvisorySubject (verifiedApplicableVersion : Prop)
    (submissionRequired facilitatesOperation improvesServiceOrganization : Prop) : Prop :=
  verifiedApplicableVersion ∧ (submissionRequired ∨ facilitatesOperation ∨ improvesServiceOrganization)

/-- I-13.3, s. 110.0.1. -/
def centreBoardAdviceToPrincipal (verifiedApplicableVersion : Prop)
    (facilitatesCentreOperation excludedSubject : Prop) (supportingVotes members : Nat) : Prop :=
  verifiedApplicableVersion ∧ (facilitatesCentreOperation ∧ ¬ excludedSubject ∧ 2 * members ≤ 3 * supportingVotes)

/-- I-13.3, s. 110.0.2. -/
def centreBoardSupportingCommittee (verifiedApplicableVersion : Prop)
    (establishedByBoard supportsItsFunctions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (establishedByBoard ∧ supportsItsFunctions)

/-- I-13.3, s. 110.1. -/
def mandatoryCentreBoardConsultation (verifiedApplicableVersion : Prop)
    (deedAmendmentOrRevocation principalSelectionCriteria boardConsulted : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((deedAmendmentOrRevocation ∨ principalSelectionCriteria) → boardConsulted)

/-- I-13.3, s. 110.2. -/
def centreBoardApprovalSubject (verifiedApplicableVersion : Prop)
    (principalProposed basicRegulationApproach studyPrograms prescribedStudentOrPopularEducationPrograms : Prop) : Prop :=
  verifiedApplicableVersion ∧ (principalProposed ∧ (basicRegulationApproach ∨ studyPrograms ∨ prescribedStudentOrPopularEducationPrograms))

/-- I-13.3, s. 110.3. -/
def centreCommunityServicesContract (verifiedApplicableVersion : Prop)
    (qualifyingSocialCulturalOrSportsService inNameOfApplicableEducationAuthority withinCentreBudget : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingSocialCulturalOrSportsService ∧ inNameOfApplicableEducationAuthority ∧ withinCentreBudget)

/-- I-13.3, s. 110.3.1. -/
def centreAnnualCommunityServiceReport (verifiedApplicableVersion : Prop)
    (reportsServices reportsQuality : Prop) : Prop :=
  verifiedApplicableVersion ∧ (reportsServices ∧ reportsQuality)

/-- I-13.3, s. 110.3.2. -/
def section771AppliesToVocationalCentre (verifiedApplicableVersion : Prop)
    (vocationalTrainingCentre studentReferredToInSectionOne : Prop) : Prop :=
  verifiedApplicableVersion ∧ (vocationalTrainingCentre ∧ studentReferredToInSectionOne)

/-- I-13.3, s. 110.4. -/
def centreBoardStudentDistribution (verifiedApplicableVersion : Prop)
    (documentUnderS751Para4Or831Para2 distributedToStudents : Prop) : Prop :=
  verifiedApplicableVersion ∧ (documentUnderS751Para4Or831Para2 → distributedToStudents)

/-- I-13.3, s. 110.5. -/
def appointCentrePrincipal (verifiedApplicableVersion : Prop)
    (englishLanguageCentre commencementVerified appointedByDirectorGeneral meetsCriteriaSetAfterBoardConsultation : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((englishLanguageCentre → commencementVerified) ∧ appointedByDirectorGeneral ∧ meetsCriteriaSetAfterBoardConsultation)

end QuebecLaw.PublicEducation.Provisions151To200
