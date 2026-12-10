namespace QuebecLaw.StudentFinancialAssistance.RegulationAmendment2026

/-- O.C. 789-2026, s. 26. The fifteenth day after Gazette publication on June 10
    was June 25, 2026. Dates are supplied as validated YYYYMMDD numbers. -/
def amendmentHasCommenced (assessmentDate : Nat) : Prop :=
  20260625 ≤ assessmentDate

/-- O.C. 789-2026, s. 25. Supply the verified first calendar year of the allocation
    year and verify that the rule still applies to the case being assessed. -/
def amendmentApplies (applicableVersionVerified : Prop)
    (assessmentDate allocationYearStart : Nat) : Prop :=
  applicableVersionVerified ∧ amendmentHasCommenced assessmentDate ∧
    2026 ≤ allocationYearStart

end QuebecLaw.StudentFinancialAssistance.RegulationAmendment2026
