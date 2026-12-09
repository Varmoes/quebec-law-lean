namespace QuebecLaw.FrenchLanguage

/-- C-11, s. 185. The denominator is Assembly membership. -/
def commissionerAssemblyThreshold (votesFor assemblyMembers : Nat) : Bool :=
  (0 < assemblyMembers) && (votesFor ≤ assemblyMembers) && (2 * assemblyMembers ≤ 3 * votesFor)

def commissionerAppointmentProcedureMet
    (ministerRecommended primeMinisterProposed candidateHasNotableSensitivityAndInterest : Bool)
    (votesFor assemblyMembers : Nat) : Bool :=
  ministerRecommended && primeMinisterProposed && candidateHasNotableSensitivityAndInterest &&
    commissionerAssemblyThreshold votesFor assemblyMembers

def commissionerEmploymentConditionsProcedureMet
    (primeMinisterProposed : Bool) (votesFor assemblyMembers : Nat) : Bool :=
  primeMinisterProposed && commissionerAssemblyThreshold votesFor assemblyMembers

/-- C-11, s. 186. -/
def commissionerMayEnterOffice (scheduleIIOathBeforeAssemblyPresident : Bool) : Bool :=
  scheduleIIOathBeforeAssemblyPresident

/-- C-11, s. 187. Ordinary tenure and holdover after expiry. -/
def commissionerTermYears : Nat := 7
def commissionerTermRenewable : Bool := false
def commissionerRemainsAfterExpiry (replacementInOffice : Bool) : Bool := !replacementInOffice

/-- C-11, s. 188. -/
def commissionerResignationNoticeMet (writtenNoticeToAssemblyPresident : Bool) : Bool :=
  writtenNoticeToAssemblyPresident

def commissionerDismissalResolutionAuthorized (votesFor assemblyMembers : Nat) : Bool :=
  commissionerAssemblyThreshold votesFor assemblyMembers

/-- C-11, ss. 189–190. The progression subjects are among the required monitoring activities. -/
structure CommissionerMonitoring where
  fundamentalRights : Bool
  obligationsOfPersonsEnterprisesAndCivilAdministration : Bool
  implementationByMinisterOfficeAndFrancisationQuebec : Bool
  languageSituationProgression : Bool
  immigrantKnowledgeLearningAndUseOfFrench : Bool
  identifiedGovernmentMeasuresUnder88_14 : Bool

def CommissionerMonitoring.meetsModeledDuties (m : CommissionerMonitoring) : Bool :=
  m.fundamentalRights && m.obligationsOfPersonsEnterprisesAndCivilAdministration &&
    m.implementationByMinisterOfficeAndFrancisationQuebec && m.languageSituationProgression &&
    m.immigrantKnowledgeLearningAndUseOfFrench && m.identifiedGovernmentMeasuresUnder88_14

/-- C-11, s. 191. These functions transfer to the Commissioner when applied to a parliamentary institution. -/
inductive ParliamentaryInstitutionPower where
  | section20 | section156 | section156_3 | section204_19
  deriving DecidableEq, Repr

def commissionerExercisesInsteadOfOrdinaryAuthority
    (scheduleIParliamentaryInstitution : Bool) (_power : ParliamentaryInstitutionPower) : Bool :=
  scheduleIParliamentaryInstitution

def coveredRegulationCanApplyToParliamentaryInstitution (commissionerConsents : Bool) : Bool :=
  commissionerConsents

def supplementaryParliamentaryProvisionPublicationMet
    (madePublicWithoutDelay sentCopyToMinister : Bool) : Bool :=
  madePublicWithoutDelay && sentCopyToMinister

/-- C-11, s. 192. A complaint can allege a failure before a remedial duty is established. -/
def commissionerMustReceiveParliamentaryComplaint
    (parliamentaryInstitution allegedCharterNoncompliance : Bool) : Bool :=
  parliamentaryInstitution && allegedCharterNoncompliance

def commissionerMustEnsureRemedy
    (parliamentaryInstitution failedCharterObligation : Bool) : Bool :=
  parliamentaryInstitution && failedCharterObligation

def parliamentaryRemedyImplementedAsRequired
    (necessaryMeasuresDeveloped implementedByCommissionerDeadline : Bool) : Bool :=
  necessaryMeasuresDeveloped && implementedByCommissionerDeadline

/-- C-11, s. 193. The public-information power applies to issues about French in Québec. -/
def commissionerAdviceDue
    (withinFunctions considersNecessary requestFromAssemblyGovernmentOrMinister : Bool) : Bool :=
  withinFunctions && (considersNecessary || requestFromAssemblyGovernmentOrMinister)

def commissionerMayInformPublic (relatesToFrenchInQuebec : Bool) : Bool := relatesToFrenchInQuebec

/-- C-11, s. 194. -/
def commissionerServiceConforms (exclusive fullTime : Bool) : Bool := exclusive && fullTime

inductive CommissionerAuditInitiator where
  | commissioner | government | nationalAssembly | other
  deriving DecidableEq, Repr

/-- C-11, s. 195. For both initiative and requested audits, usefulness to statutory functions is an input. -/
def commissionerMayAudit (usefulToFunctions : Bool) (initiator : CommissionerAuditInitiator) :
    Bool :=
  usefulToFunctions && initiator != .other

def commissionerMayDelegateAudit (auditAuthorized speciallyAuthorizedPerson : Bool) : Bool :=
  auditAuthorized && speciallyAuthorizedPerson

/-- C-11, s. 196. -/
def commissionerAuditReportRequired (completed : Bool) (initiator : CommissionerAuditInitiator) :
    Bool :=
  completed && initiator == .nationalAssembly

/-- C-11, s. 197. Content classifications can include cross-referenced figures and information. -/
structure CommissionerAnnualReport where
  activities : Bool
  completenessOfRequestedInformation : Bool
  enrolmentNumbersQuotasAndCompliance : Bool
  parliamentaryInformationUnder156_4 : Bool
  auditMattersMeritingAssemblyAttention : Bool
  auditDifficultiesIfAny : Bool
  observationsAndRecommendations : Bool

def CommissionerAnnualReport.satisfiesModeledRequirements
    (r : CommissionerAnnualReport) (monthsAfterFiscalYearEnd : Nat) : Bool :=
  (monthsAfterFiscalYearEnd ≤ 4) && r.activities && r.completenessOfRequestedInformation &&
    r.enrolmentNumbersQuotasAndCompliance && r.parliamentaryInformationUnder156_4 &&
    r.auditMattersMeritingAssemblyAttention && r.auditDifficultiesIfAny &&
    r.observationsAndRecommendations

/-- C-11, s. 198. The six months qualify the analysis after tabling under s. 160. -/
def progressionReportAnalysisTimely (monthsAfterTabling : Nat) : Bool := monthsAfterTabling ≤ 6

def commissionerProgressionReportContentsMet
    (analysisConclusions recommendedMeasuresForFavourableIndicators : Bool) : Bool :=
  analysisConclusions && recommendedMeasuresForFavourableIndicators

/-- C-11, s. 199. -/
def commissionerMayProduceOtherReport (matterWithinAuthority : Bool) : Bool := matterWithinAuthority

/-- C-11, s. 200. The President's time starts on receipt if sitting, otherwise the next opening or resumption. -/
inductive CommissionerReportTablingClock where
  | receivedWhileAssemblySitting (daysElapsed : Nat)
  | nextOpeningOrResumption (daysElapsed : Nat)
  deriving DecidableEq, Repr

def commissionerReportTablingTimely : CommissionerReportTablingClock → Bool
  | .receivedWhileAssemblySitting days | .nextOpeningOrResumption days => days ≤ 3

def commissionerReportProcedureMet (sentToAssemblyPresident : Bool)
    (clock : CommissionerReportTablingClock) (monthsFromTablingToCommitteeExamination : Nat) : Bool :=
  sentToAssemblyPresident && commissionerReportTablingTimely clock &&
    (monthsFromTablingToCommitteeExamination ≤ 3)

/-- C-11, s. 201. -/
def commissionerMayAssignPersonnel
    (toCivilAdministrationAgency forFunctions employeeOrMandatedExpert : Bool) : Bool :=
  toCivilAdministrationAgency && forFunctions && employeeOrMandatedExpert

def agencyMustProvidePremisesOrEquipment
    (civilAdministrationAgency commissionerConsidersNecessary : Bool) : Bool :=
  civilAdministrationAgency && commissionerConsidersNecessary

/-- C-11, s. 202. The explicit override must be in the subsequent conflicting Act. -/
def commissionerAccessDutyUnder202
    (coveredAgencyOrPersonnel commissionerRequested relatedToStatutoryWork
      subsequentConflictingActExpresslyOverrides202 : Bool) : Bool :=
  coveredAgencyOrPersonnel && commissionerRequested && relatedToStatutoryWork &&
    !subsequentConflictingActExpresslyOverrides202

/-- C-11, s. 203. The audit ground and temporary report ground operate independently. -/
def commissionerMayRefuseCommunication
    (couldHamperAuditOrInvestigationUnder195 analysisOrContentOfReportUnder196To199
      tabledOrOtherwiseLawfullyPublic : Bool) (yearsSinceReport : Nat) : Bool :=
  couldHamperAuditOrInvestigationUnder195 ||
    (analysisOrContentOfReportUnder196To199 && !tabledOrOtherwiseLawfullyPublic &&
      (yearsSinceReport < 5))

end QuebecLaw.FrenchLanguage
