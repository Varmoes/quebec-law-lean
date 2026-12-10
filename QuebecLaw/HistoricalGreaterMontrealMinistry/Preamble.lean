namespace QuebecLaw.HistoricalGreaterMontrealMinistry.Preamble

/-- Interpretive subjects stated in the archived preamble. -/
inductive RecitalSubject where
  | strategicGeographyAndQuebecDevelopment
  | metropolitanProductionAndExchange
  | linkedDevelopmentAndSectorMobilization
  | metropolitanContributionAndSustainedDevelopment
  | ministryCoordinatesMetropolitanAction
  deriving DecidableEq, Repr

/-- Preamble subjects in primary-text order. -/
def archivedRecitals : List RecitalSubject :=
  [ .strategicGeographyAndQuebecDevelopment,
    .metropolitanProductionAndExchange,
    .linkedDevelopmentAndSectorMobilization,
    .metropolitanContributionAndSustainedDevelopment,
    .ministryCoordinatesMetropolitanAction ]

/-- The subject occurs in the preamble of a verified applicable edition. -/
def preambleRecites (subject : RecitalSubject) (verifiedArchivedPreambleApplies : Prop) : Prop :=
  verifiedArchivedPreambleApplies ∧ subject ∈ archivedRecitals

end QuebecLaw.HistoricalGreaterMontrealMinistry.Preamble
