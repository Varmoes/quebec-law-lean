namespace QuebecLaw.CharterRights

def section1_humanRightsAndPersonality
    (human rightToLife personalSecurity personalIntegrityOrInviolability personalFreedom
      juridicalPersonality : Prop) : Prop :=
  human → rightToLife ∧ personalSecurity ∧ personalIntegrityOrInviolability ∧ personalFreedom ∧
    juridicalPersonality

def section2_rightToAssistance (human lifeInPeril : Prop) : Prop :=
  human ∧ lifeInPeril

def section2_assistanceDutyTriggered
    (lifeInPeril dangerToRescuer dangerToThirdPerson otherReasonableGround : Prop) : Prop :=
  lifeInPeril ∧ ¬ dangerToRescuer ∧ ¬ dangerToThirdPerson ∧ ¬ otherReasonableGround

inductive AssistanceMethod where
  | providePersonally | obtainAid

def section2_assistanceDutySatisfied
    (dutyTriggered necessaryAndImmediatePhysicalAssistanceProvidedOrObtained : Prop)
    (_method : AssistanceMethod) : Prop :=
  dutyTriggered → necessaryAndImmediatePhysicalAssistanceProvidedOrObtained

/-- The provision gives a non-exhaustive list of fundamental freedoms. -/
inductive NamedFundamentalFreedom where
  | conscience | religion | opinion | expression | peacefulAssembly | association

def section3_namedFreedomsProtected (holdsFreedom : NamedFundamentalFreedom → Prop) : Prop :=
  ∀ freedom, holdsFreedom freedom

def section3_1_rightToLiveInFrenchWithinLanguageCharter
    (providedByCharterOfFrenchLanguage : Prop) : Prop :=
  providedByCharterOfFrenchLanguage

def section4_protectsDignityHonourAndReputation (dignity honour reputation : Prop) : Prop :=
  dignity ∧ honour ∧ reputation

def section5_privateLifeRespected (privateLifeRespected : Prop) : Prop :=
  privateLifeRespected

def section6_propertyEnjoymentAndDisposition
    (enjoymentRestrictedByLaw dispositionRestrictedByLaw peacefulEnjoyment freeDisposition : Prop) :
    Prop :=
  (¬ enjoymentRestrictedByLaw → peacefulEnjoyment) ∧
    (¬ dispositionRestrictedByLaw → freeDisposition)

def section7_homeInviolable (homeInviolable : Prop) : Prop := homeInviolable

def section8_entryOrTakingProhibited
    (entersAnothersPremises takesSomethingFromThere expressConsent impliedConsent : Prop) : Prop :=
  (entersAnothersPremises ∨ takesSomethingFromThere) ∧ ¬ expressConsent ∧ ¬ impliedConsent

def section9_professionalSecrecyProtected (respectsProfessionalSecrecy : Prop) : Prop :=
  respectsProfessionalSecrecy

def section9_confidentialDisclosureProhibited
    (personBoundByLawOrReligiousMinister informationConfidedBecauseOfRoleOrProfession
      authorizedByConfider authorizedByExpressLaw : Prop) (_inJudicialProceedings : Prop) : Prop :=
  personBoundByLawOrReligiousMinister ∧ informationConfidedBecauseOfRoleOrProfession ∧
    ¬ authorizedByConfider ∧ ¬ authorizedByExpressLaw

def section9_tribunalProtectsProfessionalSecrecyExOfficio
    (tribunalEnsuresSecrecyOnOwnInitiative : Prop) : Prop :=
  tribunalEnsuresSecrecyOnOwnInitiative

inductive Section9_1Consideration where
  | democraticValues | stateLaicity | importanceOfProtectionOfFrench | quebecNationIntegrationModel
  | publicOrder | generalWellBeingOfQuebecCitizens

def section9_1_exerciseMaintainsDueRegard (maintainsDueRegard : Section9_1Consideration → Prop) :
    Prop :=
  ∀ consideration, maintainsDueRegard consideration

/-- Statutory regulation is contemplated in respect of the listed considerations.
The model leaves the justification of individual limits to further analysis. -/
def section9_1_scopeAndExerciseMayBeRegulated
    (setByLaw concernsListedConsiderations : Prop) : Prop :=
  setByLaw ∧ concernsListedConsiderations

end QuebecLaw.CharterRights
