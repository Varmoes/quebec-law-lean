namespace QuebecLaw.Evidence

structure Article2813AuthenticityFacts where
  receivedOrAttestedByCompetentPublicOfficerUnderQuebecOrCanadianLaw : Bool
  materialLegalFormalitiesMet : Bool
  deriving Repr

def Article2813AuthenticityFacts.establishesAuthenticity
    (facts : Article2813AuthenticityFacts) : Bool :=
  facts.receivedOrAttestedByCompetentPublicOfficerUnderQuebecOrCanadianLaw &&
    facts.materialLegalFormalitiesMet

/-- Material appearance raises the presumption without deciding any challenge. -/
def article2813PresumedAuthentic (materialAppearanceSatisfiesRequirements : Bool) : Bool :=
  materialAppearanceSatisfiesRequirements

inductive Article2814ListedKind where
  | officialCanadianOrQuebecParliamentDocument
  | officialCanadianOrQuebecGovernmentDocument
  | recordOfCourtWithJurisdictionInQuebec
  | recordOrOfficialDocumentOfMunicipalityOrPublicLegalPersonCreatedByQuebecAct
  | publicRegisterRequiredByLawToBeKeptByPublicOfficer
  | notarialAct
  | boundaryMarkingMinutes
  | other
  deriving Repr, DecidableEq

/-- The listed categories are nonexhaustive. A different category is outside this check. -/
def Article2814ListedKind.authenticUnderListedCategory (kind : Article2814ListedKind)
    (compliesWithLegalRequirements : Bool) : Bool :=
  decide (kind ≠ .other) && compliesWithLegalRequirements

inductive Article2815CopySource where
  | originalOfAuthenticAct
  | authenticCopyOfAuthenticAct (originalLost : Bool)
  | other
  deriving Repr, DecidableEq

def article2815AuthenticCopy (source : Article2815CopySource)
    (attestedByPublicOfficerDepositary : Bool) : Bool :=
  attestedByPublicOfficerDepositary && match source with
    | .originalOfAuthenticAct => true
    | .authenticCopyOfAuthenticAct originalLost => originalLost
    | .other => false

inductive Article2816OriginalSituation where
  | lost
  | heldByAdverseParty
  | heldByThirdPerson
  | other
  deriving Repr, DecidableEq

inductive Article2816Attestation where
  | publicOfficerDepositary
  | nationalArchivesKeeper (documentDepositedOrFiledInNationalArchives : Bool)
  | other
  deriving Repr, DecidableEq

def article2816AuthenticRegisteredDocumentCopy
    (documentEnteredInRequiredRegisterAndKeptByOfficer noCollusionByInvokingParty : Bool)
    (originalSituation : Article2816OriginalSituation) (attestation : Article2816Attestation) :
    Bool :=
  documentEnteredInRequiredRegisterAndKeptByOfficer && noCollusionByInvokingParty &&
    decide (originalSituation ≠ .other) && match attestation with
    | .publicOfficerDepositary => true
    | .nationalArchivesKeeper depositedOrFiled => depositedOrFiled
    | .other => false

structure Article2817ExtractFacts where
  reproducesAuthenticActPartVerbatim : Bool
  certifiedByDepositaryOfAct : Bool
  bearsIssueDate : Bool
  statesOriginalActDateNatureAndPlace : Bool
  identifiesPartiesAndOfficerWhereApplicable : Bool
  deriving Repr

def Article2817ExtractFacts.isAuthentic (facts : Article2817ExtractFacts) : Bool :=
  facts.reproducesAuthenticActPartVerbatim && facts.certifiedByDepositaryOfAct &&
    facts.bearsIssueDate && facts.statesOriginalActDateNatureAndPlace &&
    facts.identifiesPartiesAndOfficerWhereApplicable

def article2818RecitalProvesFactAgainstAll (recitedInAuthenticAct
    officerTaskedWithObservingOrRecordingFact : Bool) : Bool :=
  recitedInAuthenticAct && officerTaskedWithObservingOrRecordingFact

structure Article2819WitnessFacts where
  witnessIsAdult : Bool
  witnessCanGiveConsent : Bool
  witnessHasNoInterestInAct : Bool
  witnessSigned : Bool
  deriving Repr

def Article2819WitnessFacts.eligibleAndSigned (facts : Article2819WitnessFacts) : Bool :=
  facts.witnessIsAdult && facts.witnessCanGiveConsent && facts.witnessHasNoInterestInAct &&
    facts.witnessSigned

inductive Article2819PartyExecution where
  | signed
  | unableToSign (declarationOrConsentGivenBeforeWitness : Bool) (witness : Article2819WitnessFacts)
  | other
  deriving Repr

def Article2819PartyExecution.meetsRequirement (execution : Article2819PartyExecution) :
    Bool :=
  match execution with
  | .signed => true
  | .unableToSign beforeWitness witness => beforeWitness && witness.eligibleAndSigned
  | .other => false

/-- The caller supplies the execution status of every party to the notarial act. -/
def article2819AllPartiesMeetSigningRequirement (parties : List Article2819PartyExecution) :
    Bool :=
  parties.all Article2819PartyExecution.meetsRequirement

inductive Article2819NotarialProofSubject where
  | juridicalActSetForth
  | partysDeclarationDirectlyRelatedToAct
  | other
  deriving Repr, DecidableEq

def Article2819NotarialProofSubject.provedAgainstAll
    (subject : Article2819NotarialProofSubject) (actAuthentic : Bool) : Bool :=
  actAuthentic && decide (subject ≠ .other)

inductive Article2820EvidenceKind where
  | authenticCopy
  | authenticExtract
  | other
  deriving Repr, DecidableEq

inductive Article2820ConformityEffect where
  | provesConformityAgainstAllAndSubstitutesForOriginal
  | provesConformityToReproducedPart
  | noConformityEffectEstablishedUnderArticle2820
  deriving Repr, DecidableEq

def Article2820EvidenceKind.conformityEffect (kind : Article2820EvidenceKind) :
    Article2820ConformityEffect :=
  match kind with
  | .authenticCopy => .provesConformityAgainstAllAndSubstitutesForOriginal
  | .authenticExtract => .provesConformityToReproducedPart
  | .other => .noConformityEffectEstablishedUnderArticle2820

inductive Article2821ContestSubject where
  | contradictsRecitalOfFactOfficerTaskedWithObserving
  | officerOrWitnessQualification
  | officersSignature
  | other
  deriving Repr, DecidableEq

/-- The narrow observing category here is distinct from art. 2818's observing-or-recording rule. -/
def Article2821ContestSubject.requiresImprobation (subject : Article2821ContestSubject) :
    Bool :=
  decide (subject = .contradictsRecitalOfFactOfficerTaskedWithObserving)

inductive Article2822ForeignDocument where
  | actApparentlyIssuedByCompetentForeignPublicOfficer
  | copyApparentlyIssuedByForeignPublicOfficerWhoIsDepositary
  | other
  deriving Repr, DecidableEq

inductive Article2822FaceProofEffect where
  | provesContentsAgainstAllWithoutProofOfOfficerStatusOrSignature
  | provesConformityAgainstAllAndSubstitutesForOriginal
  | noEffectEstablishedUnderArticle2822
  deriving Repr, DecidableEq

def Article2822ForeignDocument.proofOnItsFace (document : Article2822ForeignDocument) :
    Article2822FaceProofEffect :=
  match document with
  | .actApparentlyIssuedByCompetentForeignPublicOfficer =>
    .provesContentsAgainstAllWithoutProofOfOfficerStatusOrSignature
  | .copyApparentlyIssuedByForeignPublicOfficerWhoIsDepositary =>
    .provesConformityAgainstAllAndSubstitutesForOriginal
  | .other => .noEffectEstablishedUnderArticle2822

def article2823ForeignPowerOfAttorneyProvesAgainstAll (privateWritingMadeOutsideQuebec
    certifiedByCompetentPublicOfficer officerVerifiedMandatorsIdentityAndSignature : Bool) :
    Bool :=
  privateWritingMadeOutsideQuebec && certifiedByCompetentPublicOfficer &&
    officerVerifiedMandatorsIdentityAndSignature

def article2824NotarialCopyProvesConformityAndSubstitutes
    (qualifyingDocumentDepositedWithNotary copyIssuedByNotary : Bool) : Bool :=
  qualifyingDocumentDepositedWithNotary && copyIssuedByNotary

/-- The invoking party bears proof of authenticity when a covered foreign document is contested. -/
def article2825InvocationBearsAuthenticityBurden
    (actOrCopyIssuedOrPowerOfAttorneyCertifiedByForeignPublicOfficer contested : Bool) : Bool :=
  actOrCopyIssuedOrPowerOfAttorneyCertifiedByForeignPublicOfficer && contested

end QuebecLaw.Evidence
