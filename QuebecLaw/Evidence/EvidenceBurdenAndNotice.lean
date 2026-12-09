namespace QuebecLaw.Evidence

inductive Article2803Claim where
  | assertsRight
  | allegesNullity
  | allegesModification
  | allegesExtinction
  | other
  deriving Repr, DecidableEq

/-- The person advancing the classified claim bears proof of its supporting facts. -/
def Article2803Claim.personAdvancingClaimMustProveSupportingFacts (claim : Article2803Claim) :
    Bool :=
  claim != .other

inductive Article2804Standard where
  | ordinary
  | moreConvincingProofRequired (higherLegalStandardMet : Bool)
  deriving Repr, DecidableEq

/--
The ordinary branch compares supplied assessments on a common scale.
The scale models the ordering without prescribing a fact-finder's method.
-/
def article2804EvidenceSufficient (standard : Article2804Standard)
    (probabilityOfExistence probabilityOfNonexistence : Nat) : Bool :=
  match standard with
  | .ordinary => decide (probabilityOfNonexistence < probabilityOfExistence)
  | .moreConvincingProofRequired higherStandardMet => higherStandardMet

theorem article2804_ordinaryEvidenceSufficient_iff (existence nonexistence : Nat) :
    article2804EvidenceSufficient .ordinary existence nonexistence = true ↔
      nonexistence < existence := by
  simp [article2804EvidenceSufficient]

def article2805GoodFaithPresumed (lawExpresslyRequiresProofOfGoodFaith : Bool) : Bool :=
  !lawExpresslyRequiresProofOfGoodFaith

/-- Article 2806 dispenses with proof when judicial notice is mandatory. -/
def article2806ProofDispensed (courtMustTakeJudicialNotice : Bool) : Bool :=
  courtMustTakeJudicialNotice

inductive Article2807LawSource where
  | lawInForceInQuebec
  | statutoryInstrumentInForceInQuebec (publishedInGazetteOrOtherPrescribedManner : Bool)
  | applicableInternationalTreatyOrAgreementNotEmbodiedInLaw
  | customaryInternationalLaw
  | other
  deriving Repr, DecidableEq

inductive Article2807Treatment where
  | judicialNoticeRequired
  | mustBePleaded
  | outsideRule
  deriving Repr, DecidableEq

def Article2807LawSource.treatment (source : Article2807LawSource) : Article2807Treatment :=
  match source with
  | .lawInForceInQuebec | .statutoryInstrumentInForceInQuebec true => .judicialNoticeRequired
  | .statutoryInstrumentInForceInQuebec false |
    .applicableInternationalTreatyOrAgreementNotEmbodiedInLaw |
    .customaryInternationalLaw => .mustBePleaded
  | .other => .outsideRule

def article2808JudicialNoticeRequired
    (factGenerallyKnown existenceReasonablyIncontestableDueToNotoriety : Bool) : Bool :=
  factGenerallyKnown && existenceReasonablyIncontestableDueToNotoriety

inductive Article2809LawSource where
  | otherCanadianProvinceOrTerritory
  | foreignState
  | other
  deriving Repr, DecidableEq

structure Article2809Treatment where
  courtMayTakeJudicialNotice : Bool
  courtMayRequireProof : Bool
  appliesQuebecLawAsFallback : Bool
  deriving Repr, DecidableEq

/-- The fallback is assessed once the content of the pleaded law has been considered. -/
def article2809Treatment (source : Article2809LawSource)
    (lawPleaded contentEstablishedAtAssessment : Bool) : Article2809Treatment :=
  match source with
  | .other => ⟨false, false, false⟩
  | .otherCanadianProvinceOrTerritory | .foreignState =>
    ⟨lawPleaded, lawPleaded, !lawPleaded || !contentEstablishedAtAssessment⟩

inductive Article2809ProofMethod where
  | expertTestimony
  | jurisconsultCertificate
  | other
  deriving Repr, DecidableEq

/-- The statute's list of means of proof is illustrative. -/
def Article2809ProofMethod.expresslyIdentified (method : Article2809ProofMethod) : Bool :=
  method != .other

/-- A classified disputed fact may be observed by the court in either procedural setting. -/
def article2810CourtMayObserveDisputedFacts (partiesPresent partiesDulyCalled : Bool) : Bool :=
  partiesPresent || partiesDulyCalled

def article2810CourtMayGoToScene (partiesPresent partiesDulyCalled visitNeeded : Bool) : Bool :=
  article2810CourtMayObserveDisputedFacts partiesPresent partiesDulyCalled && visitNeeded

inductive Article2811EvidenceMethod where
  | writing
  | testimony
  | presumption
  | admission
  | realEvidence
  | other
  deriving Repr, DecidableEq

def Article2811EvidenceMethod.availableUnderArticle2811 (method : Article2811EvidenceMethod)
    (compliesWithEvidenceBookAndApplicableProcedure : Bool) : Bool :=
  method != .other && compliesWithEvidenceBookAndApplicableProcedure

inductive Article2812CopyProvenance where
  | attestedByCompetentPublicOfficer
  | publishedByAuthorizedPublisher
  | other
  deriving Repr, DecidableEq

structure Article2812CopyEffect where
  provesExistenceAndContent : Bool
  separateProofOfSignatureSealAndOfficerOrPublisherQualityDispensed : Bool
  deriving Repr, DecidableEq

def article2812CopyEffect (copyOfStatuteInForceInCanadaNowOrPreviously : Bool)
    (provenance : Article2812CopyProvenance) : Article2812CopyEffect :=
  let qualifies := copyOfStatuteInForceInCanadaNowOrPreviously && (provenance != .other)
  ⟨qualifies, qualifies⟩

end QuebecLaw.Evidence
