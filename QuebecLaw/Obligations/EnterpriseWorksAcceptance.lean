namespace QuebecLaw.Obligations

inductive FixedPriceVarianceClaim where
  | clientDemandsReductionForLessWorkOrCost
  | providerDemandsIncreaseForMoreWorkOrCost
  deriving Repr, DecidableEq

/-- The stated work or cost variance alone does not justify varying a fixed price. -/
def FixedPriceVarianceClaim.barredUnderArticle2109 (_claim : FixedPriceVarianceClaim) : Bool :=
  true

/-- Assumes a fixed-price contract and a change to the original performance conditions. -/
def article2109PriceRemainsAgreed (partiesAgreedOtherwise : Bool) : Bool :=
  !partiesAgreedOtherwise

/-- Completion triggers the client's duty to accept under article 2110. -/
def article2110WorkCompleted (workProduced readyForIntendedUse : Bool) : Bool :=
  workProduced && readyForIntendedUse

inductive WorkAcceptanceDeclaration where
  | withReservation
  | withoutReservation
  | none
  deriving Repr, DecidableEq

def WorkAcceptanceDeclaration.acceptedUnderArticle2110
    (declaration : WorkAcceptanceDeclaration) : Bool :=
  match declaration with
  | .withReservation | .withoutReservation => true
  | .none => false

/-- Article 2111 bars requiring payment before acceptance, without deciding all grounds of exigibility. -/
def article2111PaymentPremature (workAccepted : Bool) : Bool :=
  !workAccepted

structure Article2111WithholdingFacts where
  atTimeOfPayment : Bool
  clientReservedApparentDefectOrPoorWorkmanshipAtAcceptance : Bool
  repairsOrCorrectionsOutstanding : Bool
  amountAppropriateToMeetReservations : Bool
  contractorFurnishedSufficientSecurity : Bool
  deriving Repr

def Article2111WithholdingFacts.mayWithhold (facts : Article2111WithholdingFacts) : Bool :=
  facts.atTimeOfPayment && facts.clientReservedApparentDefectOrPoorWorkmanshipAtAcceptance &&
    facts.repairsOrCorrectionsOutstanding && facts.amountAppropriateToMeetReservations &&
    !facts.contractorFurnishedSufficientSecurity

inductive Article2112Assessor where
  | noExpertRequiredUnderThisRule
  | expertDesignatedByParties
  | expertDesignatedByCourt
  deriving Repr, DecidableEq

/-- The dispute concerns the withholding and the work left to complete. -/
def article2112Assessor (assessmentDisputed partiesDesignatedExpert : Bool) : Article2112Assessor :=
  if assessmentDisputed then
    if partiesDesignatedExpert then .expertDesignatedByParties else .expertDesignatedByCourt
  else .noExpertRequiredUnderThisRule

/-- Acceptance without reservation preserves remedies for hidden defects or workmanship. -/
def article2113RemediesPreserved (acceptedWithoutReservation nonapparentDefectOrPoorWorkmanship :
    Bool) : Bool :=
  acceptedWithoutReservation && nonapparentDefectOrPoorWorkmanship

/-- Successively performed work can be accepted in parts. -/
def article2114MayAcceptInParts (workPerformedInSuccessivePhases : Bool) : Bool :=
  workPerformedInSuccessivePhases

def article2114PhasePricePayable (phaseDelivered phaseAccepted : Bool) : Bool :=
  phaseDelivered && phaseAccepted

def article2114PhaseAcceptancePresumed (phasePaid merelyPaymentOnAccount : Bool) : Bool :=
  phasePaid && !merelyPaymentOnAccount

structure Article2115LossFacts where
  lossOccurredBeforeDelivery : Bool
  propertySuppliedByClient : Bool
  lossCausedByClientFault : Bool
  clientInDefaultForNotReceiving : Bool
  lossCausedByContractorFaultOrOtherFailure : Bool
  lossCausedByInherentOrUndetectablePropertyDefect : Bool
  deriving Repr

/-- The separate client-supplied property branch tests fault or other failure by the contractor. -/
def Article2115LossFacts.contractorLiableUnderArticle2115 (facts : Article2115LossFacts) : Bool :=
  facts.lossOccurredBeforeDelivery &&
    if facts.propertySuppliedByClient then facts.lossCausedByContractorFaultOrOtherFailure
    else !facts.lossCausedByClientFault && !facts.clientInDefaultForNotReceiving

/-- The second paragraph alone is modeled here, for loss involving client-supplied property. -/
def Article2115LossFacts.contractorMayClaimPriceUnderClientPropertyRule
    (facts : Article2115LossFacts) : Bool :=
  facts.lossOccurredBeforeDelivery && facts.propertySuppliedByClient &&
    (facts.lossCausedByInherentOrUndetectablePropertyDefect || facts.lossCausedByClientFault)

inductive Article2116PrescriptionAnchor where
  | completionOfWork
  deriving Repr, DecidableEq

/-- Completion anchors prescription between the parties, including reserved work. -/
def article2116PrescriptionAnchor : Article2116PrescriptionAnchor :=
  .completionOfWork

/-- Includes progress, material or work quality, and expenses incurred to date. -/
def article2117ClientMayInspect (duringConstructionOrRenovationOfImmovable
    examinationInterferesWithWork : Bool) : Bool :=
  duringConstructionOrRenovationOfImmovable && !examinationInterferesWithWork

inductive Article2118Participant where
  | contractorWithinScope
  | architectEngineerOrProfessionalTechnologistWhoDirectedOrSupervised
  | subcontractorAsToOwnWork
  | other
  deriving Repr, DecidableEq

inductive Article2118Cause where
  | faultyDesign
  | faultyConstruction
  | faultyProduction
  | defectInGround
  deriving Repr, DecidableEq

def Article2118Participant.solidarilyLiableUnderArticle2118 (participant : Article2118Participant)
    (lossWithinFiveYearsOfCompletion participantRelievedFromLiability : Bool)
    (qualifyingLossCause : Option Article2118Cause) : Bool :=
  participant != .other && lossWithinFiveYearsOfCompletion && qualifyingLossCause.isSome &&
    !participantRelievedFromLiability

inductive Article2119ParticipantProof where
  | professional (defectNotFromErrorOrDefectInOpinionOrPlans
      defectNotFromFailureInDirectionOrSupervision : Bool)
  | contractor (defectCausedByErrorOrDefectInClientSelectedProfessionalsOpinionOrPlans : Bool)
  | subcontractor (defectFromContractorsDecisionsOrProfessionalsOpinionOrPlans : Bool)
  deriving Repr

/--
The common ground concerns client-imposed choice of land, materials,
subcontractors, experts or construction methods and requires causal proof.
-/
def Article2119ParticipantProof.relievedFromLiability (proof : Article2119ParticipantProof)
    (provedDefectResultedFromCoveredClientImposedDecision : Bool) : Bool :=
  provedDefectResultedFromCoveredClientImposedDecision ||
    match proof with
    | .professional excludesExpertError excludesSupervisionFailure =>
      excludesExpertError && excludesSupervisionFailure
    | .contractor qualifyingProof => qualifyingProof
    | .subcontractor qualifyingProof => qualifyingProof

end QuebecLaw.Obligations
