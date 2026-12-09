/-! Partial Professional Code ss. 16 to 16.23. -/
namespace QuebecLaw.ProfessionalCode.OfficeFinanceAndAdmissionsCommissioner

inductive FinancingMeasure where
  | authorizeLoan | guaranteeLoanOrObligation | authorizeMinisterialAdvance
  deriving DecidableEq

inductive InvestmentKind where
  | canadianGovernmentIssuedOrGuaranteedSecurity
  | bankOrAuthorizedDepositInstitutionDeposit
  | bankOrAuthorizedDepositInstitutionIssuedOrGuaranteedInstrument
  | other
  deriving DecidableEq

inductive AdmissionMatter where
  | permitOrSpecialistCertificate | firstRollEntry | decisionUnderSection453
  | specialAuthorization | otherApplication | relatedTrainingOrCompetenceProcess
  | excludedEducationalProgram | other
  deriving DecidableEq

inductive AdvisoryAction where
  | adviceOrRecommendation | solicitationOrReceiptOfViews | studyOrResearch
  deriving DecidableEq

inductive ExcludedSubject where
  | sections45Through452 | section46Paragraphs2Through41
  | section4601 | sections48Through53 | other
  deriving DecidableEq

inductive ComplaintDispositionGround where
  | excessive | frivolous | clearlyUnfounded
  | interventionClearlyUseless | requestedMaterialNotFurnished | elapsedTimePreventsReview
  | referralAppropriate
  deriving DecidableEq

/-- Section 16.1. The baseline is receipt when sitting, or resumption otherwise. -/
def annualReportTablingTimely (assemblySittingAtReceipt : Bool)
    (daysSinceReceipt daysSinceResumption : Nat) : Prop :=
  if assemblySittingAtReceipt then daysSinceReceipt ≤ 30 else daysSinceResumption ≤ 30

/-- Section 16.13. The first three grounds support summary dismissal. -/
def summaryDismissalGround (ground : ComplaintDispositionGround) : Prop :=
  ground = .excessive ∨ ground = .frivolous ∨ ground = .clearlyUnfounded

def refuseOrCeaseGround (ground : ComplaintDispositionGround) : Prop :=
  ground = .interventionClearlyUseless ∨ ground = .requestedMaterialNotFurnished ∨
    ground = .elapsedTimePreventsReview ∨ ground = .referralAppropriate

/-- Section 16.23 English phrasing recognizes a private dispute resolution process. -/
def complaintExaminationMustStopEnglish (privateDisputeResolutionEntered courtOfJusticeSeized :
    Prop) : Prop :=
  privateDisputeResolutionEntered ∨ courtOfJusticeSeized


/-- Section 16. Office fiscal year ends on March 31. -/
def fiscalYearEnds
    (month day : Nat) : Prop :=
  month = 3 ∧ day = 31

/-- Section 16.1. September 30 filing with financial statements and prescribed reporting content, with separate tabling deadline. -/
def annualMinisterialFilingCompliant
    (filedBySeptember30 financialStatements previousYearActivityReport inquiryHighlights requiredAnnualReportContents ministerRequiredInformation : Prop) : Prop :=
  filedBySeptember30 ∧ financialStatements ∧ previousYearActivityReport ∧ inquiryHighlights ∧ requiredAnnualReportContents ∧ ministerRequiredInformation

/-- Section 16.2. Office provides requested statistics, reports and information in prescribed form and timing. -/
def ministerialInformationResponseCompliant
    (ministerRequested withinPrescribedTime prescribedForm : Prop) : Prop :=
  ministerRequested → withinPrescribedTime ∧ prescribedForm

/-- Section 16.4. Annual audit and additional audits by government order, with report accompanying statements and activity report. -/
def auditingCompliant
    (annualAuditByAuditorGeneral governmentOrdered additionalAuditPerformed reportEnclosed : Prop) : Prop :=
  annualAuditByAuditorGeneral ∧ (governmentOrdered → additionalAuditPerformed) ∧ reportEnclosed

/-- Section 16.5. Loan authority, government guarantees, and authorized Finance Minister advances under specified terms. -/
def governmentFinancingAuthorized
    (measure : FinancingMeasure) (termsComplied withConsolidatedRevenueFund : Prop) : Prop :=
  termsComplied ∧ (measure ≠ .authorizeLoan → withConsolidatedRevenueFund)

/-- Section 16.6. Funds received pay Office activities and obligations. -/
def officeFundsUseCompliant
    (paidOfficeActivitiesOrObligations : Prop) : Prop :=
  paidOfficeActivitiesOrObligations

/-- Section 16.7. Fiscal-year spending limit, except s. 16.5, with multiyear commitments unaffected as such. -/
def fiscalYearCommitmentAllowed
    (allocatedFunds cost : Nat) (section165Exception : Prop) : Prop :=
  section165Exception ∨ cost ≤ allocatedFunds

/-- Section 16.8. Permitted government-backed securities or authorized bank or deposit institution deposits and instruments. -/
def shortTermInvestmentAllowed
    (shortTerm : Prop) (kind : InvestmentKind) : Prop :=
  shortTerm ∧ kind ≠ .other

/-- Section 16.9. Creates Commissioner for Admission to Professions within Office. -/
def commissionerOfficeEstablished : Prop :=
  True

/-- Section 16.10. Complaint and monitoring mandate plus training coordination. Defines included admission matters and educational program exclusions. -/
def matterWithinAdmissionScope
    (professionSupervisedByOrder : Prop) (matter : AdmissionMatter) : Prop :=
  professionSupervisedByOrder ∧ matter ≠ .excludedEducationalProgram ∧ matter ≠ .other

/-- Section 16.10.1. Advice, recommendations and consultation on admission, and research considered useful or necessary. -/
def commissionerAdvisoryActionAuthorized
    (action : AdvisoryAction) (relatesToAdmission consideredUsefulOrNecessary : Prop) : Prop :=
  (action = .studyOrResearch ∧ consideredUsefulOrNecessary) ∨ (action ≠ .studyOrResearch ∧ relatesToAdmission)

/-- Section 16.10.2. Commissioner may delegate essential functions under s. 16.10 to persons under authority. -/
def essentialFunctionDelegationAllowed
    (underCommissionersAuthority essentialToStatutoryResponsibilities : Prop) : Prop :=
  underCommissionersAuthority ∧ essentialToStatutoryResponsibilities

/-- Section 16.10.3. Bars compulsory testimony or documents for information obtained in designated functions. -/
def compelledEvidenceBarApplies
    (commissionerOrSection16102Designee informationObtainedInFunctions : Prop) : Prop :=
  commissionerOrSection16102Designee ∧ informationObtainedInFunctions

/-- Section 16.11. Public inquiry powers and immunity except imprisonment. Designated outsider swears prescribed oath. -/
def inquiryAuthorityCompliant
    (inExerciseOfFunctions commissionerOrDesignee proposesImprisonment outsiderDesignated oathTaken : Prop) : Prop :=
  inExerciseOfFunctions ∧ commissionerOrDesignee ∧ ¬ proposesImprisonment ∧ (outsiderDesignated → oathTaken)

/-- Section 16.12. Commissioner must establish complaint examination procedure. -/
def complaintProcedureEstablished
    (commissionerEstablishedProcedure : Prop) : Prop :=
  commissionerEstablishedProcedure

/-- Section 16.13. Thirty-day reasoned notification following one of the listed dismissal or cessation grounds. -/
def complaintDispositionNoticeTimely
    (daysFromDisposition : Nat) (complainantInformed reasonsGiven : Prop) : Prop :=
  daysFromDisposition ≤ 30 ∧ complainantInformed ∧ reasonsGiven

/-- Section 16.14. Written progress report at day ninety and every thirty days while unfinished. -/
def progressReportDue
    (daysFromReceipt : Nat) (examinationUnfinished : Prop) : Prop :=
  90 ≤ daysFromReceipt ∧ (daysFromReceipt - 90) % 30 = 0 ∧ examinationUnfinished

/-- Section 16.15. The Commissioner provides findings after a complaint examination,
with recommendations if made. A monitoring review can lead to the same communications. -/
def complaintFindingsCommunicationCompliant (findingsToComplainant
    findingsToConcernedActorsIfApplicable recommendationsIfMadeSent : Prop) : Prop :=
  findingsToComplainant ∧ findingsToConcernedActorsIfApplicable ∧ recommendationsIfMadeSent

/-- Section 16.15. Complaint findings must be communicated, with any recommendations made. After monitoring, the same communication is discretionary. A recommendation requires a written sixty-day response. -/
def recommendationResponseCompliant
    (daysFromReceipt : Nat) (written responsePlanGiven refusalReasonsGiven : Prop) : Prop :=
  daysFromReceipt ≤ 60 ∧ written ∧ (responsePlanGiven ∨ refusalReasonsGiven)

/-- Section 16.16. Bars use or admission against provider in judicial or adjudicative forum. -/
def statementEvidenceBarApplies
    (coveredAnswerStatementOrMaterial againstProvider judicialOrAdjudicativeForum : Prop) : Prop :=
  coveredAnswerStatementOrMaterial ∧ againstProvider ∧ judicialOrAdjudicativeForum

/-- Section 16.17. Covered records, conclusions and recommendations cannot establish extrajudicial admission of civil fault. -/
def recordIsBarredAsExtrajudicialAdmission
    (partOfCoveredRecord assertedAsExtrajudicialAdmissionOfCivilFault inJudicialProceeding : Prop) : Prop :=
  partOfCoveredRecord ∧ assertedAsExtrajudicialAdmissionOfCivilFault ∧ inJudicialProceeding

/-- Section 16.18. Commissioner may require necessary material in specified timing and manner. -/
def informationDemandAuthorized
    (recipientCovered necessaryForFunctions timeAndMannerSpecified : Prop) : Prop :=
  recipientCovered ∧ necessaryForFunctions ∧ timeAndMannerSpecified

/-- Section 16.19. Annual and requested reports, including complaints, monitoring, findings and follow-up. -/
def commissionerReportCompliant
    (annualToOffice supplementalOnRequest prescribedAnnualContents : Prop) : Prop :=
  annualToOffice ∧ supplementalOnRequest ∧ prescribedAnnualContents

/-- Section 16.20. Office safeguards independence in performance of functions. -/
def commissionerIndependenceProtected
    (officeTookStepsToPreserveIndependenceAtAllTimes : Prop) : Prop :=
  officeTookStepsToPreserveIndependenceAtAllTimes

/-- Section 16.21. This division does not confer jurisdiction over the listed actors’ decisions. -/
def decisionJurisdictionExcluded
    (decisionMadeByCoveredActor : Prop) : Prop :=
  decisionMadeByCoveredActor

/-- Section 16.22. Excludes precisely named Professional Code sections and paragraphs. -/
def subjectMatterJurisdictionExcluded
    (matter : ExcludedSubject) : Prop :=
  matter ≠ .other

/-- Section 16.23. Mandatory refusal or cessation for qualifying dispute resolution process or court seizure. -/
def complaintExaminationMustStop
    (coveredDisputePreventionAndResolutionProcessEntered courtOfJusticeSeized : Prop) : Prop :=
  coveredDisputePreventionAndResolutionProcessEntered ∨ courtOfJusticeSeized

end QuebecLaw.ProfessionalCode.OfficeFinanceAndAdmissionsCommissioner
