namespace QuebecLaw.IndustrialAccidents

/-- A-3.001, s. 206. Silence by the attending professional on any covered
matter does not preclude referral of a report obtained under s. 204. -/
def commissionMayReferMedicalReportToBureau (reportObtainedUnder204 : Bool) : Bool :=
  reportObtainedUnder204

/-- A-3.001, s. 207. The late certificate or report affects remuneration
for the examination that ought to have resulted in that document. -/
def physicianLosesExaminationRemuneration
    (certificateOrReportRequired failedToFurnishWithinPrescribedTime : Bool) : Bool :=
  certificateOrReportRequired && failedToFurnishWithinPrescribedTime

inductive MedicalExaminationRemunerationResponse where
  | refusePayment | recoverPayment
  deriving DecidableEq, Repr

def quebecHealthInsuranceBoardRemunerationResponse
    (commissionNoticeEstablishesFailure examinationAlreadyPaid : Bool) :
    Option MedicalExaminationRemunerationResponse :=
  if commissionNoticeEstablishesFailure then
    if examinationAlreadyPaid then some .recoverPayment else some .refusePayment
  else none

inductive IndustrialInjuryTreatmentInstitution where
  | publicUnderG1_021 | privateUnderG1_021 | institutionUnderS4_2 | institutionUnderS5 | other
  deriving DecidableEq, Repr

inductive IndustrialInjuryRecordSender where
  | santeQuebec | treatingInstitution
  deriving DecidableEq, Repr

/-- A-3.001, s. 208. Public-institution treatment routes to Santé Québec.
Other covered categories send the record through the treating institution. -/
def industrialInjuryRecordSender (institution : IndustrialInjuryTreatmentInstitution)
    (workerTreatedThere commissionRequestedInjuryRelatedRecord : Bool) :
    Option IndustrialInjuryRecordSender :=
  if workerTreatedThere && commissionRequestedInjuryRelatedRecord then
    match institution with
    | .publicUnderG1_021 => some .santeQuebec
    | .privateUnderG1_021 | .institutionUnderS4_2 | .institutionUnderS5 =>
      some .treatingInstitution
    | .other => none
  else none

def industrialInjuryRecordResponseTimely (daysSinceCommissionRequest : Nat) : Bool :=
  daysSinceCommissionRequest ≤ 6

def commissionMustReimburseMedicalRecordCopying
    (photocopyCostsOfRequiredRecordIncurredBySanteQuebecOrCoveredInstitution : Bool) : Bool :=
  photocopyCostsOfRequiredRecordIncurredBySanteQuebecOrCoveredInstitution

def lateIndustrialInjuryRecordForfeitsServicePayment
    (recordRequired failedToRespondWithinSixDays serviceRelatedToEmploymentInjury : Bool) :
    Bool :=
  recordRequired && failedToRespondWithinSixDays && serviceRelatedToEmploymentInjury

inductive IndustrialInjuryContestMatter where
  | diagnosis | foreseeableConsolidationDateOrPeriod
  | natureNecessityAdequacyOrDurationOfTreatment
  | existenceOrDegreeOfPermanentPhysicalOrMentalImpairment
  | existenceOrAssessmentOfFunctionalLimitations
  deriving DecidableEq, Repr

/-- A-3.001, s. 209. The power is available on each qualifying mandatory report. -/
def employerMayRequireIndustrialInjuryExamination
    (accessToCommissionInjuryFile requiredAttendingProfessionalReportFurnishedToCommission : Bool)
    (matters : List IndustrialInjuryContestMatter) : Bool :=
  accessToCommissionInjuryFile && requiredAttendingProfessionalReportFurnishedToCommission &&
    !matters.isEmpty

def employerMayAskDesignatedProfessionalAboutInjuryRelationship
    (employerUsesExaminationPowerUnder209 : Bool) : Bool :=
  employerUsesExaminationPowerUnder209

/-- A-3.001, ss. 210–211. -/
def employerRequiredExaminationDutiesMet
    (reasonsGiven employerBearsExaminationCost employerBearsWorkersTravelExpenses : Bool) :
    Bool :=
  reasonsGiven && employerBearsExaminationCost && employerBearsWorkersTravelExpenses

def industrialInjuryWorkerMustAttendEmployerExamination
    (workerSufferedEmploymentInjury requiredUnder209 compliantUnder210 : Bool) : Bool :=
  workerSufferedEmploymentInjury && requiredUnder209 && compliantUnder210

/-- A-3.001, s. 212. The contradicting report must follow an examination.
Count days from receipt of the certificate or report being contested. -/
def employerMedicalContestRequirementsMet
    (accessToCommissionInjuryFile obtainedProfessionalReportAfterWorkerExam
      sentCopyToCommission : Bool) (disputedMatters : List IndustrialInjuryContestMatter)
    (daysSinceReceiptOfContestedDocument : Nat) : Bool :=
  accessToCommissionInjuryFile && obtainedProfessionalReportAfterWorkerExam &&
    !disputedMatters.isEmpty && sentCopyToCommission && (daysSinceReceiptOfContestedDocument ≤ 30)

/-- A-3.001, s. 212.1. The responding professional's clock runs from receipt
of the contradicting report. -/
def attendingProfessionalSupplementaryReportCompliant
    (qualifyingContradictingReport formPrescribedByCommission supportsOriginalFindings
      applicableReasonedConsultationReportAttached : Bool)
    (daysSinceReceiptOfContradictingReport : Nat) : Bool :=
  qualifyingContradictingReport && formPrescribedByCommission && supportsOriginalFindings &&
    applicableReasonedConsultationReportAttached && (daysSinceReceiptOfContradictingReport ≤ 30)

def supplementaryReportWorkerNoticeCompliant
    (attendingProfessionalMadeReport informedWorkerOfContentsWithoutDelay : Bool) : Bool :=
  !attendingProfessionalMadeReport || informedWorkerOfContentsWithoutDelay

def commissionMedicalBureauReferralUnder212_1Compliant
    (requiredReportsSent supplementaryReportExists supplementaryReportAlsoSent : Bool) : Bool :=
  requiredReportsSent && (!supplementaryReportExists || supplementaryReportAlsoSent)

/-- A-3.001, s. 215. Both authorities send the reports they receive to the
worker and attending professional. The second route is a separate Commission duty. -/
def medicalReportsCopiesToWorkerAndAttendingProfessionalCompliant
    (reportObtainedUnderDivision sentUponReceiptToWorker sentUponReceiptToAttendingProfessional :
      Bool) : Bool :=
  !reportObtainedUnderDivision ||
    (sentUponReceiptToWorker && sentUponReceiptToAttendingProfessional)

def commissionMedicalCopiesToEmployerDesignatedProfessionalCompliant
    (commissionObtainedReportUnderDivision concernsWorkerEmployedByDesignatingEmployer
      sentWithoutDelayToDesignatedProfessional : Bool) : Bool :=
  !(commissionObtainedReportUnderDivision && concernsWorkerEmployedByDesignatingEmployer) ||
    sentWithoutDelayToDesignatedProfessional

/-- A-3.001, s. 216. -/
def medicalEvaluationBureauEstablished : Bool := true

def annualMedicalEvaluationBureauRosterCompliant
    (ministerDrewUpRoster professionalsAgreedToServe consultedRelevantProfessionalOrders
      consultedStatutoryLabourAdvisoryCommittee : Bool) : Bool :=
  ministerDrewUpRoster && professionalsAgreedToServe && consultedRelevantProfessionalOrders &&
    consultedStatutoryLabourAdvisoryCommittee

def medicalEvaluationBureauRosterRemainsInForce (rosterReplaced : Bool) : Bool := !rosterReplaced

inductive IncompatibleMedicalEvaluationMembership where
  | occupationalLungDiseaseCommitteeUnderChapterVI | specialCommitteeUnderChapterVI
  | occupationalOncologicalDiseaseCommitteeUnderChapterVI | occupationalDiseaseScientificCommittee
  | other
  deriving DecidableEq, Repr

def medicalEvaluationBureauConcurrentMembershipProhibited
    (actsAsBureauMember : Bool) (otherMembership : IncompatibleMedicalEvaluationMembership) :
    Bool :=
  actsAsBureauMember && otherMembership != .other

/-- A-3.001, s. 216.1. -/
def medicalBureauConsultationPolicyCompliant
    (advisoryCommitteeReleasedPolicy forFollowUpOnMinisterialRosterConsultation
      includesQualificationCriteria includesConductCriteria : Bool) : Bool :=
  advisoryCommitteeReleasedPolicy && forFollowUpOnMinisterialRosterConsultation &&
    includesQualificationCriteria && includesConductCriteria

end QuebecLaw.IndustrialAccidents
