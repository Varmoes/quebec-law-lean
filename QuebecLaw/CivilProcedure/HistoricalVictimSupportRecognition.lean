namespace QuebecLaw.CivilProcedure.HistoricalVictimSupportRecognition

inductive SourceVersion where
  | laterFrenchConsolidation
  | earlierFrenchTextInEnglishPlaceholder
  deriving DecidableEq, Repr

structure ServiceFacts where
  victimSupportCentreRecognizedByJusticeMinisterUnderFormerAct : Prop
  victimSupportCentreRecognizedByJusticeMinisterUnderRecoveryAct : Prop
  localCommunityServiceCentreUnderHealthSystemGovernanceAct : Prop
  localCommunityServiceCentreUnderChapterS4_2 : Prop
  localCommunityServiceCentreUnderCreeHealthServicesAct : Prop
  communityOrganizationSubsidizedUnderChapterS4_2 : Prop
  primarilyProvidesDomesticViolenceVictimServices : Prop
  includedInJusticeMinistryPublishedList : Prop

/-- C-25.01, r. 7, s. 1. The English placeholder preserves earlier French
wording. Chapter S-4.2 is identified by its citation across both versions. -/
def ServiceFacts.recognized (facts : ServiceFacts) (version : SourceVersion) : Prop :=
  (match version with
    | .laterFrenchConsolidation =>
      facts.victimSupportCentreRecognizedByJusticeMinisterUnderRecoveryAct ∨
        facts.localCommunityServiceCentreUnderHealthSystemGovernanceAct
    | .earlierFrenchTextInEnglishPlaceholder =>
      facts.victimSupportCentreRecognizedByJusticeMinisterUnderFormerAct) ∨
  facts.localCommunityServiceCentreUnderChapterS4_2 ∨
  facts.localCommunityServiceCentreUnderCreeHealthServicesAct ∨
  (facts.communityOrganizationSubsidizedUnderChapterS4_2 ∧
    facts.primarilyProvidesDomesticViolenceVictimServices ∧
    facts.includedInJusticeMinistryPublishedList)

/-- The latest French section carries a December 1, 2024 source-version date.
    The earlier placeholder is evidence for its own archived wording only. -/
def sourceVersionStart : SourceVersion → Nat
  | .laterFrenchConsolidation => 20241201
  | .earlierFrenchTextInEnglishPlaceholder => 20160101

/-- Confirm that the selected version governed the event. Dates use YYYYMMDD. -/
def recognizedForArticle417 (facts : ServiceFacts) (version : SourceVersion) (date : Nat)
    (versionVerified : Prop) : Prop :=
  versionVerified ∧ sourceVersionStart version ≤ date ∧ date < 20250604 ∧ facts.recognized version

end QuebecLaw.CivilProcedure.HistoricalVictimSupportRecognition
