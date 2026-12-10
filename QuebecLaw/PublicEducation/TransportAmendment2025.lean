namespace QuebecLaw.PublicEducation.TransportAmendment2025

/-- O.C. 900-2025, s. 5. The fifteenth day following July 16, 2025 was
    July 31, 2025. Dates are validated Gregorian YYYYMMDD numbers. -/
def commenced (date : Nat) : Prop :=
  20250731 ≤ date

/-- Section 1 strikes the two listed subparagraphs from I-13.3, r. 12, s. 31(1). -/
def subparagraphStruck (verifiedApplicableAmendment : Prop)
    (date : Nat) (subparagraphLabel : String) : Prop :=
  verifiedApplicableAmendment ∧ commenced date ∧
    (subparagraphLabel = "3.1" ∨ subparagraphLabel = "3.2")

/-- Sections 2 and 3. The applicable contract must carry the indicated
    clause for 14-year-old or 13-year-old buses and minibuses, respectively. -/
def requiredVehicleAgeClause (verifiedApplicableAmendment coveredStudentTransportContract : Prop)
    (contractDate : Nat) (vehicleAge : Nat) : Prop :=
  verifiedApplicableAmendment ∧ coveredStudentTransportContract ∧
    ((commenced contractDate ∧ contractDate ≤ 20270630 ∧ vehicleAge = 14) ∨
      (20270701 ≤ contractDate ∧ contractDate ≤ 20280630 ∧ vehicleAge = 13))

/-- The temporary clause authorizes use through the current school-year end
    once the specified certificate is supplied. Verify the actual applicable
    contract and the end of its school year. -/
def useUnderTemporaryClauseAllowed
    (verifiedApplicableAmendment coveredStudentTransportContract busOrMinibus
      hasRequiredClause certificateProvided : Prop)
    (contractDate useDate schoolYearEnd vehicleAge : Nat) : Prop :=
  requiredVehicleAgeClause verifiedApplicableAmendment coveredStudentTransportContract
    contractDate vehicleAge ∧ busOrMinibus ∧ hasRequiredClause ∧ certificateProvided ∧
    contractDate ≤ useDate ∧ useDate ≤ schoolYearEnd

/-- Section 4 revokes section 3 of the amendment made by O.C. 1532-2024. -/
def priorAmendmentSection3Revoked (verifiedApplicableAmendment : Prop) (date : Nat) : Prop :=
  verifiedApplicableAmendment ∧ commenced date

end QuebecLaw.PublicEducation.TransportAmendment2025
