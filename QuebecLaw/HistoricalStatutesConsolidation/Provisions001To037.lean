/-! Partial models for R-3 archive positions 1–37. -/

namespace QuebecLaw.HistoricalStatutesConsolidation.Provisions001To037

/-- Verify the historical edition separately from the repeal date and any saving. -/
def historicalApplicability (verifiedVersion : Prop) (eventDate : Nat)
    (verifiedSaving : Prop) : Prop :=
  verifiedVersion ∧ (eventDate < 20100101 ∨ verifiedSaving)


/-- Section 1. Continuous consolidation duty for qualifying statutes. -/
def consolidationDuty (applies : Prop) (generalAndPermanent inForce expresslyExcluded localOrProvisional inCurrentUse designated : Prop) : Prop :=
  applies ∧ ((generalAndPermanent ∧ inForce ∧ ¬ expresslyExcluded) ∨ (localOrProvisional ∧ inCurrentUse ∧ designated))

/-- Section 2. Permitted drafting edits that preserve legislative intent. -/
def consolidationEditPermitted (applies : Prop) (legislativeIntentPreserved uniformWordingNeeded clericalOrTypographicCorrection : Prop) : Prop :=
  applies ∧ (legislativeIntentPreserved ∧ (uniformWordingNeeded ∨ clericalOrTypographicCorrection))

/-- Section 3. Minister keeps consolidated statutes continuously up to date. -/
def continuousUpdatingRequired (applies : Prop) (statuteConsolidatedByMinister : Prop) : Prop :=
  applies ∧ (statuteConsolidatedByMinister)

/-- Section 4. Required supplementary documentation. -/
def mandatoryDocumentationPrepared (applies : Prop) (tableOfContents concordanceTable index conditionsAndTimingMet : Prop) : Prop :=
  applies ∧ (tableOfContents ∧ concordanceTable ∧ index ∧ conditionsAndTimingMet)

/-- Section 5. Official Publisher annual or Minister-requested publication. -/
def publicationRequired (applies : Prop) (annualPublicationDue ministerRequested : Prop) : Prop :=
  applies ∧ (annualPublicationDue ∨ ministerRequested)

/-- Section 6. Signed, deposited copy constitutes the original. -/
def copyConstitutesOriginal (applies : Prop) (printedComplete sentToLieutenantGovernor signedByLieutenantGovernor signedByMinister depositedWithSecretaryGeneral : Prop) : Prop :=
  applies ∧ (printedComplete ∧ sentToLieutenantGovernor ∧ signedByLieutenantGovernor ∧ signedByMinister ∧ depositedWithSecretaryGeneral)

/-- Section 7. Government fixes effective date after deposit. -/
def governmentFixesEffectiveDateAfterDeposit (applies : Prop) (copyDeposited dateFixedByGovernment : Prop) : Prop :=
  applies ∧ (copyDeposited ∧ dateFixedByGovernment)

/-- Section 8. Title or chapter-and-prefix citation of loose-leaf revised statute. -/
def revisedStatuteCitationPermitted (applies : Prop) (publishedLooseLeaf chapterWithRevisedStatutesPrefix citeByTitle : Prop) : Prop :=
  applies ∧ (publishedLooseLeaf ∧ (chapterWithRevisedStatutesPrefix ∨ citeByTitle))

/-- Section 9. Scheduled repeal to listed extent and redirected reference. -/
def scheduledRepealTakesEffect (applies : Prop) (revisedStatutesInForce listedExtent : Prop) : Prop :=
  applies ∧ (revisedStatutesInForce ∧ listedExtent)

/-- Section 9. Scheduled repeal to listed extent and redirected reference. -/
def referenceReadAsCorrespondingRevision (applies : Prop) (refersToProvisionSoRepealed correspondingRevisedProvision : Prop) : Prop :=
  applies ∧ (refersToProvisionSoRepealed ∧ correspondingRevisedProvision)

/-- Section 10. Divergence rule switches on the effective date. -/
def revisedTextPrevails (applies : Prop) (divergence : Prop) (eventDate effectiveDate : Nat) : Prop :=
  applies ∧ (divergence ∧ effectiveDate ≤ eventDate)

/-- Section 10. Divergence rule switches on the effective date. -/
def replacedTextPrevails (applies : Prop) (divergence : Prop) (eventDate effectiveDate : Nat) : Prop :=
  applies ∧ (divergence ∧ eventDate < effectiveDate)

/-- Section 23. Inclusive definition for orders, decrees and rules. -/
def regulationIncludesInstrument (applies : Prop) (contextAllows order decree rule : Prop) : Prop :=
  applies ∧ (contextAllows ∧ (order ∨ decree ∨ rule))

/-- Section 27. Continuous preparatory work within applicable classes. -/
def regulationConsolidationDuty (applies : Prop) (generalAndPermanent localOrProvisional inCurrentUse designated : Prop) : Prop :=
  applies ∧ (generalAndPermanent ∨ (localOrProvisional ∧ inCurrentUse ∧ designated))

/-- Section 27.1. Official Publisher duty on request and in government form. -/
def revisedRegulationPublicationRequired (applies : Prop) (ministerRequested governmentForm : Prop) : Prop :=
  applies ∧ (ministerRequested ∧ governmentForm)

/-- Section 27.2. Citation by prescribed prefix, assigned number and revision year. -/
def revisedRegulationCitationPermitted (applies : Prop) (prefixedAssignedNumber revisionYearIncluded : Prop) : Prop :=
  applies ∧ (prefixedAssignedNumber ∧ revisionYearIncluded)

/-- Section 29. Compatible Division I rules carry over subject to necessary modifications. -/
def statutesDivisionRuleCarriesOver (applies : Prop) (divisionIRule consistentWithRegulationsDivision : Prop) : Prop :=
  applies ∧ (divisionIRule ∧ consistentWithRegulationsDivision)

/-- Section 30. Interim references, amendments and repeals target corresponding former text. -/
def interimActTargetsCorrespondingFormerProvision (applies : Prop) (adoptedAfterDeposit revisedTextNotYetInForce referenceAmendmentOrRepeal : Prop) : Prop :=
  applies ∧ (adoptedAfterDeposit ∧ revisedTextNotYetInForce ∧ referenceAmendmentOrRepeal)

/-- Section 31. Government terms govern distribution of Revised Statutes. -/
def distributionComplies (applies : Prop) (distributionOfRevisedStatutes governmentTermsFollowed : Prop) : Prop :=
  applies ∧ (distributionOfRevisedStatutes ∧ governmentTermsFollowed)

/-- Section 32. Act included in Revised Statutes and subject to same interpretation rules. -/
def revisedInterpretationRulesApplyToAct (applies : Prop) (thisActIncludedInRevisedStatutes : Prop) : Prop :=
  applies ∧ (thisActIncludedInRevisedStatutes)

/-- Section 33. Different funding source for 1978/1979 and following years. -/
def fundingFromConsolidatedRevenue (applies : Prop) (necessaryExpenditure fiscal1978To1979 : Prop) : Prop :=
  applies ∧ (necessaryExpenditure ∧ fiscal1978To1979)

/-- Section 33. Different funding source for 1978/1979 and following years. -/
def fundingFromAnnualAppropriation (applies : Prop) (necessaryExpenditure subsequentFiscalYear : Prop) : Prop :=
  applies ∧ (necessaryExpenditure ∧ subsequentFiscalYear)

/-- Section 34. Minister of Justice entrusted with administration. -/
def justiceMinisterAppliesAct (applies : Prop) (actorIsJusticeMinister : Prop) : Prop :=
  applies ∧ (actorIsJusticeMinister)

end QuebecLaw.HistoricalStatutesConsolidation.Provisions001To037
