namespace QuebecLaw.Successions

inductive SuccessionOptionFormalInstrument where
  | notarialActEnMinute
  | recordedJudicialDeclaration
  | other
  deriving Repr, DecidableEq

def SuccessionOptionFormalInstrument.meetsRequiredForm
    (instrument : SuccessionOptionFormalInstrument) : Bool :=
  instrument != .other

inductive Article646RenunciationBasis where
  | express (instrument : SuccessionOptionFormalInstrument)
  | byOperationOfLaw (statutoryRuleDeemsRenunciation : Bool)
  deriving Repr, DecidableEq

def article646RenunciationEstablished : Article646RenunciationBasis → Bool
  | .express instrument => instrument.meetsRequiredForm
  | .byOperationOfLaw statutoryRuleApplies => statutoryRuleApplies

def article647DeemedNeverSuccessor (effectiveRenunciation : Bool) : Bool :=
  effectiveRenunciation

inductive Article648Wording where
  | frenchDisjunction
  | englishConjunction
  deriving Repr, DecidableEq

/-- The official French wording joins the two negative phrases by “ou”.
The English joins them by “and”. These branches evaluate the literal
connectives and leave the governing interpretation open. -/
def article648RenunciationConditionMet (wording : Article648Wording)
    (actEntailingAcceptance finalJudgmentAgainstSuccessorAsHeir : Bool) : Bool :=
  match wording with
  | .frenchDisjunction => !actEntailingAcceptance || !finalJudgmentAgainstSuccessorAsHeir
  | .englishConjunction => !actEntailingAcceptance && !finalJudgmentAgainstSuccessorAsHeir

/-- The period runs from the day the successor's right arose, rather than
from renunciation. Legal computation of the period is supplied. -/
def article649MayAcceptAfterRenunciation
    (effectivePriorRenunciation withinTenYearsOfOriginalRight noOtherPersonAccepted : Bool)
    (instrument : SuccessionOptionFormalInstrument) : Bool :=
  effectivePriorRenunciation && withinTenYearsOfOriginalRight && noOtherPersonAccepted &&
    instrument.meetsRequiredForm

/-- The succession is taken in its actual condition at this acceptance.
This rule saves rights already acquired by third persons in its assets. -/
def article649ThirdPersonAcquiredRightPreserved
    (acceptedAfterRenunciation thirdPersonAlreadyAcquiredRightInSuccessionProperty : Bool) :
    Bool :=
  acceptedAfterRenunciation && thirdPersonAlreadyAcquiredRightInSuccessionProperty

def article650RenunciationDeemed
    (tenYearsSinceRightArose unawareOfHeirshipForPeriod didNotMakeHeirshipKnownForPeriod : Bool) :
    Bool :=
  tenYearsSinceRightArose && (unawareOfHeirshipForPeriod || didNotMakeHeirshipKnownForPeriod)

inductive Article651SuccessionPropertyConduct where
  | abstractedProperty
  | concealedProperty
  | omittedPropertyFromInventory
  | other
  deriving Repr, DecidableEq

/-- Prior acceptance, if any, does not displace this deemed renunciation. -/
def article651RenunciationDeemed (conduct : Article651SuccessionPropertyConduct)
    (actedInBadFaith : Bool) : Bool :=
  actedInBadFaith && conduct != .other

end QuebecLaw.Successions
