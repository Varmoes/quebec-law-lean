namespace QuebecLaw.NursesAct.Regulation15_2

/-- Both archive records contain French substantive text. The placeholder
    retains older wording and is a distinct source, not a translation. -/
inductive ArchiveText where
  | french2026
  | frenchTextIn2018EnglishPlaceholder
  deriving DecidableEq

structure Context where
  verifiedApplicable : ArchiveText → String → Prop

inductive Specialty where
  | neonatal | adult | pediatric | primary | mental | nephrology | cardiology
  deriving DecidableEq

def specialistCertificateScope (c : Context) (edition : ArchiveText)
    (listedInApplicableSpecialtyRegulation : Prop) : Prop :=
  c.verifiedApplicable edition "1" ∧ listedInApplicableSpecialtyRegulation

def foreignDiplomaEquivalence (c : Context) (edition : ArchiveText)
    (outsideQuebec listedSpecialty scheduleParametersMet olderPrerequisiteMet : Prop) : Prop :=
  c.verifiedApplicable edition "2" ∧ outsideQuebec ∧ listedSpecialty ∧
    scheduleParametersMet ∧
    (edition = .frenchTextIn2018EnglishPlaceholder → olderPrerequisiteMet)

def primaryCareDiplomaRoute (c : Context) (edition : ArchiveText)
    (canadianPrimaryCare canadianFamilyAllAges qualifyingANCCFamilyDiploma : Prop) : Prop :=
  c.verifiedApplicable edition "3" ∧
    (canadianPrimaryCare ∨ (edition = .french2026 ∧
      (canadianFamilyAllAges ∨ qualifyingANCCFamilyDiploma)))

def neonatalDiplomaRoute (c : Context) (edition : ArchiveText)
    (canadianGraduateDiploma qualifyingNCCDiploma : Prop) : Prop :=
  c.verifiedApplicable edition "4" ∧ (canadianGraduateDiploma ∨ qualifyingNCCDiploma)

def pediatricDiplomaRoute (c : Context)
    (canadianGraduateDiploma qualifyingPNCBDiploma : Prop) : Prop :=
  c.verifiedApplicable .french2026 "4.1" ∧
    (canadianGraduateDiploma ∨ qualifyingPNCBDiploma)

def adultDiplomaRoute (c : Context)
    (canadianGraduateDiploma qualifyingANCCAdultGerontologyDiploma : Prop) : Prop :=
  c.verifiedApplicable .french2026 "4.2" ∧
    (canadianGraduateDiploma ∨ qualifyingANCCAdultGerontologyDiploma)

def mentalHealthDiplomaRoute (c : Context)
    (qualifyingANCCPsychiatricMentalHealthDiploma : Prop) : Prop :=
  c.verifiedApplicable .french2026 "4.3" ∧ qualifyingANCCPsychiatricMentalHealthDiploma

/-- The elapsed-period facts are calculated from verified anniversaries. -/
def olderDiplomaTrainingRoute (c : Context) (edition : ArchiveText)
    (exceedsThreeYears exceedsFourYears outdatedKnowledge
      acquiredRequiredKnowledgeSinceDiploma : Prop) : Prop :=
  c.verifiedApplicable edition "5" ∧ acquiredRequiredKnowledgeSinceDiploma ∧
    match edition with
    | .french2026 => exceedsFourYears
    | .frenchTextIn2018EnglishPlaceholder => exceedsThreeYears ∧ outdatedKnowledge

def trainingEquivalenceCore (c : Context) (edition : ArchiveText)
    (equivalentKnowledgeAndSkills : Prop) (olderEligibleWorkHoursOverFiveYears : Nat) : Prop :=
  c.verifiedApplicable edition "6" ∧ equivalentKnowledgeAndSkills ∧
    (edition = .frenchTextIn2018EnglishPlaceholder → 3360 ≤ olderEligibleWorkHoursOverFiveYears)

def trainingFactors (c : Context) (edition : ArchiveText)
    (experienceConsidered coursesConsidered placementsConsidered : Prop) : Prop :=
  c.verifiedApplicable edition "7" ∧ experienceConsidered ∧ coursesConsidered ∧ placementsConsidered

def ordinaryApplicationRequirements (c : Context) (edition : ArchiveText)
    (applicationSubmitted feePaid requiredSupportingDocuments : Prop) : Prop :=
  c.verifiedApplicable edition "8" ∧ applicationSubmitted ∧ feePaid ∧ requiredSupportingDocuments

def listedDiplomaApplication (c : Context) (applicationSubmitted feePaid
    qualifyingDiplomaOrCertificate universityCompletionAttestation : Prop) : Prop :=
  c.verifiedApplicable .french2026 "8.1" ∧ applicationSubmitted ∧ feePaid ∧
    (qualifyingDiplomaOrCertificate ∨ universityCompletionAttestation)

def equivalenceCommitteeReferral (c : Context) (edition : ArchiveText)
    (referredToCommittee qualifyingApplicationForEdition : Prop) : Prop :=
  c.verifiedApplicable edition "9" ∧ referredToCommittee ∧ qualifyingApplicationForEdition

def committeeCompositionAndMajority (c : Context) (edition : ArchiveText)
    (appointedByBoard nonDirectors : Prop) (votesFor members : Nat) : Prop :=
  c.verifiedApplicable edition "10" ∧ appointedByBoard ∧ nonDirectors ∧
    votesFor ≤ members ∧ members < 2 * votesFor

def initialWrittenDecision (c : Context) (edition : ArchiveText)
    (writtenNotice : Prop) (daysAfterDecision : Nat) : Prop :=
  c.verifiedApplicable edition "11" ∧ writtenNotice ∧ daysAfterDecision ≤ 15

def writtenReviewRequest (c : Context) (edition : ArchiveText)
    (equivalenceRefused writtenRequestToSecretary : Prop) (daysFromReceipt : Nat) : Prop :=
  c.verifiedApplicable edition "12" ∧ equivalenceRefused ∧ writtenRequestToSecretary ∧
    daysFromReceipt ≤ 30

/-- Aggregate educational minima in the later French Schedule I. -/
def frenchScheduleHours (c : Context) (s : Specialty) (theory placement : Nat) : Prop :=
  c.verifiedApplicable .french2026 "Schedule I" ∧
    match s with
    | .mental => 660 ≤ theory ∧ 950 ≤ placement
    | .neonatal | .adult | .pediatric | .primary => 510 ≤ theory ∧ 950 ≤ placement
    | .nephrology | .cardiology => False

/-- Selected older neonatal program and prerequisite figures, distinct from the
    later 950-hour placement minimum. -/
def olderNeonatalScheduleHours (c : Context)
    (prerequisite theory placement : Nat) : Prop :=
  c.verifiedApplicable .frenchTextIn2018EnglishPlaceholder "Schedule I" ∧
    3360 ≤ prerequisite ∧ 510 ≤ theory ∧ 980 ≤ placement

end QuebecLaw.NursesAct.Regulation15_2
