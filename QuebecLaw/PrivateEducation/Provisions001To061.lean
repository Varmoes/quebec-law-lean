namespace QuebecLaw.PrivateEducation.Provisions001To061

inductive EducationPortfolio where
  | schoolEducation
  | higherEducation

/-- E-9.1, s. 0.1. -/
def privateEducationMinisterForServiceMatches
    (verifiedEditionApplicability : Prop) (collegiateServiceOrRelatedSupplementaryTraining : Bool) (portfolio : EducationPortfolio) : Prop :=
  verifiedEditionApplicability ∧ (portfolio = (if collegiateServiceOrRelatedSupplementaryTraining then .higherEducation else .schoolEducation))

/-- E-9.1, s. 1. -/
def privateEducationActInstitutionCoverage
    (verifiedEditionApplicability : Prop) (privateEducationalInstitution atLeastOneEnumeratedService furnishedAllOrPartOfService : Prop) : Prop :=
  verifiedEditionApplicability ∧ (privateEducationalInstitution ∧ atLeastOneEnumeratedService ∧ furnishedAllOrPartOfService)

/-- E-9.1, s. 2. -/
def privateEducationVocationalServicePurpose
    (verifiedEditionApplicability : Prop) (mainlyDevelopsSkillsForOccupationTradeOrProfession : Prop) : Prop :=
  verifiedEditionApplicability ∧ (mainlyDevelopsSkillsForOccupationTradeOrProfession)

/-- E-9.1, s. 3. -/
def privateEducationalInstitutionOperatorDeemed
    (verifiedEditionApplicability : Prop) (personOrBodyDispensesEducationForOwnAccount : Prop) : Prop :=
  verifiedEditionApplicability ∧ (personOrBodyDispensesEducationForOwnAccount)

/-- E-9.1, s. 4. -/
def privateEducationSmallIndependentInstructionExcluded
    (verifiedEditionApplicability : Prop) (naturalPersonTeachingAlone coveredSubjects compulsoryAttendanceOtherwiseSatisfied : Prop) (simultaneousStudents : Nat) : Prop :=
  verifiedEditionApplicability ∧ (naturalPersonTeachingAlone ∧
    coveredSubjects ∧ compulsoryAttendanceOtherwiseSatisfied ∧ simultaneousStudents < 5)

/-- E-9.1, s. 4(1.1). Both XML editions date this exclusion’s commencement March 31, 2007. -/
def conservatoireExcludedFromPrivateEducationAct
    (verifiedEditionApplicability commencementOn2007March31Reached
      isQuebecMusicAndDramaConservatoire : Prop) : Prop :=
  verifiedEditionApplicability ∧ commencementOn2007March31Reached ∧
    isQuebecMusicAndDramaConservatoire

/-- E-9.1, s. 6. -/
def privateInstitutionRightsAndDutiesAttachToOperator
    (verifiedEditionApplicability : Prop) (institutionAsRightsOrObligationsSubject relevantOperator : Prop) : Prop :=
  verifiedEditionApplicability ∧ (institutionAsRightsOrObligationsSubject ∧ relevantOperator)

/-- E-9.1, s. 7. -/
def privateUnincorporatedBodyAdministratorSubjectToDuty
    (verifiedEditionApplicability : Prop) (bodyLacksLegalPersonality personResponsibleForAdministration : Prop) : Prop :=
  verifiedEditionApplicability ∧ (bodyLacksLegalPersonality ∧ personResponsibleForAdministration)

/-- E-9.1, s. 8. -/
def referencedEducationInstrumentIncludesAmendments
    (verifiedEditionApplicability : Prop) (referenceToInstrumentMadeUnderEducationOrCollegesAct : Prop) : Prop :=
  verifiedEditionApplicability ∧ (referenceToInstrumentMadeUnderEducationOrCollegesAct)

/-- E-9.1, s. 9. -/
def privateEducationBullyingClassified
    (verifiedEditionApplicability : Prop) (repeatedBehaviourCommentActOrGesture powerImbalance causesDistress qualifyingInjuryOrOppression : Prop) : Prop :=
  verifiedEditionApplicability ∧ (repeatedBehaviourCommentActOrGesture ∧
    powerImbalance ∧ causesDistress ∧ qualifyingInjuryOrOppression)

/-- E-9.1, s. 10. -/
def privateEducationOperatingWithoutPermitProhibited
    (verifiedEditionApplicability : Prop) (operatesCoveredInstitution coveredServicesDispensed hasPermitForInstitutionAndServices : Prop) : Prop :=
  verifiedEditionApplicability ∧ (operatesCoveredInstitution ∧ coveredServicesDispensed ∧ ¬ hasPermitForInstitutionAndServices)

/-- E-9.1, s. 11. -/
def privatePermitSpecificAuthorizationNeeded
    (verifiedEditionApplicability : Prop) (distanceEducation eligibilityLimitedToSpecifiedStudentClass permitSpecificallyAuthorizesActivity : Prop) : Prop :=
  verifiedEditionApplicability ∧ ((distanceEducation ∨ eligibilityLimitedToSpecifiedStudentClass) ∧
    ¬ permitSpecificallyAuthorizesActivity)

/-- E-9.1, s. 12. -/
def privateEducationPermitCoreIssuanceConditionsSatisfied
    (verifiedEditionApplicability : Prop) (commissionConsulted timelyWrittenApplicationAndDocuments adequateHumanMaterialAndFinancialResources noDisqualifyingRecentConvictionOrPlea regulatoryFeesPaid accreditedOrRegulatorySecurityProvided : Prop) : Prop :=
  verifiedEditionApplicability ∧ (commissionConsulted ∧
    timelyWrittenApplicationAndDocuments ∧ adequateHumanMaterialAndFinancialResources ∧ noDisqualifyingRecentConvictionOrPlea ∧ regulatoryFeesPaid ∧ accreditedOrRegulatorySecurityProvided)

/-- E-9.1, s. 12.1. -/
def privatePermitJudicialRecordRefusalAvailable
    (verifiedEditionApplicability : Prop) (recordBelongsToCoveredApplicantRelatedPersonOrOfficer recordRelevantToOperatingSkillsAndConduct : Prop) : Prop :=
  verifiedEditionApplicability ∧ (recordBelongsToCoveredApplicantRelatedPersonOrOfficer ∧
    recordRelevantToOperatingSkillsAndConduct)

/-- E-9.1, s. 12.2. -/
def privateEducationJudicialRecordPoliceDisclosureRequired
    (verifiedEditionApplicability : Prop) (quebecPoliceForce regulatorilyRequiredRecords neededForCoveredJudicialRecordVerification : Prop) : Prop :=
  verifiedEditionApplicability ∧ (quebecPoliceForce ∧ regulatorilyRequiredRecords ∧ neededForCoveredJudicialRecordVerification)

/-- E-9.1, s. 13. -/
def restrictedSubjectPrivatePermitRefusalOrConditionAvailable
    (verifiedEditionApplicability : Prop) (elementaryOrSecondaryGeneralInstruction permitLimitedToCertainSubjectsOrClasses : Prop) : Prop :=
  verifiedEditionApplicability ∧ (elementaryOrSecondaryGeneralInstruction ∧ permitLimitedToCertainSubjectsOrClasses)

/-- E-9.1, s. 14. -/
def privateDistanceEducationAuthorizationAvailable
    (verifiedEditionApplicability : Prop) (ministerDeemsExpedient sameServicesOfferedInPerson applicantProvidedPrescribedInformationAndDocuments : Prop) : Prop :=
  verifiedEditionApplicability ∧ (ministerDeemsExpedient ∧
    sameServicesOfferedInPerson ∧ applicantProvidedPrescribedInformationAndDocuments)

/-- E-9.1, s. 15. -/
def privateEducationAdmissionMaximumCompliant
    (verifiedEditionApplicability : Prop) (commissionConsulted capacityDeterminedAndApproved : Prop) (capacity admissionMaximum : Nat) : Prop :=
  verifiedEditionApplicability ∧ (commissionConsulted ∧ capacityDeterminedAndApproved ∧ capacity ≤ admissionMaximum)

/-- E-9.1, s. 16. -/
def separatePrivateEducationPermitAvailable
    (verifiedEditionApplicability : Prop) (classifiedServiceOrSpecialAuthorization withinMinistersJurisdiction : Prop) : Prop :=
  verifiedEditionApplicability ∧ (classifiedServiceOrSpecialAuthorization ∧ withinMinistersJurisdiction)

/-- E-9.1, s. 17. -/
def privateEducationPermitCoreContentsSatisfied
    (verifiedEditionApplicability : Prop) (holderAndInstitutionIdentifiers campusAddresses servicesSpecified applicableAuthorizationsConditionsAndAdmissionLimitsIncluded : Prop) : Prop :=
  verifiedEditionApplicability ∧ (holderAndInstitutionIdentifiers ∧
    campusAddresses ∧ servicesSpecified ∧ applicableAuthorizationsConditionsAndAdmissionLimitsIncluded)

/-- E-9.1, s. 18. -/
def ordinaryPrivateEducationPermitTermMatches (verifiedEditionApplicability : Prop) (renewal : Bool) (termYears : Nat) : Prop :=
  verifiedEditionApplicability ∧ (termYears = (if renewal then 5 else 3))

/-- E-9.1, s. 18.1. -/
def privateEducationPermitRenewalJudicialRecordRefusalAvailable
    (verifiedEditionApplicability : Prop) (holderOrCoveredRelatedPersonWithJudicialRecord relevantToRequiredAbilitiesOrConduct : Prop) : Prop :=
  verifiedEditionApplicability ∧ (holderOrCoveredRelatedPersonWithJudicialRecord ∧ relevantToRequiredAbilitiesOrConduct)

/-- E-9.1, s. 18.2. -/
def privatePermitCorrectiveOrderNoncomplianceRenewalRefusalAvailable
    (verifiedEditionApplicability : Prop) (validOrderInLieuOfJudicialRecordRefusal holderDidNotComplyWithinSetPeriod : Prop) : Prop :=
  verifiedEditionApplicability ∧ (validOrderInLieuOfJudicialRecordRefusal ∧ holderDidNotComplyWithinSetPeriod)

/-- E-9.1, s. 18.3. -/
def coveredPrivatePermitNeighbourhoodRefusalRequired
    (verifiedEditionApplicability : Prop) (coveredPreschoolElementaryOrGeneralSecondaryInstitution premisesWithinStatutoryNeighbourhoodOfAuthorizedPremises : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredPreschoolElementaryOrGeneralSecondaryInstitution ∧
    premisesWithinStatutoryNeighbourhoodOfAuthorizedPremises)

/-- E-9.1, s. 18.3, third paragraph. Section 22.2 does not apply to decisions under
either substantive paragraph of section 18.3. -/
def privatePermitDecisionExcludedFromSection22Point2
    (verifiedEditionApplicability decisionUnderFirstOrSecondParagraphOf18Point3 : Prop) : Prop :=
  verifiedEditionApplicability ∧ decisionUnderFirstOrSecondParagraphOf18Point3

/-- E-9.1, s. 19. -/
def privateEducationRenewalCommissionConsultationRequired
    (verifiedEditionApplicability : Prop) (exercisesSection18Power caseOnCommissionAnnualList : Prop) : Prop :=
  verifiedEditionApplicability ∧ (exercisesSection18Power ∧ caseOnCommissionAnnualList)

/-- E-9.1, s. 20. -/
def privateEducationPermitModificationCoreConditionsSatisfied
    (verifiedEditionApplicability : Prop) (holderRequested regulatoryFeesPaid changesServices issuanceConditionsForNewServicesMet onlyInstitutionOrFacilityNameChanged commissionConsulted : Prop) : Prop :=
  verifiedEditionApplicability ∧ (holderRequested ∧
    regulatoryFeesPaid ∧ (changesServices → issuanceConditionsForNewServicesMet) ∧ (¬ onlyInstitutionOrFacilityNameChanged → commissionConsulted))

/-- E-9.1, s. 20, fourth paragraph. The statutory neighbourhood test is a classified input. -/
def coveredPrivatePermitAddressModificationMustBeRefused
    (verifiedEditionApplicability changeConcernsAddressOfCoveredInstitutionOrPremises
      authorisedPremisesInNeighbourhoodAfterModification : Prop) : Prop :=
  verifiedEditionApplicability ∧ changeConcernsAddressOfCoveredInstitutionOrPremises ∧
    authorisedPremisesInNeighbourhoodAfterModification

/-- E-9.1, s. 21. -/
def privateEducationPermitTransferAuthorizationSatisfied
    (verifiedEditionApplicability : Prop) (writtenMinisterialAuthorization : Prop) : Prop :=
  verifiedEditionApplicability ∧ (writtenMinisterialAuthorization)

/-- E-9.1, s. 22. -/
def privateEducationPermitHolderChangeNoticeRequired
    (verifiedEditionApplicability : Prop) (informationBecameInaccurateOrIncomplete permittedServicesNotDispensed entityPermitHolderAmalgamationSaleTransferOrRename : Prop) : Prop :=
  verifiedEditionApplicability ∧ (informationBecameInaccurateOrIncomplete ∨ permittedServicesNotDispensed ∨ entityPermitHolderAmalgamationSaleTransferOrRename)

/-- E-9.1, s. 22.1. -/
def privateEducationPermitRefusalProcedureCompliant
    (verifiedEditionApplicability : Prop) (priorWrittenNoticeUnderAdministrativeJusticeAct writtenReasonedDecisionNotified : Prop) (daysAllowedToPresentObservations : Nat) : Prop :=
  verifiedEditionApplicability ∧ (priorWrittenNoticeUnderAdministrativeJusticeAct ∧
    10 ≤ daysAllowedToPresentObservations ∧ writtenReasonedDecisionNotified)

/-- E-9.1, s. 22.2. -/
def privateEducationPermitDecisionContestTimely
    (verifiedEditionApplicability : Prop) (contestBroughtBeforeAdministrativeTribunalOfQuebec eligibleDecision : Prop) (daysSinceNotification : Nat) : Prop :=
  verifiedEditionApplicability ∧ (contestBroughtBeforeAdministrativeTribunalOfQuebec ∧
    eligibleDecision ∧ daysSinceNotification ≤ 60)

/-- E-9.1, s. 23. -/
def privateSchoolEducationDivisionScope
    (verifiedEditionApplicability : Prop) (privateInstitution coveredPreschoolElementaryOrSecondaryService adultEducationService : Prop) : Prop :=
  verifiedEditionApplicability ∧ (privateInstitution ∧ coveredPreschoolElementaryOrSecondaryService ∧ ¬ adultEducationService)

/-- E-9.1, s. 24. -/
def ordinaryPrivateSchoolAdmissionAgeMet (verifiedEditionApplicability : Prop) (preschool : Bool) (ageOnPrescribedCutoff : Nat) : Prop :=
  verifiedEditionApplicability ∧ ((if preschool then 4 else 6) ≤ ageOnPrescribedCutoff)

/-- E-9.1, s. 25. -/
def privateSchoolParallelBasicRegulationApplies
    (verifiedEditionApplicability : Prop) (coveredDivisionService matchedSchoolServiceCentreCategory statutoryMatterWithinScope : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredDivisionService ∧ matchedSchoolServiceCentreCategory ∧ statutoryMatterWithinScope)

/-- E-9.1, s. 26. -/
def earlyPrivateElementaryAdmissionAvailable
    (verifiedEditionApplicability : Prop) (eligibleByMinisterRegulation humanitarianReasonOrAvoidsSeriousPrejudice reasonedParentalApplication childBelowOrdinaryAdmissionAge reachesSixInSchoolYear alreadyInPreschoolAndReachedFive : Prop) : Prop :=
  verifiedEditionApplicability ∧ (eligibleByMinisterRegulation ∧
    humanitarianReasonOrAvoidsSeriousPrejudice ∧ reasonedParentalApplication ∧ childBelowOrdinaryAdmissionAge ∧ (reachesSixInSchoolYear ∨ alreadyInPreschoolAndReachedFive))

/-- E-9.1, s. 27. -/
def extendedPrivatePreschoolAdmissionAvailable
    (verifiedEditionApplicability : Prop) (childInterestAndPreschoolObjectivesUnachieved reasonedParentalApplication regulationConditionsMet elementaryEligibilitySchoolYear reasonablyNecessaryForProgress : Prop) : Prop :=
  verifiedEditionApplicability ∧ (childInterestAndPreschoolObjectivesUnachieved ∧
    reasonedParentalApplication ∧ regulationConditionsMet ∧ elementaryEligibilitySchoolYear ∧ reasonablyNecessaryForProgress)

/-- E-9.1, s. 28. -/
def additionalPrivateElementaryYearAvailable
    (verifiedEditionApplicability : Prop) (studentInterestAndElementaryObjectivesOrContentNotMastered promotionPeriodEnded reasonedParentalApplication regulationConditionsMet reasonablyNecessaryForProgress : Prop) : Prop :=
  verifiedEditionApplicability ∧ (studentInterestAndElementaryObjectivesOrContentNotMastered ∧
    promotionPeriodEnded ∧ reasonedParentalApplication ∧ regulationConditionsMet ∧ reasonablyNecessaryForProgress)

/-- E-9.1, s. 29. -/
def privateSchoolExceptionalAdmissionReportTimely
    (verifiedEditionApplicability : Prop) (reportedCountsForSections26To28 byMarch1 : Prop) : Prop :=
  verifiedEditionApplicability ∧ (reportedCountsForSections26To28 ∧ byMarch1)

/-- E-9.1, s. 30. -/
def privateSchoolBasicRegulationHumanitarianExemptionProceduralGateSatisfied
    (verifiedEditionApplicability : Prop) (humanitarianReasonOrAvoidsSeriousHarm reasonedRequestByParentsOrAdultStudent concernsCertificationRules institutionAppliedToMinister : Prop) : Prop :=
  verifiedEditionApplicability ∧ (humanitarianReasonOrAvoidsSeriousHarm ∧
    reasonedRequestByParentsOrAdultStudent ∧ (concernsCertificationRules → institutionAppliedToMinister))

/-- E-9.1, s. 31. -/
def privatePreschoolProgramCompliant
    (verifiedEditionApplicability : Prop) (section461MinisterProgram institutionalProgramApprovedByMinister : Prop) : Prop :=
  verifiedEditionApplicability ∧ (section461MinisterProgram ∨ institutionalProgramApprovedByMinister)

/-- E-9.1, s. 32. -/
def privateSchoolMinisterialProgramReplacementAvailable
    (verifiedEditionApplicability : Prop) (institutionProgramApproved ministerAuthorized replacementConditionsMet studentUnableToProfitFromMinisterProgram permitRestrictedToCertainSubjects : Prop) : Prop :=
  verifiedEditionApplicability ∧ (institutionProgramApproved ∧
    ((ministerAuthorized ∧ replacementConditionsMet ∧ studentUnableToProfitFromMinisterProgram) ∨ permitRestrictedToCertainSubjects))

/-- E-9.1, s. 33. -/
def privateGeneralSecondaryElectiveExcessCreditsAvailable
    (verifiedEditionApplicability : Prop) (institutionalGeneralSecondaryElective abovePrescribedCredits ministerAuthorized : Prop) : Prop :=
  verifiedEditionApplicability ∧ (institutionalGeneralSecondaryElective ∧ abovePrescribedCredits ∧ ministerAuthorized)

/-- E-9.1, s. 34. -/
def privateSecondaryVocationalProgramCompliant
    (verifiedEditionApplicability : Prop) (section461MinisterProgram institutionalProgramApprovedByMinister providesWholePermittedProgram : Prop) : Prop :=
  verifiedEditionApplicability ∧ ((section461MinisterProgram ∨ institutionalProgramApprovedByMinister) ∧
    providesWholePermittedProgram)

/-- E-9.1, s. 35. -/
def privateSchoolMinisterialMaterialsUseCompliant
    (verifiedEditionApplicability : Prop) (teachesMinisterialProgram usesOnlyApprovedMaterials : Prop) : Prop :=
  verifiedEditionApplicability ∧ (teachesMinisterialProgram → usesOnlyApprovedMaterials)

/-- E-9.1, s. 36. -/
def privateSchoolMinisterialExaminationDutiesSatisfied
    (verifiedEditionApplicability : Prop) (administeredMinisterialExams transmittedEachStudentsResultsForStatutoryEvaluation : Prop) : Prop :=
  verifiedEditionApplicability ∧ (administeredMinisterialExams ∧ transmittedEachStudentsResultsForStatutoryEvaluation)

/-- E-9.1, s. 37. -/
def privateSchoolExternalLearningRecognitionRequired
    (verifiedEditionApplicability : Prop) (studentAcquiredLearningOutsideBasicRegulation ministerialRecognitionCriteriaMet : Prop) : Prop :=
  verifiedEditionApplicability ∧ (studentAcquiredLearningOutsideBasicRegulation ∧ ministerialRecognitionCriteriaMet)

/-- E-9.1, s. 38. -/
def privateStudentContractCancellationNoticeRequired
    (verifiedEditionApplicability : Prop) (institutionCancelledEducationServiceContract studentSubjectToCompulsoryAttendance : Prop) : Prop :=
  verifiedEditionApplicability ∧ (institutionCancelledEducationServiceContract ∧ studentSubjectToCompulsoryAttendance)

/-- E-9.1, s. 38.1. -/
def privateStudentTransferInformationDisclosureRequired
    (verifiedEditionApplicability : Prop) (studentAttendsInstitution notifiedOfAdmissionToCoveredInstitutionOrCentre informationNecessaryForReceivingServices : Prop) : Prop :=
  verifiedEditionApplicability ∧ (studentAttendsInstitution ∧
    notifiedOfAdmissionToCoveredInstitutionOrCentre ∧ informationNecessaryForReceivingServices)

/-- E-9.1, s. 39. -/
def compulsoryAttendanceBarsPrivateAdultSecondaryAdmission
    (verifiedEditionApplicability : Prop) (privateInstitution proposesSecondaryAdultEducationAdmission compulsorySchoolAttendance : Prop) : Prop :=
  verifiedEditionApplicability ∧ (privateInstitution ∧ proposesSecondaryAdultEducationAdmission ∧ compulsorySchoolAttendance)

/-- E-9.1, s. 40. -/
def privateAdultEducationBasicRegulationApplies
    (verifiedEditionApplicability : Prop) (privateAdultSecondaryService matchingPublicAdultCategory specifiedRegulatoryMatter : Prop) : Prop :=
  verifiedEditionApplicability ∧ (privateAdultSecondaryService ∧ matchingPublicAdultCategory ∧ specifiedRegulatoryMatter)

/-- E-9.1, s. 40.1. -/
def privateAdultEducationHumanitarianExemptionAvailable
    (verifiedEditionApplicability : Prop) (humanitarianReasonOrAvoidsSeriousHarm reasonedRequestByParentsOrAdultStudent concernsCertificationRules hasMinisterialAuthorization : Prop) : Prop :=
  verifiedEditionApplicability ∧ (humanitarianReasonOrAvoidsSeriousHarm ∧
    reasonedRequestByParentsOrAdultStudent ∧ (concernsCertificationRules → hasMinisterialAuthorization))

/-- E-9.1, s. 41. -/
def privateAdultEducationProgramCompliant
    (verifiedEditionApplicability : Prop) (section461MinisterProgram institutionalProgramApprovedByMinister : Prop) : Prop :=
  verifiedEditionApplicability ∧ (section461MinisterProgram ∨ institutionalProgramApprovedByMinister)

/-- E-9.1, s. 42. -/
def privateAdultEducationMinisterialExaminationDutySatisfied
    (verifiedEditionApplicability : Prop) (administeredAllApplicableMinisterialExams : Prop) : Prop :=
  verifiedEditionApplicability ∧ (administeredAllApplicableMinisterialExams)

/-- E-9.1, s. 43. -/
def privateAdultEducationPriorLearningRecognitionRequired
    (verifiedEditionApplicability : Prop) (enrolledInAdultEducation scholasticOrExperientialLearningMeetsMinisterCriteria : Prop) : Prop :=
  verifiedEditionApplicability ∧ (enrolledInAdultEducation ∧ scholasticOrExperientialLearningMeetsMinisterCriteria)

/-- E-9.1, s. 44. -/
def privateCollegeEducationRegulationsApply
    (verifiedEditionApplicability : Prop) (privateInstitutionDispensesGeneralOrVocationalCollegeInstruction : Prop) : Prop :=
  verifiedEditionApplicability ∧ (privateInstitutionDispensesGeneralOrVocationalCollegeInstruction)

/-- E-9.1, s. 45. -/
def privateCollegePermittedProgramCourseProvisionSatisfied
    (verifiedEditionApplicability : Prop) (eachPermittedPreUniversityOrTechnicalProgram providesCourseCombinationForQualification : Prop) : Prop :=
  verifiedEditionApplicability ∧ (eachPermittedPreUniversityOrTechnicalProgram → providesCourseCombinationForQualification)

/-- E-9.1, s. 46. -/
def compulsoryAttendanceBarsSupplementaryVocationalAdmission
    (verifiedEditionApplicability : Prop) (privateInstitution proposesSupplementaryVocationalAdmission compulsorySchoolAttendance : Prop) : Prop :=
  verifiedEditionApplicability ∧ (privateInstitution ∧ proposesSupplementaryVocationalAdmission ∧ compulsorySchoolAttendance)

/-- E-9.1, s. 47. -/
def supplementaryVocationalPedagogyRegulationAvailable
    (verifiedEditionApplicability : Prop) (privateSupplementaryVocationalService classifiedPedagogicalMatter : Prop) : Prop :=
  verifiedEditionApplicability ∧ (privateSupplementaryVocationalService ∧ classifiedPedagogicalMatter)

/-- E-9.1, s. 49. -/
def supplementaryTrainingAttestationDutySatisfied
    (verifiedEditionApplicability : Prop) (studentAchievedPermittedProgramObjectives institutionIssuedAttestationWithoutMisleadingEquivalence : Prop) : Prop :=
  verifiedEditionApplicability ∧ (studentAchievedPermittedProgramObjectives → institutionIssuedAttestationWithoutMisleadingEquivalence)

/-- E-9.1, s. 50. -/
def privateSchoolTeachingLicenceDutySatisfied
    (verifiedEditionApplicability : Prop) (staffTeachesPreschoolElementaryOrSecondary teachingLicenceHeld statutoryOrMinisterialExceptionApplies : Prop) : Prop :=
  verifiedEditionApplicability ∧ (staffTeachesPreschoolElementaryOrSecondary → (teachingLicenceHeld ∨ statutoryOrMinisterialExceptionApplies))

/-- E-9.1, s. 50.1. -/
def teachingLicenceAdverseDecisionNoticeCompliant
    (verifiedEditionApplicability : Prop) (coveredAdverseTeachingLicenceDecision employingInstitutionReceivedWrittenReasonedNotice complainantApplicable complainantReceivedWrittenReasonedNotice : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredAdverseTeachingLicenceDecision → (employingInstitutionReceivedWrittenReasonedNotice ∧
    (complainantApplicable → complainantReceivedWrittenReasonedNotice)))

end QuebecLaw.PrivateEducation.Provisions001To061
