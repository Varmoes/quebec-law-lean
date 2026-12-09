namespace QuebecLaw.Police

/-- Sections 304–306. Written communication to the affected forces and public
availability are distinct obligations. -/
def policePolicyDirectionRequirements (determinedByMinister onPoliceOrganizationOrCrimePrevention
    sentInWritingToConcernedForces madePublic : Prop) : Prop :=
  determinedByMinister ∧ onPoliceOrganizationOrCrimePrevention ∧
    sentInWritingToConcernedForces ∧ madePublic

def policeStrategicPlanningRequirements (plansAndPoliciesPreparedAndProposed
    policePracticesGuideProduced availableToPoliceOrganizations : Prop) : Prop :=
  plansAndPoliciesPreparedAndProposed ∧ policePracticesGuideProduced ∧
    availableToPoliceOrganizations

def policeStandardsAndCoordinationRequirements (overseesCompliance coordinatesSuppression
    coordinatesPrevention : Prop) : Prop :=
  overseesCompliance ∧ coordinatesSuppression ∧ coordinatesPrevention

def ministerialCrimePreventionAdviceAndInformation
    (advisesDepartmentsAndBodies proposesCriminalInformationProceduresToGovernment : Prop) :
    Prop :=
  advisesDepartmentsAndBodies ∧ proposesCriminalInformationProceduresToGovernment

/-- Sections 307–307.1. A general guideline cannot concern a particular intervention
or investigation. -/
def policeOversightGuidelineRequirements (establishedByMinister concernsActRegulationsOrPoliceActivity
    madePublic concernsParticularInvestigationOrIntervention : Prop) : Prop :=
  establishedByMinister ∧ concernsActRegulationsOrPoliceActivity ∧ madePublic ∧
    ¬ concernsParticularInvestigationOrIntervention

def policeImplementationOversight (advisesAndSupervisesForcesAndAuthorities
    verifiesServiceEffectiveness authoritiesCommunicateRelevantPrioritiesProjectsAndResults :
    Prop) : Prop :=
  advisesAndSupervisesForcesAndAuthorities ∧ verifiesServiceEffectiveness ∧
    authoritiesCommunicateRelevantPrioritiesProjectsAndResults

def streetCheckGuidelineRequirements (establishedByMinister appliesToForcesAndMembers
    addressesStreetChecks includesSection636VehicleStops madePublic : Prop) : Prop :=
  establishedByMinister ∧ appliesToForcesAndMembers ∧ addressesStreetChecks ∧
    includesSection636VehicleStops ∧ madePublic

/-- Sections 308–309. Outreach and research have distinct objects. -/
def policePreventionOutreach (encouragesOrInitiatesCommunityPrevention
    disseminatesInformationToInvolvePublic : Prop) : Prop :=
  encouragesOrInitiatesCommunityPrevention ∧ disseminatesInformationToInvolvePublic

def ministerialPoliceResearchAuthorized (conductedOrCommissionedByMinister
    aimedAtBetterMethodsAndReducedEffectsOfCrime : Prop) : Prop :=
  conductedOrCommissionedByMinister ∧ aimedAtBetterMethodsAndReducedEffectsOfCrime

/-- Sections 310–311. Enumerated provisions refer to contraventions already established. -/
inductive PoliceSection310Provision where
  | section61
  | section111
  | section118
  | section120
  | section152
  deriving DecidableEq, Repr

inductive PoliceSection311Provision where
  | section190
  | section260
  | section261
  | section262
  | section272
  | section286
  | section288
  | section289_2
  | section289_20
  deriving DecidableEq, Repr

structure PoliceFineRange where
  minimumDollars : Nat
  maximumDollars : Nat
  deriving DecidableEq, Repr

def policeContraventionOffence310 (_provision : PoliceSection310Provision)
    (contraventionEstablished : Prop) : Prop :=
  contraventionEstablished

def policeContraventionOffence311 (_provision : PoliceSection311Provision)
    (contraventionEstablished : Prop) : Prop :=
  contraventionEstablished

def policeSection310Fine : PoliceFineRange := ⟨250, 2500⟩
def policeSection311Fine : PoliceFineRange := ⟨500, 10000⟩

/-- Sections 312–313. Impersonation and off-duty unauthorized employer-property
use are distinct offences. The off-duty rule follows the French conjunctive phrasing. -/
def policeImpersonationOffence (deceivesOthersIntoBelievingPoliceMemberOrSpecialConstable :
    Prop) : Prop :=
  deceivesOthersIntoBelievingPoliceMemberOrSpecialConstable

def policeOffDutyPropertyOffence (policeOfficerOrSpecialConstable
    wearsEnumeratedItemOrUsesOtherEmployerProperty onDuty authorizedByCompetentAuthority :
    Prop) : Prop :=
  policeOfficerOrSpecialConstable ∧ wearsEnumeratedItemOrUsesOtherEmployerProperty ∧
    ¬ onDuty ∧ ¬ authorizedByCompetentAuthority

def policeSection312Or313Fine : PoliceFineRange := ⟨500, 3000⟩

/-- Section 313.1. A day containing any continuing violation counts as a unit;
calendar classification and recurrence are external inputs. -/
def policeContinuingOffence (contravenesSection263_1Or263_3 : Prop) : Prop :=
  contravenesSection263_1Or263_3

def PoliceFineRange.scaled (fine : PoliceFineRange) (factor : Nat) : PoliceFineRange :=
  ⟨fine.minimumDollars * factor, fine.maximumDollars * factor⟩

def policeContinuingOffenceFine (daysOrPartDays : Nat) (subsequentOffence : Bool) :
    PoliceFineRange :=
  PoliceFineRange.scaled ⟨500, 3000⟩ (daysOrPartDays * if subsequentOffence then 2 else 1)

/-- Section 314. The enhanced multiplier is limited to the specified association
actors and the section 313.1 offence. -/
def policeParticipationOffence (otherPersonCommittedActOffence assisted
    inducedThroughEncouragementCounselConsentAuthorizationOrOrder : Prop) : Prop :=
  otherPersonCommittedActOffence ∧
    (assisted ∨ inducedThroughEncouragementCounselConsentAuthorizationOrOrder)

def policeParticipationFine (underlyingFine : PoliceFineRange)
    (specifiedAssociationOrItsOfficerRepresentativeEmployee underlyingIsSection313_1 : Bool) :
    PoliceFineRange :=
  if specifiedAssociationOrItsOfficerRepresentativeEmployee && underlyingIsSection313_1 then
    underlyingFine.scaled 2
  else underlyingFine

end QuebecLaw.Police
