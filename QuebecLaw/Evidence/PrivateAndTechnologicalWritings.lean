namespace QuebecLaw.Evidence

/-- No further formality is required for classification as a private writing under art. 2826. -/
def article2826IsPrivateWriting (setsForthJuridicalAct bearsPartiesSignatures : Bool) : Bool :=
  setsForthJuridicalAct && bearsPartiesSignatures

inductive Article2827SignatureForm where
  | personsName
  | distinctivePersonalMark (regularlyUsed : Bool)
  | other
  deriving Repr, DecidableEq

def article2827IsSignature (form : Article2827SignatureForm)
    (affixedByPersonToWriting signifiesConsent : Bool) : Bool :=
  affixedByPersonToWriting && signifiesConsent &&
    match form with
    | .personsName => true
    | .distinctivePersonalMark regularlyUsed => regularlyUsed
    | .other => false

inductive Article2828Opponent where
  | purportedSigner
  | purportedSignersHeir
  | other
  deriving Repr, DecidableEq

inductive Article2828ProofRequirement where
  | acknowledgedByOperationOfRule
  | invokerMustProve
  deriving Repr, DecidableEq

def article2828ProofRequirement (opponent : Article2828Opponent)
    (contestedInMannerPrescribedByCivilProcedure : Bool) : Article2828ProofRequirement :=
  if opponent ≠ .other ∧ !contestedInMannerPrescribedByCivilProcedure then .acknowledgedByOperationOfRule
  else .invokerMustProve

inductive Article2829Content where
  | juridicalActSetForth
  | partyStatementDirectlyRelatedToAct
  | other
  deriving Repr, DecidableEq

def article2829MakesProofAgainst (writingProvedAgainstPerson : Bool)
    (content : Article2829Content) : Bool :=
  writingProvedAgainstPerson && decide (content ≠ .other)

inductive Article2830DateEffect where
  | dateOnWritingPresumedAgainstThirdPersons
  | dateAgainstThirdPersonsMayBeEstablishedByAnyMeans
  deriving Repr, DecidableEq

def article2830DateEffectAgainstThirdPersons (actMadeInOrdinaryCourseOfEnterpriseBusiness : Bool) :
    Article2830DateEffect :=
  if actMadeInOrdinaryCourseOfEnterpriseBusiness then .dateOnWritingPresumedAgainstThirdPersons
  else .dateAgainstThirdPersonsMayBeEstablishedByAnyMeans

def article2831UnsignedWritingProvesContent (unsigned regularlyUsedInOrdinaryCourseOfEnterpriseBusiness
    recordsJuridicalAct : Bool) : Bool :=
  unsigned && regularlyUsedInOrdinaryCourseOfEnterpriseBusiness && recordsJuridicalAct

inductive Article2832EvidentiaryUse where
  | testimony
  | admissionAgainstAuthor
  deriving Repr, DecidableEq

/-- The classified admissibility input accounts for the other rules in Book Seven. -/
def article2832MayBeAdmitted (writingNeitherAuthenticNorSemiAuthentic writingRelatesFact : Bool)
    (otherBookRequirementsMet : Article2832EvidentiaryUse → Bool)
    (use : Article2832EvidentiaryUse) : Bool :=
  writingNeitherAuthenticNorSemiAuthentic && writingRelatesFact && otherBookRequirementsMet use

inductive Article2833DomesticPaperContent where
  | receiptOfPayment
  | noteSuppliesMissingTitleForBeneficiaryOfStatedObligation
  | other
  deriving Repr, DecidableEq

def article2833DomesticPaperProvesAgainstAuthor (domesticPaper : Bool)
    (content : Article2833DomesticPaperContent) : Bool :=
  domesticPaper && decide (content ≠ .other)

inductive Article2834ReleaseLocation where
  | originalDebtTitle
  | copyAlwaysInCreditorsPossession
  | other
  deriving Repr, DecidableEq

structure Article2834ReleaseEvidence where
  provesAgainstCreditor : Bool
  admissibleAsProofOfPaymentUnderArticle : Bool
  deriving Repr, DecidableEq

/-- A signature and date are unnecessary for this evidentiary rule. -/
def article2834ReleaseEvidence (releaseInscribedByCreditor : Bool)
    (location : Article2834ReleaseLocation) (wouldWithdrawDebtFromPrescriptionRules : Bool) :
    Article2834ReleaseEvidence :=
  let qualifies := releaseInscribedByCreditor && decide (location ≠ .other)
  ⟨qualifies, qualifies && !wouldWithdrawDebtFromPrescriptionRules⟩

def article2835InvokerMustProveOrigin (invokesUnsignedWriting : Bool) : Bool :=
  invokesUnsignedWriting

def article2836WritingsInThisSectionMayBeContradictedByAnyMeans : Bool := true

inductive Article2837WritingMedium where
  | technologyBased
  | other
  deriving Repr, DecidableEq

def Article2837WritingMedium.isTechnologyBasedDocument (medium : Article2837WritingMedium) : Bool :=
  decide (medium = .technologyBased)

/-- A medium is not a bar unless an applicable specific-medium requirement is unmet. -/
def article2837MediumAllowsWritingAsProof (lawRequiresSpecificMediumOrTechnology
    specificRequirementMet : Bool) : Bool :=
  !lawRequiresSpecificMediumOrTechnology || specificRequirementMet

inductive Article2838TechnologyWritingKind where
  | copyOfStatute
  | authenticWriting
  | semiAuthenticWriting
  | privateWriting
  | other
  deriving Repr, DecidableEq

def article2838MakesSameProofAsPaper (kind : Article2838TechnologyWritingKind)
    (integrityEnsured otherLegalRequirementsMet : Bool) : Bool :=
  decide (kind ≠ .other) && integrityEnsured && otherLegalRequirementsMet

structure Article2839IntegrityFacts where
  noAlterationVerifiable : Bool
  maintenanceOfCompleteInformationVerifiable : Bool
  mediumProvidesStability : Bool
  mediumProvidesRequiredDurability : Bool
  deriving Repr

def Article2839IntegrityFacts.ensured (facts : Article2839IntegrityFacts) : Bool :=
  facts.noAlterationVerifiable && facts.maintenanceOfCompleteInformationVerifiable &&
    facts.mediumProvidesStability && facts.mediumProvidesRequiredDurability

inductive Article2839FallbackEvidence where
  | testimonialEvidence
  | realEvidence
  | commencementOfProof
  deriving Repr, DecidableEq

/-- These are possible evidentiary uses; their availability depends on classified circumstances. -/
def article2839PossibleFallbackEvidence (mediumCannotConfirmOrDenyIntegrity
    circumstancesPermitFallback : Bool) : List Article2839FallbackEvidence :=
  if mediumCannotConfirmOrDenyIntegrity && circumstancesPermitFallback then
    [.testimonialEvidence, .realEvidence, .commencementOfProof]
  else []

/-- The exemption concerns proof of the medium or process securing integrity. -/
def article2840NeedToProveMediumOrProcessSecuresIntegrity
    (opponentEstablishedImpairmentOnPreponderance : Bool) : Bool :=
  opponentEstablishedImpairmentOnPreponderance

inductive Article2841ReproducedDocument where
  | original
  | technologicalDocumentFulfillingOriginalFunctionUnderSection12
  | other
  deriving Repr, DecidableEq

inductive Article2841Reproduction where
  | copy (sameMediumOrTechnology isCertified applicableCertifierRequirementMet : Bool)
  | informationTransfer (differentTechnology documented : Bool)
  deriving Repr, DecidableEq

def article2841ReproductionMayStandInLieu (source : Article2841ReproducedDocument)
    (reproduction : Article2841Reproduction) : Bool :=
  decide (source ≠ .other) &&
    match reproduction with
    | .copy same certified authorized => same && certified && authorized
    | .informationTransfer different documented => different && documented

/-- Institutional possession includes the State, legal persons, partnerships and associations. -/
def article2841CertifierMeetsInstitutionalRule (heldByListedInstitution
    certifierInAuthorityOrResponsibleForConservation : Bool) : Bool :=
  !heldByListedInstitution || certifierInAuthorityOrResponsibleForConservation

structure Article2842CopySupportingStatement where
  establishesCircumstancesAndDate : Bool
  attestsSameInformation : Bool
  indicatesMeansUsedToEnsureIntegrity : Bool
  madeByPersonResponsibleForReproductionOrWhoReproduced : Bool
  deriving Repr

def Article2842CopySupportingStatement.complies (statement : Article2842CopySupportingStatement) :
    Bool :=
  statement.establishesCircumstancesAndDate && statement.attestsSameInformation &&
    statement.indicatesMeansUsedToEnsureIntegrity &&
    statement.madeByPersonResponsibleForReproductionOrWhoReproduced

def article2842CopySupportingStatementRequirementMet (statementNecessary : Bool)
    (statement : Option Article2842CopySupportingStatement) : Bool :=
  !statementNecessary || (statement.map Article2842CopySupportingStatement.complies).getD false

def article2842TransferSupportingDocumentationRequirementMet (documentationNecessary
    section17DocumentationSupplied : Bool) : Bool :=
  !documentationNecessary || section17DocumentationSupplied

end QuebecLaw.Evidence
