import Std

namespace QuebecLaw.PharmacyAct.RecordsRegulation

/-- Section 1.01 incorporates the Interpretation Act. -/
def interpretationActApplies (verifiedApplicableVersion : Prop) (chapter : String) : Prop :=
  verifiedApplicableVersion ∧ chapter = "I-16"

/-- Section 2.01. The ordinary duty is subject to the institutional
and employee rules in sections 2.04 and 2.05. -/
def ordinaryPatientRecordRequired
    (verifiedApplicableVersion pharmacistFilledPrescription institutionalOrEmployeeRule : Prop) : Prop :=
  verifiedApplicableVersion ∧ pharmacistFilledPrescription ∧ ¬ institutionalOrEmployeeRule

inductive RecordField where
  | patientName | patientAddress | birthDate | sex
  | dispensingDate | prescriptionNumber | genericName | tradeName
  | substitution | concentration | quantity | dosage | renewalFrequency
  | renewalDate | renewalQuantity | refusalDate | refusalReason
  | renewalRefusalDate | renewalRefusalReason | safetyClosureNonUse
  | prescriberName | prescriberAddress | pharmacistSignature | pharmacistInitials
  deriving DecidableEq, Repr

/-- Section 2.02. Fields required in either language, allowing either
statutory name option and either pharmacist authentication option. -/
def coreFields : List RecordField :=
  [.patientName, .patientAddress, .birthDate, .sex, .dispensingDate, .prescriptionNumber,
   .concentration, .quantity, .dosage, .prescriberName, .prescriberAddress]

/-- Section 2.02. The five trigger facts are evaluated against the event
recorded. The prescriber’s name and address are required under either reading. -/
def patientRecordFieldsComplete (verifiedApplicableVersion : Prop)
    (fields : List RecordField)
    (substitution renewed fillRefused renewalRefused safetyClosureNotUsed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (∀ field ∈ coreFields, field ∈ fields) ∧
    (.genericName ∈ fields ∨ .tradeName ∈ fields) ∧
    (.pharmacistSignature ∈ fields ∨ .pharmacistInitials ∈ fields) ∧
    (substitution → .substitution ∈ fields) ∧
    (renewed → .renewalFrequency ∈ fields ∧ .renewalDate ∈ fields ∧ .renewalQuantity ∈ fields) ∧
    (fillRefused → .refusalDate ∈ fields ∧ .refusalReason ∈ fields) ∧
    (renewalRefused → .renewalRefusalDate ∈ fields ∧ .renewalRefusalReason ∈ fields) ∧
    (safetyClosureNotUsed → .safetyClosureNonUse ∈ fields)

/-- Section 2.03. The record must remain up to date while the relationship continues. -/
def mustUpdateRecord (verifiedApplicableVersion stillPatient : Prop) : Prop :=
  verifiedApplicableVersion ∧ stillPatient

/-- Section 2.03. Death is an exception to the two-year inactivity criterion. -/
def permanentClosureAllowed
    (verifiedApplicableVersion died atLeastTwoYearsInactive : Prop) : Prop :=
  verifiedApplicableVersion ∧ (died ∨ atLeastTwoYearsInactive)

/-- Section 2.03. Lawful permanent closure permits destruction of the patient record. -/
def destructionAllowed (verifiedApplicableVersion lawfullyPermanentlyClosed : Prop) : Prop :=
  verifiedApplicableVersion ∧ lawfullyPermanentlyClosed

/-- Section 2.04. A covered institution’s record may serve both functions
when the pharmacist has free access to enter required information. -/
def institutionalRecordSuffices (verifiedApplicableVersion freeAccessToEnterInformation : Prop)
    (institutionChapter : String) : Prop :=
  verifiedApplicableVersion ∧ freeAccessToEnterInformation ∧
    institutionChapter ∈ ["G-1.021", "S-4.2", "S-5"]

def institutionalEntryInitialling (verifiedApplicableVersion enteredUnderSection204 : Prop)
    (initialledByPharmacist : Prop) : Prop :=
  verifiedApplicableVersion ∧ (enteredUnderSection204 → initialledByPharmacist)

/-- Section 2.05. Employees must use the patient record and prescription
book or register maintained at the place of practice. -/
def employeeUsesPracticeRecords
    (verifiedApplicableVersion employedByAnotherPharmacist usesPracticePatientRecord
      usesPracticePrescriptionRegister : Prop) : Prop :=
  verifiedApplicableVersion ∧
    (employedByAnotherPharmacist → usesPracticePatientRecord ∧ usesPracticePrescriptionRegister)

/-- Section 2.06. Use of data processing is not a bar under Division II. -/
def electronicRecordPermitted (verifiedApplicableVersion electronicMethod
    meetsApplicableRecordDuties : Prop) : Prop :=
  verifiedApplicableVersion ∧ electronicMethod ∧ meetsApplicableRecordDuties

/-- Section 3.01. At the place of practice, the ordinary prescription register
contains originals and entries for verbal prescriptions. -/
def ordinaryPrescriptionRegisterComplies (verifiedApplicableVersion ordinaryRuleApplies
    keptAtPlaceOfPractice containsOriginals verbalPrescriptionsEntered : Prop) : Prop :=
  verifiedApplicableVersion ∧ ordinaryRuleApplies ∧ keptAtPlaceOfPractice ∧
    containsOriginals ∧ verbalPrescriptionsEntered

/-- Section 3.01. The originals of prescriptions have a separate minimum retention rule. -/
def originalRetentionComplies (verifiedApplicableVersion preservedForAtLeastTwoYears : Prop) : Prop :=
  verifiedApplicableVersion ∧ preservedForAtLeastTwoYears

end QuebecLaw.PharmacyAct.RecordsRegulation
