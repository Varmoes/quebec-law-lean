namespace QuebecLaw.IndustrialAccidents

structure Section217Transmission where
  challengeUnder205_1Or206Or212_1 : Bool
  challengeAndCompleteInjuryRecordSentToBureauWithoutDelay : Bool
  ministerInformedOfDisputeAndNamesAndAddresses : Bool
  deriving Repr

def section217TransmissionCompliant (facts : Section217Transmission) : Bool :=
  !facts.challengeUnder205_1Or206Or212_1 ||
    (facts.challengeAndCompleteInjuryRecordSentToBureauWithoutDelay &&
      facts.ministerInformedOfDisputeAndNamesAndAddresses)

def section218DesignationValid (fromSection216List designatedByMinister designatedByAuthorizedPerson
    complexityWarrantsMultiple : Bool) (memberCount : Nat) : Bool :=
  fromSection216List &&
    ((memberCount == 1 && designatedByMinister) ||
      (decide (1 < memberCount) && (designatedByMinister || designatedByAuthorizedPerson) &&
        complexityWarrantsMultiple))

def section218DesignationNotificationCompliant
    (nameAndAddressSentToPartiesCommissionAndHealthProfessionals : Bool) : Bool :=
  nameAndAddressSentToPartiesCommissionAndHealthProfessionals

def section220RecordStudyCompliant (submittedRecordStudied : Bool) : Bool :=
  submittedRecordStudied

def section220MayExamineOrRequestMedicalMaterial (considersItExpedient : Bool) : Bool :=
  considersItExpedient

def section220WorkerRequestRequiresExamination (workerRequested : Bool) : Bool := workerRequested

def section221OpinionCompliant (writtenAndSubstantiated addressesContested212Matters
    confirmsOrQuashesAndSubstitutesWhereRequired : Bool) : Bool :=
  writtenAndSubstantiated && addressesContested212Matters && confirmsOrQuashesAndSubstitutesWhereRequired

def section221ConsolidationOpinionCompliant (expressesConsolidationDate
    impairmentOrFunctionalLimitationsUndetermined reportedRequiredUndeterminedFindings
    unableForMedicalReasonsAndExplained : Bool) : Bool :=
  !expressesConsolidationDate || !impairmentOrFunctionalLimitationsUndetermined ||
    reportedRequiredUndeterminedFindings || unableForMedicalReasonsAndExplained

def section221MayExpressConsolidationDate (memberConsidersNoFurtherCareOrTreatmentRequired : Bool) :
    Bool :=
  memberConsidersNoFurtherCareOrTreatmentRequired

def section222OpinionCompliant (daysAfterRecordTransmission : Nat)
    (sentWithoutDelayToMinisterWithCopiesToCommissionAndParties : Bool) : Bool :=
  decide (daysAfterRecordTransmission ≤ 30) && sentWithoutDelayToMinisterWithCopiesToCommissionAndParties

def section223GoodFaithProtection (bureauMember actedInGoodFaithInDuties : Bool) : Bool :=
  bureauMember && actedInGoodFaithInDuties

def section224TreatingProfessionalFindingsBind (decisionUnderAct findingsWithin212FirstParagraph1To5
    differentBindingSourceUnder224_1 : Bool) : Bool :=
  decisionUnderAct && findingsWithin212FirstParagraph1To5 && !differentBindingSourceUnder224_1

inductive Section224_1OpinionSource where
  | bureauMember
  | commissionDesignatedProfessional
  deriving Repr, DecidableEq

/-- For a requested fallback report, the caller supplies the first qualifying
opinion or report received. An absent result leaves the ordinary rule to s. 224. -/
def section224_1BindingSource (bureauOpinionRenderedBySection222Deadline
    commissionAlreadyObtainedDesignatedReport fallbackReportRequested : Bool)
    (firstFallbackReceipt : Option Section224_1OpinionSource) :
    Option Section224_1OpinionSource :=
  if bureauOpinionRenderedBySection222Deadline then some .bureauMember
  else if commissionAlreadyObtainedDesignatedReport then some .commissionDesignatedProfessional
  else if fallbackReportRequested then firstFallbackReceipt else none

def section224_1CommissionMustFileOpinionOrReport (receivedOpinionOrReport : Bool) : Bool :=
  receivedOpinionOrReport

def section225NoRemunerationForWorkPerformed (opinionLate failedToSendWithoutDelay : Bool) :
    Bool :=
  opinionLate || failedToSendWithoutDelay

def section226LungClaimReferralTimely (workerFiledClaimAllegingOccupationalLungDisease : Bool)
    (daysAfterFiling : Nat) : Bool :=
  workerFiledClaimAllegingOccupationalLungDisease && decide (daysAfterFiling ≤ 10)

def section227CommitteesAndCompositionCompliant (lungCommittees pneumologistsOnCommittee : Nat)
    (chairAssociateOrFullProfessorAtQuebecUniversity : Bool) : Bool :=
  decide (4 ≤ lungCommittees ∧ pneumologistsOnCommittee = 3) &&
    chairAssociateOrFullProfessorAtQuebecUniversity

def section228AppointmentCompliant (appointedByMinisterFromCollegeList
    consultedAdvisoryCommittee appointedForFourYears : Bool) : Bool :=
  appointedByMinisterFromCollegeList && consultedAdvisoryCommittee && appointedForFourYears

def section228ContinuesAfterTerm (termExpired reappointedOrReplaced : Bool) : Bool :=
  termExpired && !reappointedOrReplaced

inductive OccupationalDiseaseRecordHolder where
  | santeQuebec
  | otherInstitutionUnderG_1_021
  | institutionUnderS_4_2
  | institutionUnderS_5
  | other
  deriving Repr, DecidableEq

def occupationalDiseaseRecordTransmissionCompliant (holder : OccupationalDiseaseRecordHolder)
    (daysAfterCommissionRequest : Nat) (relevantCopySentToChairIndicatedByCommission : Bool) :
    Bool :=
  holder != .other && decide (daysAfterCommissionRequest ≤ 10) &&
    relevantCopySentToChairIndicatedByCommission

def section229LungRecordTransmissionCompliant (holder : OccupationalDiseaseRecordHolder)
    (daysAfterCommissionRequest : Nat) (relevantCopySentToLungCommitteeChairIndicatedByCommission : Bool) :
    Bool :=
  occupationalDiseaseRecordTransmissionCompliant holder daysAfterCommissionRequest
    relevantCopySentToLungCommitteeChairIndicatedByCommission

def occupationalDiseaseOpinionOnRecordAvailable (examinationConsideredUnnecessary workerConsents
    workerDied : Bool) : Bool :=
  (examinationConsideredUnnecessary && workerConsents) || workerDied

def section230StudyAndExamTimely (daysAfterCommissionRequest : Nat)
    (recordStudied examinationPerformedOrLawfulOnRecordRoute : Bool) : Bool :=
  decide (daysAfterCommissionRequest ≤ 20) && recordStudied &&
    examinationPerformedOrLawfulOnRecordRoute

def section230OnRecordOpinionAvailable (examinationConsideredUnnecessary workerConsents
    workerDied : Bool) : Bool :=
  occupationalDiseaseOpinionOnRecordAvailable examinationConsideredUnnecessary workerConsents workerDied

def section230LungReportCompliant (daysAfterExaminationOrRecordStudyUnderFrenchText : Nat)
    (writtenDiagnosisSentToCommission diagnosisPositive includesLimitationsImpairmentAndTolerance :
      Bool) : Bool :=
  decide (daysAfterExaminationOrRecordStudyUnderFrenchText ≤ 20) &&
    writtenDiagnosisSentToCommission && (!diagnosisPositive || includesLimitationsImpairmentAndTolerance)

def section231ReferralCompliant (afterReceiptOfReport completeRecordWithReportAndSupportingMaterial
    threeMembersFromLungCommitteeChairs originalChairExcluded : Bool) : Bool :=
  afterReceiptOfReport && completeRecordWithReportAndSupportingMaterial &&
    threeMembersFromLungCommitteeChairs && originalChairExcluded

def section231SpecialCommitteeOpinionCompliant (confirmsOrQuashesAndSubstitutesWhereNeeded
    substantiatedAndSentToCommission : Bool) (daysAfterRecordSubmitted : Nat) : Bool :=
  confirmsOrQuashesAndSubstitutesWhereNeeded && substantiatedAndSentToCommission &&
    decide (daysAfterRecordSubmitted ≤ 20)

def section232GoodFaithProtection (lungOrSpecialCommitteeMember actInGoodFaithInDuties : Bool) :
    Bool :=
  lungOrSpecialCommitteeMember && actInGoodFaithInDuties

def section233LungSpecialCommitteeFindingsBind (commissionDecidesOccupationalLungDiseaseClaim
    findingsUnder231ThirdParagraph : Bool) : Bool :=
  commissionDecidesOccupationalLungDiseaseClaim && findingsUnder231ThirdParagraph

def section233_0_1LungCommitteeFundingCompliant (commissionFinancesCommitteeExpenses
    commissionAndMinisterAgreementProvidesAnnualAuthorizationAndExpenseReporting : Bool) :
    Bool :=
  commissionFinancesCommitteeExpenses &&
    commissionAndMinisterAgreementProvidesAnnualAuthorizationAndExpenseReporting

def section233_1ReferralRequired (claimAllegesOccupationalOncologicalDisease presumedUnder29
    lungDiseaseMedicalEvaluationProcedureApplies : Bool) : Bool :=
  claimAllegesOccupationalOncologicalDisease && !presumedUnder29 &&
    !lungDiseaseMedicalEvaluationProcedureApplies

def section233_1ReferralTimely (daysAfterClaimFiled : Nat) : Bool :=
  decide (daysAfterClaimFiled ≤ 10)

structure Section233_2OncologicalCommittee where
  specialistInMedicalOncology : Bool
  specialistInGeneralInternalMedicine : Bool
  specialistInOccupationalMedicineOrPublicHealthAndPreventiveMedicine : Bool
  graduateDegreeInHygieneOccupationalHealthOrEpidemiology : Bool
  applicationsInvitedAndRequiredConsultationsMade : Bool
  governmentDesignatesChairFromMembers : Bool
  governmentDeterminesRemunerationAndConditions : Bool
  deriving Repr

def section233_2CompositionAndAppointmentCompliant (facts : Section233_2OncologicalCommittee) :
    Bool :=
  facts.specialistInMedicalOncology && facts.specialistInGeneralInternalMedicine &&
    facts.specialistInOccupationalMedicineOrPublicHealthAndPreventiveMedicine &&
    facts.graduateDegreeInHygieneOccupationalHealthOrEpidemiology &&
    facts.applicationsInvitedAndRequiredConsultationsMade &&
    facts.governmentDesignatesChairFromMembers && facts.governmentDeterminesRemunerationAndConditions

def section233_2GovernmentMayFormMultiple (forOccupationalOncologicalDiseaseDeterminations : Bool) :
    Bool :=
  forOccupationalOncologicalDiseaseDeterminations

def section233_3AppointmentTermYears : Nat := 4

def section233_3ContinuesAfterTerm (termExpired reappointedOrReplaced : Bool) : Bool :=
  termExpired && !reappointedOrReplaced

def section233_4OncologicalRecordTransmissionCompliant (holder : OccupationalDiseaseRecordHolder)
    (daysAfterCommissionRequest : Nat)
    (relevantCopySentToOncologicalCommitteeChairIndicatedByCommission : Bool) : Bool :=
  occupationalDiseaseRecordTransmissionCompliant holder daysAfterCommissionRequest
    relevantCopySentToOncologicalCommitteeChairIndicatedByCommission

def section233_5StudyAndExamTimely (daysAfterCommissionRequest : Nat)
    (recordStudied examinationPerformedOrLawfulOnRecordRoute : Bool) : Bool :=
  decide (daysAfterCommissionRequest ≤ 40) && recordStudied &&
    examinationPerformedOrLawfulOnRecordRoute

def section233_5OnRecordOpinionAvailable (examinationConsideredUnnecessary workerConsents
    workerDied : Bool) : Bool :=
  occupationalDiseaseOpinionOnRecordAvailable examinationConsideredUnnecessary workerConsents workerDied

structure Section233_5OncologicalReport where
  daysAfterExaminationOrRecordStudy : Nat
  writtenDiagnosisSentToCommission : Bool
  diagnosisPositive : Bool
  includesLimitationsPhysicalImpairmentAndTolerance : Bool
  workConnectionOpinionAndExposureDocumented : Bool
  scientificCommitteeOpinionsAndRecommendationsConsultedBeforeFiling : Bool
  deriving Repr

def section233_5ReportCompliant (facts : Section233_5OncologicalReport) : Bool :=
  decide (facts.daysAfterExaminationOrRecordStudy ≤ 20) &&
    facts.writtenDiagnosisSentToCommission &&
    (!facts.diagnosisPositive || facts.includesLimitationsPhysicalImpairmentAndTolerance) &&
    facts.workConnectionOpinionAndExposureDocumented &&
    facts.scientificCommitteeOpinionsAndRecommendationsConsultedBeforeFiling

def section233_6GoodFaithProtection (oncologicalCommitteeMember actInGoodFaithInDuties : Bool) :
    Bool :=
  oncologicalCommitteeMember && actInGoodFaithInDuties

def section233_7OncologicalCommitteeFindingsBind (commissionDecidesOccupationalOncologicalDiseaseClaim
    findingsUnder233_5ThirdParagraph : Bool) : Bool :=
  commissionDecidesOccupationalOncologicalDiseaseClaim && findingsUnder233_5ThirdParagraph

def section233_8OncologicalCommitteeFundingCompliant (commissionFinancesCommitteeExpenses
    commissionAndMinisterAgreementProvidesAnnualAuthorizationAndExpenseReporting : Bool) :
    Bool :=
  commissionFinancesCommitteeExpenses &&
    commissionAndMinisterAgreementProvidesAnnualAuthorizationAndExpenseReporting

end QuebecLaw.IndustrialAccidents
