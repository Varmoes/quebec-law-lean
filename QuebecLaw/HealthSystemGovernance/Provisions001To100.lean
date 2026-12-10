namespace QuebecLaw.HealthSystemGovernance.Provisions001To100

/-- The applicable edition and transition rules must be independently verified. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

/-- G-1.021, s. 1. Tracks the stated access, coordination and community aims. -/
def systemObjectives (law : Applicability)
    (facilitateSafeAccess enhanceCoordination bringCommunitiesCloser : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (facilitateSafeAccess ∧ enhanceCoordination ∧ bringCommunitiesCloser)

/-- G-1.021, s. 2. Recognizes the promotion and prevention purposes. -/
def purposesOfServices (law : Applicability)
    (improveMaintainRecoverHealth preventDeterioration : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (improveMaintainRecoverHealth ∧ preventDeterioration)

/-- G-1.021, s. 3. Defines a user by receipt of services from an institution. -/
def isUser (law : Applicability)
    (receivesHealthOrSocialServicesFromInstitution : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (receivesHealthOrSocialServicesFromInstitution)

/-- G-1.021, s. 4. Recognizes the statutory description of the hospital-services group. -/
def hospitalServicesGroup (law : Applicability)
    (diagnosticAndGeneralAndSpecializedMedicalServices : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (diagnosticAndGeneralAndSpecializedMedicalServices)

/-- G-1.021, s. 5. Recognizes services of the same nature supplied by a non-institution. -/
def servicesInField (law : Applicability)
    (healthAndSocialServices sameNatureOfferedByNonInstitution : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (healthAndSocialServices ∨ sameNatureOfferedByNonInstitution)

/-- G-1.021, s. 6. Excludes the incorporated territories from the Act’s ordinary scope. -/
def territorialScope (law : Applicability)
    (inSpecifiedInuitOrNaskapiTerritory inCreeBoardTerritory : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ (inSpecifiedInuitOrNaskapiTerritory ∨ inCreeBoardTerritory))

/-- G-1.021, s. 7. Models both elements of the information entitlement. -/
def communityAccessInformation (law : Applicability)
    (informedOfAvailableServicesAndResources informedOfAccessTerms : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (informedOfAvailableServicesAndResources ∧ informedOfAccessTerms)

/-- G-1.021, s. 8. Models the stated qualities of service. -/
def serviceQualityComponents (law : Applicability)
    (continuous personalized safe scientificallyAdequate humanlyAdequate sociallyAdequate : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (continuous ∧ personalized ∧ safe ∧ scientificallyAdequate ∧ humanlyAdequate ∧ sociallyAdequate)

/-- G-1.021, s. 9. Tracks choice of professional or institution and entitlement to in-person service. -/
def choiceAndInPersonRights (law : Applicability)
    (choiceOfProvider inPersonOption : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (choiceOfProvider ∧ inPersonOption)

/-- G-1.021, s. 10. Models danger and request triggers for the institution’s duty to ensure required care. -/
def urgentCareInstitutionDuty (law : Applicability)
    (lifeInDanger bodilyIntegrityInDanger institutionRequested : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ ((lifeInDanger ∨ bodilyIntegrityInDanger) ∧ institutionRequested)

/-- G-1.021, s. 11. Tracks the option and risk information owed as far as possible before consent. -/
def preConsentInformation (law : Applicability)
    (user informedOfOptions informedOfRisksAndConsequences : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (user ∧ informedOfOptions ∧ informedOfRisksAndConsequences)

/-- G-1.021, s. 12. Models consent or representative authorization for care on classified facts. -/
def careAuthorizationGate (law : Applicability)
    (patientConsent validRepresentativeAuthorization : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (patientConsent ∨ validRepresentativeAuthorization)

/-- G-1.021, s. 13. Models the trigger for participation in covered decisions. -/
def participationRight (law : Applicability)
    (user decisionAffectsHealthOrWellBeing : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (user ∧ decisionAffectsHealthOrWellBeing)

/-- G-1.021, s. 14. Models the trigger to choose a companion or assistant. -/
def companionRight (law : Applicability)
    (user seeksInformationOrStepsConcerningCoveredService : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (user ∧ seeksInformationOrStepsConcerningCoveredService)

/-- G-1.021, s. 15. Models exercise of statutory rights by a qualified representative. -/
def representationAllowed (law : Applicability)
    (representativeRecognizedUnderApplicablePriority : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (representativeRecognizedUnderApplicablePriority)

/-- G-1.021, s. 16. Tracks express limits on §8 and §9 first paragraph rights. -/
def serviceRightsConstraints (law : Applicability)
    (organizationalFrameworkSatisfied withinHumanMaterialFinancialResources : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (organizationalFrameworkSatisfied ∧ withinHumanMaterialFinancialResources)

/-- G-1.021, s. 17. Models the two routes permitting cessation of lodging for a discharged user. -/
def ceasingPostDischargeLodging (law : Applicability)
    (homeReturnOrIntegrationPossible alternateAdmissionAssured requiredServicesAvailableThere : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (homeReturnOrIntegrationPossible ∨ alternateAdmissionAssured ∧ requiredServicesAvailableThere)

/-- G-1.021, s. 18. Models the qualified English-language entitlement. -/
def englishServicesEntitlement (law : Applicability)
    (englishSpeaking contemplatedByAccessProgram compatibleWithStructureAndResources : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (englishSpeaking ∧ contemplatedByAccessProgram ∧ compatibleWithStructureAndResources)

/-- G-1.021, s. 19. Models the trigger for non-waivability of a covered remedy. -/
def remedyWaiverBar (law : Applicability)
    (statutoryFaultRemedy purportedWaiver : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (statutoryFaultRemedy ∧ purportedWaiver)

/-- G-1.021, s. 20. Models the three aims of the institutional service partnership duty. -/
def servicePartnershipPromotion (law : Applicability)
    (promotesAutonomyAndAccountability promotesParticipation valuesCollectiveKnowledge : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (promotesAutonomyAndAccountability ∧ promotesParticipation ∧ valuesCollectiveKnowledge)

/-- G-1.021, s. 21. Models the duty to publish the referenced complaint procedure. -/
def complaintProcedurePublication (law : Applicability)
    (publishedProcedureUnder708 : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (publishedProcedureUnder708)

/-- G-1.021, s. 22. Models the Minister’s priority-setting and implementation mandate. -/
def ministerPriorityRole (law : Applicability)
    (determinesPrioritiesObjectivesOrientations seesToImplementation : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (determinesPrioritiesObjectivesOrientations ∧ seesToImplementation)

/-- G-1.021, s. 23. Recognizes Santé Québec as the entity established by this provision. -/
def isStatutorilyEstablished (law : Applicability)
    (entityIsSanteQuebec : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (entityIsSanteQuebec)

/-- G-1.021, s. 24. Models the own-name trigger for binding only Santé Québec. -/
def santeQuebecOnlyBindsItself (law : Applicability)
    (actsInOwnName : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (actsInOwnName)

/-- G-1.021, s. 25. Models territorial location and Gazette notice of address or relocation. -/
def headOfficeLocationAndNotice (law : Applicability)
    (inVilleDeQuebec gazetteNotice : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (inVilleDeQuebec ∧ gazetteNotice)

/-- G-1.021, s. 26. Models service provision through public institutions as the central mission. -/
def santeQuebecPublicServiceMission (law : Applicability)
    (offersHealthAndSocialServices throughPublicInstitutions : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (offersHealthAndSocialServices ∧ throughPublicInstitutions)

/-- G-1.021, s. 27. Models the function of putting service access mechanisms in place. -/
def accessMechanismFunction (law : Applicability)
    (implementsServiceAccessMechanisms : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (implementsServiceAccessMechanisms)

/-- The archived filing-system function in s. 27, first paragraph, subparagraph 3
requires affirmative verification of commencement. -/
def filingSystemFunction (law : Applicability)
    (commencementVerified systemEstablished keepsPublicInstitutionUserRecords : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ commencementVerified ∧ systemEstablished ∧
    keepsPublicInstitutionUserRecords

/-- G-1.021, s. 28. Models subject matter of ministerial orientations. -/
def ministerServiceOrientations (law : Applicability)
    (addressesPrinciplesOrPracticesInHealthAndSocialServices : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (addressesPrinciplesOrPracticesInHealthAndSocialServices)

/-- G-1.021, s. 29. Models the subject matter and incorporated constraint on issuing a directive. -/
def ministerialDirectiveGate (law : Applicability)
    (compliesWithStateEnterpriseGovernance40 concernsAdministrationOrganizationOperationOrActions : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (compliesWithStateEnterpriseGovernance40 ∧ concernsAdministrationOrganizationOperationOrActions)

/-- G-1.021, s. 30. Models consultation, contiguity and exclusion when defining regions. -/
def healthRegionDivision (law : Applicability)
    (consultedSanteQuebec regionsContiguous excludesSection6Territories : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (consultedSanteQuebec ∧ regionsContiguous ∧ excludesSection6Territories)

/-- G-1.021, s. 31. Models conditions for regional subdivision. -/
def localNetworkDivision (law : Applicability)
    (contiguousNetworks ministerConsultedSanteQuebec : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (contiguousNetworks ∧ ministerConsultedSanteQuebec)

/-- G-1.021, s. 32. Models the high-level management duty. -/
def managementSubsidiarity (law : Applicability)
    (soundManagement respectsSubsidiarity : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (soundManagement ∧ respectsSubsidiarity)

/-- G-1.021, s. 33. Models the requirement to establish continuous improvement mechanisms. -/
def continuousImprovementDuty (law : Applicability)
    (hasMechanismsForContinuousImprovement : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (hasMechanismsForContinuousImprovement)

/-- G-1.021, s. 34. Models board size and specified members. -/
def boardCompositionCore (law : Applicability)
    (memberCount : Nat)
    (includesChair includesCEO includesDeputyMinisterExOfficio : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (memberCount = 15 ∧ includesChair ∧ includesCEO ∧ includesDeputyMinisterExOfficio)

/-- G-1.021, s. 35. Models consultation for the specified ordinary board appointment. -/
def usersCommitteeConsultation (law : Applicability)
    (notChairOrCEO representativeBodiesConsulted : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (notChairOrCEO ∧ representativeBodiesConsulted)

/-- G-1.021, s. 36. Models when a change in principal residence terminates the specified member’s term. -/
def residenceChangeEndsTerm (law : Applicability)
    (memberCoveredBySection35 changedPrincipalResidence boardNoLongerComplies : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (memberCoveredBySection35 ∧ changedPrincipalResidence ∧ boardNoLongerComplies)

/-- G-1.021, s. 37. Models the vacancy ground for classified non-attendance. -/
def boardVacancyFromAbsences (law : Applicability)
    (bylawNumberAndCircumstancesMet : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (bylawNumberAndCircumstancesMet)

/-- G-1.021, s. 38. Models majority attendance including chair or chief executive. -/
def boardQuorum (law : Applicability)
    (members present : Nat)
    (chairPresent ceoPresent : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (members < present * 2 ∧ (chairPresent ∨ ceoPresent))

/-- G-1.021, s. 39. Models territorial permission for board sittings. -/
def boardSittingLocation (law : Applicability)
    (placeInQuebec : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (placeInQuebec)

/-- G-1.021, s. 40. Models gates for deemed presence by remote participation. -/
def remoteBoardParticipation (law : Applicability)
    (bylawsDoNotProvideOtherwise unanimousConsent directCommunication : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (bylawsDoNotProvideOtherwise ∧ unanimousConsent ∧ directCommunication)

/-- G-1.021, s. 41. Models authentication of approved minutes. -/
def minutesAuthentic (law : Applicability)
    (boardApproved certificationByAuthorizedPerson : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (boardApproved ∧ certificationByAuthorizedPerson)

/-- G-1.021, s. 42. Models the minimum number of territorial institutions per health region. -/
def territorialInstitutionMinimum (law : Applicability)
    (territorialCount : Nat)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (1 ≤ territorialCount)

/-- G-1.021, s. 43. Models ministerial approval for specified establishment or reduction resolutions. -/
def approvalForIncreasingOrReducingInstitutions (law : Applicability)
    (establishesMultipleInRegion reducesCountInRegion ministerApproved : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ ((establishesMultipleInRegion ∨ reducesCountInRegion) → ministerApproved)

/-- G-1.021, s. 44. Models the minimum activities for territorial institutions. -/
def territorialMinimumServices (law : Applicability)
    (supportsLocalCommunity supportsHospital supportsResidentialAndLongTermCare : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (supportsLocalCommunity ∧ supportsHospital ∧ supportsResidentialAndLongTermCare)

/-- G-1.021, s. 45. Models minimum hospital activities and two exclusions. -/
def nonterritorialServices (law : Applicability)
    (supportsHospital offersLocalCommunity offersYouthProtection : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (supportsHospital ∧ ¬ offersLocalCommunity ∧ ¬ offersYouthProtection)

/-- G-1.021, s. 46. Models the premises concentration test for identifying a centre. -/
def centreClassificationGate (law : Applicability)
    (activitiesForStatutoryGroupConcentratedOnPremises : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (activitiesForStatutoryGroupConcentratedOnPremises)

/-- G-1.021, s. 47. Models the two purposes of classifying a centre by by-law. -/
def centreClassBylawPurpose (law : Applicability)
    (specifiesServiceNature specifiesIntendedUsers : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (specifiesServiceNature ∨ specifiesIntendedUsers)

/-- G-1.021, s. 48. Models selected necessary contents of the establishment resolution. -/
def establishingResolutionCore (law : Applicability)
    (containsName containsInstitutionKind containsCentres : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (containsName ∧ containsInstitutionKind ∧ containsCentres)

/-- G-1.021, s. 49. Models prior ministerial approval for Santé Québec by-laws. -/
def bylawInForceGate (law : Applicability)
    (ministerApproved : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (ministerApproved)

/-- G-1.021, s. 50. Models the duty to set inter-institution service terms by by-law. -/
def sharedClinicalServicesBylaws (law : Applicability)
    (setsTermsForRequiredInterInstitutionServices : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (setsTermsForRequiredInterInstitutionServices)

/-- G-1.021, s. 51. Models the restriction for delegation to institution-level personnel or boards. -/
def institutionDelegationGate (law : Applicability)
    (restrictedToInstitution requiresExternalAuthorizationOrApproval : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (restrictedToInstitution ∧ ¬ requiresExternalAuthorizationOrApproval)

/-- G-1.021, s. 52. Models the subject and territorial scope of required delegation. -/
def teachingResearchInnovationDelegation (law : Applicability)
    (satisfiesSection51SecondParagraph withinInstitution concernsTeachingResearchOrInnovation : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (satisfiesSection51SecondParagraph ∧ withinInstitution ∧ concernsTeachingResearchOrInnovation)

/-- G-1.021, s. 53. Models permitted signatures for deeds or documents. -/
def documentSignatureGate (law : Applicability)
    (signedByChair signedByCEO signedByPersonnelWithinBylawAuthority : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (signedByChair ∨ signedByCEO ∨ signedByPersonnelWithinBylawAuthority)

/-- G-1.021, s. 54. Classifies commitment of Santé Québec’s credit as nondelegable. -/
def creditNondelegation (law : Applicability)
    (commitsSanteQuebecCredit : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (commitsSanteQuebecCredit)

/-- G-1.021, s. 55. Models establishment duty supplementary to other committee duties. -/
def watchdogCommitteeRequired (law : Applicability)
    (establishedNationalWatchdogCommittee : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (establishedNationalWatchdogCommittee)

/-- G-1.021, s. 56. Models the two objectives of the committee’s oversight. -/
def watchdogObjectives (law : Applicability)
    (promotesServiceQuality promotesUserRights : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (promotesServiceQuality ∧ promotesUserRights)

/-- G-1.021, s. 57. Models the staffing-plan condition for the secretary and other personnel. -/
def personnelAppointmentStaffingPlan (law : Applicability)
    (compliesWithBoardApprovedStaffingPlan : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (compliesWithBoardApprovedStaffingPlan)

/-- G-1.021, s. 58. Models the acting designation trigger and eligible designee. -/
def actingCeoDesignation (law : Applicability)
    (ceoAbsent ceoUnable designeeIsPersonnel : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ ((ceoAbsent ∨ ceoUnable) ∧ designeeIsPersonnel)

/-- G-1.021, s. 59. Models the collective agreement constraint on ministerial employment regulations. -/
def employmentRegulationConstraint (law : Applicability)
    (respectsCollectiveAgreement : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (respectsCollectiveAgreement)

/-- G-1.021, s. 60. Models approval and representative body conditions. -/
def employmentConditionsAgreementGate (law : Applicability)
    (conseilDuTresorApproved bodyRepresentsCoveredWorkers : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (conseilDuTresorApproved ∧ bodyRepresentsCoveredWorkers)

/-- G-1.021, s. 61. Models the request trigger for human-resources disclosure to the Minister. -/
def humanResourcesResponseDuty (law : Applicability)
    (ministerRequested coveredHumanResourcesInformation : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (ministerRequested ∧ coveredHumanResourcesInformation)

/-- G-1.021, s. 62. Models the defence duty outside penal or criminal proceedings. -/
def personnelDefenceDuty (law : Applicability)
    (personnelMember thirdPartyProceeding actInExerciseOfFunctions penalOrCriminalProceeding
      grossFault separablePersonalFault : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ personnelMember ∧ thirdPartyProceeding ∧
    actInExerciseOfFunctions ∧ ¬ penalOrCriminalProceeding ∧ ¬ grossFault ∧ ¬ separablePersonalFault

/-- G-1.021, s. 63. Models when the incorporated protections extend to a provisional administrator. -/
def provisionalAdministratorProtection (law : Applicability)
    (actedAsProvisionalAdministrator atSanteQuebecRequest : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (actedAsProvisionalAdministrator ∧ atSanteQuebecRequest)

/-- G-1.021, s. 64. Models board approval of the governing officers and employees code. -/
def ethicsCodeApproval (law : Applicability)
    (approvedByBoard underGovernanceAct : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (approvedByBoard ∧ underGovernanceAct)

/-- G-1.021, s. 65. Models either trigger for giving a reproduction of the ethics code to a user. -/
def userEthicsCodeCopy (law : Applicability)
    (userLodgedByInstitution userRequestedCode : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (userLodgedByInstitution ∨ userRequestedCode)

/-- G-1.021, s. 66. Models when written conflict disclosure is required. -/
def enterpriseInterestDisclosure (law : Applicability)
    (personnelMember directInterest indirectInterest causesConflict : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (personnelMember ∧ (directInterest ∨ indirectInterest) ∧ causesConflict)

/-- G-1.021, s. 67. Models two required categories of board standards. -/
def boardConflictStandards (law : Applicability)
    (standardsForSection66 seniorManagementExclusivityStandards : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (standardsForSection66 ∧ seniorManagementExclusivityStandards)

/-- G-1.021, s. 68. Models one class of contract triggering conflict-prevention measures. -/
def contractConflictMeasures (law : Applicability)
    (contractWithPersonnelOrCoveredPractitioner : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (contractWithPersonnelOrCoveredPractitioner)

/-- G-1.021, s. 69. Models trigger for prohibited benefit from a qualifying fundraising entity. -/
def officerBenefitProhibition (law : Applicability)
    (executiveOrManagementOfficer coveredFundraisingEntity benefitAccepted : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (executiveOrManagementOfficer ∧ coveredFundraisingEntity ∧ benefitAccepted)

/-- G-1.021, s. 70. Models the role and payment scope of the third-party remuneration bar. -/
def leadershipRemunerationGate (law : Applicability)
    (coveredLeadershipRole remunerationWithinStatutoryProhibition : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredLeadershipRole ∧ remunerationWithinStatutoryProhibition)

/-- G-1.021, s. 71. Models priority terms required once an access mechanism is established. -/
def accessMechanismPriorityTerms (law : Applicability)
    (mechanismEstablished priorityTermsDetermined : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (mechanismEstablished → priorityTermsDetermined)

/-- G-1.021, s. 72. Models the regulatory designation route for applying an access mechanism to private providers. -/
def privateProviderDesignation (law : Applicability)
    (regulationIdentifiesPrivateProvider subjectToSection71Mechanism : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (regulationIdentifiesPrivateProvider ∧ subjectToSection71Mechanism)

/-- G-1.021, s. 73. Models scope and frequency of monitoring duty. -/
def emergencyMonitoringSystem (law : Applicability)
    (regionalAndInterregional dailyMonitoring coversEmergencyDepartments : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (regionalAndInterregional ∧ dailyMonitoring ∧ coversEmergencyDepartments)

/-- G-1.021, s. 74. Models the program duty and connection to ministerial directions. -/
def nationalQualityProgramGate (law : Applicability)
    (nationalProgram followsMinisterialOrientations : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (nationalProgram ∧ followsMinisterialOrientations)

/-- G-1.021, s. 75. Models potential regulated classes for a practice standards regulation. -/
def practiceStandardsRegulationGate (law : Applicability)
    (publicInstitution authorizationHolder : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (publicInstitution ∨ authorizationHolder)

/-- G-1.021, s. 76. Models one required capability of the national filing system. -/
def filingSystemPublicUserRecords (law : Applicability)
    (commencementVerified systemEnablesKeepingPublicInstitutionUserRecordsBySanteQuebec : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ commencementVerified ∧ (systemEnablesKeepingPublicInstitutionUserRecordsBySanteQuebec)

/-- G-1.021, s. 77. Models mandatory regulatory subject matter. -/
def filingSystemRegulation (law : Applicability)
    (commencementVerified regulationDeterminesTermsAndConditionsOfUse : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ commencementVerified ∧ (regulationDeterminesTermsAndConditionsOfUse)

/-- G-1.021, s. 78. Models the required function of the national user register. -/
def uniqueUserIdentification (law : Applicability)
    (commencementVerified userRegisterEnablesUniqueIdentification : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ commencementVerified ∧ (userRegisterEnablesUniqueIdentification)

/-- G-1.021, s. 79. Models notices to Commission and Minister for incidents risking serious injury. -/
def confidentialityIncidentNotice (law : Applicability)
    (commencementVerified seriousInjuryRisk notifiedCommission notifiedMinister : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ commencementVerified ∧ (seriousInjuryRisk → notifiedCommission ∧ notifiedMinister)

/-- G-1.021, s. 80. Models three required considerations in assessing injury risk. -/
def confidentialityRiskFactors (law : Applicability)
    (commencementVerified consideredSensitivity consideredAnticipatedConsequences consideredLikelihoodOfInjuriousUse : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ commencementVerified ∧ (consideredSensitivity ∧ consideredAnticipatedConsequences ∧ consideredLikelihoodOfInjuriousUse)

/-- G-1.021, s. 81. Models transmission of a register copy at Commission request. -/
def incidentRegisterDisclosure (law : Applicability)
    (commencementVerified commissionRequested copySentToCommission : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ commencementVerified ∧ (commissionRequested → copySentToCommission)

/-- G-1.021, s. 82. Models direct or delegated operations management. -/
def filingOperationsAssignment (law : Applicability)
    (commencementVerified managedBySanteQuebec entrustedToManager : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ commencementVerified ∧ (managedBySanteQuebec ∨ entrustedToManager)

/-- G-1.021, s. 83. Models predicates for a compliance verification demand. -/
def operationsManagerDemandGate (law : Applicability)
    (commencementVerified issuedBySanteQuebecOrDesignee formalDemandNotified reasonableTime specifiedComplianceEvidence : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ commencementVerified ∧ (issuedBySanteQuebecOrDesignee ∧ formalDemandNotified ∧ reasonableTime ∧ specifiedComplianceEvidence)

/-- G-1.021, s. 84. Models eligible requester and necessity of register information. -/
def registerInformationDemandGate (law : Applicability)
    (commencementVerified requestBySanteQuebecOrEntrustedRegisterManager necessaryForRegisterOrIdentification : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ commencementVerified ∧ (requestBySanteQuebecOrEntrustedRegisterManager ∧ necessaryForRegisterOrIdentification)

/-- G-1.021, s. 85. Models two beneficiary categories for the strategic reserve. -/
def strategicReserveCoveredInstitutions (law : Applicability)
    (publicInstitution privateInstitutionUnderAgreement : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (publicInstitution ∨ privateInstitutionUnderAgreement)

/-- G-1.021, s. 86. Models minimum representation by and from institution users’ committees. -/
def nationalUsersCommitteeDesignationMinimum (law : Applicability)
    (userCommitteeDesignates : Nat)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (3 ≤ userCommitteeDesignates)

/-- G-1.021, s. 87. Models two subjects in the committee’s rules of operation. -/
def nationalUsersCommitteeRules (law : Applicability)
    (includesUserCommitteeDesignationTerms includesListPreparationTerms : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (includesUserCommitteeDesignationTerms ∧ includesListPreparationTerms)

/-- G-1.021, s. 88. Models the support function of the national committee. -/
def nationalCommitteeSupport (law : Applicability)
    (supportsLocalUsersCommitteeFunctions : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (supportsLocalUsersCommitteeFunctions)

/-- G-1.021, s. 89. Models the source of the national incident and accident register. -/
def incidentRegisterSource (law : Applicability)
    (compiledFromStatutoryLocalRegisters : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (compiledFromStatutoryLocalRegisters)

/-- G-1.021, s. 90. Models both triggers for transmitting the incident report. -/
def ministerialIncidentsReporting (law : Applicability)
    (annualDue ministerRequested : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (annualDue ∨ ministerRequested)

/-- G-1.021, s. 91. Models recipient alternatives for accident disclosure rules. -/
def accidentDisclosureRecipient (law : Applicability)
    (user representativeOfMinorOrIncapableAdult personRelatedToDeceasedUser : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (user ∨ representativeOfMinorOrIncapableAdult ∨ personRelatedToDeceasedUser)

/-- G-1.021, s. 92. Models regional formation and information protection duties. -/
def regionalPublicHealthDepartment (law : Applicability)
    (requiredDepartmentFormed confidentialityProtected : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (requiredDepartmentFormed ∧ confidentialityProtected)

/-- G-1.021, s. 93. Models appointment actor and recommendation gate. -/
def publicHealthDirectorAppointment (law : Applicability)
    (ministerAppoints santeQuebecRecommends : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (ministerAppoints ∧ santeQuebecRecommends)

/-- G-1.021, s. 94. Models alternative ministerial substitution grounds. -/
def substitutePublicHealthDirectorTrigger (law : Applicability)
    (unableToAct seriousFault toleratesThreatSituation : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (unableToAct ∨ seriousFault ∨ toleratesThreatSituation)

/-- G-1.021, s. 95. Models regional action plan responsibility. -/
def regionalPublicHealthPlan (law : Applicability)
    (directorManagesRegionalPublicHealthActionPlan : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (directorManagesRegionalPublicHealthActionPlan)

/-- G-1.021, s. 96. Models conditions for an additional public health director mandate. -/
def otherDirectorMandate (law : Applicability)
    (entrustedBySanteQuebec withinDirectorFunctions : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (entrustedBySanteQuebec ∧ withinDirectorFunctions)

/-- G-1.021, s. 97. Models either trigger for immediate transmission to the national director. -/
def urgentPublicHealthNotification (law : Applicability)
    (emergency threatToPopulationHealth : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (emergency ∨ threatToPopulationHealth)

/-- G-1.021, s. 98. Models the subject matter and requester for reporting. -/
def publicHealthDirectorReport (law : Applicability)
    (requestedByNationalDirector concernsDecisionsOrOpinionsInPublicHealthFunctions : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (requestedByNationalDirector ∧ concernsDecisionsOrOpinionsInPublicHealthFunctions)

/-- G-1.021, s. 99. Models the professional and practice gates for membership. -/
def clinicalDepartmentMembership (law : Applicability)
    (physician dentist practisesInRegionalPublicHealthDepartment : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ ((physician ∨ dentist) ∧ practisesInRegionalPublicHealthDepartment)

/-- G-1.021, s. 100. Models prior director approval of the prescribed departmental rules. -/
def regionalClinicalRulesApproval (law : Applicability)
    (coveredDepartmentRules approvedBeforehandByPublicHealthDirector : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredDepartmentRules → approvedBeforehandByPublicHealthDirector)

end QuebecLaw.HealthSystemGovernance.Provisions001To100
