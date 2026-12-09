namespace QuebecLaw.CivilProcedure.HistoricalSmallClaimsEnforcementFees

inductive JudgmentRoute where
  | bookVIII
  | housingBoardSection73DebtOnly
  | other

/-- Section 2. The historical tariff applies to the two listed judgment routes. -/
def claimableUnderHistoricalTariff (verifiedApplicableVersion creditorBoreEligibleFees : Prop)
    (route : JudgmentRoute) : Prop :=
  verifiedApplicableVersion ∧ creditorBoreEligibleFees ∧
    (route = .bookVIII ∨ route = .housingBoardSection73DebtOnly)

/-- Section 2. Express 25% in quarter cents, capped at 100 dollars before rounding. -/
def tariffQuarterCents (judgmentCents : Nat) : Nat :=
  min judgmentCents 40000

end QuebecLaw.CivilProcedure.HistoricalSmallClaimsEnforcementFees
