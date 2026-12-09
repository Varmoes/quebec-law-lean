namespace QuebecLaw.Obligations

/-- These duties concern a mandatary who accepted the mandate. -/
structure Article2138PerformanceFacts where
  fulfillsAcceptedMandate : Bool
  actsWithPrudenceAndDiligence : Bool
  actsHonestlyAndLoyally : Bool
  actsInMandatorsBestInterest : Bool
  avoidsConflictingPersonalInterest : Bool
  deriving Repr

def Article2138PerformanceFacts.complies (facts : Article2138PerformanceFacts) : Bool :=
  facts.fulfillsAcceptedMandate && facts.actsWithPrudenceAndDiligence &&
    facts.actsHonestlyAndLoyally && facts.actsInMandatorsBestInterest &&
    facts.avoidsConflictingPersonalInterest

def article2139ProgressReportRequired (mandateOngoing mandatorRequested
    circumstancesWarrantReport : Bool) : Bool :=
  mandateOngoing && (mandatorRequested || circumstancesWarrantReport)

/-- Fulfillment requires informing the mandator without delay. -/
def article2139CompletionNoticeWithoutDelayRequired (mandateFulfilled : Bool) : Bool :=
  mandateFulfilled

inductive Article2140PerformanceRoute where
  | mustPerformPersonally
  | mayUseAuthorizedSubstitute
  | mustAppointSubstitute
  deriving Repr, DecidableEq

structure Article2140SubstitutionFacts where
  mandatorAuthorizedSubstitution : Bool
  unforeseenCircumstancesPreventPerformance : Bool
  unableToNotifyMandatorInDueTime : Bool
  mandatorsInterestsRequireSubstitution : Bool
  deriving Repr

def Article2140SubstitutionFacts.performanceRoute (facts : Article2140SubstitutionFacts) :
    Article2140PerformanceRoute :=
  if facts.unforeseenCircumstancesPreventPerformance && facts.unableToNotifyMandatorInDueTime &&
      facts.mandatorsInterestsRequireSubstitution then .mustAppointSubstitute
  else if facts.mandatorAuthorizedSubstitution then .mayUseAuthorizedSubstitute
  else .mustPerformPersonally

inductive Article2141SubstitutionAccountability where
  | substituteActsTreatedAsOwn
  | careInSelectionAndInstructions
  deriving Repr, DecidableEq

def article2141MandataryAccountability (substitutionAuthorized : Bool) :
    Article2141SubstitutionAccountability :=
  if substitutionAuthorized then .careInSelectionAndInstructions else .substituteActsTreatedAsOwn

/-- The mandator's direct action against an appointed substitute does not depend on authorization. -/
def article2141MandatorHasDirectActionAgainstSubstitute (substituteAppointed : Bool) : Bool :=
  substituteAppointed

def article2142AssistancePermitted (mandatorProhibits usageProhibits : Bool) : Bool :=
  !mandatorProhibits && !usageProhibits

/-- Assistance and delegation under art. 2142 do not displace responsibility for the assistant. -/
def article2142MandataryRemainsLiableForActs (actsPerformedByAssistant : Bool) : Bool :=
  actsPerformedByAssistant

structure Article2143DoubleMandateFacts where
  acceptedRepresentationForSameActWithActualOrPossibleConflict : Bool
  usageDispensesWithNotice : Bool
  eachMandatorKnowsOfDoubleMandate : Bool
  deriving Repr

def Article2143DoubleMandateFacts.noticeToEachMandatorRequired
    (facts : Article2143DoubleMandateFacts) : Bool :=
  facts.acceptedRepresentationForSameActWithActualOrPossibleConflict &&
    !facts.usageDispensesWithNotice && !facts.eachMandatorKnowsOfDoubleMandate

def Article2143DoubleMandateFacts.mustActImpartially
    (facts : Article2143DoubleMandateFacts) : Bool :=
  facts.acceptedRepresentationForSameActWithActualOrPossibleConflict

/-- Applies to the affected mandator in a qualifying double mandate. -/
def article2143MaySeekNullity (mandatorCouldNotKnowOfDoubleMandate
    mandatorSufferedResultingInjury : Bool) : Bool :=
  mandatorCouldNotKnowOfDoubleMandate && mandatorSufferedResultingInjury

structure Article2144JointMandateFacts where
  mandatariesNamedTogetherForSameMatter : Bool
  allAccepted : Bool
  mandateExpresslyOrImplicitlyAllowsSeparateAction : Bool
  deriving Repr

def Article2144JointMandateFacts.isEffective (facts : Article2144JointMandateFacts) : Bool :=
  facts.mandatariesNamedTogetherForSameMatter && facts.allAccepted

def Article2144JointMandateFacts.mustActJointly (facts : Article2144JointMandateFacts) : Bool :=
  facts.isEffective && !facts.mandateExpresslyOrImplicitlyAllowsSeparateAction

def Article2144JointMandateFacts.solidarilyBound (facts : Article2144JointMandateFacts) : Bool :=
  facts.isEffective

def article2145ExceedsPowers (aloneExercisedPowersAssignedJointly
    mannerMoreAdvantageousToMandatorThanAgreed : Bool) : Bool :=
  aloneExercisedPowersAssignedJointly && !mannerMoreAdvantageousToMandatorThanAgreed

inductive Article2146SelfBenefitUse where
  | information (enrichment : Nat)
  | propertyOtherThanMoney (appropriateRent : Nat)
  | sums (interest : Nat)
  deriving Repr, DecidableEq

structure Article2146SelfBenefitFacts where
  useForOwnBenefitOfInformationOrPropertyFromMandate :
    Option Article2146SelfBenefitUse
  mandatorConsented : Bool
  useArisesFromLawOrMandate : Bool
  deriving Repr

/-- The additional indemnity uses assessed values. Any indemnity for injury is separate. -/
def Article2146SelfBenefitFacts.additionalIndemnity (facts : Article2146SelfBenefitFacts) :
    Option Nat :=
  if facts.mandatorConsented || facts.useArisesFromLawOrMandate then none
  else facts.useForOwnBenefitOfInformationOrPropertyFromMandate.map fun use =>
    match use with
    | .information enrichment => enrichment
    | .propertyOtherThanMoney rent => rent
    | .sums interest => interest

/-- Becoming a party may occur directly or through an intermediary. -/
def article2147SelfContractViolatesRule (mandataryBecamePartyToActUndertakenForMandator
    mandatorAuthorized mandatorKnewOfContractingRole : Bool) : Bool :=
  mandataryBecamePartyToActUndertakenForMandator && !mandatorAuthorized &&
    !mandatorKnewOfContractingRole

def article2147MayInvokeResultingNullity (violationEstablished claimantIsMandator : Bool) :
    Bool :=
  violationEstablished && claimantIsMandator

/-- The court has discretion when assessing liability under a gratuitous mandate. -/
def article2148MayReduceDamages (mandateGratuitous : Bool) : Bool :=
  mandateGratuitous

end QuebecLaw.Obligations
