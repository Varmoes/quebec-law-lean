namespace QuebecLaw.ProfessionalArchive

/-- Each clause names a source snapshot and the consolidation or update
    that triggers repeal. The coverage register records those snapshots. -/
inductive RepealClause
  | contractorQualifications1977 | contractorQualifications1980
  | masterPipeMechanics | pipeMechanics | pipingInstallations
  | engineers | landSurvey | landSurveyors

structure FormerProvision where
  sectionNumber : Nat
  suffix : String := ""
  paragraphLabel : Option String := none

def repealClauseLists (clause : RepealClause) (provision : FormerProvision) : Prop :=
  let n := provision.sectionNumber
  match clause with
  | .contractorQualifications1977 => ¬ ((83 ≤ n ∧ n ≤ 134) ∨ n = 136 ∨ n = 137)
  | .contractorQualifications1980 =>
    provision.suffix = "" ∧
      (n ∈ [83, 84, 96, 97] ∨ (86 ≤ n ∧ n ≤ 91) ∨ (100 ≤ n ∧ n ≤ 120) ∨ (123 ≤ n ∧ n ≤ 131))
  | .masterPipeMechanics => ¬ (n = 15 ∧ provision.paragraphLabel = some "f")
  | .pipeMechanics | .engineers | .landSurvey => True
  | .pipingInstallations =>
    (n = 22 ∧ provision.suffix = "" ∧ provision.paragraphLabel ∈ [some "4", some "5"]) ∨
      (n = 23 ∧ provision.suffix ∈ ["a", "b", "c"]) ∨
      (n ∈ [29, 30] ∧ provision.suffix = "")
  | .landSurveyors => ¬ ((69 ≤ n ∧ n ≤ 75) ∨ n = 88)

def consolidationRepeals (verifiedScheduleApplies provisionInNamedEdition
    consolidationOrUpdateInForce : Prop) (clause : RepealClause) (provision : FormerProvision) :
    Prop :=
  verifiedScheduleApplies ∧ provisionInNamedEdition ∧ consolidationOrUpdateInForce ∧
    repealClauseLists clause provision

end QuebecLaw.ProfessionalArchive
