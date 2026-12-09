namespace QuebecLaw.FrenchLanguage

def section155_ministerialMission
    (promotesValuesAndProtectsFrenchAndItsStatus fostersConditionsForFrenchsFuture : Prop) : Prop :=
  promotesValuesAndProtectsFrenchAndItsStatus ∧ fostersConditionsForFrenchsFuture

def section155_ministerialAdvisoryDuty (matterRelatesToMission advisesGovernment
    ministerConsidersInterventionNecessary refersInterventionToGovernment : Prop) : Prop :=
  (matterRelatesToMission → advisesGovernment) ∧
    (ministerConsidersInterventionNecessary → refersInterventionToGovernment)

def section156_policyAndCoordinationDuties
    (developsAndProposesLanguagePlanningOrientations ensuresCohesiveAndStatuteCompliantAction
      participatesInCoordination supportsPublicBodiesCoveredByStateLanguagePolicy : Prop) : Prop :=
  developsAndProposesLanguagePlanningOrientations ∧ ensuresCohesiveAndStatuteCompliantAction ∧
    participatesInCoordination ∧ supportsPublicBodiesCoveredByStateLanguagePolicy

def section156_consultationAndAdviceDuties (ministerialMeasureMayAffectFrenchOrStatus
    ministerConsultedDuringDevelopment ministerConsidersAdviceAppropriate ministerGaveAdvice : Prop) :
    Prop :=
  (ministerialMeasureMayAffectFrenchOrStatus → ministerConsultedDuringDevelopment) ∧
    (ministerConsidersAdviceAppropriate → ministerGaveAdvice)

def section156_0_1_canadianFrancophonieDuties
    (guidesAndCoordinatesActionToPromoteVitalityAndQuebecRole
      developsPolicyWithMinistersConcerned submitsPolicyForGovernmentApproval : Prop) : Prop :=
  guidesAndCoordinatesActionToPromoteVitalityAndQuebecRole ∧
    developsPolicyWithMinistersConcerned ∧ submitsPolicyForGovernmentApproval

def section156_1_francizationAndAssignedFunctions
    (supportsAndCollaboratesWithDepartmentsOnFrancization
      performsOtherGovernmentAssignedFunctions : Prop) : Prop :=
  supportsAndCollaboratesWithDepartmentsOnFrancization ∧ performsOtherGovernmentAssignedFunctions

def section156_1_mayDevelopMeasure (measureForMission : Prop) : Prop := measureForMission

def section156_1_mayRecognizeContribution (outstandingLanguageContribution : Prop) : Prop :=
  outstandingLanguageContribution

def section156_1_measuresImplementationDuty (developedMissionMeasure ensuresImplementation
    coordinatesExecutionMonitoringAndReview : Prop) : Prop :=
  developedMissionMeasure → ensuresImplementation ∧ coordinatesExecutionMonitoringAndReview

def section156_2_francophoneLinguisticHeritageElement
    (knowledgeAboutFrenchUsedInQuebecAtSomeTime storedOnAnyMedium : Prop) : Prop :=
  knowledgeAboutFrenchUsedInQuebecAtSomeTime ∧ storedOnAnyMedium

def section156_2_promotesLinguisticHeritage (knowledge protection enhancement transmission : Prop) :
    Prop :=
  knowledge ∧ protection ∧ enhancement ∧ transmission

inductive FrenchLanguageMinisterPower where
  | requestAssistanceOrInformation | concludeDomesticAgreement | concludeExternalAgreement
  | conductOrCommissionConsultationResearchStudyOrAnalysis | provideAssistance | interveneInProceeding

structure FrenchLanguageMinisterPowerFacts where
  inExerciseOfFunctions : Prop
  administrationAssistanceOrInformationConsideredNecessary : Prop
  qualifyingDomesticAgreementParty : Prop
  externalGovernmentOrInternationalOrganizationAgreementCompliesWithLaw : Prop
  financialOrTechnicalAssistanceUnderMinisterialConditions : Prop
  proceedingCouldAffectStatusOrUseOfFrenchInQuebec : Prop

/-- The intervention branch concerns the Minister’s own-initiative power, exercisable without notice. -/
def section156_3_ministerMayExercisePower (facts : FrenchLanguageMinisterPowerFacts)
    (power : FrenchLanguageMinisterPower) : Prop :=
  facts.inExerciseOfFunctions ∧
  match power with
  | .requestAssistanceOrInformation => facts.administrationAssistanceOrInformationConsideredNecessary
  | .concludeDomesticAgreement => facts.qualifyingDomesticAgreementParty
  | .concludeExternalAgreement => facts.externalGovernmentOrInternationalOrganizationAgreementCompliesWithLaw
  | .conductOrCommissionConsultationResearchStudyOrAnalysis => True
  | .provideAssistance => facts.financialOrTechnicalAssistanceUnderMinisterialConditions
  | .interveneInProceeding => facts.proceedingCouldAffectStatusOrUseOfFrenchInQuebec

def section156_4_annualReportScope (agencyOfCivilAdministration parliamentaryInstitution : Prop) :
    Prop :=
  agencyOfCivilAdministration ∧ ¬ parliamentaryInstitution

def section156_4_annualReportTiming
    (assemblyNotSitting filedWithinFourMonthsOfFiscalYearEnd filedWithinFifteenDaysOfResumption :
      Prop) : Prop :=
  (¬ assemblyNotSitting → filedWithinFourMonthsOfFiscalYearEnd) ∧
  (assemblyNotSitting → filedWithinFifteenDaysOfResumption)

structure AnnualFrenchLanguageReport where
  eachAgencysComplianceMeasuresDescribed : Prop
  reasonsForLanguagePolicyAmendmentWhereApplicable : Prop
  positionsRequiringOtherLanguageCounted : Prop
  positionsWhereOtherLanguageDesirableCounted : Prop
  directiveMakingApprovalWhenApplicableAndReviewStatusUnder29_15Included : Prop
  correspondingDirectiveParticularsUnder29_16Included : Prop
  complaintReceiptAndProcessingCountsForCoveredAgenciesIncluded : Prop

def section156_4_annualReportRequirements (report : AnnualFrenchLanguageReport) : Prop :=
  report.eachAgencysComplianceMeasuresDescribed ∧ report.reasonsForLanguagePolicyAmendmentWhereApplicable ∧
    report.positionsRequiringOtherLanguageCounted ∧ report.positionsWhereOtherLanguageDesirableCounted ∧
    report.directiveMakingApprovalWhenApplicableAndReviewStatusUnder29_15Included ∧
    report.correspondingDirectiveParticularsUnder29_16Included ∧
    report.complaintReceiptAndProcessingCountsForCoveredAgenciesIncluded

inductive AnnualLanguageReportProvider where
  | departmentMinister | agencyChiefExecutive | internalDesignee

def section156_5_informationTransmissionDuty (_provider : AnnualLanguageReportProvider)
    (reportCoveredDepartmentOrAgency necessaryInformationSentToMinister
      followsMinisterialFormContentAndIntervals : Prop) : Prop :=
  reportCoveredDepartmentOrAgency →
    necessaryInformationSentToMinister ∧ followsMinisterialFormContentAndIntervals

def section156_6_administrationListDuty (published upToDate : Prop) : Prop :=
  published ∧ upToDate

inductive OfficeReviewRequiredByMinister where
  | complianceInspection | investigationIntoCarryingOutAct

def section156_7_ministerMayRequireOfficeReview (_review : OfficeReviewRequiredByMinister)
    (coveredPublicBody reviewConcernsApplicationOfAct : Prop) : Prop :=
  coveredPublicBody ∧ reviewConcernsApplicationOfAct

def section156_8_departmentUnderFrenchLanguageMinister : Prop := True

def section156_9_deputyAppointmentRequirement
    (appointedByGovernment appointmentUnderPublicServiceAct : Prop) : Prop :=
  appointedByGovernment ∧ appointmentUnderPublicServiceAct

def section156_10_deputyDuties (administersUnderMinisterialDirection
    otherFunctionAssignedByGovernmentOrMinister performsAssignedFunction : Prop) : Prop :=
  administersUnderMinisterialDirection ∧
    (otherFunctionAssignedByGovernmentOrMinister → performsAssignedFunction)

end QuebecLaw.FrenchLanguage
