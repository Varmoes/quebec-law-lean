namespace QuebecLaw.PrivateInternationalLaw

def article3134DefaultQuebecJurisdiction (noSpecialProvision defendantDomiciledInQuebec : Bool) :
    Bool :=
  noSpecialProvision && defendantDomiciledInQuebec

/-- The discretionary exception applies only on a party's application. -/
def article3135AuthorityMayDeclineJurisdiction (quebecAuthorityHasJurisdiction
    partyApplied authorityFindsOtherStateBetterPlaced exceptionalCase : Bool) : Bool :=
  quebecAuthorityHasJurisdiction && partyApplied && authorityFindsOtherStateBetterPlaced &&
    exceptionalCase

/-- Forum of necessity where the ordinary jurisdiction rules do not confer jurisdiction. -/
def article3136AuthorityMayHearDespiteNoOrdinaryJurisdiction (noOrdinaryQuebecJurisdiction
    sufficientConnectionWithQuebec foreignProceedingsImpossible
    foreignProceedingsCannotReasonablyBeRequired : Bool) : Bool :=
  noOrdinaryQuebecJurisdiction && sufficientConnectionWithQuebec &&
    (foreignProceedingsImpossible || foreignProceedingsCannotReasonablyBeRequired)

inductive Article3137ForeignProceeding where
  | alreadyPending (mayResultInDecisionRecognizableInQuebec : Bool)
  | alreadyDecided (decisionRecognizableInQuebec : Bool)
  | none
  deriving Repr

structure Article3137StayFacts where
  partyApplied : Bool
  quebecActionBrought : Bool
  samePartiesFactsAndSubject : Bool
  foreignProceeding : Article3137ForeignProceeding
  deriving Repr

def Article3137StayFacts.authorityMayStay (facts : Article3137StayFacts) : Bool :=
  let foreignConditionMet := match facts.foreignProceeding with
    | .alreadyPending recognizable | .alreadyDecided recognizable => recognizable
    | .none => false
  facts.partyApplied && facts.quebecActionBrought && facts.samePartiesFactsAndSubject &&
    foreignConditionMet

inductive Article3138Measure where
  | provisional
  | conservatory
  | other
  deriving Repr, DecidableEq

/-- This authority does not depend on jurisdiction over the merits. -/
def Article3138Measure.withinStatutoryScope (measure : Article3138Measure) : Bool :=
  measure != .other

inductive Article3139Demand where
  | incidental
  | crossDemand
  | unrelated
  deriving Repr, DecidableEq

def Article3139Demand.quebecJurisdictionFromPrincipal (demand : Article3139Demand)
    (quebecJurisdictionOnPrincipal : Bool) : Bool :=
  quebecJurisdictionOnPrincipal && demand != .unrelated

/-- Québec presence or situs must relate to the person or property being protected. -/
def article3140AuthorityMayTakeProtectionMeasure (emergency seriousInconvenience
    protectsPersonPresentOrPropertySituatedInQuebec authorityConsidersMeasureNecessary :
    Bool) : Bool :=
  (emergency || seriousInconvenience) && protectsPersonPresentOrPropertySituatedInQuebec &&
    authorityConsidersMeasureNecessary

def article3141QuebecJurisdiction (classifiedPersonalExtrapatrimonialAndFamilyAction
    concernedPersonDomiciledInQuebec : Bool) : Bool :=
  classifiedPersonalExtrapatrimonialAndFamilyAction && concernedPersonDomiciledInQuebec

/-- Applies to an action concerning custody of the child. -/
def article3142CustodyJurisdiction (childDomiciledInQuebec : Bool) : Bool :=
  childDomiciledInQuebec

inductive Article3143SupportMatter where
  | supportAction
  | foreignSupportJudgmentReview (judgmentRecognizableInQuebec : Bool)
  deriving Repr

def Article3143SupportMatter.quebecJurisdiction (matter : Article3143SupportMatter)
    (partyDomiciledOrResidesInQuebec : Bool) : Bool :=
  partyDomiciledOrResidesInQuebec && match matter with
    | .supportAction => true
    | .foreignSupportJudgmentReview recognizable => recognizable

inductive Article3144UnionMatter where
  | marriageNullity
  | civilUnionDissolution
  | civilUnionNullity
  | other
  deriving Repr, DecidableEq

def Article3144UnionMatter.quebecJurisdiction (matter : Article3144UnionMatter)
    (spouseDomiciledOrResidesInQuebec solemnizedInQuebec : Bool) : Bool :=
  matter != .other && (spouseDomiciledOrResidesInQuebec || solemnizedInQuebec)

inductive Article3145UnionEffects where
  | marriage
  | civilUnion
  | parentalUnion
  deriving Repr, DecidableEq

/-- The covered effects include those that bind regardless of regime or are nonderogable. -/
def Article3145UnionEffects.quebecJurisdiction (_effects : Article3145UnionEffects)
    (spouseDomiciledOrResidesInQuebec : Bool) : Bool :=
  spouseDomiciledOrResidesInQuebec

/-- The domicile or residence connection is tested when the proceeding begins. -/
def article3146SeparationJurisdiction (spouseDomiciledOrResidedInQuebecAtInstitution : Bool) :
    Bool :=
  spouseDomiciledOrResidedInQuebecAtInstitution

inductive Article3147Matter where
  | filiation (parentDomiciledInQuebec : Bool)
  | adoption (plaintiffDomiciledInQuebec : Bool)
  deriving Repr

def Article3147Matter.quebecJurisdiction (matter : Article3147Matter)
    (childDomiciledInQuebec : Bool) : Bool :=
  childDomiciledInQuebec || match matter with
    | .filiation parentDomiciled => parentDomiciled
    | .adoption plaintiffDomiciled => plaintiffDomiciled

end QuebecLaw.PrivateInternationalLaw
