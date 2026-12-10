namespace QuebecLaw.HigherEducationMinistry.Provisions112To148

inductive TaxationTitleAmendment where
  | insertHigherEducationAlternativeAfterSports
  | replaceEducationRecreationAndSportsMinister
  | replaceEconomicDevelopmentInnovationAndExportTradeMinister
  deriving DecidableEq

/-- Taxation Act destinations of the archived amendment directions in sections 139–141.
The string is the provision label, including any decimal components. -/
def taxProvisionTitleAmendment (label : String) : Option TaxationTitleAmendment :=
  if label ∈ (["358.0.2", "752.0.1", "752.0.2.1", "776.41.12"] : List String) then
    some .insertHigherEducationAlternativeAfterSports
  else if label ∈ (["725", "737.22.0.0.1", "737.22.0.5", "776.1.5.0.16", "1029.8.122"] : List String) then
    some .replaceEducationRecreationAndSportsMinister
  else if label ∈ ([
    "737.19", "737.22.0.0.5", "1029.8.1", "1029.8.10", "1029.8.11",
    "1029.8.16", "1029.8.16.1.4", "1029.8.16.1.5", "1029.8.16.1.9"
  ] : List String) then
    some .replaceEconomicDevelopmentInnovationAndExportTradeMinister
  else
    none

/-- M-15.1.0.1, s. 139. The retained insertion direction is witnessed by the English archive.
The French edition records the same destinations as an integrated amendment. -/
def archivedTaxTitleInsertionDirection
    (verifiedHistoricalApplicability usingRetainedEnglishAmendingText : Prop)
    (targetLabel : String) : Prop :=
  verifiedHistoricalApplicability ∧ usingRetainedEnglishAmendingText ∧
    taxProvisionTitleAmendment targetLabel = some .insertHigherEducationAlternativeAfterSports

/-- M-15.1.0.1, s. 140. Replace every occurrence of the Minister of Education, Recreation
and Sports with the Minister of Higher Education, Research, Science and Technology. -/
def archivedTaxEducationMinisterReplacementDirection
    (verifiedHistoricalApplicability : Prop) (targetLabel : String) : Prop :=
  verifiedHistoricalApplicability ∧
    taxProvisionTitleAmendment targetLabel = some .replaceEducationRecreationAndSportsMinister

/-- M-15.1.0.1, s. 141. Replace every occurrence of the Minister of Economic Development,
Innovation and Export Trade with the Minister of Higher Education, Research, Science and Technology. -/
def archivedTaxEconomicDevelopmentMinisterReplacementDirection
    (verifiedHistoricalApplicability : Prop) (targetLabel : String) : Prop :=
  verifiedHistoricalApplicability ∧ taxProvisionTitleAmendment targetLabel =
    some .replaceEconomicDevelopmentInnovationAndExportTradeMinister

end QuebecLaw.HigherEducationMinistry.Provisions112To148
