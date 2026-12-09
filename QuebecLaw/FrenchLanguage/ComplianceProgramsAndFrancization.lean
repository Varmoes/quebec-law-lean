namespace QuebecLaw.FrenchLanguage

/-- C-11, s. 129. The listed subjects are a minimum, with other applicable obligations modeled separately. -/
structure AdministrativeComplianceProgram where
  frenchUseMeasures : Bool
  otherObligationMeasures : Bool
  internalCommunications : Bool
  staffing : Bool
  documentsAndTools : Bool
  terminology : Bool
  informationTechnology : Bool
  oralAndWrittenPublicCommunications : Bool
  implementationTimetable : Bool

def AdministrativeComplianceProgram.hasRequiredContents (p : AdministrativeComplianceProgram) : Bool :=
  p.frenchUseMeasures && p.otherObligationMeasures && p.internalCommunications && p.staffing &&
    p.documentsAndTools && p.terminology && p.informationTechnology &&
    p.oralAndWrittenPublicCommunications && p.implementationTimetable

/-- C-11, s. 130. -/
def accountedForProgramContext (sectorConsidered recognized recognitionConsidered : Bool) : Bool :=
  sectorConsidered && (!recognized || recognitionConsidered)

/-- C-11, s. 131. Time is measured from receipt of the decision. -/
def administrativeProgramSubmissionTimely (monthsSinceReceipt : Nat) : Bool :=
  monthsSinceReceipt ≤ 3

/-- C-11, s. 132. -/
def administrativeProgramApprovalAndCertificateDue
    (sentUnder131 officeFindsDivisionCompliance : Bool) : Bool :=
  sentUnder131 && officeFindsDivisionCompliance

/-- C-11, s. 133. The notice must precede substitute development. -/
def officeMayDevelopAdministrativeProgram
    (notApproved writtenPriorNotice hasJ3Section5Contents : Bool) (daysGranted : Nat) : Bool :=
  notApproved && writtenPriorNotice && hasJ3Section5Contents && (15 ≤ daysGranted)

/-- C-11, s. 134. An approved or Office-developed program binds the body. -/
def administrativeProgramMeasuresBinding (officeApprovedOrDeveloped : Bool) : Bool :=
  officeApprovedOrDeveloped

/-- C-11, s. 134. The deeming rule is limited to provisions addressed by the program. -/
def administrativeProgramDeemsCompliance
    (officeApprovedOrDeveloped followingMeasures provisionWithinProgram : Bool) : Bool :=
  officeApprovedOrDeveloped && followingMeasures && provisionWithinProgram

/-- C-11, ss. 134.1–134.2. -/
def administrativeProgramReportIntervalMonths : Nat := 12

def administrativeProgramDisseminationSatisfied
    (programSharedWithStaff everySubmittedReportSharedWithStaff : Bool) : Bool :=
  programSharedWithStaff && everySubmittedReportSharedWithStaff

/-- C-11, s. 134.3. The request is allowed without making an extension automatic. -/
def administrativeExtensionRequestTimely
    (expectsImplementationOverrun : Bool) (monthsBeforeExpiry : Nat) : Bool :=
  expectsImplementationOverrun && (3 ≤ monthsBeforeExpiry)

inductive AdministrativeComplianceOutcome where
  | issueCertificate
  | reportOpinionToMinister
  deriving DecidableEq, Repr

/-- C-11, s. 134.4. Ministerial notification follows a distinct favourable opinion. -/
def administrativeComplianceOutcome
    (complete officeFindsFrenchUseCompliant officeFindsOtherDutiesMet
      recognizedMunicipalBody : Bool) : Option AdministrativeComplianceOutcome :=
  if complete && officeFindsFrenchUseCompliant && officeFindsOtherDutiesMet then
    if recognizedMunicipalBody then some .reportOpinionToMinister else some .issueCertificate
  else none

def ministerialComplianceNotificationDue (receivedOfficeReport ministerFindsObligationsMet : Bool) :
    Bool :=
  receivedOfficeReport && ministerFindsObligationsMet

/-- C-11, ss. 134.5–134.6. Eligibility concerns first-paragraph certificates. -/
inductive AdministrativeCertificateOrigin where
  | section128_8FirstParagraph
  | section134_4FirstParagraph
  | other
  deriving DecidableEq, Repr

def qualifiedAdministrativeCertificate
    (civilAdministrationAgency : Bool) (origin : AdministrativeCertificateOrigin) : Bool :=
  civilAdministrationAgency &&
    (origin == .section128_8FirstParagraph || origin == .section134_4FirstParagraph)

def administrativeComplianceReportIntervalYears : Nat := 5

def administrativeComplianceReportValid
    (written describesCompliance describesMeasures coversFirstParagraphOf129 : Bool) : Bool :=
  written && describesCompliance && describesMeasures && coversFirstParagraphOf129

def officeMayRequestAdministrativeComplianceReport
    (qualifiedCertificate reasonsToBelieveNoncompliance : Bool) : Bool :=
  qualifiedCertificate && reasonsToBelieveNoncompliance

def requestedAdministrativeComplianceReportTimely (elapsed officeTimeLimit : Nat) : Bool :=
  elapsed ≤ officeTimeLimit

def officeMaySuspendAdministrativeCertificate
    (qualifiedCertificate reportExamined processingComplaint officeFindsNoncompliance
      officeOrdersProgramUnder128_8 failedOrderUnder128_3 failedOrderUnder177 : Bool) : Bool :=
  qualifiedCertificate &&
    (((reportExamined || processingComplaint) && officeFindsNoncompliance &&
      officeOrdersProgramUnder128_8) || failedOrderUnder128_3 || failedOrderUnder177)

/-- C-11, s. 135. The enterprise category includes public utilities. -/
inductive EnterpriseKind where
  | publicUtility
  | otherEnterprise
  | nonEnterprise
  deriving DecidableEq, Repr

def enterpriseFrancizationChapterApplies (kind : EnterpriseKind) : Bool :=
  kind != .nonEnterprise

/-- C-11, ss. 136 and 140. An Office order supplies an exact four- or six-person size. -/
inductive OrderedFrancizationCommitteeSize where
  | four
  | six
  deriving DecidableEq, Repr

def OrderedFrancizationCommitteeSize.memberCount : OrderedFrancizationCommitteeSize → Nat
  | .four => 4
  | .six => 6

inductive FrancizationCommitteeRequirement where
  | atLeastSix
  | officeOrdered (size : OrderedFrancizationCommitteeSize)
  deriving DecidableEq, Repr

def francizationCommitteeRequirement
    (coveredBy139 : Bool) (personsEmployed : Nat)
    (officeOrder : Option OrderedFrancizationCommitteeSize) :
    Option FrancizationCommitteeRequirement :=
  if coveredBy139 then
    if 100 ≤ personsEmployed then some .atLeastSix
    else officeOrder.map FrancizationCommitteeRequirement.officeOrdered
  else none

/-- C-11, s. 137. Equal worker representation applies to each body individually. -/
def equalFrancizationWorkerRepresentation (workers totalMembers : Nat) : Bool :=
  workers * 2 == totalMembers

def francizationCommitteeManagementHalfValid
    (includesManagementOfficeRepresentative remainingMembersDesignatedByManagement : Bool) : Bool :=
  includesManagementOfficeRepresentative && remainingMembersDesignatedByManagement

inductive WorkerRepresentativeSelection where
  | majorityAssociation
  | agreementOfJointMajorityAssociations
  | enterpriseWideElectionAfterConsultation
  deriving DecidableEq, Repr

def workerRepresentativeSelection
    (singleMajorityAssociation associationsJointlyMajority associationAgreement : Bool) :
    WorkerRepresentativeSelection :=
  if singleMajorityAssociation then .majorityAssociation
  else if associationsJointlyMajority && associationAgreement then .agreementOfJointMajorityAssociations
  else .enterpriseWideElectionAfterConsultation

def workerRepresentativeTermAllowed (years : Nat) : Bool := years ≤ 2

/-- C-11, s. 137.1. Required absence counts as work and attracts normal pay. -/
def francizationTimeCountsAsPaidWork
    (workerRepresentative requiredMeetingOrCommitteeTaskTime : Bool) : Bool :=
  workerRepresentative && requiredMeetingOrCommitteeTaskTime

inductive FrancizationAdverseTreatment where
  | withheldPay | dismissal | layoff | demotion | transfer | reprisal | otherPenalty
  deriving DecidableEq, Repr

def francizationParticipationPenaltyProhibited
    (_treatment : FrancizationAdverseTreatment) (soleReasonParticipation : Bool) : Bool :=
  soleReasonParticipation

/-- C-11, s. 138. -/
def francizationListDutiesMet
    (committeeAndSubcommitteeListsSent changesSent staffInformed : Bool) : Bool :=
  committeeAndSubcommitteeListsSent && changesSent && staffInformed

/-- C-11, s. 138.1. Committee functions and management's separate dissemination duty. -/
structure FrancizationCommitteeFunctions where
  designatedOfficeRepresentative : Bool
  supervisedLanguageAnalysisAndReport : Bool
  oversawProgramDevelopmentAndImplementation : Bool
  oversawImplementationReport : Bool
  maintainedGeneralizedFrenchAndOversawTriennialReport : Bool
  opinedOnOtherLanguageRequirementsAndAvoidance : Bool
  managementAllowedParticipationInStaffInformation : Bool

def FrancizationCommitteeFunctions.satisfied
    (f : FrancizationCommitteeFunctions)
    (analysisDue programDue implementationReportDue certificateHeld opinionRequested : Bool) : Bool :=
  f.designatedOfficeRepresentative &&
    (!analysisDue || f.supervisedLanguageAnalysisAndReport) &&
    (!programDue || f.oversawProgramDevelopmentAndImplementation) &&
    (!implementationReportDue || f.oversawImplementationReport) &&
    (!certificateHeld || f.maintainedGeneralizedFrenchAndOversawTriennialReport) &&
    (!opinionRequested || f.opinedOnOtherLanguageRequirementsAndAvoidance) &&
    f.managementAllowedParticipationInStaffInformation

def francizationCommitteeMayCreateSubcommittees : Bool := true

/-- C-11, s. 138.2. After adoption or approval, endorsers sign before submission. -/
def francizationDocumentTransmissionCompliant
    (managementAdoptedOrApproved allEndorsersSigned thenSentToOffice : Bool) : Bool :=
  managementAdoptedOrApproved && allEndorsersSigned && thenSentToOffice

def francizationEndorsementPenaltyProhibited
    (_treatment : FrancizationAdverseTreatment) (solePurposeToInduceOrDissuadeEndorsement : Bool) :
    Bool :=
  solePurposeToInduceOrDissuadeEndorsement

/-- C-11, ss. 137.1 and 138.2. The adapted s. 47 route is triggered by perceived prohibited practice. -/
def adaptedSection47Applies (workerBelievesSubjectToProhibitedPractice : Bool) : Bool :=
  workerBelievesSubjectToProhibitedPractice

/-- C-11, s. 138.3. -/
def francizationMeetingIntervalSatisfied (monthsSincePreviousMeeting : Nat) : Bool :=
  monthsSincePreviousMeeting ≤ 6

def francizationMeetingMinutesCompliant
    (drafted signedByEndorsers thenSentToManagement thenSentToOffice : Bool) : Bool :=
  drafted && signedByEndorsers && thenSentToManagement && thenSentToOffice

def officeStaffMayAttendFrancizationMeeting : Bool := true

/-- C-11, s. 138.4. -/
def officeMayAskFrancizationCommitteeForInformation (officeConsidersNecessary : Bool) : Bool :=
  officeConsidersNecessary

def officeMayInquireAboutMissingFrancizationSignatures (missingSignatures : Bool) : Bool :=
  missingSignatures

def francizationCommitteeCooperationRequired (officeRequestsCooperation : Bool) : Bool :=
  officeRequestsCooperation

def francizationCommitteeMaySubmitQuestion (questionConcernsFunctions : Bool) : Bool :=
  questionConcernsFunctions

/-- C-11, s. 138.5. -/
def officeCommitteeSupportDutiesMet (facilitatesExchanges providesTraining providesDocuments : Bool) :
    Bool :=
  facilitatesExchanges && providesTraining && providesDocuments

/-- C-11, s. 139. Headcount is the minimum throughout the qualifying period. -/
def enterpriseRegistrationRequired (minimumPersonsDuringPeriod monthsInPeriod : Nat) : Bool :=
  (25 ≤ minimumPersonsDuringPeriod) && (6 ≤ monthsInPeriod)

def enterpriseRegistrationSubmissionCompliant
    (monthsSinceQualifyingPeriodEnded : Nat)
    (headcount legalAndFunctionalStructure activitiesProvided : Bool) : Bool :=
  (monthsSinceQualifyingPeriodEnded ≤ 6) && headcount && legalAndFunctionalStructure &&
    activitiesProvided

def registrationCertificateDue (enterpriseRegisteredUnder139 : Bool) : Bool :=
  enterpriseRegisteredUnder139

def enterpriseAnalysisTimely (monthsSinceRegistrationCertificateIssued : Nat) : Bool :=
  monthsSinceRegistrationCertificateIssued ≤ 3

def francizationCommitteeResponsibleForAnalysis (alreadyEstablishedUnder136 : Bool) : Bool :=
  alreadyEstablishedUnder136

/-- C-11, s. 139.1. Authorization and communication when both representatives act. -/
inductive EnterpriseOfficeRepresentative where
  | managementMember
  | designatedWorkerMemberOfCommittee
  | other
  deriving DecidableEq, Repr

def registeredEnterpriseRepresentativeAllowed (committeeEstablished : Bool) :
    EnterpriseOfficeRepresentative → Bool
  | .managementMember => true
  | .designatedWorkerMemberOfCommittee => committeeEstablished
  | .other => false

def dualRepresentativesCommunicationCompliant
    (eachRepresentativeInformsOther officeKeepsBothInformed : Bool) : Bool :=
  eachRepresentativeInformsOther && officeKeepsBothInformed

/-- C-11, s. 139.2. -/
def representativeNamesDisseminated (allNamesSharedWithPersonnel : Bool) : Bool :=
  allNamesSharedWithPersonnel

inductive OfficeFrancizationAnalysisOutcome where
  | issueFrancizationCertificate
  | notifyProgramMustBeAdopted
  deriving DecidableEq, Repr

/-- C-11, s. 140. The Office's statutory opinion is an input. -/
def officeFrancizationAnalysisOutcome
    (analysisExamined officeFindsFrenchGeneralizedUnder141 : Bool) :
    Option OfficeFrancizationAnalysisOutcome :=
  if analysisExamined then
    if officeFindsFrenchGeneralizedUnder141 then some .issueFrancizationCertificate
    else some .notifyProgramMustBeAdopted
  else none

def officeMayOrderFrancizationCommittee
    (coveredBy139 : Bool) (outcome : OfficeFrancizationAnalysisOutcome) : Bool :=
  coveredBy139 && (outcome == .notifyProgramMustBeAdopted)

def francizationProgramNeedsOfficeApproval
    (outcome : OfficeFrancizationAnalysisOutcome) : Bool :=
  outcome == .notifyProgramMustBeAdopted

def francizationCommitteeResponsibleForProgram
    (committeeEstablished : Bool) (outcome : OfficeFrancizationAnalysisOutcome) : Bool :=
  committeeEstablished && francizationProgramNeedsOfficeApproval outcome

def enterpriseFrancizationProgramSubmissionTimely (monthsSinceNoticeReceived : Nat) : Bool :=
  monthsSinceNoticeReceived ≤ 3

end QuebecLaw.FrenchLanguage
