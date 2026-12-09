import Std.Time

namespace QuebecLaw.Police.MinisterialReportingAndInspection

open Std.Time

/-- Sections 264 and 265. The filing deadline is strictly before April 1 of the reporting year. -/
def annualPoliceReportInTime (filingDate : PlainDate) : Bool :=
  filingDate.month.val < 4

def annualActivityReportComplies (timely includesInvestigationProgress
    applicableCorrectionsReported : Bool) : Bool :=
  timely && includesInvestigationProgress && applicableCorrectionsReported

def annualWarrantsAndChecksReportsComply (timely ministerialFormAndContent
    warrantApplicationsReported streetChecksIncludingSection636Reported : Bool) : Bool :=
  timely && ministerialFormAndContent && warrantApplicationsReported &&
    streetChecksIncludingSection636Reported

/-- Section 266. The request covers internal verification and follow-up documents. -/
def internalVerificationCopiesRequired (ministerRequested : Bool) : Bool :=
  ministerRequested

inductive RequestedReportSubject where
  | administrationAndActivities | disturbancesCrimeAndCorrections | crimeAndEffectivenessData
  | necessaryDocumentsAndInformation
  deriving DecidableEq

def ministerialRequestSubjects : List RequestedReportSubject :=
  [.administrationAndActivities, .disturbancesCrimeAndCorrections,
    .crimeAndEffectivenessData, .necessaryDocumentsAndInformation]

/-- Section 267. The conditions and particular requests come from the Minister. -/
def ministerialRequestCompliance (requested withinTime correctFormAndManner
    requestedMaterialsProvided : Bool) : Bool :=
  !requested || (withinTime && correctFormAndManner && requestedMaterialsProvided)

/-- Section 268. The inspection service covers both police forces and special constables. -/
inductive InspectionSubject where
  | policeForce | specialConstables
  deriving DecidableEq

def inspectionServiceSubjects : List InspectionSubject := [.policeForce, .specialConstables]

/-- Section 269. The five-year duty is independent of the discretionary power. -/
def periodicInspectionDue (yearsSinceApplicableStart : Nat) : Bool :=
  yearsSinceApplicableStart ≥ 5

inductive InspectionInitiator where
  | minister | municipality | citizensGroup | policeRepresentativeAssociation | other

def additionalInspectionGround : InspectionInitiator → Bool
  | .other => false
  | _ => true

/-- Section 270. An outside inspector needs written ministerial authorization. -/
def outsideInspectorAuthorized (outsidePersonnel authorizedInWriting : Bool) : Bool :=
  outsidePersonnel && authorizedInWriting

/-- Section 271. Inspectors' access and requests are purpose-limited. -/
def inspectionEntryPermitted (forInspection coveredPlaceOrVehicle reasonableTime : Bool) : Bool :=
  forInspection && coveredPlaceOrVehicle && reasonableTime

def inspectionDocumentRequestPermitted (forInspection relatesToInspectedBody : Bool) : Bool :=
  forInspection && relatesToInspectedBody

def custodianMustProvideDocuments (hasCustodyPossessionOrControl inspectorRequires : Bool) :
    Bool :=
  hasCustodyPossessionOrControl && inspectorRequires

/-- Section 272. Each category independently triggers prohibition. -/
def inspectionConductProhibited (hindersOrDeceives refusesRequiredMaterial
    concealsOrDestroysRelevantMaterial : Bool) : Bool :=
  hindersOrDeceives || refusesRequiredMaterial || concealsOrDestroysRelevantMaterial

/-- Section 273. The inspector must provide both credentials on request. -/
def credentialsComply (requested identityProduced signedCertificateProduced : Bool) : Bool :=
  !requested || (identityProduced && signedCertificateProduced)

def inspectionActProtected (goodFaith duringInspection : Bool) : Bool :=
  goodFaith && duringInspection

inductive RecommendationRecipient where
  | policeDirector | municipality | specialConstableAuthority
  deriving DecidableEq

/-- Section 274. Municipal police inspections require notice to the municipality as well. -/
def recommendationRecipients (specialConstableInspection municipalForce : Bool) :
    List RecommendationRecipient :=
  if specialConstableInspection then [.specialConstableAuthority]
  else [.policeDirector] ++ (if municipalForce then [.municipality] else [])

def actionReportRequired (ministerialResponseDeadlineElapsed : Bool) : Bool :=
  ministerialResponseDeadlineElapsed

/-- Section 275. The corrective appointment follows inspection or one of the listed reports. -/
def administratorAppointmentPermitted (followingInspectionOrQualifyingReport
    ministerFindsProperOperationCompromised : Bool) : Bool :=
  followingInspectionOrQualifyingReport && ministerFindsProperOperationCompromised

def suspensionGroundExists (publicInterest publicSecurity soundAdministrationOfJustice : Bool) :
    Bool :=
  publicInterest || publicSecurity || soundAdministrationOfJustice

end QuebecLaw.Police.MinisterialReportingAndInspection
