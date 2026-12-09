namespace QuebecLaw.AdministrativeJustice

/-- Sections 62–64 govern the administrative office. -/
def administrativeTribunalLeadershipFullTime (presidentOrVicePresident servesFullTime : Prop) :
    Prop :=
  presidentOrVicePresident → servesFullTime

def administrativeTribunalReplacement (required byMinister designeeIsVicePresident : Prop) :
    Prop :=
  required ∧ byMinister ∧ designeeIsVicePresident

def administrativeTribunalSecondReplacement (firstDesigneeAbsentOrUnable byMinister
    otherVicePresident : Prop) : Prop :=
  firstDesigneeAbsentOrUnable ∧ byMinister ∧ otherVicePresident

def administrativeTribunalFixedOffice (fixedDuration statedInAppointmentOrRenewal : Prop) :
    Prop :=
  fixedDuration ∧ statedInAppointmentOrRenewal

/-- Sections 65–67. Loss of the underlying membership is separate from removal
for conduct solely in administrative duties. -/
def administrativeTribunalOfficeMayEndEarly (relinquished membershipEnded
    revokedOrRemovedInStatutoryCircumstances : Prop) : Prop :=
  relinquished ∨ membershipEnded ∨ revokedOrRemovedInStatutoryCircumstances

def administrativeTribunalConductRemovalAllowed (byGovernment ministerRequestedInquiry
    inquiryConducted lapseOnlyInAdministrativeDuties councilRecommendedRemoval : Prop) : Prop :=
  byGovernment ∧ ministerRequestedInquiry ∧ inquiryConducted ∧
    lapseOnlyInAdministrativeDuties ∧ councilRecommendedRemoval

def administrativeTribunalQualificationRemovalAllowed (byGovernment
    lostQualificationRequiredByLawForAdministrativeOffice : Prop) : Prop :=
  byGovernment ∧ lostQualificationRequiredByLawForAdministrativeOffice

/-- Section 68. The president has a separate oath recipient. -/
inductive AdministrativeTribunalOathRecipient where
  | president
  | courtOfQuebecJudge
  deriving DecidableEq, Repr

def administrativeTribunalOathRecipient (isPresident : Bool) :
    AdministrativeTribunalOathRecipient :=
  if isPresident then .courtOfQuebecJudge else .president

def administrativeTribunalOathComplies (beforeTakingOffice prescribedOath correctRecipient
    evidenceSentToMinister : Prop) : Prop :=
  beforeTakingOffice ∧ prescribedOath ∧ correctRecipient ∧ evidenceSentToMinister

/-- Sections 69–70. Succession and gift trigger the exception only if the member
promptly renounces or disposes of the interest. -/
def administrativeTribunalConflictingInterestProhibited (directOrIndirectEnterpriseInterest
    couldConflict successionOrGift promptlyRenouncedOrDisposed : Prop) : Prop :=
  directOrIndirectEnterpriseInterest ∧ couldConflict ∧
    ¬ (successionOrGift ∧ promptlyRenouncedOrDisposed)

def administrativeTribunalEthicsCompliance (observesConflictsRules followsCodeConductAndDuties
    avoidsActivitiesAndSituationsIncompatibleUnderCode : Prop) : Prop :=
  observesConflictsRules ∧ followsCodeConductAndDuties ∧
    avoidsActivitiesAndSituationsIncompatibleUnderCode

/-- Sections 71–73 distinguish teaching from a government mandate. -/
inductive AdministrativeTribunalOutsideActivity where
  | governmentMandate
  | teaching
  | other
  deriving DecidableEq, Repr

def administrativeTribunalExclusivityPermitsActivity
    (activity : AdministrativeTribunalOutsideActivity) (fullTime governmentOrder
      presidentConsulted writtenPresidentialConsent : Prop) : Prop :=
  match activity with
  | .governmentMandate => governmentOrder ∧ presidentConsulted
  | .teaching => writtenPresidentialConsent
  | .other => ¬ fullTime

/-- Section 74 grants inquiry commissioner powers except imprisonment, as well as
the powers necessary to act as Tribunal. -/
def administrativeTribunalInquiryPowerAvailable (commissionerPower ordersImprisonment : Prop) :
    Prop :=
  commissionerPower ∧ ¬ ordersImprisonment

def administrativeTribunalSafeguardingOrder (considersOrderAppropriateToSafeguardPartyRights :
    Prop) : Prop :=
  considersOrderAppropriateToSafeguardPartyRights

def administrativeTribunalOfficialProceedingsBar (goodFaithAct performanceOfDuties : Prop) :
    Prop :=
  goodFaithAct ∧ performanceOfDuties

/-- Section 75. The president's administrative duties include the enumerated functions. -/
structure AdministrativeTribunalManagement where
  fostersMemberParticipationInGuidingPrinciples : Prop
  coordinatesAndAssignsWork : Prop
  seesToEthicalStandards : Prop
  promotesProfessionalDevelopment : Prop
  periodicallyEvaluatesSkillsAndContribution : Prop
  designatesRegionalCoordinator : Prop

def AdministrativeTribunalManagement.complies (m : AdministrativeTribunalManagement) : Prop :=
  m.fostersMemberParticipationInGuidingPrinciples ∧ m.coordinatesAndAssignsWork ∧
    m.seesToEthicalStandards ∧ m.promotesProfessionalDevelopment ∧
    m.periodicallyEvaluatesSkillsAndContribution ∧ m.designatesRegionalCoordinator

def regionalCoordinatorResidenceRequirementAllowed (proceedingsVolumeRequires
    residenceInOneOfCoordinatedRegions : Prop) : Prop :=
  proceedingsVolumeRequires ∧ residenceInOneOfCoordinatedRegions

/-- Sections 76–77. The default effective date is 15 days after Gazette publication. -/
def conciliatorEthicsCodeAdministration (establishedByPresident presidentOverseesObservance : Prop) :
    Prop :=
  establishedByPresident ∧ presidentOverseesObservance

def conciliatorEthicsCodeEffectiveDay (publicationDay : Nat) (specifiedDay : Option Nat) : Nat :=
  max (publicationDay + 15) (specifiedDay.getD (publicationDay + 15))

def administrativeTribunalTemporaryAssignment (byPresident toExpediteBusiness temporary
    consultedVicePresidentsForConcernedDivisions : Prop) : Prop :=
  byPresident ∧ toExpediteBusiness ∧ temporary ∧ consultedVicePresidentsForConcernedDivisions

/-- Section 78. The statistics are monthly and division-specific. -/
structure AdministrativeTribunalAnnualPlan where
  managementObjectives : Prop
  priorYearResults : Prop
  ministerRequestedInformation : Prop
  monthlyDivisionStatistics : Prop
  hearingDaysAndAverageHours : Prop
  postponements : Prop
  conciliationNatureCountAndAgreements : Prop
  hearingsCountNaturePlacesAndDates : Prop
  advisementCountNatureAndTime : Prop
  decisionsCount : Prop
  timeFromInitiatingProceedingToHearingOrDecision : Prop

def AdministrativeTribunalAnnualPlan.complete (p : AdministrativeTribunalAnnualPlan) : Prop :=
  p.managementObjectives ∧ p.priorYearResults ∧ p.ministerRequestedInformation ∧
    p.monthlyDivisionStatistics ∧ p.hearingDaysAndAverageHours ∧ p.postponements ∧
    p.conciliationNatureCountAndAgreements ∧ p.hearingsCountNaturePlacesAndDates ∧
    p.advisementCountNatureAndTime ∧ p.decisionsCount ∧ p.timeFromInitiatingProceedingToHearingOrDecision

/-- Sections 79–81. Vice-presidents act under presidential authority and have
division-specific scheduling and assignment functions. -/
def administrativeTribunalDelegationAllowed (byPresident toVicePresident : Prop) : Prop :=
  byPresident ∧ toVicePresident

def administrativeTribunalVicePresidentFunctions (assistsAndAdvisesPresident
    performsAdministrationUnderPresidentAuthority : Prop) : Prop :=
  assistsAndAdvisesPresident ∧ performsAdministrationUnderPresidentAuthority

def administrativeTribunalDivisionScheduling (byDivisionVicePresident assignsCasesAndSchedules
    membersComplyWithDirections participatesInTemporaryAssignments : Prop) : Prop :=
  byDivisionVicePresident ∧ assignsCasesAndSchedules ∧ membersComplyWithDirections ∧
    participatesInTemporaryAssignments

/-- Sections 82–83 use the president, responsible vice-president or a designated member. -/
inductive AdministrativeTribunalSittingAuthority where
  | president
  | responsibleVicePresident
  | designatedMember
  deriving DecidableEq, Repr

def administrativeTribunalAuthorityEligible (authority : AdministrativeTribunalSittingAuthority)
    (designatedByPresidentOrResponsibleVicePresident : Prop) : Prop :=
  match authority with
  | .president | .responsibleVicePresident => True
  | .designatedMember => designatedByPresidentOrResponsibleVicePresident

def administrativeTribunalEnlargedPanelAllowed (ordinaryCount selectedCount : Nat)
    (byPresident expedientDueToComplexityOrImportance : Prop) : Prop :=
  byPresident ∧ expedientDueToComplexityOrImportance ∧
    ordinaryCount < selectedCount ∧ selectedCount ≤ 5

def administrativeTribunalMeritsSingleMemberAllowed (byPresident expedient selectedProceeding
    raisesParticularDifficulty requiresDualExpertise : Prop) : Prop :=
  byPresident ∧ expedient ∧ selectedProceeding ∧ ¬ raisesParticularDifficulty ∧
    ¬ requiresDualExpertise

def administrativeTribunalManagementPanelSize : Nat := 1

end QuebecLaw.AdministrativeJustice
