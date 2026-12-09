namespace QuebecLaw.Evidence

/-- Under the general relevance rule, proof may be made by any means,
subject to the admissibility rules elsewhere in the Code. -/
def article2857RelevantEvidenceGenerallyAdmissible (factRelevantToDispute : Bool) : Bool :=
  factRelevantToDispute

inductive EvidenceRightsViolation where
  | none
  | fundamentalRightOrFreedom
  | professionalSecrecy
  deriving Repr, DecidableEq

/-- The court must exclude qualifying evidence, including on its own motion. -/
def article2858MustReject (violationInObtainingEvidence : EvidenceRightsViolation)
    (useTendsToBringJusticeIntoDisrepute : Bool) : Bool :=
  match violationInObtainingEvidence with
  | .none => false
  | .fundamentalRightOrFreedom => useTendsToBringJusticeIntoDisrepute
  | .professionalSecrecy => true

inductive ViolenceProceedingFact where
  | allegedVictimReputation
  | allegedVictimSexualBehaviour (pertainsToProceeding invokedAgainstCredibility : Bool)
  | didNotAskBehaviourToCease
  | didNotFileComplaintOrExerciseRecourse
  | delayInReporting
  | continuedRelationshipWithAllegedPerpetrator
  | other
  deriving Repr, DecidableEq

def article2858_1PresumedIrrelevant (includesAllegationsOfSexualOrSpousalViolence : Bool)
    (fact : ViolenceProceedingFact) : Bool :=
  includesAllegationsOfSexualOrSpousalViolence &&
    match fact with
    | .allegedVictimSexualBehaviour pertainingToProceeding invokedAgainstCredibility =>
        !pertainingToProceeding && invokedAgainstCredibility
    | .other => false
    | _ => true

/-- A debate about the admissibility of an enumerated fact is a question of law
and must be held in camera, irrespective of whether the presumption is rebutted. -/
def article2858_1AdmissibilityDebateInCamera
    (admissibilityDebated includesAllegationsOfSexualOrSpousalViolence : Bool)
    (fact : ViolenceProceedingFact) : Bool :=
  admissibilityDebated &&
    article2858_1PresumedIrrelevant includesAllegationsOfSexualOrSpousalViolence fact

def article2859OwnMotionGroundBarred
    (groundArisesUnderThisChapter partyPresentOrRepresentedFailedToRaiseGround : Bool) : Bool :=
  groundArisesUnderThisChapter && partyPresentOrRepresentedFailedToRaiseGround

inductive WrittenProofProduction where
  | original
  | legallySubstitutiveCopy
  | technologyDocument (satisfiesSection12 : Bool)
  | certifiedTechnologyCopy (satisfiesSection16 : Bool)
  | other
  deriving Repr, DecidableEq

def article2860ProductionQualifies : WrittenProofProduction → Bool
  | .original | .legallySubstitutiveCopy => true
  | .technologyDocument qualifies | .certifiedTechnologyCopy qualifies => qualifies
  | .other => false

def article2860ProofByAnyMeansPermitted
    (unableToProduceQualifyingOriginalOrCopy actedInGoodFaith actedDiligently : Bool) : Bool :=
  unableToProduceQualifyingOriginalOrCopy && actedInGoodFaith && actedDiligently

def article2861ProofByAnyMeansPermitted
    (unableToObtainWrittenProofOfJuridicalAct hasValidReason : Bool) : Bool :=
  unableToObtainWrittenProofOfJuridicalAct && hasValidReason

structure JuridicalActTestimonyFacts where
  betweenParties : Bool
  amountInDisputeInCents : Nat
  noWrittenProof : Bool
  commencementOfProof : Bool
  offeredAgainstPersonWhoExecutedActInOrdinaryCourseOfEnterprise : Bool
  deriving Repr

/-- Tests the particular restriction in article 2862, rather than general admissibility. -/
def JuridicalActTestimonyFacts.article2862TestimonyBarred
    (facts : JuridicalActTestimonyFacts) : Bool :=
  facts.betweenParties && decide (150000 < facts.amountInDisputeInCents) &&
    !(facts.noWrittenProof && facts.commencementOfProof) &&
    !facts.offeredAgainstPersonWhoExecutedActInOrdinaryCourseOfEnterprise

/-- Assumes testimony by a party to vary or contradict terms of the written juridical act. -/
def article2863TestimonyBarred (commencementOfProof : Bool) : Bool :=
  !commencementOfProof

inductive WrittenJuridicalActTestimonyPurpose where
  | interpretWriting
  | completeClearlyIncompleteWriting
  | challengeValidityOfAct
  | other
  deriving Repr, DecidableEq

def article2864TestimonyPermitted (purpose : WrittenJuridicalActTestimonyPurpose) : Bool :=
  purpose != .other

inductive CommencementOfProofSource where
  | adversePartyAdmission
  | adversePartyWriting
  | adversePartyTestimony
  | realEvidence
  | other
  deriving Repr, DecidableEq

def article2865CommencementOfProof (source : CommencementOfProofSource)
    (rendersAllegedFactPlausible : Bool) : Bool :=
  source != .other && rendersAllegedFactPlausible

end QuebecLaw.Evidence
