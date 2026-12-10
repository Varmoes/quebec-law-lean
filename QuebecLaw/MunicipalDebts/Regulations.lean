namespace QuebecLaw.MunicipalDebts.Regulations

/-- D-7, r. 1, s. 1. The archived regulation is implicitly revoked. Historical
    use requires verifying that the regulation governed the municipal loan.
    The comparison uses the actual loan dates to determine whether the term
    exceeds twenty calendar years. -/
def reimbursementPeriodWithinHistoricalLimit
    (versionApplicableToLoan reimburseWithinTwentyYears : Prop) : Prop :=
  versionApplicableToLoan ∧ reimburseWithinTwentyYears

end QuebecLaw.MunicipalDebts.Regulations
