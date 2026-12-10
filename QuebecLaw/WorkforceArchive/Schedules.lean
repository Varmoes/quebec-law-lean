namespace QuebecLaw.WorkforceArchive

inductive RepealClause
  | vocationalTraining1977 | vocationalTraining1980 | workforceSkills
  | constructionBenefits | housingConstruction

structure FormerProvision where
  sectionNumber : Nat
  paragraphLabel : Option String := none

/-- The preserved parts of sections 11 and 12 must be identified in the source text. -/
def repealClauseLists (clause : RepealClause) (provision : FormerProvision)
    (withinPreservedPartOf11Or12 : Prop) : Prop :=
  let n := provision.sectionNumber
  match clause with
  | .vocationalTraining1977 =>
    n ∉ [54, 55, 56, 58, 62, 63, 96, 102] ∧
      ((n = 11 ∨ n = 12) → ¬ withinPreservedPartOf11Or12)
  | .vocationalTraining1980 =>
    (n = 1 ∧ provision.paragraphLabel = some "t") ∨
      (n = 42 ∧ provision.paragraphLabel = some "2")
  | .workforceSkills => True
  | .constructionBenefits => n ∉ [5, 18, 19]
  | .housingConstruction => n ≠ 24

def consolidationRepeals (verifiedScheduleApplies provisionInNamedEdition
    consolidationOrUpdateInForce : Prop) (clause : RepealClause) (provision : FormerProvision)
    (withinPreservedPartOf11Or12 : Prop) : Prop :=
  verifiedScheduleApplies ∧ provisionInNamedEdition ∧ consolidationOrUpdateInForce ∧
    repealClauseLists clause provision withinPreservedPartOf11Or12

/-- D-8.3 payroll schedule, paragraphs 1 and 2. Supply classified wages,
    including applicable deemed amounts, allocated to the year and employer. -/
def annualPayrollMatches (verifiedScheduleApplies : Prop)
    (classifiedWagesCents : List Nat) (totalCents : Nat) : Prop :=
  verifiedScheduleApplies ∧ totalCents = classifiedWagesCents.sum

/-- Paragraph 3 uses the regular pay period for ordinary wages and ordinary
    attendance for the specified special wages. Attendance inputs are verified. -/
def quebecAttendanceForWages (verifiedScheduleApplies specialWages regularAttendanceInQuebec
    regularAttendanceMainlyOutsideQuebec ordinaryAttendanceInQuebec : Prop) : Prop :=
  verifiedScheduleApplies ∧
    ((specialWages ∧ ordinaryAttendanceInQuebec) ∨
      (¬ specialWages ∧ regularAttendanceInQuebec ∧ ¬ regularAttendanceMainlyOutsideQuebec))

/-- Paragraphs 2 and 4 routes for an employee without a required establishment. -/
def noRequiredEstablishmentQuebecConnection (verifiedScheduleApplies qualifiesUnderTaxationAct
    noRequiredEstablishment wagesPaidFromQuebecEstablished reasonableQuebecAttribution : Prop) :
    Prop :=
  verifiedScheduleApplies ∧ qualifiesUnderTaxationAct ∧ noRequiredEstablishment ∧
    (wagesPaidFromQuebecEstablished ∨ reasonableQuebecAttribution)

/-- Paragraphs 5 and 6 classify the inter-employer wage deeming route. The
    Minister's opinion and the reasonable wage amount require separate verification. -/
structure InterEmployerServiceFindings where
  employeeOfOutsideEstablishment : Prop
  servicesSuppliedInQuebecToOtherEmployer : Prop
  otherEmployerHasQuebecEstablishment : Prop
  performedWithinOrdinaryDuties : Prop
  otherEmployerRegularBusinessActivity : Prop
  servicesTypicalOfSimilarBusiness : Prop
  amountNotOtherwiseIncluded : Prop
  ministerialExceptionApplies : Prop

def serviceWagesDeemedPaidInQuebec (verifiedScheduleApplies : Prop)
    (finding : InterEmployerServiceFindings) : Prop :=
  verifiedScheduleApplies ∧ finding.employeeOfOutsideEstablishment ∧
    finding.servicesSuppliedInQuebecToOtherEmployer ∧ finding.otherEmployerHasQuebecEstablishment ∧
    finding.performedWithinOrdinaryDuties ∧ finding.otherEmployerRegularBusinessActivity ∧
    finding.servicesTypicalOfSimilarBusiness ∧ finding.amountNotOtherwiseIncluded ∧
    ¬ finding.ministerialExceptionApplies

end QuebecLaw.WorkforceArchive
