namespace QuebecLaw.ProfessionalCode.SocialWorkerRecordsAndOffices

/-- Section 1. A member keeps each client's file at the place of practice
unless a qualifying arrangement supplies the record. -/
def clientFileConforms (onRoll qualifyingSharedFile separateFileAtPlaceOfPractice : Prop) : Prop :=
  onRoll → qualifyingSharedFile ∨ separateFileAtPlaceOfPractice

/-- Sections 2, 4 and 5. Selected storage and updating requirements. -/
def technicalStorageConforms (usesTechnicalMeans confidentialityEnsured : Prop) : Prop :=
  usesTechnicalMeans → confidentialityEnsured

def updatedWhileServing (servicesContinue recordCurrent : Prop) : Prop :=
  servicesContinue → recordCurrent

def physicalStorageConforms (protectedFromPublicAccess lockable : Prop) : Prop :=
  protectedFromPublicAccess ∧ lockable

structure ClientFile where
  openingDate : Prop
  naturalPerson : Prop
  naturalPersonDetails : Prop
  partnershipOrLegalPerson : Prop
  entityAndRepresentativeDetails : Prop
  consultationAssessmentAndIntervention : Prop
  servicesAndDates : Prop
  resultsAndApplicableRecommendations : Prop
  relatedNotesCorrespondenceAndDocuments : Prop
  otherProfessionalReportsAuthorized : Prop
  workerIdentifiedOnOwnNotesAndReports : Prop

/-- Section 3. The identification fields depend on the category of client. -/
def ClientFile.conforms (file : ClientFile) : Prop :=
  file.openingDate ∧ (file.naturalPerson → file.naturalPersonDetails) ∧
    (file.partnershipOrLegalPerson → file.entityAndRepresentativeDetails) ∧
    file.consultationAssessmentAndIntervention ∧ file.servicesAndDates ∧
    file.resultsAndApplicableRecommendations ∧ file.relatedNotesCorrespondenceAndDocuments ∧
    file.otherProfessionalReportsAuthorized ∧ file.workerIdentifiedOnOwnNotesAndReports

/-- Section 6. Destruction requires the five-year interval and confidentiality. -/
def retainedForRequiredPeriod (yearsFromLastService : Nat) : Prop := 5 ≤ yearsFromLastService

def destructionPermitted (yearsFromLastService : Nat) (confidentialDisposal : Prop) : Prop :=
  retainedForRequiredPeriod yearsFromLastService ∧ confidentialDisposal

/-- Section 7. Either event triggers a dated and signed client note. -/
def fileEventNoteConforms (clientRemovedDocument clientRequestedTransmission
    datedNoteSignedByClient : Prop) : Prop :=
  clientRemovedDocument ∨ clientRequestedTransmission → datedNoteSignedByClient

inductive Section8Version where
  | laterFrench | earlierPlaceholder

inductive InstitutionLaw where
  | healthSystemGovernance | healthServices | creeHealthServices

/-- Section 8. The English archive contains older French wording. -/
def listsInstitutionLaw : Section8Version → InstitutionLaw → Bool
  | .earlierPlaceholder, .healthSystemGovernance => false
  | _, _ => true

def institutionalRecordConforms (version : Section8Version) (law : InstitutionLaw)
    (canEnterOrHaveEnteredRequiredInformation signedOrInitialedOwnEntries : Prop) : Prop :=
  listsInstitutionLaw version law = true ∧ canEnterOrHaveEnteredRequiredInformation ∧
    signedOrInitialedOwnEntries

def institutionalRecordExemptedSections : List Nat := [6, 7]

/-- Sections 9–10. Employer or partnership records may contain the required
data. Retaining a private copy of one's contribution requires confidentiality. -/
def employerRecordConforms (requiredInformationIncluded separateClientFile
    ownEntriesAndReportsSignedOrInitialed : Prop) : Prop :=
  (requiredInformationIncluded ∨ separateClientFile) ∧ ownEntriesAndReportsSignedOrInitialed

def mayRetainCopy (ownEntryOrReportInCoveredRecord confidentialityEnsured : Prop) : Prop :=
  ownEntryOrReportInCoveredRecord ∧ confidentialityEnsured

/-- Sections 11–13. Consultation privacy, a nearby waiting room, and notice
to the employer before the report to the Order. -/
def consultationRoomConforms (identitiesConcealedFromOutside conversationsInaudibleFromOutside :
    Prop) : Prop :=
  identitiesConcealedFromOutside ∧ conversationsInaudibleFromOutside

def waitingRoomConforms (waitingRoomNearConsultationRoom : Prop) : Prop :=
  waitingRoomNearConsultationRoom

def nonconformityResponse (needsToReport informedEmployerFirst informedOrder : Prop) : Prop :=
  needsToReport → informedEmployerFirst ∧ informedOrder

/-- Sections 14–16. Public permit display, professionally relevant diplomas,
and information on professional rules. -/
def permitDisplayConforms (publiclyVisible : Prop) : Prop := publiclyVisible

def diplomaDisplayConforms (onlyProfessionRelatedDiplomas : Prop) : Prop :=
  onlyProfessionRelatedDiplomas

def waitingRoomRulesDisplayConforms (ethicsCodeDisplayed chargesFees accountsRegulationDisplayed
    orderAddressOnEachDisplayedRegulation : Prop) : Prop :=
  ethicsCodeDisplayed ∧ (chargesFees → accountsRegulationDisplayed) ∧
    orderAddressOnEachDisplayedRegulation

/-- Section 17. Count consecutive working days of absence. -/
def absenceNoticeConforms (consecutiveWorkingDays : Nat)
    (durationAndEmergencyProcedureCommunicated : Prop) : Prop :=
  5 < consecutiveWorkingDays → durationAndEmergencyProcedureCommunicated

end QuebecLaw.ProfessionalCode.SocialWorkerRecordsAndOffices
