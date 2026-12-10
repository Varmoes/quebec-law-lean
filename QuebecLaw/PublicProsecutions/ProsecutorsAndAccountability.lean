/-! Partial models of D-9.1.1 sections 28–36. -/
namespace QuebecLaw.PublicProsecutions.ProsecutorsAndAccountability

/-- Section 28. Specially appointed advocates act only within the given mandate. -/
def speciallyAppointedAttorneyStatus (authorizedAdvocateInQuebec appointedByDirector
    criminalOrPenalRepresentation withinMandate : Prop) : Prop :=
  authorizedAdvocateInQuebec ∧ appointedByDirector ∧ criminalOrPenalRepresentation ∧ withinMandate

inductive PoliticalActivity where
  | candidacyFederal | candidacyProvincial | candidacyMunicipal | candidacySchool
  | politicalPartyMembership | contributionToPartyAuthorityOrCandidate | otherPartisanActivity
  | attendPublicPoliticalMeeting
  deriving DecidableEq

/-- Section 29. Attendance at a public political meeting is excepted. -/
def prosecutorPoliticalActivityProhibited (currentlyProsecutor : Prop) (act : PoliticalActivity) :
    Prop := currentlyProsecutor ∧ act ≠ .attendPublicPoliticalMeeting

/-- Section 30. Advance notice permits timely reassignment and consultation. -/
def plannedActivityReclassificationCompliant (informedDirectorWithoutDelay consultationOccurred
    directorOrWrittenDelegate reclassifiedAsSoonAsPossibleAndInTime
    equivalentEligibility substantiallyEquivalentSalary noReductionInRegularSalaryOrBenefits :
    Prop) : Prop :=
  informedDirectorWithoutDelay ∧ consultationOccurred ∧ directorOrWrittenDelegate ∧
    reclassifiedAsSoonAsPossibleAndInTime ∧ equivalentEligibility ∧
    substantiallyEquivalentSalary ∧ noReductionInRegularSalaryOrBenefits

def politicalActivityMayBeginAfterReclassification (reclassificationEffective : Prop) :
    Prop := reclassificationEffective

def missedNoticeReclassificationRequired (failedToInformDirector
    directorLearnedPersonEngagedInPoliticalActivity : Prop) : Prop :=
  failedToInformDirector ∧ directorLearnedPersonEngagedInPoliticalActivity

/-- Section 31. Earlier reclassification does not bar applying once political activity ceases. -/
def formerProsecutorMayReapplyUnderSection31 (reclassified ceasedPoliticalActivities : Prop) :
    Prop := reclassified ∧ ceasedPoliticalActivities

inductive ContestablePersonnelDecision where
  | demotion | dismissal | disciplinaryAction | interimReliefOfDuties
  deriving DecidableEq

/-- Section 31.1. Covered officials have 30 days from receipt to apply to the Tribunal. -/
def chiefAttorneyContestTimely (daysAfterReceipt : Nat) (chiefOrAssistantChief filedWithTribunal :
    Prop) (_ : ContestablePersonnelDecision) : Prop :=
  chiefOrAssistantChief ∧ filedWithTribunal ∧ daysAfterReceipt ≤ 30

/-- Section 32. The Public Service Act governs appointments of other personnel. -/
def publicServiceAppointmentRuleApplies (partOfDirectorsPersonnel prosecutingAttorney : Prop) :
    Prop := partOfDirectorsPersonnel ∧ ¬ prosecutingAttorney

/-- Section 33. Estimates concern the following fiscal year. -/
def estimatesSubmissionCompliant (submissionsPerYear : Nat)
    (toJusticeMinister nextFiscalYear ministersFormContentAndSchedule : Prop) : Prop :=
  1 ≤ submissionsPerYear ∧ toJusticeMinister ∧ nextFiscalYear ∧ ministersFormContentAndSchedule

/-- Section 34. Date expressed as month and day. -/
def fiscalYearEndCompliant (month day : Nat) : Prop := month = 3 ∧ day = 31

/-- Section 35. The Financial Administration Act exclusions are limited to appropriation
for administering this Act. -/
def appropriationExclusionApplies (appropriationForThisAct : Prop) (sectionNumber : Nat) :
    Prop := appropriationForThisAct ∧ (sectionNumber = 30 ∨ sectionNumber = 31)

/-- Section 36. The Director sends the report by 31 July. The Minister tables it. -/
def annualManagementReportCompliant (byJuly31 sentToJusticeMinister
    containsMinisterRequiredInformation attorneyGeneralPoliciesAndMeasuresIncluded
    sections22And23NoticesAndInstructionsIncluded : Prop) : Prop :=
  byJuly31 ∧ sentToJusticeMinister ∧ containsMinisterRequiredInformation ∧
    attorneyGeneralPoliciesAndMeasuresIncluded ∧ sections22And23NoticesAndInstructionsIncluded

def annualManagementReportTablingCompliant (ministerLaidBeforeAssembly : Prop) : Prop :=
  ministerLaidBeforeAssembly

end QuebecLaw.PublicProsecutions.ProsecutorsAndAccountability
