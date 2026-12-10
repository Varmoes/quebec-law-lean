namespace QuebecLaw.HistoricalTechnologyInfrastructure.Schedules

inductive ArchiveLanguage where
  | french
  | english
  deriving DecidableEq, Repr

/-- Numeric values are in thousands of dollars. A dash and a blank are distinct source entries. -/
inductive EstimateCell where
  | amount (thousandsOfDollars : Nat)
  | dash
  | blank
  deriving DecidableEq, Repr

structure FundEstimates where
  revenues : EstimateCell
  expenditures : EstimateCell
  fiscalYearSurplusOrDeficit : EstimateCell
  investments : EstimateCell
  balanceOfLoansOrAdvances : EstimateCell
  deriving DecidableEq, Repr

/-- I-8.4 Schedule I. Direct transcription of the 2020–2021 table in each archived language. -/
def archivedFundEstimates : ArchiveLanguage → FundEstimates
  | .french => ⟨.amount 400000, .amount 400000, .dash, .amount 75000, .blank⟩
  | .english => ⟨.amount 400000, .amount 400000, .blank, .dash, .amount 75000⟩

/-- Section 39 approves the estimates for the 2020–2021 fiscal year. The selected source
    language and applicable historical text must be verified before applying its table. -/
def approvedHistoricalFundEstimates (language : ArchiveLanguage) (estimates : FundEstimates)
    (fiscalYearBegins fiscalYearEnds : Nat) (verifiedApplicableHistoricalText : Prop) : Prop :=
  verifiedApplicableHistoricalText ∧ fiscalYearBegins = 2020 ∧ fiscalYearEnds = 2021 ∧
    estimates = archivedFundEstimates language

end QuebecLaw.HistoricalTechnologyInfrastructure.Schedules
