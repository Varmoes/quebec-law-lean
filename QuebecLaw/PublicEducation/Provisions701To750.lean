namespace QuebecLaw.PublicEducation.Provisions701To750

/-- Verify applicability of the archived chapter edition to the relevant facts. -/
structure Applicability where
  verifiedArchivedEdition : Prop

/-- I-13.3, s. 445. Comité adopts the coming school year’s operating, capital and debt-service budget, transmits it as prescribed and shares a copy with the Montréal island centres. -/
def comiteBudgetDuties (law : Applicability)
    (adopted : Prop)
    (sentToMinisterOnTimeInPrescribedForm : Prop)
    (sentToIslandCentres : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (adopted ∧ sentToMinisterOnTimeInPrescribedForm ∧ sentToIslandCentres)

/-- I-13.3, s. 446. Identifies provisions extended to the Comité with necessary modifications, including paragraph-specific entries. -/
def comiteImportedRule (law : Applicability)
    (sectionNumber : Nat)
    (paragraph : Nat) : Prop :=
  law.verifiedArchivedEdition ∧ ((sectionNumber ∈ [266, 270, 272, 274] ∨ (279 ≤ sectionNumber ∧ sectionNumber ≤ 285)) ∨ (sectionNumber = 286 ∧ paragraph = 1) ∨ (sectionNumber = 287 ∧ paragraph = 2))

/-- I-13.3, s. 447. Core content of the basic school regulation includes services and organization and a date for determining age eligibility. -/
def basicRegulationCoreContent (law : Applicability)
    (serviceNatureObjectivesAndFramework : Prop)
    (admissionAgeDateInStatutoryWindow : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (serviceNatureObjectivesAndFramework ∧ admissionAgeDateInStatutoryWindow)

/-- I-13.3, s. 448. Requires both basic regulations and models common content and free access conditions subject to §3. -/
def vocationalAndAdultRegulations (law : Applicability)
    (vocationalMade : Prop)
    (adultMade : Prop)
    (bothAddressServicesAndFramework : Prop)
    (residentFreeAccessConditionsSubjectToS3 : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (vocationalMade ∧ adultMade ∧ bothAddressServicesAndFramework ∧ residentFreeAccessConditionsSubjectToS3)

/-- I-13.3, s. 448.1. Mandatory content includes Minister’s monitoring and competent centre’s support. -/
def homeschoolRegulationStandards (law : Applicability)
    (monitoringSpecified : Prop)
    (centreSupportSpecified : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (monitoringSpecified ∧ centreSupportSpecified)

/-- I-13.3, s. 449. Distance delivery regulation distinguishes regular educational services and prescribed home or hospital special instruction. -/
def distanceEducationRegulationScope (law : Applicability)
    (regularServices : Prop)
    (designatedExceptionalOrUnforeseeableCircumstancePreventsSchoolService : Prop)
    (prescribedHomeOrHospitalSpecialInstruction : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ ((regularServices ∧ designatedExceptionalOrUnforeseeableCircumstancePreventsSchoolService) ∨ prescribedHomeOrHospitalSpecialInstruction)

/-- I-13.3, s. 450. Government can organize non-educational services for specified student classes. -/
def otherSupportServiceRegulationPower (law : Applicability)
    (serviceOtherThanEducation : Prop)
    (studentInStatutoryClass : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (serviceOtherThanEducation ∧ studentInStatutoryClass)

/-- I-13.3, s. 451. Minister’s staff regulation scope and Treasury Board authorization gate with limited-authorization classification. -/
def staffRegulationAuthorization (law : Applicability)
    (coveredCentreOrComite : Prop)
    (outsideCertifiedAssociation : Prop)
    (authorizationRequired : Prop)
    (treasuryAuthorizationSatisfied : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (coveredCentreOrComite ∧ outsideCertifiedAssociation ∧ (authorizationRequired → treasuryAuthorizationSatisfied))

/-- I-13.3, s. 452. Government can regulate disposal of a covered immovable. -/
def immovableDisposalRegulationScope (law : Applicability)
    (centreOrComiteImmovable : Prop)
    (disposalMatter : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (centreOrComiteImmovable ∧ disposalMatter)

/-- I-13.3, s. 452.1. Government can set additional conditions or procedures for §272.2. -/
def immovableTransferRegulationScope (law : Applicability)
    (conditionOrProcedureFor272_2 : Prop)
    (outsideConditionsAndProcedures272_3To272_15 : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (conditionOrProcedureFor272_2 ∧ outsideConditionsAndProcedures272_3To272_15)

/-- I-13.3, s. 453. Minister’s exemption power depends on enabling student transportation regulation. -/
def transportContractRegulatoryExemption (law : Applicability)
    (studentTransportContract : Prop)
    (regulationEmpowersMinister : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (studentTransportContract ∧ regulationEmpowersMinister)

/-- I-13.3, s. 454. Government can regulate student transportation advisory committee composition, operation or duties. -/
def transportAdvisoryRegulationScope (law : Applicability)
    (composition : Prop)
    (operation : Prop)
    (functions : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (composition ∨ operation ∨ functions)

/-- I-13.3, s. 454.1. Government may regulate school childcare, including financial contributions. -/
def childcareRegulationScope (law : Applicability)
    (standardsForSchoolProvision : Prop)
    (natureObjectivesOrOrganization : Prop)
    (financialContribution : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (standardsForSchoolProvision ∨ natureObjectivesOrOrganization ∨ financialContribution)

/-- I-13.3, s. 455. Government may define Québec residence by regulation for this Act. -/
def residenceDefinitionRegulation (law : Applicability)
    (definesResidentInQuebecForAct : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (definesResidentInQuebecForAct)

/-- I-13.3, s. 455.0.1. Government may specify nonresident free access situations for §3.1(1)(3). -/
def nonresidentAccessRegulation (law : Applicability)
    (identifiesNonresidentFreeAccessSituationsUnderS3_1 : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (identifiesNonresidentFreeAccessSituationsUnderS3_1)

/-- I-13.3, s. 455.1. Mandatory §303.4 method covers base and student-based financing. -/
def localFundingRegulationContent (law : Applicability)
    (calculatesBasicFunding : Prop)
    (calculatesStudentBasedFunding : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (calculatesBasicFunding ∧ calculatesStudentBasedFunding)

/-- I-13.3, s. 455.2. Government power covers French-language centre board members and the §143.1(1)(3) English-language subset. -/
def boardDesignationRegulationScope (law : Applicability)
    (frenchLanguageCentreBoardMember : Prop)
    (englishLanguageMemberUnder143_1 : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (frenchLanguageCentreBoardMember ∨ englishLanguageMemberUnder143_1)

/-- I-13.3, s. 456. Authorized regulation subjects for teaching licences and training standards. -/
def teacherLicensingRegulationScope (law : Applicability)
    (licenceClassificationNatureOrTerm : Prop)
    (issueOrRenewalRequirementsOrProcedure : Prop)
    (formalTrainingEvaluationStandards : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (licenceClassificationNatureOrTerm ∨ issueOrRenewalRequirementsOrProcedure ∨ formalTrainingEvaluationStandards)

/-- I-13.3, s. 456.1. Minister must regulate inquiry committee pay and reimbursement. -/
def inquiryCommitteePayRegulationDuty (law : Applicability)
    (setsSalaryUnder28_0_1 : Prop)
    (setsExpenseReimbursementRules : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (setsSalaryUnder28_0_1 ∧ setsExpenseReimbursementRules)

/-- I-13.3, s. 457. Minister may regulate continuing education under §§22.0.1 and 54.12 of the respective Acts. -/
def teacherContinuingEducationRegulation (law : Applicability)
    (relatesToContinuingEducationUnderCitedAct : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (relatesToContinuingEducationUnderCitedAct)

/-- I-13.3, s. 457.1. Minister's powers concern early admission, application material or assessments and result review. -/
def studentAdmissionAndReviewRegulation (law : Applicability)
    (earlyAdmissionUnder241_1 : Prop)
    (applicationMaterialOrAssessmentUnderCitedProvisions : Prop)
    (resultReviewUnder96_15Or110_12 : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (earlyAdmissionUnder241_1 ∨ applicationMaterialOrAssessmentUnderCitedProvisions ∨ resultReviewUnder96_15Or110_12)

/-- I-13.3, s. 457.2. Special school project departure regulation must require reporting at intervals set by Minister. -/
def specialProjectDepartureRegulation (law : Applicability)
    (concernsBasicSubjectList : Prop)
    (enablesSpecialProject : Prop)
    (requiresIntervalReporting : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (concernsBasicSubjectList ∧ enablesSpecialProject ∧ requiresIntervalReporting)

/-- I-13.3, s. 457.2.1. Minister can classify scope of free services and material and set contribution standards for items outside free access. -/
def freeAccessRegulationScope (law : Applicability)
    (excludedServicesOrActivities : Prop)
    (coveredOrExcludedInstructionalObjects : Prop)
    (contributionsForItemsOutsideFreeAccess : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (excludedServicesOrActivities ∨ coveredOrExcludedInstructionalObjects ∨ contributionsForItemsOutsideFreeAccess)

/-- I-13.3, s. 457.4. Minister can require public information documents or regulate publication and distribution. -/
def centrePublicInformationRegulation (law : Applicability)
    (territorialPublicInformationDocuments : Prop)
    (publicationOrDistributionRules : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (territorialPublicInformationDocuments ∨ publicationOrDistributionRules)

/-- I-13.3, s. 457.5. Minister can regulate school-safety information, prevention and covered protective measures. -/
def schoolSafetyRegulationScope (law : Applicability)
    (informationOrPreventionActivity : Prop)
    (measuresWithinStatutorySafetyScope : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (informationOrPreventionActivity ∨ measuresWithinStatutorySafetyScope)

/-- I-13.3, s. 457.6. Regulation may prescribe annual report information or form. -/
def annualReportRegulationScope (law : Applicability)
    (schoolServiceCentreOrGoverningBoardReport : Prop)
    (contentOrForm : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (schoolServiceCentreOrGoverningBoardReport ∧ contentOrForm)

/-- I-13.3, s. 457.7. Government may determine amounts for the §272.1 work authorization. -/
def workAuthorizationAmountsRegulation (law : Applicability)
    (amountForS272_1Authorization : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (amountForS272_1Authorization)

/-- I-13.3, s. 457.7.1. Minister may regulate §272.3 space forecast standards and procedure. -/
def spaceForecastRegulation (law : Applicability)
    (standardsOrProceduresForS272_3Forecast : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (standardsOrProceduresForS272_3Forecast)

/-- I-13.3, s. 457.8. Required ethics standards cover French-language board members and English-language staff representatives. -/
def boardEthicsRegulationScope (law : Applicability)
    (frenchCentreMember : Prop)
    (englishCentreStaffRepresentative : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (frenchCentreMember ∨ englishCentreStaffRepresentative)

/-- I-13.3, s. 458.1. Minister defines expected licence competencies at the named levels. -/
def teacherCompetencyDuty (law : Applicability)
    (preschool : Prop)
    (elementaryAndSecondary : Prop)
    (vocational : Prop)
    (adult : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (preschool ∧ elementaryAndSecondary ∧ vocational ∧ adult)

/-- I-13.3, s. 459. Ministerial permission gate for a basic subject list departure on a reasoned centre request for a group project. -/
def specialProjectDepartureByMinister (law : Applicability)
    (reasonedCentreRequest : Prop)
    (departureConcernsSubjectList : Prop)
    (specialProjectForStudentGroup : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (reasonedCentreRequest ∧ departureConcernsSubjectList ∧ specialProjectForStudentGroup)

/-- I-13.3, s. 459.0.0.1. Consultation and explicit English-language commencement guard for organizational policy directions. -/
def organizationPolicyPower (law : Applicability)
    (concernedCentresConsulted : Prop)
    (englishLanguageCentre : Prop)
    (englishCommencementVerified : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (concernedCentresConsulted ∧ (englishLanguageCentre → englishCommencementVerified))

/-- I-13.3, s. 459.0.1. Legal gate for Minister’s disclosure of necessary compulsory attendance information to competent centre. -/
def ministerAttendanceDisclosureToCentre (law : Applicability)
    (childUnderCentreJurisdiction : Prop)
    (informationAboutChildOrParents : Prop)
    (requiredForCompulsoryAttendanceProvisions : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (childUnderCentreJurisdiction ∧ informationAboutChildOrParents ∧ requiredForCompulsoryAttendanceProvisions)

/-- I-13.3, s. 459.1. Consultation, establishment and general availability of national indicators. -/
def nationalIndicatorDuty (law : Applicability)
    (centresConsulted : Prop)
    (indicatorsEstablished : Prop)
    (availableToAllCentres : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (centresConsulted ∧ indicatorsEstablished ∧ availableToAllCentres)

/-- I-13.3, s. 459.2. Trigger for covered centre's duty to take chosen policy directions, objectives or targets into account. -/
def successPlanPolicyInput (law : Applicability)
    (ministerDeterminesDirectionObjectiveOrTarget : Prop)
    (determinationCoversCentre : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (ministerDeterminesDirectionObjectiveOrTarget ∧ determinationCoversCentre)

/-- I-13.3, s. 459.3. Ministerial plan deferral or amendment gate tied to receipt, §209.1 and alignment purposes. -/
def planPublicationOrAmendmentGate (law : Applicability)
    (planReceived : Prop)
    (within209_1Window : Prop)
    (statutoryHarmonizationOrConsistencyPurpose : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (planReceived ∧ within209_1Window ∧ statutoryHarmonizationOrConsistencyPurpose)

/-- I-13.3, s. 459.4. Plan evaluation, communication, consultation and corrective agreement obligations. -/
def successPlanCorrectiveAgreementDuty (law : Applicability)
    (resultsEvaluatedAtPrescribedIntervals : Prop)
    (evaluationSentToCentre : Prop)
    (successCommitteeConsulted : Prop)
    (correctiveMeasuresAgreed : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (resultsEvaluatedAtPrescribedIntervals ∧ evaluationSentToCentre ∧ successCommitteeConsulted ∧ correctiveMeasuresAgreed)

/-- I-13.3, s. 459.4.1. Finding educational-success risks triggers duties to inform and discuss with the centre. -/
def riskFindingNotificationDuty (law : Applicability)
    (categoryOrGroupRiskFound : Prop)
    (concernedCentreInformed : Prop)
    (measuresDiscussedWithCentre : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (categoryOrGroupRiskFound → concernedCentreInformed ∧ measuresDiscussedWithCentre)

/-- I-13.3, s. 459.5. Management guide, training content, delivery to directors and intended dissemination duties. -/
def guidanceAndTrainingDuties (law : Applicability)
    (managementGuidePrepared : Prop)
    (boardTrainingContentDeveloped : Prop)
    (directorTrainingDevelopedAndProvided : Prop)
    (documentsDistributedToRecipients : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (managementGuidePrepared ∧ boardTrainingContentDeveloped ∧ directorTrainingDevelopedAndProvided ∧ documentsDistributedToRecipients)

/-- I-13.3, s. 459.5.1. Minister prepares and disseminates good-practice guide to centres and parents. -/
def homeschoolGuideDuty (law : Applicability)
    (guidePrepared : Prop)
    (disseminatedToCentres : Prop)
    (disseminatedToParents : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (guidePrepared ∧ disseminatedToCentres ∧ disseminatedToParents)

/-- I-13.3, s. 459.5.2. Québec-wide panel must be established and advise on referred matters. -/
def homeschoolPanelDuty (law : Applicability)
    (provinceWidePanelEstablished : Prop)
    (answersMattersSubmittedByMinister : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (provinceWidePanelEstablished ∧ answersMattersSubmittedByMinister)

/-- I-13.3, s. 459.5.3. Distance-education pilot duration and necessity condition for extensions. -/
def distancePilotMaximum (law : Applicability)
    (initialYears : Nat)
    (extensionYears : Nat)
    (ministerConsidersExtensionNecessary : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (initialYears ≤ 3 ∧ extensionYears ≤ 2 ∧ (extensionYears > 0 → ministerConsidersExtensionNecessary))

/-- I-13.3, s. 459.5.3.1. General education pilot duration and necessity condition for extensions. -/
def educationPilotMaximum (law : Applicability)
    (initialYears : Nat)
    (extensionYears : Nat)
    (ministerConsidersExtensionNecessary : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (initialYears ≤ 3 ∧ extensionYears ≤ 2 ∧ (extensionYears > 0 → ministerConsidersExtensionNecessary))

/-- I-13.3, s. 459.5.4. Minister may set administrative, organizational or operational objectives or targets at the stated scope. -/
def centreAdministrationTargetPower (law : Applicability)
    (centreAdministrationOrganizationOrOperation : Prop)
    (allOrIdentifiedCentres : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (centreAdministrationOrganizationOrOperation ∧ allOrIdentifiedCentres)

/-- I-13.3, s. 459.5.5. Municipality request or ministerial initiative can trigger reporting about immovable use under §266. -/
def municipalUseReportPower (law : Applicability)
    (localMunicipalityRequested : Prop)
    (ministerOwnInitiative : Prop)
    (reportConcernsS266Promotion : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ ((localMunicipalityRequested ∨ ministerOwnInitiative) ∧ reportConcernsS266Promotion)

/-- I-13.3, s. 459.6. Centre directives must be within ministerial remit, applicable and Government-approved to bind the centre. -/
def directiveBindingGate (law : Applicability)
    (directiveWithinResponsibilities : Prop)
    (appliesToCentre : Prop)
    (governmentApproved : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (directiveWithinResponsibilities ∧ appliesToCentre ∧ governmentApproved)

end QuebecLaw.PublicEducation.Provisions701To750
