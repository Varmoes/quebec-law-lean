namespace QuebecLaw.MunicipalCode.Provisions316To360

/-- C-27.1, s. 267.0.1. -/
def LocalCouncilEmploymentMeasure267_0_1
    (coveredOfficerOrEmployee dismissalUnpaidSuspensionOrSalaryReduction : Prop) (votesFor totalCouncilVotes : Nat) : Prop :=
  coveredOfficerOrEmployee ∧
    dismissalUnpaidSuspensionOrSalaryReduction ∧ votesFor ≤ totalCouncilVotes ∧ totalCouncilVotes < 2 * votesFor

/-- C-27.1, s. 267.0.2. -/
def TimelyTribunalComplaint267_0_2
    (coveredResolutionServedAsSummons writtenComplaintFiledWithTribunal policeActQualificationSatisfied : Prop) (daysAfterService : Nat) : Prop :=
  coveredResolutionServedAsSummons ∧
    writtenComplaintFiledWithTribunal ∧ policeActQualificationSatisfied ∧ daysAfterService ≤ 30

/-- C-27.1, s. 267.0.3. -/
def AdaptedTribunalProcedure267_0_3
    (governsComplaintUnder267_0_2 withinIncorporatedTribunalProvisionsOrLabourCode100_12 : Prop) : Prop :=
  governsComplaintUnder267_0_2 ∧ withinIncorporatedTribunalProvisionsOrLabourCode100_12

/-- C-27.1, s. 267.0.4. -/
def TribunalIndemnityWithinCaps267_0_4
    (salaryIndemnityCents normalSalaryCents recourseExpenseIndemnityCents disbursedRecourseExpensesCents : Nat) : Prop :=
  salaryIndemnityCents ≤ normalSalaryCents ∧
    recourseExpenseIndemnityCents ≤ disbursedRecourseExpensesCents

/-- C-27.1, s. 267.0.6. -/
def UnpaidSuspensionWithinRegime267_0_6
    (isUnpaidSuspension within12MonthsAfterPriorUnpaidSuspensionExpired : Prop) (currentWorkingDays priorWorkingDays : Nat) : Prop :=
  isUnpaidSuspension ∧
    (20 < currentWorkingDays ∨ within12MonthsAfterPriorUnpaidSuspensionExpired ∧ 20 < priorWorkingDays)

/-- C-27.1, s. 267.1. -/
def CertifiedDocumentEvidence267_1
    (copyOrExtractOfMunicipalDocument certifiedTrueByAccessOfficer : Prop) : Prop :=
  copyOrExtractOfMunicipalDocument ∧ certifiedTrueByAccessOfficer

/-- C-27.1, s. 269. -/
def ContractDisqualification269
    (directOrIndirectMunicipalContract statutoryContractException volunteerFirefighterOrFirstResponder : Prop) : Prop :=
  directOrIndirectMunicipalContract ∧
    ¬ statutoryContractException ∧ ¬ volunteerFirefighterOrFirstResponder

/-- C-27.1, s. 269.1. -/
def GoodsContractException269_1
    (acquisitionOrLeaseOfGoods employeeOrOfficerInterested closestEligibleSoleLocalSupplier noLocalSupplierAndClosestEligibleNeighbouringSupplier prescribedBusinessType bylawAllowsAndPrescribesPublication anyConstructionMaterialsComply : Prop) : Prop :=
  acquisitionOrLeaseOfGoods ∧
    employeeOrOfficerInterested ∧ (closestEligibleSoleLocalSupplier ∨ noLocalSupplierAndClosestEligibleNeighbouringSupplier) ∧ prescribedBusinessType ∧ bylawAllowsAndPrescribesPublication ∧ anyConstructionMaterialsComply

/-- C-27.1, s. 269.1 caps repair and maintenance construction materials per project. -/
def ConstructionMaterialsCap269_1 (solelyForRepairOrMaintenance : Prop)
    (totalValueAcquiredCents : Nat) : Prop :=
  solelyForRepairOrMaintenance ∧ totalValueAcquiredCents ≤ 500000

end QuebecLaw.MunicipalCode.Provisions316To360
