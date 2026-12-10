import Std

namespace QuebecLaw.PrivateEducation.Provisions062To122

/-- E-9.1, s. 53. -/
def vocationalInstructorQualifications (verifiedApplicableVersion : Prop)
    (employedToProvideSupplementaryVocationalTraining qualificationsDeterminedAndApproved : Prop) : Prop :=
  verifiedApplicableVersion ∧ (employedToProvideSupplementaryVocationalTraining → qualificationsDeterminedAndApproved)

/-- E-9.1, s. 54. -/
def restrictedInstitutionLeaderQualifications (verifiedApplicableVersion : Prop)
    (coveredInstitution employedToLeadMethodsOrAdministration qualificationsDeterminedAndApproved : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredInstitution → employedToLeadMethodsOrAdministration → qualificationsDeterminedAndApproved)

/-- E-9.1, s. 54.0.1. -/
def ethicsCodeAdoption (verifiedApplicableVersion : Prop)
    (adopted ministerPrescribedForm coveredPersonnelAndOtherPersons : Prop) : Prop :=
  verifiedApplicableVersion ∧ (adopted ∧ ministerPrescribedForm ∧ coveredPersonnelAndOtherPersons)

/-- E-9.1, s. 54.0.2. -/
def reporterIdentityDisclosure (verifiedApplicableVersion : Prop)
    (consented toYouthProtectionDirector toPoliceForceConcerned : Prop) : Prop :=
  verifiedApplicableVersion ∧ (consented ∨ toYouthProtectionDirector ∨ toPoliceForceConcerned)

/-- E-9.1, s. 54.1. -/
def judicialRecordEntry (verifiedApplicableVersion : Prop)
    (conviction pardon pendingCharge subsistingCourtOrder : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((conviction ∧ ¬ pardon) ∨ pendingCharge ∨ subsistingCourtOrder)

/-- E-9.1, s. 54.2. -/
def judicialRecordInformationUse (verifiedApplicableVersion : Prop)
    (studentSafetyAndWellBeingPurpose accessibleOnlyByQualifiedPersons : Prop) : Prop :=
  verifiedApplicableVersion ∧ (studentSafetyAndWellBeingPurpose ∧ accessibleOnlyByQualifiedPersons)

/-- E-9.1, s. 54.3. -/
def judicialVerificationFramework (verifiedApplicableVersion : Prop)
    (agreementMadeByBothMinisters establishesPoliceVerificationProcedures : Prop) : Prop :=
  verifiedApplicableVersion ∧ (agreementMadeByBothMinisters ∧ establishesPoliceVerificationProcedures)

/-- E-9.1, s. 54.4. -/
def ministerialVerificationGuide (verifiedApplicableVersion : Prop)
    (prepared distributed addressesBehaviourVerificationPeriod : Prop) : Prop :=
  verifiedApplicableVersion ∧ (prepared ∧ distributed ∧ addressesBehaviourVerificationPeriod)

/-- E-9.1, s. 54.5. -/
def prehireJudicialCheck (verifiedApplicableVersion : Prop)
    (wouldWorkWithOrRegularlyContactCoveredStudents declared verified noRelevantRecord : Prop) : Prop :=
  verifiedApplicableVersion ∧ (wouldWorkWithOrRegularlyContactCoveredStudents → declared ∧ verified ∧ noRelevantRecord)

/-- E-9.1, s. 54.6. -/
def incumbentRequestedJudicialDeclaration (verifiedApplicableVersion : Prop)
    (worksWithOrRegularlyContactsCoveredStudents requested declared : Prop) : Prop :=
  verifiedApplicableVersion ∧ (worksWithOrRegularlyContactsCoveredStudents → requested → declared)

/-- E-9.1, s. 54.7. -/
def reasonableGroundsJudicialDeclaration (verifiedApplicableVersion : Prop)
    (coveredPerson reasonableGrounds institutionRequested declarationSent : Prop) (elapsedDays : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredPerson → reasonableGrounds → institutionRequested ∧ declarationSent ∧ elapsedDays ≤ 10)

/-- E-9.1, s. 54.8. -/
def changedJudicialRecordNotice (verifiedApplicableVersion : Prop)
    (coveredPerson notifiedOfChange informedInstitution : Prop) (elapsedDays : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredPerson → notifiedOfChange → informedInstitution ∧ elapsedDays ≤ 10)

/-- E-9.1, s. 54.9. -/
def judicialVerificationExchangeScope (verifiedApplicableVersion : Prop)
    (subdivisionVerification informationForVerification : Prop) : Prop :=
  verifiedApplicableVersion ∧ (subdivisionVerification ∧ informationForVerification)

/-- E-9.1, s. 54.10. -/
def judicialDeclarationFormNotice (verifiedApplicableVersion : Prop)
    (statesVerificationAuthority statesInformationExchangeAuthority : Prop) : Prop :=
  verifiedApplicableVersion ∧ (statesVerificationAuthority ∧ statesInformationExchangeAuthority)

/-- E-9.1, s. 54.11. -/
def notifyMinisterRelevantRecord (verifiedApplicableVersion : Prop)
    (teachingLicenceHolder institutionConcludedRelevant notifiedMinister : Prop) : Prop :=
  verifiedApplicableVersion ∧ (teachingLicenceHolder → institutionConcludedRelevant → notifiedMinister)

/-- E-9.1, s. 54.11.1. -/
def prehireBehaviourCheck (verifiedApplicableVersion : Prop)
    (coveredProspectiveRole checked noRelevantThreateningBehaviour : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredProspectiveRole → checked ∧ noRelevantThreateningBehaviour)

/-- E-9.1, s. 54.11.1.1. -/
def requestedFunctionsDeclaration (verifiedApplicableVersion : Prop)
    (coveredIncumbent requested declarationConcerningSpecifiedFunctionsSent : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredIncumbent → requested → declarationConcerningSpecifiedFunctionsSent)

/-- E-9.1, s. 54.11.2. -/
def shareRequiredBehaviourInformation (verifiedApplicableVersion : Prop)
    (qualifyingRequester requested heldAndRequired provided : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingRequester → requested → heldAndRequired → provided)

/-- E-9.1, s. 54.11.3. -/
def behaviourFindingFunctionsDeclaration (verifiedApplicableVersion : Prop)
    (coveredIncumbent institutionFoundThreateningBehaviourInFunctions declaredCurrentFunctions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredIncumbent → institutionFoundThreateningBehaviourInFunctions → declaredCurrentFunctions)

/-- E-9.1, s. 54.11.4. -/
def teacherMisconductReport (verifiedApplicableVersion : Prop)
    (employeeInExerciseOfFunctions reasonableGroundsForCoveredTeacherMisconduct reportedToMinisterWithoutDelay : Prop) : Prop :=
  verifiedApplicableVersion ∧ (employeeInExerciseOfFunctions → reasonableGroundsForCoveredTeacherMisconduct → reportedToMinisterWithoutDelay)

/-- E-9.1, s. 54.11.5. -/
def disciplineRetentionBar (verifiedApplicableVersion : Prop)
    (coveredDiscipline agreementOrDecreeWouldBarConsideringPriorMeasureForSuchBehaviour : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredDiscipline → ¬ agreementOrDecreeWouldBarConsideringPriorMeasureForSuchBehaviour)

/-- E-9.1, s. 54.11.6. -/
def nonAccreditedPersonnelFaceRequirement (verifiedApplicableVersion : Prop)
    (coveredPersonnel faceUncovered healthRequiresCover handicapRequiresCover functionOrTaskRequiresCover : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredPersonnel → faceUncovered ∨ healthRequiresCover ∨ handicapRequiresCover ∨ functionOrTaskRequiresCover)

/-- E-9.1, s. 54.12. -/
def teacherContinuingEducationHours (verifiedApplicableVersion : Prop)
    (coveredOddJulyTwoYearPeriod : Prop) (hours : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredOddJulyTwoYearPeriod → 30 ≤ hours)

/-- E-9.1, s. 55. -/
def permitName (verifiedApplicableVersion : Prop)
    (identifiesInstitutionOrFacility nameAppearsOnPermit : Prop) : Prop :=
  verifiedApplicableVersion ∧ (identifiesInstitutionOrFacility → nameAppearsOnPermit)

/-- E-9.1, s. 56. -/
def permitPosting (verifiedApplicableVersion : Prop)
    (permitHolder postedConspicuouslyInInstitutionFacility : Prop) : Prop :=
  verifiedApplicableVersion ∧ (permitHolder → postedConspicuouslyInInstitutionFacility)

/-- E-9.1, s. 59. -/
def regulatedAdvertising (verifiedApplicableVersion : Prop)
    (advertisingSolicitationOrOffer compliesWithGovernmentRegulations : Prop) : Prop :=
  verifiedApplicableVersion ∧ (advertisingSolicitationOrOffer → compliesWithGovernmentRegulations)

/-- E-9.1, s. 59.1. -/
def conditionalBenefit (verifiedApplicableVersion : Prop)
    (solicitedOrReceived benefitConditionsIncompatible : Prop) : Prop :=
  verifiedApplicableVersion ∧ (solicitedOrReceived → ¬ benefitConditionsIncompatible)

/-- E-9.1, s. 60. -/
def distanceEducationCompliance (verifiedApplicableVersion : Prop)
    (distanceEducation permitConditionsMet ministerialStandardsMet : Prop) : Prop :=
  verifiedApplicableVersion ∧ (distanceEducation → permitConditionsMet ∧ ministerialStandardsMet)

/-- E-9.1, s. 61. -/
def ministerialEducationAgreementScope (verifiedApplicableVersion : Prop)
    (ministerAndInstitution institutionUndertakesCoursesOrOtherEducationalServices : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerAndInstitution ∧ institutionUndertakesCoursesOrOtherEducationalServices)

/-- E-9.1, s. 62. -/
def schoolTransportationAgreementScope (verifiedApplicableVersion : Prop)
    (agreementUnderEducationActS294 qualifyingEnrolment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (agreementUnderEducationActS294 ∧ qualifyingEnrolment)

/-- E-9.1, s. 62.1. -/
def schoolChildcare (verifiedApplicableVersion : Prop)
    (providesSchoolChildcare alreadyProvidesPreschoolOrElementaryInstruction : Prop) : Prop :=
  verifiedApplicableVersion ∧ (providesSchoolChildcare → alreadyProvidesPreschoolOrElementaryInstruction)

/-- E-9.1, s. 63. -/
def studentRecords (verifiedApplicableVersion : Prop)
    (recordsForAllStudents enrolmentRegister inPrescribedFormAndTenor ceasedActivities forwardedToMinister : Prop) : Prop :=
  verifiedApplicableVersion ∧ (recordsForAllStudents ∧ enrolmentRegister ∧ inPrescribedFormAndTenor ∧ (ceasedActivities → forwardedToMinister))

/-- E-9.1, s. 63.0.1. -/
def institutionalComplaintsProcedure (verifiedApplicableVersion : Prop)
    (providesCategoriesOneToFive establishedProcedure : Prop) : Prop :=
  verifiedApplicableVersion ∧ (providesCategoriesOneToFive → establishedProcedure)

/-- E-9.1, s. 63.1. -/
def antiBullyingPlanAdoption (verifiedApplicableVersion : Prop)
    (providesCategoriesOneToFive planAdopted prescribedForm : Prop) : Prop :=
  verifiedApplicableVersion ∧ (providesCategoriesOneToFive → planAdopted ∧ prescribedForm)

/-- E-9.1, s. 63.2. -/
def planUndertakings (verifiedApplicableVersion : Prop)
    (victimAndParentUndertakings actionRegardingPerpetratorAndParents perpetratorAndParentUndertakings : Prop) : Prop :=
  verifiedApplicableVersion ∧ (victimAndParentUndertakings ∧ actionRegardingPerpetratorAndParents ∧ perpetratorAndParentUndertakings)

/-- E-9.1, s. 63.3. -/
def conductRulesPresentation (verifiedApplicableVersion : Prop)
    (accompanyingDocument annualCivicsPresentation sentToParentsAtSchoolYearStart : Prop) : Prop :=
  verifiedApplicableVersion ∧ (accompanyingDocument ∧ annualCivicsPresentation ∧ sentToParentsAtSchoolYearStart)

/-- E-9.1, s. 63.4. -/
def personnelParticipation (verifiedApplicableVersion : Prop)
    (participatedInPreparingPlanRulesAndMeasures : Prop) : Prop :=
  verifiedApplicableVersion ∧ (participatedInPreparingPlanRulesAndMeasures)

/-- E-9.1, s. 63.5. -/
def antiBullyingTeam (verifiedApplicableVersion : Prop)
    (establishedTeam personnelCoordinatorDesignated asRegularDuties : Prop) : Prop :=
  verifiedApplicableVersion ∧ (establishedTeam ∧ personnelCoordinatorDesignated ∧ asRegularDuties)

/-- E-9.1, s. 63.6. -/
def studentSuspensionAssessment (verifiedApplicableVersion : Prop)
    (institutionConsidersNecessaryForStatedPurpose bestInterestConsidered severityConsidered priorMeasuresConsidered : Prop) : Prop :=
  verifiedApplicableVersion ∧ (institutionConsidersNecessaryForStatedPurpose ∧ bestInterestConsidered ∧ severityConsidered ∧ priorMeasuresConsidered)

/-- E-9.1, s. 63.7. -/
def supportStudentPreventionGroup (verifiedApplicableVersion : Prop)
    (teamRecommended groupWantsQualifyingActivities institutionSupports : Prop) : Prop :=
  verifiedApplicableVersion ∧ (teamRecommended → groupWantsQualifyingActivities → institutionSupports)

/-- E-9.1, s. 63.8. -/
def annualSchoolSafetyReport (verifiedApplicableVersion : Prop)
    (sentToMinister coversComplaintsMeasuresAndEthicsReports : Prop) (month day : Nat) : Prop :=
  verifiedApplicableVersion ∧ (sentToMinister ∧ coversComplaintsMeasuresAndEthicsReports ∧ (month < 12 ∨ (month = 12 ∧ day ≤ 31)))

/-- E-9.1, s. 63.9. -/
def policeCollaboration (verifiedApplicableVersion : Prop)
    (territorialPoliceAgreement jointMinisterialSubstitute : Prop) : Prop :=
  verifiedApplicableVersion ∧ (territorialPoliceAgreement ∨ jointMinisterialSubstitute)

/-- E-9.1, s. 63.10. -/
def postIncidentServiceAgreement (verifiedApplicableVersion : Prop)
    (healthNetworkAgreement setsJointActions copySentToRegionalOmbudsman : Prop) : Prop :=
  verifiedApplicableVersion ∧ (healthNetworkAgreement ∧ setsJointActions ∧ copySentToRegionalOmbudsman)

/-- E-9.1, s. 63.11. -/
def ombudsmanInformationPresentation (verifiedApplicableVersion : Prop)
    (requestedByInstitution presentedS58Information answeredQuestionsAddressed : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((requestedByInstitution → presentedS58Information) ∧ answeredQuestionsAddressed)

/-- E-9.1, s. 64. -/
def ministerialInformationRequest (verifiedApplicableVersion : Prop)
    (requestedInExerciseOfPowers excludedUnderS68 submittedAtRequiredTimeInRequiredForm : Prop) : Prop :=
  verifiedApplicableVersion ∧ (requestedInExerciseOfPowers → ¬ excludedUnderS68 → submittedAtRequiredTimeInRequiredForm)

/-- E-9.1, s. 65. -/
def annualFinancialStatements (verifiedApplicableVersion : Prop)
    (supplementaryTrainingOnly restrictedPermit submittedAtRequiredTimeInRequiredForm : Prop) : Prop :=
  verifiedApplicableVersion ∧ (¬ supplementaryTrainingOnly → ¬ restrictedPermit → submittedAtRequiredTimeInRequiredForm)

/-- E-9.1, s. 65.1. -/
def immovableUseCancellation (verifiedApplicableVersion : Prop)
    (institutionImmovableUseContract threateningConductDuringUse noticeReceived : Prop) : Prop :=
  verifiedApplicableVersion ∧ (institutionImmovableUseContract ∧ threateningConductDuringUse ∧ noticeReceived)

/-- E-9.1, s. 65.2. -/
def extracurricularAgreement (verifiedApplicableVersion : Prop)
    (coveredAgreement written includesPreventionMeasures accompaniedByEthicsCode : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredAgreement → written ∧ includesPreventionMeasures ∧ accompaniedByEthicsCode)

/-- E-9.1, s. 66. -/
def educationServiceContractScope (verifiedApplicableVersion : Prop)
    (privateInstitution naturalPerson qualifyingServicesOrAccessoryServices priceUndertaken : Prop) : Prop :=
  verifiedApplicableVersion ∧ (privateInstitution ∧ naturalPerson ∧ qualifyingServicesOrAccessoryServices ∧ priceUndertaken)

/-- E-9.1, s. 67. -/
def admissibilityCharge (verifiedApplicableVersion : Prop)
    (demandedCharge prescribedMaximum : Nat) : Prop :=
  verifiedApplicableVersion ∧ (demandedCharge ≤ prescribedMaximum)

/-- E-9.1, s. 68. -/
def educationServiceContractFormalities (verifiedApplicableVersion : Prop)
    (written compliesWithGovernmentRegulations copyGivenBeforeServices : Prop) : Prop :=
  verifiedApplicableVersion ∧ (written ∧ compliesWithGovernmentRegulations ∧ copyGivenBeforeServices)

/-- E-9.1, s. 68.1. -/
def studentFaceContractTerm (verifiedApplicableVersion : Prop)
    (coveredEducationServices requiredTermWithStatutoryExceptions noExtraDerogationTerm : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredEducationServices → requiredTermWithStatutoryExceptions ∧ noExtraDerogationTerm)

/-- E-9.1, s. 69. -/
def constantContractRate (verifiedApplicableVersion : Prop)
    (rates : List Nat) (rate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (∀ chargedRate ∈ rates, chargedRate = rate)

/-- E-9.1, s. 70. -/
def educationServicePaymentTiming (verifiedApplicableVersion : Prop)
    (beforePerformance onlyQualifyingAdmissionOrEnrolmentFee reasonablyEqual approximatelyEachHalfStart : Prop) (balanceInstalments : Nat) : Prop :=
  verifiedApplicableVersion ∧ ((beforePerformance → onlyQualifyingAdmissionOrEnrolmentFee) ∧ 2 ≤ balanceInstalments ∧ reasonablyEqual ∧ approximatelyEachHalfStart)

/-- E-9.1, s. 71. -/
def clientCancellationEffective (verifiedApplicableVersion : Prop)
    (noticeByRegisteredMail received : Prop) : Prop :=
  verifiedApplicableVersion ∧ (noticeByRegisteredMail ∧ received)

/-- E-9.1, s. 72. -/
def preServiceCancellationCap (verifiedApplicableVersion : Prop)
    (cancelledBeforeServices : Prop) (demand totalServicePrice regulatedMaximum admissionOrEnrolmentFees : Int) : Prop :=
  verifiedApplicableVersion ∧ (cancelledBeforeServices → demand + admissionOrEnrolmentFees ≤ regulatedMaximum ∧
    10 * (demand + admissionOrEnrolmentFees) ≤ totalServicePrice)

/-- E-9.1, s. 73. -/
def postServiceCancellationComponents (verifiedApplicableVersion : Prop)
    (cancelledAfterServicesBegan : Prop) (serviceDemand statutoryUnitValue penalty totalServicePrice regulatedMaximum admissionOrEnrolmentFees : Int) : Prop :=
  verifiedApplicableVersion ∧ (cancelledAfterServicesBegan → serviceDemand ≤ statutoryUnitValue ∧ penalty + admissionOrEnrolmentFees ≤ regulatedMaximum ∧
    10 * (penalty + admissionOrEnrolmentFees) ≤ totalServicePrice)

end QuebecLaw.PrivateEducation.Provisions062To122
