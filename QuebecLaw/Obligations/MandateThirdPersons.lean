namespace QuebecLaw.Obligations

inductive Article2157ContractingCapacity where
  | ownName
  | inMandatorsNameAndOnBehalf (withinMandateLimits : Bool)
  deriving Repr, DecidableEq

/-- Personal liability under art. 2157 alone. Rights against the mandator remain separate. -/
def Article2157ContractingCapacity.mandataryPersonallyBound
    (capacity : Article2157ContractingCapacity) : Option Bool :=
  match capacity with
  | .ownName => some true
  | .inMandatorsNameAndOnBehalf true => some false
  | .inMandatorsNameAndOnBehalf false => none

def article2158MandataryPersonallyBound (exceededPowers thirdPersonSufficientlyAwareOfMandate
    mandatorRatifiedActs : Bool) : Bool :=
  exceededPowers && !thirdPersonSufficientlyAwareOfMandate && !mandatorRatifiedActs

theorem article2158_personalLiability_iff (exceeded aware ratified : Bool) :
    article2158MandataryPersonallyBound exceeded aware ratified = true ↔
      exceeded = true ∧ aware = false ∧ ratified = false := by
  simp [article2158MandataryPersonallyBound, and_assoc]

inductive Article2159DisclosedMandatorStatus where
  | insolvent
  | minor
  | adultUnderTutorship
  | underProtectionMandate
  deriving Repr, DecidableEq

structure Article2159DisclosureFacts where
  agreedToRevealIdentityWithinFixedPeriod : Bool
  revealedIdentityWithinAgreedPeriod : Bool
  boundToWithholdMandatorsName : Bool
  knownStatusOfDisclosedMandator : Option Article2159DisclosedMandatorStatus
  mentionedKnownStatusToThirdPerson : Bool
  deriving Repr

def Article2159DisclosureFacts.mandataryPersonallyBound (facts : Article2159DisclosureFacts) :
    Bool :=
  (facts.agreedToRevealIdentityWithinFixedPeriod && !facts.revealedIdentityWithinAgreedPeriod) ||
    facts.boundToWithholdMandatorsName ||
    (facts.knownStatusOfDisclosedMandator.isSome && !facts.mentionedKnownStatusToThirdPerson)

inductive Article2160MandataryAct where
  | performedWithinMandate (mandataryAloneBoundByAgreementOrUsage : Bool)
  | exceededMandateLimits (mandatorRatified : Bool)
  | other
  deriving Repr, DecidableEq

def Article2160MandataryAct.bindsMandator (act : Article2160MandataryAct) : Bool :=
  match act with
  | .performedWithinMandate mandataryAloneBound => !mandataryAloneBound
  | .exceededMandateLimits ratified => ratified
  | .other => false

/-- For acts of a substitute appointed by the mandatary. -/
def article2161MayRepudiateSubstituteActs (mandatorSufferedInjury
    mandatorAuthorizedSubstitution substitutionWarrantedByInterestOrCircumstances : Bool) :
    Bool :=
  mandatorSufferedInjury &&
    (!mandatorAuthorizedSubstitution || !substitutionWarrantedByInterestOrCircumstances)

structure Article2162PostTerminationAct where
  performedAfterTerminationInExecutionAndWithinLimits : Bool
  necessaryConsequenceOfPriorActs : Bool
  couldNotBeDeferredWithoutRiskOfLoss : Bool
  thirdPersonUnawareOfTermination : Bool
  deriving Repr

inductive Article2162LiableParty where
  | mandator
  | mandatorsHeirs
  deriving Repr, DecidableEq

def Article2162PostTerminationAct.liableParty (facts : Article2162PostTerminationAct)
    (mandatorDied : Bool) : Option Article2162LiableParty :=
  if facts.performedAfterTerminationInExecutionAndWithinLimits &&
      (facts.necessaryConsequenceOfPriorActs || facts.couldNotBeDeferredWithoutRiskOfLoss ||
        facts.thirdPersonUnawareOfTermination) then
    some (if mandatorDied then .mandatorsHeirs else .mandator)
  else none

structure Article2163ApparentMandateFacts where
  allowedBeliefThatOtherWasMandatary : Bool
  thirdPersonContractedWithOtherInGoodFaith : Bool
  errorForeseeableInCircumstances : Bool
  tookAppropriateMeasuresToPreventError : Bool
  deriving Repr

/-- Whether the person who allowed the appearance is liable as if there had been a mandate. -/
def Article2163ApparentMandateFacts.liableAsIfMandate (facts : Article2163ApparentMandateFacts) :
    Bool :=
  facts.allowedBeliefThatOtherWasMandatary && facts.thirdPersonContractedWithOtherInGoodFaith &&
    !(facts.errorForeseeableInCircumstances && facts.tookAppropriateMeasuresToPreventError)

def article2164MandatorLiableForInjury (injuryCausedByMandataryFaultInPerformance
    mandataryWasSubordinate mandatorProvedInjuryCouldNotBePrevented : Bool) : Bool :=
  injuryCausedByMandataryFaultInPerformance &&
    (mandataryWasSubordinate || !mandatorProvedInjuryCouldNotBePrevented)

inductive Article2165ProceduralRoute where
  | directAction
  | interventionInMandatarysProceeding
  deriving Repr, DecidableEq

/-- The own-name contract concerns an obligation owed by the third person to the mandatary. -/
def article2165ProceduralRoute (mandatorDisclosedMandateToThirdPerson
    obligationContractedWithMandataryInOwnName mandataryAlreadyInstitutedProceedings : Bool) :
    Option Article2165ProceduralRoute :=
  if mandatorDisclosedMandateToThirdPerson && obligationContractedWithMandataryInOwnName then
    some (if mandataryAlreadyInstitutedProceedings then .interventionInMandatarysProceeding
          else .directAction)
  else none

inductive Article2165Defence where
  | mandateInconsistentWithContract
  | defenceAgainstMandator
  | defenceAgainstMandatary
  deriving Repr, DecidableEq

/-- The inputs report which of the third person's possible defences has been assessed as available. -/
def article2165AvailableDefences (mandateIncompatibleWithTermsOrNature
    defenceOpposableToMandator defenceOpposableToMandatary : Bool) : List Article2165Defence :=
  (if mandateIncompatibleWithTermsOrNature then [.mandateInconsistentWithContract] else []) ++
    (if defenceOpposableToMandator then [.defenceAgainstMandator] else []) ++
    (if defenceOpposableToMandatary then [.defenceAgainstMandatary] else [])

end QuebecLaw.Obligations
