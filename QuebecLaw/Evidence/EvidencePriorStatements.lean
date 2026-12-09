namespace QuebecLaw.Evidence

/-- This rule addresses the admissibility bar for a legal presumption that
causes annulment of an act or disallows a proceeding. -/
def article2866RebuttalEvidenceBarred
    (legalPresumptionAnnulsActOrDisallowsProceeding lawReservesContraryProof
      presumptionOfPublicOrder admissionInSameProceeding : Bool) : Bool :=
  legalPresumptionAnnulsActOrDisallowsProceeding && !lawReservesContraryProof &&
    (presumptionOfPublicOrder || !admissionInSameProceeding)

def article2867MeansOfProvingOutOfProceedingAdmissionPermitted
    (admissionOutsideProceeding meansAdmissibleForUnderlyingFact : Bool) : Bool :=
  admissionOutsideProceeding && meansAdmissibleForUnderlyingFact

/-- The underlying admissibility rules concern the object, fact or place
represented by the physical evidence. -/
def article2868RealEvidenceAdmissible (meansAdmissibleForRepresentedObjectFactOrPlace : Bool) :
    Bool :=
  meansAdmissibleForRepresentedObjectFactOrPlace

inductive Article2869Statement where
  | madeByPersonWhoDoesNotTestify
  | madeByWitnessBeforeProceeding
  | other
  deriving Repr, DecidableEq

def article2869AdmissibleAsTestimony (statement : Article2869Statement)
    (partiesConsent meetsChapterOrOtherLegalRequirements : Bool) : Bool :=
  meetsChapterOrOtherLegalRequirements || (statement != .other && partiesConsent)

inductive Article2870PresumptionSource where
  | ordinaryCourseEnterpriseDocument
  | documentEnteredInLegallyRequiredRegister
  | spontaneousAndContemporaneousStatement
  | otherRecognizedSource
  | none
  deriving Repr, DecidableEq

def article2870ReliabilityPresumed (source : Article2870PresumptionSource) : Bool :=
  source != .none

structure Article2870NonWitnessStatementFacts where
  declarantDoesNotAppearAsWitness : Bool
  declarantCouldLegallyTestifyToFacts : Bool
  applicationMade : Bool
  adversePartyReceivedNotice : Bool
  courtAuthorized : Bool
  appearanceImpossibleOrUnreasonableToRequire : Bool
  sufficientReliabilityEstablished : Bool
  reliabilityPresumptionSource : Article2870PresumptionSource
  reliabilityPresumptionRebutted : Bool
  deriving Repr

def Article2870NonWitnessStatementFacts.admissible (facts : Article2870NonWitnessStatementFacts) :
    Bool :=
  facts.declarantDoesNotAppearAsWitness && facts.declarantCouldLegallyTestifyToFacts &&
    facts.applicationMade && facts.adversePartyReceivedNotice && facts.courtAuthorized &&
    facts.appearanceImpossibleOrUnreasonableToRequire &&
    (facts.sufficientReliabilityEstablished ||
      (article2870ReliabilityPresumed facts.reliabilityPresumptionSource &&
        !facts.reliabilityPresumptionRebutted))

def article2871PriorStatementAdmissible
    (declarantAppearsAsWitness priorStatementConcernsLegallyTestifiableFacts
      reliabilitySufficientlyGuaranteed : Bool) : Bool :=
  declarantAppearsAsWitness && priorStatementConcernsLegallyTestifiableFacts &&
    reliabilitySufficientlyGuaranteed

inductive Article2872StatementProof where
  | writing (writingProduced : Bool)
  | otherForm (declarantOrPersonWithPersonalKnowledgeTestified
      article2873Or2874ExceptionApplies : Bool)
  deriving Repr, DecidableEq

def Article2872StatementProof.requirementMet : Article2872StatementProof → Bool
  | .writing produced => produced
  | .otherForm personallyKnownTestimony exceptionApplies =>
    personallyKnownTestimony || exceptionApplies

structure Article2873TranscriptFacts where
  recordedInWritingBySomeoneOtherThanDeclarant : Bool
  writingProduced : Bool
  declarantAcknowledgedFaithfulReproduction : Bool
  drawnUpAtDeclarantsRequestOrInPerformanceOfDuties : Bool
  circumstancesSupportPresumptionOfFaithfulReproduction : Bool
  deriving Repr

def Article2873TranscriptFacts.mayProveStatement (facts : Article2873TranscriptFacts) : Bool :=
  facts.recordedInWritingBySomeoneOtherThanDeclarant && facts.writingProduced &&
    (facts.declarantAcknowledgedFaithfulReproduction ||
      (facts.drawnUpAtDeclarantsRequestOrInPerformanceOfDuties &&
        facts.circumstancesSupportPresumptionOfFaithfulReproduction))

inductive Article2874RecordingDocumentKind where
  | ordinaryRecording
  | technologyBasedDocument (thirdParagraphOfSectionFiveApplies : Bool)
  deriving Repr, DecidableEq

def Article2874RecordingDocumentKind.requiresSeparateAuthenticityProof :
    Article2874RecordingDocumentKind → Bool
  | .ordinaryRecording => true
  | .technologyBasedDocument thirdParagraphApplies => thirdParagraphApplies

def article2874ProvedByRecording
    (magneticTapeOrOtherReliableRecordingProduced authenticitySeparatelyProved : Bool)
    (documentKind : Article2874RecordingDocumentKind) : Bool :=
  magneticTapeOrOtherReliableRecordingProduced &&
    (!documentKind.requiresSeparateAuthenticityProof || authenticitySeparatelyProved)

/-- The final criminal judgment suffices as proof of fault in the specified
damages action. Assessment of injury, causation and quantum is separate. -/
def article2874_1CriminalJudgmentSufficesToProveFault
    (damagesActionForInjuryFromCriminalAct copyOfGuiltyJudgmentAgainstPerpetratorFiled
      judgmentFinal : Bool) : Bool :=
  damagesActionForInjuryFromCriminalAct && copyOfGuiltyJudgmentAgainstPerpetratorFiled &&
    judgmentFinal

end QuebecLaw.Evidence
