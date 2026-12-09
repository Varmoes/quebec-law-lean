namespace QuebecLaw.Obligations

/-- Article 2545 permits an application for nullity for the other party's failure of utmost good faith. -/
def article2545OtherPartyMaySeekNullity (failedUtmostGoodFaithInFormation : Bool) : Bool :=
  failedUtmostGoodFaithInFormation

structure Article2546DisclosureFacts where
  beforeContractFormation : Bool
  circumstanceKnownToInsured : Bool
  materiallyInfluencesPremiumRiskOrAcceptance : Bool
  deriving Repr

/-- Communications made to the insured and information received can supply the knowledge. -/
def Article2546DisclosureFacts.initialDisclosureRequirement
    (facts : Article2546DisclosureFacts) : Bool :=
  facts.beforeContractFormation && facts.circumstanceKnownToInsured &&
    facts.materiallyInfluencesPremiumRiskOrAcceptance

inductive Article2547ExceptionGround where
  | circumstanceDiminishesRisk
  | warrantyMakesDisclosureSuperfluous
  | matterOfNotoriety
  | insurerKnowsCircumstance
  | insurerWaivedInformation
  | noEstablishedException
  deriving Repr, DecidableEq

inductive Article2547InquiryReading where
  | absenceOfInquiryRequiredForAllExceptions
  | absenceRequiredForRiskReductionAndWarrantyOnly
  deriving Repr, DecidableEq

/-- Exposes the two readings of the reach of the article's opening inquiry qualification. -/
def article2547DisclosureExcused (reading : Article2547InquiryReading)
    (insurerInquired : Bool) (ground : Article2547ExceptionGround) : Bool :=
  match ground with
  | .circumstanceDiminishesRisk | .warrantyMakesDisclosureSuperfluous => !insurerInquired
  | .matterOfNotoriety | .insurerKnowsCircumstance | .insurerWaivedInformation =>
    !insurerInquired || reading == .absenceRequiredForRiskReductionAndWarrantyOnly
  | .noEstablishedException => false

def Article2546DisclosureFacts.mustDisclose (facts : Article2546DisclosureFacts)
    (reading : Article2547InquiryReading) (insurerInquired : Bool)
    (ground : Article2547ExceptionGround) : Bool :=
  facts.initialDisclosureRequirement && !article2547DisclosureExcused reading insurerInquired ground

inductive Article2548Representation where
  | statementOfFact (deviationMaterialToInsurerJudgment : Bool)
  | expectationOrBelief (madeInGoodFaith : Bool)
  deriving Repr, DecidableEq

def Article2548Representation.deemedTrue (representation : Article2548Representation) : Bool :=
  match representation with
  | .statementOfFact deviationMaterial => !deviationMaterial
  | .expectationOrBelief goodFaith => goodFaith

structure Article2549RepresentativeEffect where
  sameDisclosureAndRepresentationObligations : Bool
  omissionNotAttributableBecauseKnowledgeArrivedTooLate : Bool
  deriving Repr, DecidableEq

/-- The late-knowledge exception concerns attribution to the representative. -/
def article2549RepresentativeEffect (insuranceEffectedByInsuredRepresentative
    insuredLearnedTooLateToCommunicateCircumstance : Bool) : Article2549RepresentativeEffect :=
  ⟨insuranceEffectedByInsuredRepresentative,
    insuranceEffectedByInsuredRepresentative && insuredLearnedTooLateToCommunicateCircumstance⟩

inductive Article2550Actor where
  | insured
  | insurer
  | insuredRepresentative
  | insurerRepresentative
  | other
  deriving Repr, DecidableEq

def article2550KnowledgeImputed (actor : Article2550Actor)
    (oughtToKnowInOrdinaryCourseOfBusiness : Bool) : Bool :=
  actor != .other && oughtToKnowInOrdinaryCourseOfBusiness

def article2551MayCorrectOrWithdrawRepresentation (beforeContractFormation : Bool) : Bool :=
  beforeContractFormation

/-- A qualifying omission or misrepresentation can support the insurer's claim without a causal link to loss. -/
def article2552NullityGround (qualifyingOmissionOrMisrepresentationByInsured
    insurerSeeksNullity : Bool) : Bool :=
  qualifyingOmissionOrMisrepresentationByInsured && insurerSeeksNullity

inductive Article2553Undertaking where
  | affirmsStateOfFacts
  | deniesStateOfFacts
  | promisesActWillBeDone
  | promisesActWillNotBeDone
  | promisesConditionWillBeFulfilled
  | other
  deriving Repr, DecidableEq

structure Article2553WarrantyEffect where
  warrantyEstablishedUnderThisRule : Bool
  impliesStateOfFactsWillNotVary : Bool
  deriving Repr, DecidableEq

def article2553WarrantyEffect (undertakingByInsured : Bool) (undertaking : Article2553Undertaking) :
    Article2553WarrantyEffect :=
  if !undertakingByInsured then ⟨false, false⟩
  else
    match undertaking with
    | .affirmsStateOfFacts | .deniesStateOfFacts => ⟨true, true⟩
    | .promisesActWillBeDone | .promisesActWillNotBeDone |
      .promisesConditionWillBeFulfilled => ⟨true, false⟩
    | .other => ⟨false, false⟩

/-- Exact compliance is required irrespective of materiality. The loss must follow the breach. -/
def article2554InsurerDischargedForLoss (warrantyRequiredAtBreach compliedExactly
    lossOccurredAfterBreach : Bool) : Bool :=
  warrantyRequiredAtBreach && !compliedExactly && lossOccurredAfterBreach

theorem article2554_insurerDischargedForLoss_iff (required complied afterBreach : Bool) :
    article2554InsurerDischargedForLoss required complied afterBreach = true ↔
      required = true ∧ complied = false ∧ afterBreach = true := by
  simp [article2554InsurerDischargedForLoss, and_assoc]

/-- Cure before the loss does not undo the discharge under article 2554. -/
def article2554CureBeforeLossAvailableAsDefense : Bool := false

inductive Article2555WarrantyStatus where
  | becameUnlawful
  | ceasedToApplyFollowingChangeOfCircumstances
  | neitherExceptionEstablished
  deriving Repr, DecidableEq

def Article2555WarrantyStatus.complianceRequired (status : Article2555WarrantyStatus) : Bool :=
  match status with
  | .becameUnlawful | .ceasedToApplyFollowingChangeOfCircumstances => false
  | .neitherExceptionEstablished => true

inductive Article2556ExpressWarrantyLocation where
  | writtenInPolicy
  | documentIncorporatedByRider
  | elsewhere
  deriving Repr, DecidableEq

def Article2556ExpressWarrantyLocation.meetsFormRequirement
    (location : Article2556ExpressWarrantyLocation) : Bool :=
  match location with
  | .writtenInPolicy | .documentIncorporatedByRider => true
  | .elsewhere => false

def article2556ImpliedWarrantyDisplaced (effectiveExpressWarrantyExists
    expressAndImpliedInconsistent : Bool) : Bool :=
  effectiveExpressWarrantyExists && expressAndImpliedInconsistent

end QuebecLaw.Obligations
