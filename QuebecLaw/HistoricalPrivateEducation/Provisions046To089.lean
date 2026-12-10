/-! Partial models for E-9 archive positions 46–89. -/

namespace QuebecLaw.HistoricalPrivateEducation.Provisions046To089

/-- Verify the historical edition separately from the repeal date and any saving. -/
def historicalApplicability (verifiedVersion : Prop) (eventDate : Nat)
    (verifiedSaving : Prop) : Prop :=
  verifiedVersion ∧ (eventDate < 19930701 ∨ verifiedSaving)


/-- Section 36. Required submissions and consultation for specified special education authorization. -/
def specialEducationApplicationEligible (applies : Prop) (identifiesClasses submitsCurriculumAndExams ministerCompetence commissionAdvice : Prop) : Prop :=
  applies ∧ (identifiesClasses ∧ submitsCurriculumAndExams ∧ ministerCompetence ∧ commissionAdvice)

/-- Section 37. Authority to regulate organization of covered instruction. -/
def instructionRegulationAuthorized (applies : Prop) (governmentRegulation coveredInstitution organizationOfInstruction : Prop) : Prop :=
  applies ∧ (governmentRegulation ∧ coveredInstitution ∧ organizationOfInstruction)

/-- Section 38. Official curricula and qualified teachers. -/
def coveredInstitutionComplies (applies : Prop) (coveredInstitution officialCurricula qualifiedTeachers : Prop) : Prop :=
  applies ∧ (coveredInstitution ∧ officialCurricula ∧ qualifiedTeachers)

/-- Section 39. Identify prospective trades or vocations to both authorities. -/
def vocationalApplicationIdentificationCompliant (applies : Prop) (permitOrRenewal identifiedVocations satisfactoryToCommissionAndMinister : Prop) : Prop :=
  applies ∧ (permitOrRenewal ∧ identifiedVocations ∧ satisfactoryToCommissionAndMinister)

/-- Section 40. Vocational permit identifies authorized trades. -/
def vocationalPermitIdentifiesTrades (applies : Prop) (authorizedVocationsOrTradesIdentified : Prop) : Prop :=
  applies ∧ (authorizedVocationsOrTradesIdentified)

/-- Section 41. Vocational permit level scope. -/
def vocationalPermitCoversLevel (applies : Prop) (vocationalPermit secondary college : Prop) : Prop :=
  applies ∧ (vocationalPermit ∧ (secondary ∨ college))

/-- Section 42. Curricula, staff qualifications and final test duties. -/
def vocationalPermitTrainingDutiesMet (applies : Prop) (approvedCurricula qualifiedTeachers studentsPresentedForFinalTests : Prop) : Prop :=
  applies ∧ (approvedCurricula ∧ qualifiedTeachers ∧ studentsPresentedForFinalTests)

/-- Section 43. Ministerial equivalence after Commission advice. -/
def ministerMayRecognizeEquivalence (applies : Prop) (competentMinister commissionAdvice appropriateInstitutionProgram : Prop) : Prop :=
  applies ∧ (competentMinister ∧ commissionAdvice ∧ appropriateInstitutionProgram)

/-- Section 44. Approval covering curriculum, examination and certificate. -/
def noOfficialCurriculumApprovalCompliant (applies : Prop) (noMatchingOfficialOrMinisterCurriculum consultedCommission ministerApprovedCurriculumExamsCertificate : Prop) : Prop :=
  applies ∧ (noMatchingOfficialOrMinisterCurriculum ∧ consultedCommission ∧ ministerApprovedCurriculumExamsCertificate)

/-- Section 45. Intensive instruction restricted to vocational elements of recognized curriculum. -/
def intensiveTrainingPermitted (applies : Prop) (vocationalPermit regulatoryConditions onlyApplicableVocationalCourses : Prop) : Prop :=
  applies ∧ (vocationalPermit ∧ regulatoryConditions ∧ onlyApplicableVocationalCourses)

/-- Section 46. Section 15 compliance required for pupils covered by I-13.3 section 14. -/
def selfImprovementEnrollmentAllowed (applies : Prop) (selfImprovementPermit section14Applies section15CompliedWith : Prop) : Prop :=
  applies ∧ (selfImprovementPermit ∧ (section14Applies → section15CompliedWith))

/-- Section 47. Government regulation of permit lifecycle following recommendation. -/
def selfImprovementPermitRegulationAuthorized (applies : Prop) (governmentRegulation educationMinisterRecommendation regulatesIssueRenewalOrRevocation : Prop) : Prop :=
  applies ∧ (governmentRegulation ∧ educationMinisterRecommendation ∧ regulatesIssueRenewalOrRevocation)

/-- Section 48. Prohibits specified misleading claims. -/
def selfImprovementRepresentationProhibited (applies : Prop) (publicityAdvertisingOrInformation suggestsVocationalPreparation suggestsOfficialAccreditation : Prop) : Prop :=
  applies ∧ (publicityAdvertisingOrInformation ∧ (suggestsVocationalPreparation ∨ suggestsOfficialAccreditation))

/-- Section 49. Institution-only certificates without suggestion of ministerial award. -/
def selfImprovementCertificateCompliant (applies : Prop) (institutionOwnName suggestsMinisterialAward : Prop) : Prop :=
  applies ∧ (institutionOwnName ∧ ¬ suggestsMinisterialAward)

/-- Section 50. Required submissions and advice. -/
def correspondencePermitApplicationRequirements (applies : Prop) (curriculaAndExamsSubmitted adviceObtainedBeforeIssue : Prop) : Prop :=
  applies ∧ (curriculaAndExamsSubmitted ∧ adviceObtainedBeforeIssue)

/-- Section 51. Published prospectus or yearbook must reproduce permit exactly. -/
def correspondencePermitReproductionRequired (applies : Prop) (providesCorrespondenceCourses publishesProspectusOrYearbook : Prop) : Prop :=
  applies ∧ (providesCorrespondenceCourses ∧ publishesProspectusOrYearbook)

/-- Section 52. Institution able to provide required instructional or experimental materials. -/
def vocationalCorrespondenceMaterialsDutyMet (applies : Prop) (vocationalCorrespondencePermit ableToProvideRequiredMaterial : Prop) : Prop :=
  applies ∧ (vocationalCorrespondencePermit ∧ ableToProvideRequiredMaterial)

/-- Section 53. Power subject to §§60–62 and ministerial recommendation. -/
def correspondenceRegulationAuthorized (applies : Prop) (ministerRecommendation authorizedCorrespondenceSubject compliesWithSections60To62 : Prop) : Prop :=
  applies ∧ (ministerRecommendation ∧ authorizedCorrespondenceSubject ∧ compliesWithSections60To62)

/-- Section 54. Gazette publication or prescribed later date. -/
def correspondenceRegulationInForce (applies : Prop) (gazettePublished : Prop) (elapsedDays laterOffset : Nat) : Prop :=
  applies ∧ (gazettePublished ∧ laterOffset ≤ elapsedDays)

/-- Section 55. Regulatory power over simultaneous course classes and levels. -/
def parallelCourseStandardsAuthorized (applies : Prop) (governmentRegulation differentClassesOrLevels simultaneousCourses : Prop) : Prop :=
  applies ∧ (governmentRegulation ∧ differentClassesOrLevels ∧ simultaneousCourses)

/-- Section 56. 30-day statistics and 90-day annual financial report. -/
def requestedStatisticsTimely (applies : Prop) (ministerRequested provided : Prop) (daysAfterRequest : Nat) : Prop :=
  applies ∧ (ministerRequested ∧ provided ∧ daysAfterRequest ≤ 30)

/-- Section 56. 30-day statistics and 90-day annual financial report. -/
def financialReportTimely (applies : Prop) (filedPrescribedForm : Prop) (daysAfterYearEnd : Nat) : Prop :=
  applies ∧ (filedPrescribedForm ∧ daysAfterYearEnd ≤ 90)

/-- Section 57. Historic written publicity disclosures. -/
def publicityIdentificationCompliant (applies : Prop) (usesRecognizedOrPermitName identifiesLevelAndKind examinationStatementIfNeeded : Prop) : Prop :=
  applies ∧ (usesRecognizedOrPermitName ∧ identifiesLevelAndKind ∧ examinationStatementIfNeeded)

/-- Section 58. Commission hearing may be required following written request. -/
def ministerMayRequireInstitutionHearing (applies : Prop) (institutionRequestedInWriting : Prop) : Prop :=
  applies ∧ (institutionRequestedInWriting)

/-- Section 59. Institution may recover costs under qualifying school-board transportation agreement. -/
def schoolBoardTransportCostClaim (applies : Prop) (qualifyingSchoolBoardAgreement statutoryTransportCost : Prop) : Prop :=
  applies ∧ (qualifyingSchoolBoardAgreement ∧ statutoryTransportCost)

/-- Section 59.1. Prior authorization and cost net of subsidy. -/
def selfOrganizedBussingAuthorized (applies : Prop) (priorTransportMinisterAuthorization servesAttendees : Prop) : Prop :=
  applies ∧ (priorTransportMinisterAuthorization ∧ servesAttendees)

/-- Section 59.1. Prior authorization and cost net of subsidy. -/
def maximumNetBussingCharge (cost subsidy : Nat) : Nat :=
  cost - subsidy

/-- Section 59.2. Adapted application of I-13.3 §§291, 297, 298 and §453 regulations. -/
def selfTransportCrossReferencesApply (applies : Prop) (institutionProvidesOwnAttendeeTransport : Prop) : Prop :=
  applies ∧ (institutionProvidesOwnAttendeeTransport)

/-- Section 59.3. Discretionary subsidy for designated public-interest institutions. -/
def transportSubsidyEligible (applies : Prop) (designatedByTransportMinister declaredPublicInterest studentBussing : Prop) : Prop :=
  applies ∧ (designatedByTransportMinister ∧ declaredPublicInterest ∧ studentBussing)

/-- Section 60. Ten clear days for notice by registered or certified letter if courses not begun within that window. -/
def engagementCancellationConditionsMet (applies : Prop) (registeredOrCertifiedLetter coursesBegunWithinWindow consumerActExclusion : Prop) (clearDaysFromEngagement : Nat) : Prop :=
  applies ∧ (registeredOrCertifiedLetter ∧ ¬ coursesBegunWithinWindow ∧ ¬ consumerActExclusion ∧ clearDaysFromEngagement ≤ 10)

/-- Section 61. Minimum two approximately equal installments timed to halves of course. -/
def tuitionInstallmentsCompliant (applies : Prop) (approximatelyEqual timedAtStartsOfHalves consumerActExclusion : Prop) (installments : Nat) : Prop :=
  applies ∧ (approximatelyEqual ∧ timedAtStartsOfHalves ∧ ¬ consumerActExclusion ∧ 2 ≤ installments)

/-- Section 62. Proportional lesson price supplied. -/
def partialCourseChargeWithinLimits (applies : Prop) (someButNotAllLessonsReceived consumerActExclusion : Prop) (receivedLessonPrice indemnity agreedPrice : Nat) : Prop :=
  applies ∧ (someButNotAllLessonsReceived ∧ ¬ consumerActExclusion ∧ 5 * indemnity ≤ agreedPrice ∧ receivedLessonPrice + indemnity ≤ agreedPrice)

/-- Section 63. At most one-tenth of agreed price if no lesson received. -/
def noLessonIndemnityWithinLimit (applies : Prop) (noLessonsReceived consumerActExclusion : Prop) (indemnity agreedPrice : Nat) : Prop :=
  applies ∧ (noLessonsReceived ∧ ¬ consumerActExclusion ∧ 10 * indemnity ≤ agreedPrice)

/-- Section 63.1. P-40.1 Division VI of Chapter III of Title I precludes §§60–63. -/
def historicCourseContractRulesExcluded (applies : Prop) (governedByConsumerProtectionActSpecifiedDivision : Prop) : Prop :=
  applies ∧ (governedByConsumerProtectionActSpecifiedDivision)

/-- Section 64. Claims must align with permit. -/
def advertisedCoursesConsistent (applies : Prop) (advertisementIdentifiesCoursesOrTrades usesPermitDescription : Prop) : Prop :=
  applies ∧ (advertisementIdentifiesCoursesOrTrades → usesPermitDescription)

/-- Section 65. Prohibition on presenting courses as an employment guarantee or offer. -/
def employmentRepresentationProhibited (applies : Prop) (publicityAdvertisingOrInformation guaranteesEmployment appearsEmploymentOffer : Prop) : Prop :=
  applies ∧ (publicityAdvertisingOrInformation ∧ (guaranteesEmployment ∨ appearsEmploymentOffer))

/-- Section 66. Canvassing ban and two exceptions. -/
def personToPersonCanvassingProhibited (applies : Prop) (personalOrAgentCanvassing forCourseSaleOrEngagement groupInformationNoSigning enterpriseCoursesFreeForEmployees : Prop) : Prop :=
  applies ∧ (personalOrAgentCanvassing ∧ forCourseSaleOrEngagement ∧ ¬ groupInformationNoSigning ∧ ¬ enterpriseCoursesFreeForEmployees)

/-- Section 67. Eligible parties and specified terms. -/
def pedagogicalContractMeetsSelectedConditions (applies : Prop) (eligibleMinisterOrAuthorizedBoardOrCollege agreementOnTerms courseOrPedagogicalServices statesPeriodAndPupilCount : Prop) : Prop :=
  applies ∧ (eligibleMinisterOrAuthorizedBoardOrCollege ∧ agreementOnTerms ∧ courseOrPedagogicalServices ∧ statesPeriodAndPupilCount)

/-- Section 68. Procedure for covered regulations. -/
def governmentPrivateEducationRegulationAuthorized (applies : Prop) (governmentRegulation ministerRecommendation commissionAdvice authorizedSubject : Prop) : Prop :=
  applies ∧ (governmentRegulation ∧ ministerRecommendation ∧ commissionAdvice ∧ authorizedSubject)

/-- Section 68.1. Classes and field-specific rules. -/
def classSpecificRulesAuthorized (applies : Prop) (exercisesStatutoryRegulatoryPower definedInstitutionClassOrField rulesAppropriateToClass : Prop) : Prop :=
  applies ∧ (exercisesStatutoryRegulatoryPower ∧ definedInstitutionClassOrField ∧ rulesAppropriateToClass)

/-- Section 69. Core act or regulation infringement route. -/
def institutionOffenceByBreach (applies : Prop) (institution infringedActOrRegulations : Prop) : Prop :=
  applies ∧ (institution ∧ infringedActOrRegulations)

/-- Section 70. Ordinary fine range for first or subsequent section 69 conviction. -/
def institutionFineInRange (applies : Prop) (section69Conviction : Prop) (subsequent : Bool) (dollars : Nat) : Prop :=
  applies ∧ (section69Conviction ∧ (if subsequent then 200 else 100) ≤ dollars ∧ dollars ≤ (if subsequent then 1000 else 500))

/-- Section 72. Deemed permit for qualifying operating private normal schools. -/
def normalSchoolDeemedPermitted (applies : Prop) (operatingPrivateNormalSchool existingUnderSpecialActOrOrder : Prop) : Prop :=
  applies ∧ (operatingPrivateNormalSchool ∧ existingUnderSpecialActOrOrder)

/-- Section 72.1. Deemed issuing authority for instruments before July 15, 1985 to qualifying extent. -/
def higherEducationAttributionDeemed (applies : Prop) (educationMinisterDeclarationRecognitionOrPermit fieldWithinHigherEducationMinisterCompetence : Prop) (originalDate : Nat) : Prop :=
  applies ∧ (educationMinisterDeclarationRecognitionOrPermit ∧ fieldWithinHigherEducationMinisterCompetence ∧ originalDate < 19850715)

end QuebecLaw.HistoricalPrivateEducation.Provisions046To089
