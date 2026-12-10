namespace QuebecLaw.QuebecRightsAndPrerogatives.Preamble

/-- Interpretive subjects stated in the E-20.2 preamble. -/
inductive RecitalSubject where
  | quebecPeopleHistoryLanguageAndInstitutions
  | quebecConstitutionalFoundations
  | entryIntoCanadianFederation
  | humanRightsCommitment
  | indigenousNationsAndAutonomy
  | englishSpeakingCommunityRights
  | quebecersOfAllOrigins
  | nationalAssemblyElectoralLegitimacy
  | nationalAssemblyDefendsHistoricalRights
  | constitutionAct1982NonAdherence
  | federalClarityActConcerns
  | quebecPeopleDeterminesItsFuture
  | pastReferendums
  | secessionReferenceAdvisoryOpinion
  | reaffirmationOfCollectiveAttainments
  deriving DecidableEq, Repr

/-- Preamble subjects in primary-text order, excluding the enacting formula. -/
def archivedRecitals : List RecitalSubject :=
  [ .quebecPeopleHistoryLanguageAndInstitutions,
    .quebecConstitutionalFoundations,
    .entryIntoCanadianFederation,
    .humanRightsCommitment,
    .indigenousNationsAndAutonomy,
    .englishSpeakingCommunityRights,
    .quebecersOfAllOrigins,
    .nationalAssemblyElectoralLegitimacy,
    .nationalAssemblyDefendsHistoricalRights,
    .constitutionAct1982NonAdherence,
    .federalClarityActConcerns,
    .quebecPeopleDeterminesItsFuture,
    .pastReferendums,
    .secessionReferenceAdvisoryOpinion,
    .reaffirmationOfCollectiveAttainments ]

/-- Identifies a recital in the applicable preamble. Its interpretation in a case is external. -/
def preambleRecites (subject : RecitalSubject) (verifiedArchivedPreambleApplies : Prop) : Prop :=
  verifiedArchivedPreambleApplies ∧ subject ∈ archivedRecitals

end QuebecLaw.QuebecRightsAndPrerogatives.Preamble
