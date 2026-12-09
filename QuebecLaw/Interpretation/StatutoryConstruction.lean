namespace QuebecLaw.Interpretation

def section38OtherRuleNotExcludedForOmission (otherwiseApplicable compatibleWithInterpretationAct :
    Bool) : Bool :=
  otherwiseApplicable && compatibleWithInterpretationAct

inductive Section39StatuteClass where
  | publicStatute
  | privateStatute
  deriving Repr, DecidableEq

def section39StatuteClass (declaredPrivate : Bool) : Section39StatuteClass :=
  if declaredPrivate then .privateStatute else .publicStatute

inductive Section39Consequence where
  | everyoneBoundToTakeCognizance
  | mustBePleaded
  deriving Repr, DecidableEq

def section39Consequence : Section39StatuteClass → Section39Consequence
  | .publicStatute => .everyoneBoundToTakeCognizance
  | .privateStatute => .mustBePleaded

def section40PreambleIncludedAndInformsPurportAndObject (isStatutoryPreamble : Bool) : Bool :=
  isStatutoryPreamble

def section40FrenchStatusCondition (doubt interpretationImpairsStatusOfFrench : Bool) : Bool :=
  !doubt || !interpretationImpairsStatusOfFrench

def section40_1FrenchLanguageRightRespected (rightConferredByCharterToProtectFrench
    interpretationSuppressesOrLimitsEnjoymentOrExercise : Bool) : Bool :=
  !rightConferredByCharterToProtectFrench || !interpretationSuppressesOrLimitsEnjoymentOrExercise

def section40_2PresumedToPermitFrenchAlone (performingObligationPrescribedByAct : Bool) : Bool :=
  performingObligationPrescribedByAct

def section40_3FrenchPromotingConstruction (promotesUseAndProtectionOfFrench : Bool) : Bool :=
  promotesUseAndProtectionOfFrench

inductive Section41DeemedPurpose where
  | recognizeRights
  | imposeObligations
  | furtherExerciseOfRights
  | remedyInjustice
  | secureBenefit
  deriving Repr, DecidableEq

def section41DeemedPurposes : List Section41DeemedPurpose :=
  [.recognizeRights, .imposeObligations, .furtherExerciseOfRights, .remedyInjustice, .secureBenefit]

structure Section41ConstructionFacts where
  fairLargeAndLiberal : Bool
  attainsObject : Bool
  givesEffectInAccordanceWithIntentMeaningAndSpirit : Bool
  deriving Repr

def section41ConstructionCompliant (facts : Section41ConstructionFacts) : Bool :=
  facts.fairLargeAndLiberal && facts.attainsObject &&
    facts.givesEffectInAccordanceWithIntentMeaningAndSpirit

def section41_1WholeActConstructionCompliant (meaningResultsFromWholeAct
    givesEffectToProvision : Bool) : Bool :=
  meaningResultsFromWholeAct && givesEffectToProvision

inductive Section41_2RefusalGround where
  | silence
  | obscurity
  | insufficiency
  | other
  deriving Repr, DecidableEq

def section41_2GroundCannotJustifyRefusal (ground : Section41_2RefusalGround) : Bool :=
  ground != .other

def section41_3NullityFollows (lawProhibitive _nullityExpresslyPronounced : Bool) : Bool :=
  lawProhibitive

def section41_4ContractualDerogationInvalid (privateAgreement contravenesPublicOrderLaw : Bool) :
    Bool :=
  privateAgreement && contravenesPublicOrderLaw

def section42StateRightsAffected (statutePurportsToAffectStateRights
    stateRightsExpresslyIncluded : Bool) : Bool :=
  statutePurportsToAffectStateRights && stateRightsExpresslyIncluded

def section42ThirdPersonRightsProtected (statuteLocalAndPrivate
    thirdPersonRightsSpecificallyMentioned : Bool) : Bool :=
  statuteLocalAndPrivate && !thirdPersonRightsSpecificallyMentioned

def section43SectionReferenceIsInternal (actInCompilation referenceToSection
    chapterSpecified : Bool) : Bool :=
  actInCompilation && referenceToSection && !chapterSpecified

/-- The citation's reference order is supplied by the caller. Separate
comparisons preserve inclusive bounds without treating section identifiers
such as 40.1 as arithmetic numbers. -/
def section44SectionWithinReferencedRange (comparedWithFirst comparedWithLast : Ordering) :
    Bool :=
  comparedWithFirst != .lt && comparedWithLast != .gt

inductive Section45Purpose where
  | confirming
  | validating
  | legalizing
  | interpreting
  | other
  deriving Repr, DecidableEq

def section45NullificationBarApplies (provisionInQuebecAct targetIsAnAct : Bool)
    (targetActsPurpose : Section45Purpose) : Bool :=
  provisionInQuebecAct && targetIsAnAct && targetActsPurpose != .other

end QuebecLaw.Interpretation
