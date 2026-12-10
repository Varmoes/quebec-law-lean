namespace QuebecLaw.TerritorialVitality.Preamble

/-- Interpretive subjects stated in the archived preamble. -/
inductive RecitalSubject where
  | distinctTerritorialChallengesAndPotential
  | sustainableVitalityAndCommunityContributions
  | nationalPriorityAndSocietalProject
  | renewedCommunitySupportAndBelonging
  | administrativeAdaptationToLocalCircumstances
  | electedMunicipalOfficersCentralRole
  | populationAndSocioEconomicParticipation
  deriving DecidableEq, Repr

/-- Preamble subjects in primary-text order. -/
def archivedRecitals : List RecitalSubject :=
  [ .distinctTerritorialChallengesAndPotential,
    .sustainableVitalityAndCommunityContributions,
    .nationalPriorityAndSocietalProject,
    .renewedCommunitySupportAndBelonging,
    .administrativeAdaptationToLocalCircumstances,
    .electedMunicipalOfficersCentralRole,
    .populationAndSocioEconomicParticipation ]

/-- The subject occurs in the preamble of a verified applicable edition. -/
def preambleRecites (subject : RecitalSubject) (verifiedArchivedPreambleApplies : Prop) : Prop :=
  verifiedArchivedPreambleApplies ∧ subject ∈ archivedRecitals

end QuebecLaw.TerritorialVitality.Preamble
