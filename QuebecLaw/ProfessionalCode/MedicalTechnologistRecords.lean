namespace QuebecLaw.ProfessionalCode.MedicalTechnologistRecords

/-- Sections 1.01–1.02. Membership is determined by the Order roll. -/
def orderName : String := "Ordre professionnel des technologistes médicaux du Québec"
def interpretationActChapter : String := "I-16"

def isMedicalTechnologist (enteredOnOrderRoll : Prop) : Prop := enteredOnOrderRoll

/-- Sections 1.03 and 2.05. Technical storage remains subject to confidentiality. -/
def technicalStorageConforms (usesTechnicalMeans confidentialityEnsured : Prop) : Prop :=
  usesTechnicalMeans → confidentialityEnsured

/-- Section 2.01. Apply the alternatives in section 2.07 before requiring
a separate file for every client at the place of practice. -/
def clientFileConforms (section207AlternativeApplies fileKeptAtPlaceOfPractice : Prop) : Prop :=
  section207AlternativeApplies ∨ fileKeptAtPlaceOfPractice

structure ClientFile where
  dateOpened : Prop
  clientIdentificationAndDemographics : Prop
  marriedClient : Prop
  spouseName : Prop
  referred : Prop
  referrerNameAndAddress : Prop
  requestsPrescriptionsOrReports : Prop
  consultationReasons : Prop
  servicesAndDates : Prop
  specimensSampled : Prop
  specimenType : Prop
  analysisAndExaminationMethods : Prop
  results : Prop
  recommendations : Prop
  notesCorrespondenceAndRelatedDocuments : Prop

/-- Section 2.02. Selected particulars, with conditional details represented separately. -/
def ClientFile.conforms (file : ClientFile) : Prop :=
  file.dateOpened ∧ file.clientIdentificationAndDemographics ∧
    (file.marriedClient → file.spouseName) ∧ (file.referred → file.referrerNameAndAddress) ∧
    file.requestsPrescriptionsOrReports ∧ file.consultationReasons ∧ file.servicesAndDates ∧
    (file.specimensSampled → file.specimenType) ∧ file.analysisAndExaminationMethods ∧
    file.results ∧ file.recommendations ∧ file.notesCorrespondenceAndRelatedDocuments

/-- Sections 2.03–2.04. The retention clock runs from the last service. -/
def updatedWhileServing (servicesContinue recordCurrent : Prop) : Prop :=
  servicesContinue → recordCurrent

def retainedForRequiredPeriod (yearsFromLastService : Nat) : Prop :=
  5 ≤ yearsFromLastService

/-- Section 2.05. A room or cabinet safeguard applies to physical records. -/
def physicalStorageConforms (securedAgainstPublicAccess lockable : Prop) : Prop :=
  securedAgainstPublicAccess ∧ lockable

/-- Section 2.06. The signed note identifies the document and date. -/
def removalNoteConforms (documentRemoved signedByClient identifiesDocumentAndDate : Prop) : Prop :=
  documentRemoved → signedByClient ∧ identifiesDocumentAndDate

/-- Section 2.07. Organizational records may stand in for separate records
when the practitioner can make the required entries. -/
def organizationalRecordConforms (organizationQualifies canEnterRequiredInformation
    entriesSignedOrInitialed : Prop) : Prop :=
  organizationQualifies ∧ canEnterRequiredInformation ∧ entriesSignedOrInitialed

/-- Section 2.07. The institutional route permits having the required
information entered and supplies the exemption from sections 2.04–2.06.
Determine institutional and organizational status under the governing wording. -/
def institutionalRecordConforms (institutionQualifies canEnterOrHaveEnteredRequiredInformation
    ownEntriesSignedOrInitialed : Prop) : Prop :=
  institutionQualifies ∧ canEnterOrHaveEnteredRequiredInformation ∧ ownEntriesSignedOrInitialed

def institutionExemptedSections : List String := ["2.04", "2.05", "2.06"]

end QuebecLaw.ProfessionalCode.MedicalTechnologistRecords
