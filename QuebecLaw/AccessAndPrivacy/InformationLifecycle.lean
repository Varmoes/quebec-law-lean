namespace QuebecLaw.AccessAndPrivacy.InformationLifecycle

/-- Section 70.1. Privacy assessment and adequate protection findings, assessed factors and written agreement incorporating results and mitigation terms for covered handling outside Québec. -/
def crossBorderAssessmentCompliant
    (writtenAgreement reflectsAssessment includesAgreedMitigations priorAssessment considersSensitivity considersPurpose considersSafeguards considersForeignLaw adequateProtectionEstablished : Prop) : Prop :=
  priorAssessment ∧ considersSensitivity ∧ considersPurpose ∧ considersSafeguards ∧ considersForeignLaw ∧ adequateProtectionEstablished ∧ writtenAgreement ∧ reflectsAssessment ∧ includesAgreedMitigations

/-- Section 71. Personal information must be filed if individually retrievable or used/intended for decision concerning a person. -/
def personalInformationFileRequired
    (publicBody retrievableByNameOrIdentifiableSign usedOrIntendedForDecision : Prop) : Prop :=
  publicBody ∧ (retrievableByNameOrIdentifiableSign ∨ usedOrIntendedForDecision)

/-- Section 72. Currency, accuracy and completeness for collection or use purposes. -/
def keptInformationQualityCompliant
    (publicBodyKeepsPersonalInformation upToDate accurate completeForCollectionOrUsePurposes : Prop) : Prop :=
  publicBodyKeepsPersonalInformation → upToDate ∧ accurate ∧ completeForCollectionOrUsePurposes

/-- Section 73. When collection or use purposes achieved, destroy or anonymize for public interest subject to Archives Act or Professional Code; separate statutory anonymity test below. -/
def postPurposeDispositionCompliant
    (purposesAchieved applicableArchivesOrProfessionalConstraint destroyed anonymizedForPublicInterest statutoryAnonymizationMet : Prop) : Prop :=
  (purposesAchieved ∧ ¬ applicableArchivesOrProfessionalConstraint) → (destroyed ∨ (anonymizedForPublicInterest ∧ statutoryAnonymizationMet))

/-- Section 70.1. Covered action includes release and delegated handling abroad. -/
def crossBorderActionCovered (releaseOutsideQuebec entrustedOutsideQuebecOnBodysBehalf :
    Prop) : Prop :=
  releaseOutsideQuebec ∨ entrustedOutsideQuebecOnBodysBehalf

/-- Section 70.1. Each exception concerns a release or communication, not outsourcing as such. -/
def crossBorderReleaseExempt (section59Paragraph2Subparagraph4
    section68Paragraph1Subparagraph11 internationalCommitmentChapterIII
    internationalAgreementChapterIII1OrIII2 publicHealthActSection133 : Prop) : Prop :=
  section59Paragraph2Subparagraph4 ∨ section68Paragraph1Subparagraph11 ∨
    internationalCommitmentChapterIII ∨ internationalAgreementChapterIII1OrIII2 ∨
    publicHealthActSection133

def crossBorderHandlingDutyMet (releaseOutsideQuebec entrustedOutsideQuebecOnBodysBehalf
    releaseExempt compliantAssessmentAndAgreement : Prop) : Prop :=
  ((releaseOutsideQuebec ∧ ¬ releaseExempt) ∨ entrustedOutsideQuebecOnBodysBehalf) →
    compliantAssessmentAndAgreement

/-- Section 73. A durable irreversible result must cover direct and indirect identification. -/
def anonymizationCompliant (reasonablyForeseeablyIrreversibleAtAllTimes
    noDirectIdentification noIndirectIdentification generallyAcceptedPractices
    prescribedCriteriaAndTerms : Prop) : Prop :=
  reasonablyForeseeablyIrreversibleAtAllTimes ∧ noDirectIdentification ∧
    noIndirectIdentification ∧ generallyAcceptedPractices ∧ prescribedCriteriaAndTerms

end QuebecLaw.AccessAndPrivacy.InformationLifecycle
