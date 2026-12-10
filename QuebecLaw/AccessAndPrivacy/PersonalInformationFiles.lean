/-! Partial A-2.1 model of personal-information files and individual access. -/
namespace QuebecLaw.AccessAndPrivacy.PersonalInformationFiles

structure InventoryFields where
  eachFileTitleCategoriesPurposesAndManagement : Prop
  sources : Prop
  categoriesOfPeopleConcerned : Prop
  categoriesOfPeopleWithFunctionalAccess : Prop
  protectiveSecurityMeasures : Prop

/-- Section 76. -/
def inventoryCompliant (established current : Prop) (fields : InventoryFields) : Prop :=
  established ∧ current ∧ fields.eachFileTitleCategoriesPurposesAndManagement ∧
    fields.sources ∧ fields.categoriesOfPeopleConcerned ∧
    fields.categoriesOfPeopleWithFunctionalAccess ∧ fields.protectiveSecurityMeasures

def inventoryInformationAccessible
    (requested existenceConfirmationMayBeRefused : Prop) : Prop :=
  requested ∧ ¬ existenceConfirmationMayBeRefused

inductive ProcessingPurpose where
  | personalWorkingTool | scientificResearch | other

def ProcessingPurpose.qualifies : ProcessingPurpose → Prop
  | .personalWorkingTool | .scientificResearch => True
  | .other => False

/-- Section 78. Only disclosure to the person concerned or the collector's body
is compatible with the individual's exclusion. -/
def individualProcessingExempt
    (collectedByNaturalPerson judiciousUse disclosedToUnauthorizedRecipient : Prop)
    (purpose : ProcessingPurpose) : Prop :=
  collectedByNaturalPerson ∧ purpose.qualifies ∧ judiciousUse ∧
    ¬ disclosedToUnauthorizedRecipient

def publicBodySubjectToSections64Through77
    (individualFromSection78DisclosedToPublicBody collectedOrResultingPersonalInformation :
      Prop) : Prop :=
  individualFromSection78DisclosedToPublicBody ∧ collectedOrResultingPersonalInformation

inductive StatutoryTransfer where
  | nationalLibraryAndArchives | statisticsInstitute

/-- Statutory labels use numeric components, for example [65, 0, 2] for 65.0.2. -/
def sectionInRange (label first last : List Nat) : Prop :=
  compare first label ≠ .gt ∧ compare label last ≠ .gt

/-- Section 79. The exceptions apply to different sets of label labels. -/
def section79Disapplies (recipient : StatutoryTransfer)
    (compliesWithTransferStatute : Prop) (label : List Nat) : Prop :=
  compliesWithTransferStatute ∧
    (sectionInRange label [63, 1] [63, 4] ∨ sectionInRange label [64] [66] ∨
      match recipient with
      | .nationalLibraryAndArchives => sectionInRange label [67, 3] [76]
      | .statisticsInstitute =>
        label = [67, 3] ∨ label = [67, 4] ∨ sectionInRange label [71] [76])

/-- Section 80. -/
def confidentialFileQualifies
    (mainlyPersonalInformation intendedForStatutoryCrimeOrOffenceFunctions : Prop) : Prop :=
  mainlyPersonalInformation ∧ intendedForStatutoryCrimeOrOffenceFunctions

def establishmentOfConfidentialFileAuthorized
    (governmentOrder authorizesPublicBody qualifiesAsConfidentialFile : Prop) : Prop :=
  governmentOrder ∧ authorizesPublicBody ∧ qualifiesAsConfidentialFile

structure ConfidentialOrderConditions where
  permittedInformationAndRetentionPurposes : Prop
  permittedFileUses : Prop
  confidentialitySecurityMeasures : Prop
  preservationAndDestructionConditions : Prop
  authorizedCategoriesAndApplicableSpecialAccessConditions : Prop
  applicableSpecialManagementAndExaminationConditions : Prop

/-- Section 81. Conditions can be specified for categories of information,
documents or files. -/
def confidentialOrderCompliant (conditions : ConfidentialOrderConditions) : Prop :=
  conditions.permittedInformationAndRetentionPurposes ∧ conditions.permittedFileUses ∧
    conditions.confidentialitySecurityMeasures ∧ conditions.preservationAndDestructionConditions ∧
    conditions.authorizedCategoriesAndApplicableSpecialAccessConditions ∧
    conditions.applicableSpecialManagementAndExaminationConditions

/-- Section 82. Days are measured from making the order while the Assembly is
in session, and from the next opening or resumption if it is not sitting. -/
def orderProcedureCompliant
    (commissionOpinionObtainedBeforeOrder justiceMinisterTabledOrderAndOpinion : Prop)
    (daysFromApplicableTrigger : Nat) : Prop :=
  commissionOpinionObtainedBeforeOrder ∧ justiceMinisterTabledOrderAndOpinion ∧
    daysFromApplicableTrigger ≤ 15

inductive IndividualAccessRight where
  | confirmExistence | obtainInformation

/-- Section 83. The medical or social record exception affects both rights. -/
def section83IndividualAccessAvailable (right : IndividualAccessRight)
    (personalInformationAboutRequester inPersonalInformationFile : Prop)
    (age : Nat) (medicalOrSocial section7ParagraphTwoInstitutionRecord : Prop) : Prop :=
  personalInformationAboutRequester ∧
    (match right with
      | .confirmExistence => inPersonalInformationFile
      | .obtainInformation => True) ∧
    ¬ (age < 14 ∧ medicalOrSocial ∧ section7ParagraphTwoInstitutionRecord)

end QuebecLaw.AccessAndPrivacy.PersonalInformationFiles
