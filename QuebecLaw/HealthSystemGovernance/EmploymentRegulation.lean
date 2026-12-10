import Std

namespace QuebecLaw.HealthSystemGovernance.EmploymentRegulation

inductive ExecutiveRole where
  | presidentChiefExecutiveOfficer
  | presidentExecutiveDirector
  | vicePresident
  | assistantPresidentExecutiveDirector
  | assistantVicePresident
  | other
  deriving DecidableEq, Repr

/-- Section 1. For the two institutional executive appointments, at least one board
member must participate in selection. -/
def selectionBoardRequirement (verifiedApplicableVersion : Prop)
    (boardMembersParticipating : Nat) : Prop :=
  verifiedApplicableVersion ∧ 1 ≤ boardMembersParticipating

/-- Section 2. Salary is strictly below the CEO salary, and conditions cannot
be more advantageous. -/
def executiveTermsComply (verifiedApplicableVersion : Prop)
    (annualSalary ceoSalary : Nat) (conditionsMoreAdvantageous : Prop) : Prop :=
  verifiedApplicableVersion ∧ annualSalary < ceoSalary ∧ ¬ conditionsMoreAdvantageous

/-- Section 2 identifies these two roles directly. -/
def directSalaryCapRole (role : ExecutiveRole) : Prop :=
  role = .presidentExecutiveDirector ∨ role = .assistantPresidentExecutiveDirector

/-- Section 3. Scope of applying the management personnel pension plan. -/
def managementPensionApplies (verifiedApplicableVersion : Prop)
    (role : ExecutiveRole) : Prop :=
  verifiedApplicableVersion ∧ directSalaryCapRole role

/-- Section 4. Scope of the modified incorporation of chapters 4 and 4.1 of
S-4.2, r. 5.2. -/
def seniorAdministratorChaptersApply (verifiedApplicableVersion : Prop)
    (role : ExecutiveRole) : Prop :=
  verifiedApplicableVersion ∧ directSalaryCapRole role

inductive PriorEmploymentRules where
  | officers
  | seniorAdministrators
  deriving DecidableEq, Repr

/-- Section 5. Qualified responsibilities, matching appointment and the
30 November 2024 comparator are factual and statutory inputs. -/
def ordinaryEmploymentRulesApply (verifiedApplicableVersion : Prop)
    (role : ExecutiveRole) (qualifiedResponsibilities matchedAppointment : Prop)
    (coveredComparator : PriorEmploymentRules → Prop)
    (rules : PriorEmploymentRules) : Prop :=
  verifiedApplicableVersion ∧ role = .other ∧ qualifiedResponsibilities ∧
    matchedAppointment ∧ coveredComparator rules

/-- Section 6. Exclusion of the five executive roles from section 5. -/
def excludedFromOrdinaryEmploymentRules (verifiedApplicableVersion : Prop)
    (role : ExecutiveRole) : Prop :=
  verifiedApplicableVersion ∧ role ≠ .other

/-- Section 7 French text refers to paragraphs 3 and 5 of section 6. -/
def frenchExtension (role : ExecutiveRole) : Prop :=
  role = .vicePresident ∨ role = .assistantVicePresident

/-- Section 7 English text refers to paragraphs 3 to 5 of section 6. -/
def englishExtension (role : ExecutiveRole) : Prop :=
  frenchExtension role ∨ role = .assistantPresidentExecutiveDirector

/-- Read with section 2, the section 7 variants cover the same roles. -/
theorem cumulativeSalaryScopeAgrees (role : ExecutiveRole) :
    (directSalaryCapRole role ∨ frenchExtension role) ↔
      (directSalaryCapRole role ∨ englishExtension role) := by
  cases role <;> simp [directSalaryCapRole, frenchExtension, englishExtension]

inductive EmploymentTopic where
  | remuneration
  | otherCondition
  | selection
  | appointment
  | hiring
  deriving DecidableEq, Repr

/-- Section 8. Modified officer standards apply to these employment topics
for transferred management officers. -/
def transferredOfficerStandardsApply (verifiedApplicableVersion transferredOfficer : Prop)
    (topic : EmploymentTopic) : Prop :=
  verifiedApplicableVersion ∧ transferredOfficer ∧
    (topic = .remuneration ∨ topic = .otherCondition)

/-- Section 9. Second-branch facts are supplied individually. -/
structure TransferFacts where
  transferUnder1474 : Prop
  priorManager : Prop
  priorCollectiveAgreement : Prop
  employerRepresentationCoordination : Prop
  supervisedPersonnel : Prop
  nationalIssues : Prop
  decisionsImpactInstitutions : Prop
  uniqueCriticalProcessUpdatingExpertise : Prop

def transferredManagementOfficer (verifiedApplicableVersion : Prop)
    (facts : TransferFacts) : Prop :=
  verifiedApplicableVersion ∧ facts.transferUnder1474 ∧
    (facts.priorManager ∨
      (¬ facts.priorCollectiveAgreement ∧ ¬ facts.priorManager ∧
        facts.employerRepresentationCoordination ∧ facts.supervisedPersonnel ∧
        facts.nationalIssues ∧ facts.decisionsImpactInstitutions ∧
        facts.uniqueCriticalProcessUpdatingExpertise))

structure BilingualPosition where
  french : String
  english : String
  deriving DecidableEq, Repr
/-- Schedule I. Bilingual position titles paired in publisher order. -/
def scheduleI : List BilingualPosition := [
  ⟨"Directeur de soutien aux activités communautaires",
   "Director of support for community activities"⟩,
  ⟨"Directeur performance des services préhospitaliers d’urgence",
   "Director of performance for emergency pre-hospital services"⟩,
  ⟨"Directeur des services chirurgicaux",
   "Director of surgical services"⟩,
  ⟨"Directeur des conditions travail personnel encadrement et classification",
   "Director of conditions of employment for senior personnel and classification"⟩,
  ⟨"Directeur adjoint de l’expérience employé",
   "Assistant director of employee experience"⟩,
  ⟨"Directeur des politiques de financement et allocation des ressources",
   "Director of funding policies and resource allocation"⟩,
  ⟨"Directeur du suivi financier – réseau",
   "Director of financial monitoring – network"⟩,
  ⟨"Directeur des projets immobiliers",
   "Director of building projects"⟩,
  ⟨"Directeur génie biomédical, logistique et approvisionnement",
   "Director of biomedical engineering, logistics and supplies"⟩,
  ⟨"Directeur de la coordination des investissements et du financement",
   "Director of investment coordination and financing"⟩,
  ⟨"Directeur des relations institutionnelles",
   "Director of institutional relations"⟩,
  ⟨"Directeur des enquêtes, éval et inspections",
   "Director of investigations, assessments and inspections"⟩,
  ⟨"Directeur adjoint des enquêtes et de l’inspection – secteur commercial et institutionnel",
   "Assistant director of investigations and inspections – commercial and institutional sector"⟩,
  ⟨"Directeur adjoint évaluations et inspections, milieux de vie Ouest du Québec",
   "Assistant director of assessments and inspections, Western Québec living environments"⟩,
  ⟨"Directeur adjoint éval et inspections, milieux de vie Est du Québec",
   "Assistant director of assessments and inspections, Eastern Québec living environments"⟩,
  ⟨"Directeur général adjoint gestion opérations et amélioration accessibilité",
   "Assistant executive director, operational management and improved access"⟩,
  ⟨"Directeur des opérations, de la vaccination et du dépistage",
   "Director of operations, vaccination and tracing"⟩,
  ⟨"Directeur du développement stratégique et soutien à la clientèle",
   "Director of strategic development and client support"⟩,
  ⟨"Directeur principal à la direction générale des technologies de l’information",
   "Principal director of information technology management"⟩,
  ⟨"Directeur général adjoint bureau projets en technologie de l’information",
   "Assistant executive director, information technology project bureau"⟩,
  ⟨"Directeur général adjoint des licences et des systèmes d’information",
   "Assistant executive director, licences and information systems"⟩]

/-- Section 10. The prior position controls senior versus intermediate status
for a person already classified as a transferred management officer. -/
def seniorOfficer (verifiedApplicableVersion transferredOfficer : Prop)
    (priorPosition : BilingualPosition) : Prop :=
  verifiedApplicableVersion ∧ transferredOfficer ∧ priorPosition ∈ scheduleI

def intermediateOfficer (verifiedApplicableVersion transferredOfficer : Prop)
    (priorPosition : BilingualPosition) : Prop :=
  verifiedApplicableVersion ∧ transferredOfficer ∧ priorPosition ∉ scheduleI

/-- Section 11. Exact months may be represented in consistent subdivisions,
with twelve months supplied in the same unit. -/
def probationDuration (verifiedApplicableVersion transferredOfficer : Prop)
    (priorManagement twelveMonths probation : Nat) : Prop :=
  verifiedApplicableVersion ∧ transferredOfficer ∧ priorManagement < twelveMonths ∧
    probation = twelveMonths - priorManagement

/-- Section 12, first paragraph. Senior transfers use section 15.1 and
intermediate transfers use section 15 of S-4.2, r. 5.1. True selects 15.1. -/
def transferSalaryClassRule (verifiedApplicableVersion transferredOfficer : Prop)
    (senior : Bool) (useSection15_1 : Bool) : Prop :=
  verifiedApplicableVersion ∧ transferredOfficer ∧ useSection15_1 = senior

/-- Section 12, second paragraph. A qualifying retroactive increase triggers
revision and payment of the shortfall. -/
def retroactiveSalaryShortfall (verifiedApplicableVersion transferredOfficer qualifyingIncrease : Prop)
    (increaseEffectiveDay transferDay paidSalary revisedSalary shortfall : Nat) : Prop :=
  verifiedApplicableVersion ∧ transferredOfficer ∧ qualifyingIncrease ∧
    increaseEffectiveDay < transferDay ∧ shortfall = revisedSalary - paidSalary

/-- Section 13. Accrued vacation before transfer is excluded from the specified
second paragraph of section 6.0.1. -/
def priorVacationExcluded (verifiedApplicableVersion transferredOfficer accruedBeforeTransfer : Prop) : Prop :=
  verifiedApplicableVersion ∧ transferredOfficer ∧ accruedBeforeTransfer

/-- Section 14. Pre-transfer continuous service in the ministry is counted
for section 6.0.2. -/
def priorMinistryServiceCounts (verifiedApplicableVersion transferredOfficer continuousPriorMinistryService : Prop) : Prop :=
  verifiedApplicableVersion ∧ transferredOfficer ∧ continuousPriorMinistryService

/-- Section 15. Conditions for discretion to withhold the public service plan. -/
def publicServiceInsuranceMayBeDisapplied
    (verifiedApplicableVersion transferredUnder1474 priorCollectiveAgreement priorManager transferredOfficer : Prop) : Prop :=
  verifiedApplicableVersion ∧ transferredUnder1474 ∧ ¬ priorCollectiveAgreement ∧
    ¬ priorManager ∧ ¬ transferredOfficer

/-- Section 16. Insurance chapters by applicable employment regime. -/
def insuranceChapterApplies (verifiedApplicableVersion transferredOfficer : Prop)
    (section5Applies : PriorEmploymentRules → Prop) (rules : PriorEmploymentRules)
    (chapter : Nat) : Prop :=
  verifiedApplicableVersion ∧
    ((rules = .officers ∧ chapter = 6 ∧ (transferredOfficer ∨ section5Applies .officers)) ∨
     (rules = .seniorAdministrators ∧ chapter = 7 ∧ section5Applies .seniorAdministrators))

/-- Section 17. The additional officer-specific transfer substitutions apply
to the duty-start date and appointment references. -/
def officerTransferSubstitutionsApply
    (verifiedApplicableVersion transferredOfficer : Prop) (rules : PriorEmploymentRules) : Prop :=
  verifiedApplicableVersion ∧ transferredOfficer ∧ rules = .officers

/-- Section 18. Continued application for the prescribed incumbents. -/
def incumbentRegimeContinues (verifiedApplicableVersion employedBySanteQuebec incumbentOnNov30InCoveredPosition : Prop) : Prop :=
  verifiedApplicableVersion ∧ employedBySanteQuebec ∧ incumbentOnNov30InCoveredPosition

/-- Section 19. The predecessor is G-1.021, r. 1. -/
def replacesPredecessor (verifiedApplicableVersion : Prop) (chapter : String) : Prop :=
  verifiedApplicableVersion ∧ chapter = "G-1.021, r. 1"

end QuebecLaw.HealthSystemGovernance.EmploymentRegulation
