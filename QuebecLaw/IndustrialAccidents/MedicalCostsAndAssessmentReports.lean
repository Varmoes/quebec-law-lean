namespace QuebecLaw.IndustrialAccidents.MedicalCostsAndAssessmentReports

inductive HealthProfessionalServiceProvider where
  | ordinaryHealthProfessional
  | medicalAssessmentBureauMember
  | occupationalLungDiseaseCommitteeMember
  | chapterVISpecialCommitteeMember
  | occupationalOncologicalDiseaseCommitteeMember
  | occupationalDiseaseScientificCommitteeMember

def section196RAMQPaymentRequired (provider : HealthProfessionalServiceProvider)
    (serviceUnderThisAct withinHealthInsuranceActSection3Paragraph14 employerRequested : Bool) :
    Bool :=
  serviceUnderThisAct && withinHealthInsuranceActSection3Paragraph14 && !employerRequested &&
    match provider with
    | .occupationalOncologicalDiseaseCommitteeMember | .occupationalDiseaseScientificCommitteeMember =>
        false
    | _ => true

def section196PaymentComplies (ramqPaidProfessional underHealthInsuranceActSection19Agreement :
    Bool) : Bool :=
  ramqPaidProfessional && underHealthInsuranceActSection19Agreement

def section197CommissionReimbursementRequired (serviceCoveredBySection196 : Bool) : Bool :=
  serviceCoveredBySection196

def section197ReimbursementAmount (serviceCost associatedAdministrativeExpense : Nat) : Nat :=
  serviceCost + associatedAdministrativeExpense

def section198AgreementComplies
    (commissionAndRAMQAgreed coversReimbursementRules coversSection196AdministrativeExpenses :
      Bool) : Bool :=
  commissionAndRAMQAgreed && coversReimbursementRules && coversSection196AdministrativeExpenses

def section198_1Entitlement
    (employmentInjury workerConditionRequiresItemBecauseOfInjury meetsRegulatoryCasesAndConditions :
      Bool) : Bool :=
  employmentInjury && workerConditionRequiresItemBecauseOfInjury && meetsRegulatoryCasesAndConditions

inductive HealthEquipmentRAMQProgram where
  | healthInsuranceAct
  | actRespectingRAMQ
  deriving DecidableEq

/-- A covered adapted-equipment item uses the amount fixed by its RAMQ program. -/
def section198_1EquipmentProgramAmount (entitledToAdaptedEquipment : Bool)
    (coveringRAMQProgramAndAmount : Option (HealthEquipmentRAMQProgram × Nat)) : Option Nat :=
  if entitledToAdaptedEquipment then coveringRAMQProgramAndAmount.map Prod.snd else none

def section198_2CommissionBearsCost (entitledEquipmentOrOtherCostUnderAct : Bool) : Bool :=
  entitledEquipmentOrOtherCostUnderAct

def section198_2WorkerClaimAndCourtActionBarApplies (entitledEquipmentOrOtherCostUnderAct : Bool) :
    Bool :=
  entitledEquipmentOrOtherCostUnderAct

inductive ConsolidationCertificateDetail where
  | expectedDate
  | expectedDuration
  deriving DecidableEq

def section199CertificateDetail (expectedFullDaysFromInabilityToWork : Nat) :
    ConsolidationCertificateDetail :=
  if expectedFullDaysFromInabilityToWork ≤ 14 then .expectedDate else .expectedDuration

def section199CertificateComplies
    (providedWithoutDelay prescribedForm containsDiagnosis : Bool)
    (expectedFullDaysFromInabilityToWork : Nat) (included : ConsolidationCertificateDetail) : Bool :=
  providedWithoutDelay && prescribedForm && containsDiagnosis &&
    decide (included = section199CertificateDetail expectedFullDaysFromInabilityToWork)

def section199ReplacementMayBeChosen
    (couldNotInitiallyChoose nowAbleToChoose : Bool) : Bool :=
  couldNotInitiallyChoose && nowAbleToChoose

def section199ReplacementCertificateRequired
    (replacementChosenAfterInitialInability workerRequested : Bool) : Bool :=
  replacementChosenAfterInitialInability && workerRequested

def section200SummaryReportRequired (expectedFullDaysFromInabilityToWork : Nat) : Bool :=
  decide (14 < expectedFullDaysFromInabilityToWork)

structure MedicalSummaryReport where
  sentToCommissionOnPrescribedForm : Bool
  accidentDate : Bool
  mainDiagnosisAndRelevantAdditionalInformation : Bool
  expectedTimeToConsolidation : Bool
  awaitingOrReceivingHealthServices : Bool
  possiblePermanentSequelaeAddressedSoFarAsDeterminate : Bool

def section200SummaryReportComplies (daysSinceThisProfessionalsFirstExamination : Nat)
    (report : MedicalSummaryReport) : Bool :=
  decide (daysSinceThisProfessionalsFirstExamination ≤ 6) &&
    report.sentToCommissionOnPrescribedForm && report.accidentDate &&
    report.mainDiagnosisAndRelevantAdditionalInformation && report.expectedTimeToConsolidation &&
    report.awaitingOrReceivingHealthServices && report.possiblePermanentSequelaeAddressedSoFarAsDeterminate

def section201ImmediateCommissionNotificationRequired
    (pathologicalChangeSignificantlyChangesNatureOrDurationOfPrescribedOrAdministeredCare : Bool) :
    Bool :=
  pathologicalChangeSignificantlyChangesNatureOrDurationOfPrescribedOrAdministeredCare

def section201NotificationComplies (notifiedCommissionImmediately onPrescribedForm : Bool) : Bool :=
  notifiedCommissionImmediately && onPrescribedForm

def section202RequestedReportComplies (daysSinceCommissionRequestReceived : Nat)
    (sentToCommissionOnPrescribedForm includesRequestedInformationOnSection212Items1Through5 : Bool) :
    Bool :=
  decide (daysSinceCommissionRequestReceived ≤ 10) && sentToCommissionOnPrescribedForm &&
    includesRequestedInformationOnSection212Items1Through5

def section203FinalReportRequired (injuryConsolidated permanentPhysicalOrMentalImpairment : Bool)
    (expectedFullDaysFromInabilityToWork : Nat) : Bool :=
  injuryConsolidated &&
    (section200SummaryReportRequired expectedFullDaysFromInabilityToWork ||
      permanentPhysicalOrMentalImpairment)

def section203FinalReportComplies
    (sentWhenConsolidatedOnPrescribedForm statesConsolidationDate
      statesApplicableImpairmentPercentageUnderTable describesApplicableFunctionalLimitations
      statesApplicableAggravationOfPriorLimitations promptlyInformedWorkerOfContent : Bool) : Bool :=
  sentWhenConsolidatedOnPrescribedForm && statesConsolidationDate &&
    statesApplicableImpairmentPercentageUnderTable && describesApplicableFunctionalLimitations &&
    statesApplicableAggravationOfPriorLimitations && promptlyInformedWorkerOfContent

def section204ExaminationMayBeRequired
    (workerSufferedEmploymentInjury professionalDesignatedByCommission
      seeksWrittenReportOnMatterRelatingToInjury : Bool) : Bool :=
  workerSufferedEmploymentInjury && professionalDesignatedByCommission &&
    seeksWrittenReportOnMatterRelatingToInjury

def section204WorkerMustAttend (commissionRequiredExaminationUnderSection204 : Bool) : Bool :=
  commissionRequiredExaminationUnderSection204

def section204CommissionCostObligationComplies
    (commissionRequiredExaminationUnderSection204 paidExamCost paidTravelUnderSection115Norms :
      Bool) : Bool :=
  !commissionRequiredExaminationUnderSection204 || (paidExamCost && paidTravelUnderSection115Norms)

def section205AnnualBoardSubmissionComplies (listSubmittedForApprovalThatYear : Bool) : Bool :=
  listSubmittedForApprovalThatYear

def section205BoardMayAddOrStrikeNames (pendingAnnualDesignateList : Bool) : Bool :=
  pendingAnnualDesignateList

inductive MedicalDesignationList where
  | boardApproved
  | submittedListUsedAfterNextSitting
  | currentListUntilReplaced
  deriving DecidableEq

def section205ApplicableList (replacingListApproved nextSittingSinceSubmissionPassed : Bool) :
    MedicalDesignationList :=
  if replacingListApproved then .boardApproved
  else if nextSittingSinceSubmissionPassed then .submittedListUsedAfterNextSitting
  else .currentListUntilReplaced

def section205CEOAdditionPermitted (considersListInsufficient struckByBoard : Bool) : Bool :=
  considersListInsufficient && !struckByBoard

def section205BoardMustBeInformed (ceoAddedName : Bool) : Bool :=
  ceoAddedName

inductive Section205_1Text where
  | french
  | english

def section205_1SupplementalReportPermitted (version : Section205_1Text)
    (designatedReportAddressesSection212Item1Through5 rebutsFinding callsFindingIntoQuestion : Bool)
    (daysAfterReceipt : Nat) : Bool :=
  designatedReportAddressesSection212Item1Through5 && decide (daysAfterReceipt ≤ 30) &&
    match version with
    | .french => rebutsFinding
    | .english => rebutsFinding || callsFindingIntoQuestion

def section205_1SupplementalReportComplies
    (sentToCommissionOnPrescribedForm supportsTreatingProfessionalsFindings
      includesReasonedConsultationIfApplicable promptlyInformedWorkerOfContent : Bool) : Bool :=
  sentToCommissionOnPrescribedForm && supportsTreatingProfessionalsFindings &&
    includesReasonedConsultationIfApplicable && promptlyInformedWorkerOfContent

def section205_1MedicalAssessmentBureauReferralAvailable (reportsUnderSection205_1 : Bool) : Bool :=
  reportsUnderSection205_1

end QuebecLaw.IndustrialAccidents.MedicalCostsAndAssessmentReports
