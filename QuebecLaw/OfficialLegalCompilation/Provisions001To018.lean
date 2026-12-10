namespace QuebecLaw.OfficialLegalCompilation.Provisions001To018

/-- R-2.2.0.0.2, s. 1. -/
def instrumentEligibleForOfficialCompilation
    (verifiedEditionApplicability : Prop) (lawOrRegulationInForce generalAndPermanent regularlyUsed : Prop) : Prop :=
  verifiedEditionApplicability ∧ (lawOrRegulationInForce ∧ (generalAndPermanent ∨ regularlyUsed))

/-- R-2.2.0.0.2, s. 2. -/
def ministerCompilationPolicyPublicationSatisfied
    (verifiedEditionApplicability : Prop) (publishedAsGazetteNotice includedInCompilation : Prop) : Prop :=
  verifiedEditionApplicability ∧ (publishedAsGazetteNotice ∧ includedInCompilation)

/-- R-2.2.0.0.2, s. 3. -/
def nonsubstantiveEditorialUpdateAvailable
    (verifiedEditionApplicability : Prop) (classifiedPermittedEditorialOperation noSubstantiveChange : Prop) : Prop :=
  verifiedEditionApplicability ∧ (classifiedPermittedEditorialOperation ∧ noSubstantiveChange)

/-- R-2.2.0.0.2, s. 4. -/
def compilationUpdateNoticeTimely
    (verifiedEditionApplicability : Prop) (noteExplainsNatureAndScope notePostedOnOfficialPublisherWebsite : Prop) (daysBeforeUpdatePublication : Nat) : Prop :=
  verifiedEditionApplicability ∧ (noteExplainsNatureAndScope ∧
    notePostedOnOfficialPublisherWebsite ∧ 5 ≤ daysBeforeUpdatePublication)

/-- Section 4 gives an update official status upon technology-based publication by the
Québec Official Publisher. -/
def compilationUpdateIsOfficial
    (verifiedEditionApplicability publishedByOfficialPublisherOnTechnologyBasedMedium : Prop) : Prop :=
  verifiedEditionApplicability ∧ publishedByOfficialPublisherOnTechnologyBasedMedium

/-- Dates in this module are validated Gregorian dates represented as ordered YYYYMMDD numbers.
Publication and entry into force are separate conditions under section 4. -/
def compilationUpdateInForce
    (verifiedEditionApplicability publishedByOfficialPublisherOnTechnologyBasedMedium : Prop)
    (assessmentDate publishedEffectiveDate : Nat) : Prop :=
  compilationUpdateIsOfficial verifiedEditionApplicability
    publishedByOfficialPublisherOnTechnologyBasedMedium ∧ publishedEffectiveDate ≤ assessmentDate

/-- R-2.2.0.0.2, s. 5. -/
def newCompilationTextPrevails
    (verifiedEditionApplicability : Prop) (verifiedDifferentOldAndNewTexts : Prop) (eventDate updateEffectiveDate : Nat) : Prop :=
  verifiedEditionApplicability ∧ (verifiedDifferentOldAndNewTexts ∧ updateEffectiveDate ≤ eventDate)

/-- Section 5 preserves the earlier text for pre-update events where the versions differ. -/
def earlierCompilationTextPrevails
    (verifiedEditionApplicability verifiedDifferentOldAndNewTexts : Prop)
    (eventDate updateEffectiveDate : Nat) : Prop :=
  verifiedEditionApplicability ∧ verifiedDifferentOldAndNewTexts ∧ eventDate < updateEffectiveDate

/-- R-2.2.0.0.2, s. 6. -/
def thirdPartyDataInclusionAvailable
    (verifiedEditionApplicability : Prop) (ministerAndPublisherAgreementWithThirdParty dataIntegrityAssured : Prop) : Prop :=
  verifiedEditionApplicability ∧ (ministerAndPublisherAgreementWithThirdParty ∧ dataIntegrityAssured)

/-- R-2.2.0.0.2, s. 7. -/
def compilationPublicationConfersOfficialStatus
    (verifiedEditionApplicability : Prop) (officialPublisherPublishedCompilationOrExtract : Prop) : Prop :=
  verifiedEditionApplicability ∧ (officialPublisherPublishedCompilationOrExtract)

/-- R-2.2.0.0.2, s. 8. -/
def annualAprilCompilationArchivalFilingSatisfied
    (verifiedEditionApplicability : Prop) (copyInForceOnAprilOne filedAnnually withAssemblySecretaryGeneral withBibliothequeArchivesNationales : Prop) : Prop :=
  verifiedEditionApplicability ∧ (copyInForceOnAprilOne ∧
    filedAnnually ∧ withAssemblySecretaryGeneral ∧ withBibliothequeArchivesNationales)

/-- R-2.2.0.0.2, s. 9. -/
def governmentPublicAccessTextSourceCompliant
    (verifiedEditionApplicability : Prop) (coveredGovernmentDepartmentOrBody offersPublicAccessToAdministeredText officialPublisherVersion usedAlternateWithBothAuthorizations : Prop) : Prop :=
  verifiedEditionApplicability ∧ ((coveredGovernmentDepartmentOrBody ∧
    offersPublicAccessToAdministeredText) → (officialPublisherVersion ∨ usedAlternateWithBothAuthorizations))

/-- R-2.2.0.0.2, s. 10. -/
def ministerConsolidationInitiationAvailable
    (verifiedEditionApplicability : Prop) (neededForConsistency neededToPreventOrCorrectSeriousAccessibilityOrIntelligibilityProblem : Prop) : Prop :=
  verifiedEditionApplicability ∧ (neededForConsistency ∨ neededToPreventOrCorrectSeriousAccessibilityOrIntelligibilityProblem)

/-- R-2.2.0.0.2, s. 11. -/
def consolidationEarlierProvisionRepealed (verifiedEditionApplicability : Prop) (withinConsolidation effectiveDateReached : Prop) : Prop :=
  verifiedEditionApplicability ∧ (withinConsolidation ∧ effectiveDateReached)

/-- R-2.2.0.0.2, s. 12. -/
def consolidationOrderNoticeTimely
    (verifiedEditionApplicability : Prop) (orderAndSummaryPublishedInGazette : Prop) (daysBeforeConsolidatedTextsEffective : Nat) : Prop :=
  verifiedEditionApplicability ∧ (orderAndSummaryPublishedInGazette ∧ 15 ≤ daysBeforeConsolidatedTextsEffective)

/-- R-2.2.0.0.2, s. 14. -/
def compilationActAdministeringPortfolio (verifiedEditionApplicability : Prop) (ministerOfJustice : Prop) : Prop :=
  verifiedEditionApplicability ∧ (ministerOfJustice)

/-- R-2.2.0.0.2, s. 17. -/
def initialWebsiteRegulationOfficialStatus
    (verifiedEditionApplicability : Prop) (publishedOnOfficialPublisherWebsiteOn2012JanuaryOne : Prop) (assessmentDate : Nat) : Prop :=
  verifiedEditionApplicability ∧ (publishedOnOfficialPublisherWebsiteOn2012JanuaryOne ∧ 20120101 ≤ assessmentDate)

/-- Section 17 gives official status to the laws on the publisher’s website from January 1, 2010. -/
def initialWebsiteLawOfficialStatus
    (verifiedEditionApplicability coveredLawPublishedOnOfficialPublisherWebsite : Prop)
    (assessmentDate : Nat) : Prop :=
  verifiedEditionApplicability ∧ coveredLawPublishedOnOfficialPublisherWebsite ∧
    20100101 ≤ assessmentDate

/-- Section 17 permits an early effective publication of a revised regulation with ministerial
indication. The date number is a validated YYYYMMDD date. -/
def earlyRevisedRegulationOfficialStatus
    (verifiedEditionApplicability revisedRegulationPublishedWithMinisterialIndication : Prop)
    (publicationDate assessmentDate : Nat) : Prop :=
  verifiedEditionApplicability ∧ revisedRegulationPublishedWithMinisterialIndication ∧
    publicationDate < 20120101 ∧ publicationDate ≤ assessmentDate

/-- Section 17 deems a prior bilingual publication obligation satisfied by publication of both
revised versions where earlier bilingual publication was inadequate. -/
def revisedRegulationBilingualPublicationDeemedSatisfied
    (verifiedEditionApplicability priorBilingualPublicationRequired
      priorPublicationInadequate bothRevisedLanguagesPublished : Prop) : Prop :=
  verifiedEditionApplicability ∧ priorBilingualPublicationRequired ∧ priorPublicationInadequate ∧
    bothRevisedLanguagesPublished

end QuebecLaw.OfficialLegalCompilation.Provisions001To018
