namespace QuebecLaw.AccessAndPrivacy.ScopeAndAccess

/-- Section 1. Custody may be direct or through a third party, in any medium. -/
def publicDocumentInScope (publicBody heldInExerciseOfDuties heldDirectly heldThroughThirdParty :
    Prop) : Prop :=
  publicBody ∧ heldInExerciseOfDuties ∧ (heldDirectly ∨ heldThroughThirdParty)

/-- Section 1.1. The Professional Code determines the extent of coverage. -/
def professionalOrderDocumentInScope (heldByProfessionalOrder professionalCodeProvides :
    Prop) : Prop :=
  heldByProfessionalOrder ∧ professionalCodeProvides

/-- Section 2. The health information exclusion requires both classifications. -/
structure ExclusionFacts where
  civilStatus : Prop
  publicationRegistrar : Prop
  lobbyingRegistry : Prop
  enterpriseRegistry : Prop
  thirdPersonProcreationRegister : Prop
  specifiedPrivateArchives : Prop
  regulatedHealthInformation : Prop
  heldByRegulatedHealthBody : Prop

def ExclusionFacts.excluded (f : ExclusionFacts) : Prop :=
  f.civilStatus ∨ f.publicationRegistrar ∨ f.lobbyingRegistry ∨ f.enterpriseRegistry ∨
    f.thirdPersonProcreationRegister ∨ f.specifiedPrivateArchives ∨
    (f.regulatedHealthInformation ∧ f.heldByRegulatedHealthBody)

/-- Sections 2.1–2.2. The Commission retains only the stated functions for these files. -/
inductive CommissionFunction where
  | section123Paragraph5
  | section123Paragraph6
  | section127Paragraph1Subparagraph2
  | section127Paragraph1Subparagraph3
  | section128Point1
  | other
  deriving DecidableEq

def adoptionFileCommissionException (personalInformationInAdoptionFileHeldByPublicBody : Prop)
    (function : CommissionFunction) : Prop :=
  personalInformationInAdoptionFileHeldByPublicBody ∧
    (function = .section123Paragraph5 ∨ function = .section127Paragraph1Subparagraph2 ∨
      function = .section128Point1)

def curatorFileCommissionException (personalInformationInRepresentationOrAdministrationFile :
    Prop) (function : CommissionFunction) : Prop :=
  personalInformationInRepresentationOrAdministrationFile ∧
    (function = .section123Paragraph6 ∨ function = .section127Paragraph1Subparagraph3 ∨
      function = .section128Point1)

/-- Section 3. The listed and deemed public bodies exclude courts under T-16. -/
def publicBody (listedOrDeemedPublicBody courtUnderCourtsOfJusticeAct : Prop) : Prop :=
  listedOrDeemedPublicBody ∧ ¬ courtUnderCourtsOfJusticeAct

/-- Section 4. Distinct routes for general agencies, designated officials and special cases. -/
def generalGovernmentAgency (withinSections5To7 governmentAppointsMajority
    staffAppointedUnderPublicServiceAct stateCapitalStock : Prop) : Prop :=
  ¬ withinSections5To7 ∧
    (governmentAppointsMajority ∨ staffAppointedUnderPublicServiceAct ∨ stateCapitalStock)

def magistratureCouncilInScope (exercisesJudicialEthicsFunction : Prop) : Prop :=
  ¬ exercisesJudicialEthicsFunction

def publicCuratorAgencyScope (holdsDocument section22File : Prop) : Prop :=
  holdsDocument ∧ ¬ section22File

def appointedGovernmentAgencyScope (appointedByGovernmentOrMinister
    exercisingAssignedFunction : Prop) : Prop :=
  appointedByGovernmentOrMinister ∧ exercisingAssignedFunction

/-- Section 5. The elected-officer route requires an approved budget or majority funding. -/
def municipalBody (enumeratedOrDeemedBody municipalAgent majorityCouncilDirectors
    electedOfficerInThatCapacity adoptsOrApprovesBudget contributesOverHalf
    qualifyingMixedEnterprise excludedFederationOrUnion : Prop) : Prop :=
  ¬ excludedFederationOrUnion ∧ (enumeratedOrDeemedBody ∨ municipalAgent ∨
    majorityCouncilDirectors ∨
    (electedOfficerInThatCapacity ∧ (adoptsOrApprovesBudget ∨ contributesOverHalf)) ∨
    qualifyingMixedEnterprise)

/-- Section 6. Private institution or operator coverage is limited to accredited duties. -/
def schoolBodyDocumentInScope (listedSchoolBody subsidizedAccreditedInstitutionOrOperator
    heldInDutiesRelatingToAccreditedServicesAndResources : Prop) : Prop :=
  listedSchoolBody ∨ (subsidizedAccreditedInstitutionOrOperator ∧
    heldInDutiesRelatingToAccreditedServicesAndResources)

/-- Section 7. Separate categories for regulated public and funded private institutions. -/
def healthAndSocialServicesInstitution (listedPublicInstitutionBoardCentreOrScheduleII
    privateInstitutionUnderListedAct fundedFromConsolidatedRevenueFund : Prop) : Prop :=
  listedPublicInstitutionBoardCentreOrScheduleII ∨
    (privateInstitutionUnderListedAct ∧ fundedFromConsolidatedRevenueFund)

/-- Section 8. Delegation does not discharge the highest authority's compliance role. -/
def delegatedFunctionsCompliant (delegationWritten eligibleDelegate autonomousExercise
    highestAuthorityFacilitates : Prop) : Prop :=
  delegationWritten ∧ eligibleDelegate ∧ autonomousExercise ∧ highestAuthorityFacilitates

def commissionNotificationCompliant (promptWrittenNotification includesTitlesContactsStartDates :
    Prop) : Prop :=
  promptWrittenNotification ∧ includesTitlesContactsStartDates

/-- Section 8.1. The body type determines the committee's reporting authority. -/
inductive BodyKind where
  | governmentDepartment
  | municipalityProfessionalOrderOrSchoolServiceCentre
  | other

inductive CommitteeAuthority where
  | deputyMinister
  | directorGeneral
  | highestAuthority
  deriving DecidableEq

def committeeAuthority : BodyKind → CommitteeAuthority
  | .governmentDepartment => .deputyMinister
  | .municipalityProfessionalOrderOrSchoolServiceCentre => .directorGeneral
  | .other => .highestAuthority

def ordinaryCommitteeDutyMet (exempted committeeSupportsBody committeePerformsAssignedFunctions
    includesAccessOfficerPrivacyOfficerAndRelevantExperts : Prop) : Prop :=
  exempted ∨ (committeeSupportsBody ∧ committeePerformsAssignedFunctions ∧
    includesAccessOfficerPrivacyOfficerAndRelevantExperts)

/-- Section 9. General access right on request, subject to the Act's other limits. -/
def generalAccessRight (requested heldByPublicBody personalNote draftOrComparable : Prop) : Prop :=
  requested ∧ heldByPublicBody ∧ ¬ personalNote ∧ ¬ draftOrComparable

/-- Section 10. Access may be exercised on-site in business hours or remotely. -/
def examinationModeAllowed (onSiteDuringRegularHours remoteAccess : Prop) : Prop :=
  onSiteDuringRegularHours ∨ remoteAccess

def copyAvailable (accessRight preservationEndangered seriousDifficultyFromForm : Prop) : Prop :=
  accessRight ∧ ¬ preservationEndangered ∧ ¬ seriousDifficultyFromForm

def intelligibleTranscriptRequired (accessRight computerized requestedTranscript : Prop) : Prop :=
  accessRight ∧ computerized ∧ requestedTranscript

def reasonableAccommodationRequired (accessRight applicantWithDisability requestedAccommodation :
    Prop) : Prop :=
  accessRight ∧ applicantWithDisability ∧ requestedAccommodation

end QuebecLaw.AccessAndPrivacy.ScopeAndAccess
