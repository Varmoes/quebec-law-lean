namespace QuebecLaw.MedicalAct.PrescriptionStandards

/-- Verify the applicable edition, governing professional rules and factual scope. -/
def inApplicableEdition (editionVerified rule : Prop) : Prop :=
  editionVerified ∧ rule

/-- Section 1. Both individual and collective prescriptions come within the form and content rules. -/
def prescriptionScope (issuedByPhysician individual collective : Prop) : Prop :=
  issuedByPhysician ∧ (individual ∨ collective)

/-- Section 2. The 2024 French definition identifies three institutional regimes. -/
def institutionUnderFrench2024 (chapter : String) : Prop :=
  chapter = "G-1.021" ∨ chapter = "S-4.2" ∨ chapter = "S-5"

/-- Section 2. A relevant INESSS protocol must be incorporated by reference in full. -/
def protocolReference (publishedProtocolApplies incorporatesFullProtocolAndUpdates : Prop) : Prop :=
  publishedProtocolApplies → incorporatesFullProtocolAndUpdates

/-- Section 3. Both prescription branding and technology-based promotion are prohibited. -/
def noPromotion (nameOrLogo promotionThroughTechnology : Prop) : Prop :=
  ¬ nameOrLogo ∧ ¬ promotionThroughTechnology

/-- Section 4. Core prescription identification, dating and signature. -/
def individualCore
    (physicianName licenceNumber patientName birthDate healthInsuranceNumber
      draftingDate signed : Prop) : Prop :=
  physicianName ∧ licenceNumber ∧ patientName ∧ (birthDate ∨ healthInsuranceNumber) ∧
    draftingDate ∧ signed

/-- Section 5. Institutional stay permits omission of the prescriber contact particulars. -/
def mayOmitContactParticulars (duringInstitutionalStay : Prop) : Prop :=
  duringInstitutionalStay

/-- Section 6. Ordinary individual prescriptions have no fixed validity limit. -/
def noOrdinaryTimeLimit (regulatoryException physicianSpecifiedPeriod : Prop) : Prop :=
  ¬ regulatoryException ∧ ¬ physicianSpecifiedPeriod

/-- Section 7. Individual prescriptions are legible and unused paper space must be struck. -/
def paperForm (legible unusedPartStruck : Prop) : Prop :=
  legible ∧ unusedPartStruck

/-- Section 8. Vague substitutes for the required information are prohibited. -/
def noVagueNotation (knownUse asPrescribed equivalentNotation : Prop) : Prop :=
  ¬ knownUse ∧ ¬ asPrescribed ∧ ¬ equivalentNotation

/-- Section 9. Selected document fields for an individual medication prescription. -/
def medicationRecordFields (fullMedicationName treatmentDuration specifiedQuantity : Prop) : Prop :=
  fullMedicationName ∧ (treatmentDuration ∨ specifiedQuantity)

/-- Section 10. Physician may expressly prohibit prolongation of an individual medication prescription. -/
def mayIncludeNoProlongation (physicianIndividualMedicationPrescription : Prop) : Prop :=
  physicianIndividualMedicationPrescription

/-- Section 11. Period runs from signature, subject to the prescriber's specified period. -/
def medicationValidityMonths (specifiedMonths : Option Nat) : Nat :=
  specifiedMonths.getD 24

/-- Section 12. Scope of the institutional documentation exception. -/
def institutionalMedicationException
    (inInstitution approvedUseRule collectivePrescription servedByInstitutionPharmacist : Prop) : Prop :=
  inInstitution ∧ (approvedUseRule ∨ collectivePrescription) ∧ servedByInstitutionPharmacist

/-- Section 13. Selected documentation requirements when physician obtains medication for professional use. -/
def professionalUseDocumentation
    (physicianIdentificationAndSignature professionalUseNotation : Prop) : Prop :=
  physicianIdentificationAndSignature ∧ professionalUseNotation

/-- Section 14. The examination or lab request identifies its nature and supporting information. -/
def examinationDocumentation (natureSpecified requiredInformationRecorded : Prop) : Prop :=
  natureSpecified ∧ requiredInformationRecorded

/-- Section 15. Non-nominative requests require statutory program authority and a linking identifier. -/
def nonNominativeOrder (coveredPublicHealthProgram identifiableByPatientLink : Prop) : Prop :=
  coveredPublicHealthProgram ∧ identifiableByPatientLink

/-- Section 16. Selected required treatment documentation. -/
def treatmentDocumentation (natureSpecified supportingInformationRecorded : Prop) : Prop :=
  natureSpecified ∧ supportingInformationRecorded

/-- Section 17. Documentation rule for devices other than ophthalmic lenses. -/
def deviceDocumentation (notOphthalmicLens characteristicsAndInformationRecorded : Prop) : Prop :=
  notOphthalmicLens → characteristicsAndInformationRecorded

/-- Section 18. Core information must be recorded with additional optical information where required. -/
def lensDocumentation
    (prescriptionValuesRecorded extraInformationRequired extraInformationRecorded : Prop) : Prop :=
  prescriptionValuesRecorded ∧ (extraInformationRequired → extraInformationRecorded)

/-- Section 19. Orders authorizing initiation or adjustment must be written and identify authorized executors. -/
def initiationOrAdjustmentOrder (written executorIdentified : Prop) : Prop :=
  written ∧ executorIdentified

/-- Section 20. Verbal prescribing includes identifying the physician and recording the order. -/
def verbalDocumentation (nameAndLicenceGiven requiredOrderInformation recordedInMedicalFile : Prop) : Prop :=
  nameAndLicenceGiven ∧ requiredOrderInformation ∧ recordedInMedicalFile

/-- Section 20. A covered planned mobile text exchange counts as verbal under this regulation. -/
def plannedTextIsVerbal (plannedMobileText partiesWithinStatutoryClasses : Prop) : Prop :=
  plannedMobileText ∧ partiesWithinStatutoryClasses

/-- Section 21. A qualified intermediary must relay the verbal order in writing. -/
def verbalIntermediary
    (intermediaries : Nat) (qualifiedIntermediary relayInWriting : Prop) : Prop :=
  intermediaries = 1 ∧ qualifiedIntermediary ∧ relayInWriting

/-- Section 22. Fax requirements for recipient, provenance, authentication and record. -/
def faxAdministration
    (patientChoseQualifiedRecipient requiredTransmissionDetails identifiableProvenance
      authenticationRequestsAnswered filedInPatientRecord : Prop) : Prop :=
  patientChoseQualifiedRecipient ∧ requiredTransmissionDetails ∧ identifiableProvenance ∧
    authenticationRequestsAnswered ∧ filedInPatientRecord

/-- Section 23. Technology must preserve confidentiality and support digital signature. -/
def electronicTransmission (confidential supportsDigitalSignature : Prop) : Prop :=
  confidential ∧ supportsDigitalSignature

/-- Section 24. Selected formal requirements on every collective prescription. -/
def collectiveDocumentation
    (written effectiveDateAndPurpose qualifiedExecutors reviewDate signatures : Prop) : Prop :=
  written ∧ effectiveDateAndPurpose ∧ qualifiedExecutors ∧ reviewDate ∧ signatures

/-- Section 25. Collective prescription content review interval. -/
def collectiveReviewOnTime (elapsedMonths : Nat) : Prop :=
  elapsedMonths ≤ 36

/-- Section 26. Instrument expressly replaced by this regulation. -/
def predecessor : String := "M-9, r. 25"

end QuebecLaw.MedicalAct.PrescriptionStandards
