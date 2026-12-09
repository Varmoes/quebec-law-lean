namespace QuebecLaw.AntiCorruption

/-- L-6.1, s. 35.14. -/
def antiCorruptionCommitteeStaffAppointmentCompliant
    (appointedUnderPublicServiceAct : Bool) : Bool :=
  appointedUnderPublicServiceAct

/-- L-6.1, s. 35.15. -/
def antiCorruptionCommitteeChairDutiesMet (directsActivities coordinatesWork : Bool) : Bool :=
  directsActivities && coordinatesWork

def ministerMustDesignateInterimAntiCorruptionCommitteeChair
    (chairAbsent chairUnableToAct chairOfficeVacant : Bool) : Bool :=
  chairAbsent || chairUnableToAct || chairOfficeVacant

def interimAntiCorruptionCommitteeChairDesignationCompliant
    (ministerDesignatedAnotherCommitteeMember : Bool) : Bool :=
  ministerDesignatedAnotherCommitteeMember

inductive AntiCorruptionCommitteeOathRole where
  | committeeMember | personnelMember | section35_6Designee
  deriving DecidableEq, Repr

inductive AntiCorruptionCommitteeOathRecipient where
  | presidentOfNationalAssembly | committeeChair | other
  deriving DecidableEq, Repr

/-- L-6.1, s. 35.16. -/
def antiCorruptionCommitteeOathCompliant
    (role : AntiCorruptionCommitteeOathRole) (recipient : AntiCorruptionCommitteeOathRecipient)
    (scheduleIIIOathTakenBeforeTakingOffice : Bool) : Bool :=
  scheduleIIIOathTakenBeforeTakingOffice &&
    match role with
    | .committeeMember => recipient == .presidentOfNationalAssembly
    | .personnelMember | .section35_6Designee => recipient == .committeeChair

/-- L-6.1, s. 35.17. The first report deadline is June 14, 2019, followed by annual reports. -/
def antiCorruptionCommitteeActivityReportingCompliant
    (firstReportSubmittedToAssemblyPresidentBy2019June14
      laterReportsSubmittedAnnuallyToAssemblyPresident : Bool) : Bool :=
  firstReportSubmittedToAssemblyPresidentBy2019June14 &&
    laterReportsSubmittedAnnuallyToAssemblyPresident

inductive AntiCorruptionCommitteeReportTablingClock where
  | receivedWhileAssemblySitting (daysAfterReceipt : Nat)
  | resumptionWhenAssemblyNotSitting (daysAfterResumption : Nat)

/-- L-6.1, ss. 35.17, 35.19 and 35.21. The responsible actor is the Assembly
President for activity or special reports and the Minister for the implementation report. -/
def antiCorruptionCommitteeReportTablingTimely : AntiCorruptionCommitteeReportTablingClock → Bool
  | .receivedWhileAssemblySitting days => days ≤ 30
  | .resumptionWhenAssemblyNotSitting days => days ≤ 15

inductive AntiCorruptionCommitteeReportKind where
  | activity | special | implementation
  deriving DecidableEq, Repr

inductive AntiCorruptionCommitteeReportTabler where
  | assemblyPresident | minister
  deriving DecidableEq, Repr

def antiCorruptionCommitteeReportTabler :
    AntiCorruptionCommitteeReportKind → AntiCorruptionCommitteeReportTabler
  | .activity | .special => .assemblyPresident
  | .implementation => .minister

/-- L-6.1, ss. 35.18–35.21. -/
def annualAntiCorruptionCommitteeHearingRequirementMet
    (competentAssemblyCommitteeHeardChairOnActivitiesAtLeastOnceInYear : Bool) : Bool :=
  competentAssemblyCommitteeHeardChairOnActivitiesAtLeastOnceInYear

def antiCorruptionCommitteeMaySubmitSpecialReport
    (committeeConsidersMatterTooImportantOrUrgentToWaitForActivityReport : Bool) : Bool :=
  committeeConsidersMatterTooImportantOrUrgentToWaitForActivityReport

def antiCorruptionCommitteeReportConsultationCompliant
    (reportSubmittedUnderDivision dcppConsultedBeforeSubmissionForSection35_4Compliance : Bool) :
    Bool :=
  !reportSubmittedUnderDivision || dcppConsultedBeforeSubmissionForSection35_4Compliance

def antiCorruptionCommitteeImplementationReportTimely
    (chapterImplementationReportSubmittedToMinisterBy2023June14 : Bool) : Bool :=
  chapterImplementationReportSubmittedToMinisterBy2023June14

inductive AntiCorruptionCommitteePublication where
  | opinionOrReportPublishedUnderAct
  | extractOrSummaryOfQualifyingOpinionOrReport (publishedInGoodFaith : Bool)
  | other
  deriving DecidableEq, Repr

/-- L-6.1, s. 35.22. The express good-faith condition attaches to extracts and summaries. -/
def antiCorruptionCommitteePublicationCivilActionBar : AntiCorruptionCommitteePublication → Bool
  | .opinionOrReportPublishedUnderAct => true
  | .extractOrSummaryOfQualifyingOpinionOrReport goodFaith => goodFaith
  | .other => false

inductive AntiCorruptionCommitteeProtectedActor where
  | committee | committeeMember | personnelMember | section35_6Designee | other
  deriving DecidableEq, Repr

/-- L-6.1, s. 35.23. -/
def antiCorruptionCommitteeOfficialActJudicialProceedingBar
    (actor : AntiCorruptionCommitteeProtectedActor) (actOrOmissionInFunctions inGoodFaith : Bool) :
    Bool :=
  actor != .other && actOrOmissionInFunctions && inGoodFaith

/-- L-6.1, s. 35.24. The protection extends to deposition and document production
in the specified proceedings, despite contrary legislative provisions. -/
def antiCorruptionCommitteeDepositionOrProductionCannotBeCompelled
    (actor : AntiCorruptionCommitteeProtectedActor)
    (judicialOrOtherAdjudicativeProceeding concernsInformationObtainedInFunctions : Bool) : Bool :=
  (actor == .committeeMember || actor == .personnelMember || actor == .section35_6Designee) &&
    judicialOrOtherAdjudicativeProceeding && concernsInformationObtainedInFunctions

/-- L-6.1, s. 35.25. Applies to judicial review under C-25.01 and injunctions,
with an exception for jurisdictional questions. -/
def antiCorruptionCommitteeReviewOrInjunctionBar
    (actor : AntiCorruptionCommitteeProtectedActor)
    (judicialReviewUnderCpcOrInjunction actorExercisingFunctions jurisdictionalQuestion : Bool) :
    Bool :=
  actor != .other && judicialReviewUnderCpcOrInjunction && actorExercisingFunctions &&
    !jurisdictionalQuestion

end QuebecLaw.AntiCorruption
