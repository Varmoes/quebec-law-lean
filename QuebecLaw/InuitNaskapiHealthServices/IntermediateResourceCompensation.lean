namespace QuebecLaw.InuitNaskapiHealthServices.IntermediateResourceCompensation

/-- S-4.2, r. 24, s. 1. Special compensation is additional to the referenced statutory compensation. -/
def specialCompensationIsAdditional
    (verifiedApplicability intermediateResource qualifiesUnderSections2To4 : Prop) : Prop :=
  verifiedApplicability ∧ intermediateResource ∧ qualifiesUnderSections2To4

/-- Section 2. Daily personal expense allowance in cents, by number of children in care. -/
def dailyPersonalExpenseAllowanceCents (childrenInCare : Nat) : Nat := 500 * childrenInCare

inductive SchoolLevel
  | preschoolOrElementary
  | secondary

/-- Section 3. Archived school-year amounts, in cents, in the January 1, 2026 edition. -/
def archivedAnnualSchoolAllowanceCents : SchoolLevel → Nat
  | .preschoolOrElementary => 17793
  | .secondary => 30056

/-- Section 3. Conditions specified for reimbursement of other school supplies. -/
def otherSchoolSuppliesReimbursable
    (duringSchoolYear necessary priorInstitutionAuthorization vouchersPresented : Prop) : Prop :=
  duringSchoolYear ∧ necessary ∧ priorInstitutionAuthorization ∧ vouchersPresented

/-- Section 4. Adjustment on January 1 using the index under R-9, s. 117. -/
def annualIndexationDay : Nat × Nat := (1, 1)

/-- Section 4. Round an indexed amount represented in thousandths of a dollar.
The archive states strict comparisons below and above half a cent. -/
def roundedIndexedAmountCents (mills : Nat) : Option Nat :=
  let fractionOfCent := mills % 10
  if fractionOfCent < 5 then some (mills / 10)
  else if fractionOfCent > 5 then some (mills / 10 + 1)
  else none

end QuebecLaw.InuitNaskapiHealthServices.IntermediateResourceCompensation
