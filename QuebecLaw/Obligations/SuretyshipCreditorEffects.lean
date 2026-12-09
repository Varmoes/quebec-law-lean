import QuebecLaw.Obligations.SuretyshipFormation

namespace QuebecLaw.Obligations

inductive Article2345InformationSubject where
  | contentOfPrincipalObligation
  | termsAndConditionsOfPrincipalObligation
  | progressOfPrincipalObligationPerformance
  | other
  deriving Repr, DecidableEq

def article2345CreditorMustInform (suretyRequested informationUseful : Bool)
    (subject : Article2345InformationSubject) : Bool :=
  suretyRequested && informationUseful && (subject != .other)

/-- Determines whether the principal debtor's failure triggers the surety's duty to perform. -/
def article2346SuretyMustPerform (debtorFailedToPerform : Bool) : Bool :=
  debtorFailedToPerform

inductive Article2352Undertaking where
  | solidarySuretyWithPrincipalDebtor
  | solidaryCoDebtorWithPrincipalDebtor
  | other
  deriving Repr, DecidableEq

inductive Article2352Effect where
  | barsDiscussionAndDivisionAndAppliesCompatibleSolidaryDebtRules
  | outsideSpecialRule
  deriving Repr, DecidableEq

def Article2352Undertaking.effect (undertaking : Article2352Undertaking) : Article2352Effect :=
  match undertaking with
  | .solidarySuretyWithPrincipalDebtor | .solidaryCoDebtorWithPrincipalDebtor =>
    .barsDiscussionAndDivisionAndAppliesCompatibleSolidaryDebtRules
  | .other => .outsideSpecialRule

inductive Article2347Surety where
  | direct (source : SuretyshipSource)
  | suretyOfJudicialSurety
  deriving Repr, DecidableEq

inductive Article2347DiscussionAvailability where
  | benefitAvailableUnlessFurtherBarApplies
  | barredAsToPrincipalDebtorAndJudicialSurety
  | noBenefitEstablishedUnderThisRule
  deriving Repr, DecidableEq

/-- The separate bar for stipulated solidarity with the principal is assessed under article 2352. -/
def article2347DiscussionAvailability (surety : Article2347Surety)
    (expresslyRenouncedDiscussion : Bool) : Article2347DiscussionAvailability :=
  match surety with
  | .suretyOfJudicialSurety => .barredAsToPrincipalDebtorAndJudicialSurety
  | .direct .agreement | .direct .law =>
    if expresslyRenouncedDiscussion then .noBenefitEstablishedUnderThisRule
    else .benefitAvailableUnlessFurtherBarApplies
  | .direct .judgment | .direct .other => .noBenefitEstablishedUnderThisRule

structure Article2348DiscussionFacts where
  suretyHasBenefitOfDiscussion : Bool
  invokedItInActionAgainstSurety : Bool
  indicatedSeizablePropertyOfPrincipalDebtor : Bool
  advancedRequiredCosts : Bool
  deriving Repr

def Article2348DiscussionFacts.invocationRequirementsMet (facts : Article2348DiscussionFacts) :
    Bool :=
  facts.suretyHasBenefitOfDiscussion && facts.invokedItInActionAgainstSurety &&
    facts.indicatedSeizablePropertyOfPrincipalDebtor && facts.advancedRequiredCosts

/-- Caps the creditor's exposure for the principal debtor's later insolvency loss. -/
def Article2348DiscussionFacts.creditorLiabilityInCents (facts : Article2348DiscussionFacts)
    (creditorNeglectedDiscussion insolvencyOccurredAfterPropertyIndicated : Bool)
    (lossFromInsolvencyInCents indicatedPropertyValueInCents : Nat) : Nat :=
  if facts.invocationRequirementsMet && creditorNeglectedDiscussion &&
      insolvencyOccurredAfterPropertyIndicated then
    min lossFromInsolvencyInCents indicatedPropertyValueInCents
  else 0

theorem Article2348DiscussionFacts.creditorLiabilityCapped (facts : Article2348DiscussionFacts)
    (neglected insolvencyLater : Bool) (loss propertyValue : Nat) :
    facts.creditorLiabilityInCents neglected insolvencyLater loss propertyValue ≤ propertyValue := by
  simp only [creditorLiabilityInCents]
  split
  · exact Nat.min_le_right _ _
  · exact Nat.zero_le _

inductive Article2349CoSuretyRule where
  | liableForWholeButMaySeekDivisionIntoShares
  | liableForWholeWithoutDivisionUnderThisRule
  | outsideSameDebtorAndDebtRule
  deriving Repr, DecidableEq

def article2349CoSuretyRule (sureties : Nat) (sameDebtorAndSameDebt
    expresslyRenouncedDivisionInAdvance : Bool) (undertaking : Article2352Undertaking) :
    Article2349CoSuretyRule :=
  if decide (2 ≤ sureties) && sameDebtorAndSameDebt then
    if expresslyRenouncedDivisionInAdvance ||
        undertaking.effect == .barsDiscussionAndDivisionAndAppliesCompatibleSolidaryDebtRules then
      .liableForWholeWithoutDivisionUnderThisRule
    else
      .liableForWholeButMaySeekDivisionIntoShares
  else
    .outsideSameDebtorAndDebtRule

inductive Article2350CoSuretyInsolvencyTiming where
  | insolventWhenDivisionObtained
  | becameInsolventAfterDivision
  | noneEstablished
  deriving Repr, DecidableEq

inductive Article2350Effect where
  | suretyProportionatelyLiableForInsolvency
  | noLiabilityForLaterInsolvencyUnderThisRule
  | outsideSuretyObtainedDivisionRule
  deriving Repr, DecidableEq

def article2350InsolvencyEffect (divisionObtainedByThisSurety : Bool)
    (timing : Article2350CoSuretyInsolvencyTiming) : Article2350Effect :=
  if divisionObtainedByThisSurety then
    match timing with
    | .insolventWhenDivisionObtained => .suretyProportionatelyLiableForInsolvency
    | .becameInsolventAfterDivision => .noLiabilityForLaterInsolvencyUnderThisRule
    | .noneEstablished => .outsideSuretyObtainedDivisionRule
  else
    .outsideSuretyObtainedDivisionRule

/-- A voluntary division by the creditor cannot be challenged by the creditor even for earlier insolvency. -/
def article2351CreditorBarredFromChallengingDivision (creditorVoluntarilyDividedAction : Bool) :
    Bool :=
  creditorVoluntarilyDividedAction

/-- Applies to a surety, including a solidary surety, within the terms of the undertaking. -/
def article2353DefenseAvailable (defenseAvailableToPrincipalDebtor
    purelyPersonalToPrincipalDebtor excludedBySuretyUndertaking : Bool) : Bool :=
  defenseAvailableToPrincipalDebtor && !purelyPersonalToPrincipalDebtor &&
    !excludedBySuretyUndertaking

inductive Article2354TermEvent where
  | mereExtensionGrantedByCreditorToPrincipalDebtor
  | forfeitureOfTermByPrincipalDebtor
  deriving Repr, DecidableEq

inductive Article2354Effect where
  | mereExtensionDoesNotDischargeSurety
  | forfeitureEffectiveAgainstSurety
  deriving Repr, DecidableEq

def Article2354TermEvent.suretyEffect (event : Article2354TermEvent) : Article2354Effect :=
  match event with
  | .mereExtensionGrantedByCreditorToPrincipalDebtor => .mereExtensionDoesNotDischargeSurety
  | .forfeitureOfTermByPrincipalDebtor => .forfeitureEffectiveAgainstSurety

inductive Article2355Right where
  | information
  | subrogation
  | other
  deriving Repr, DecidableEq

def article2355AdvanceRenunciationBarred (right : Article2355Right)
    (renunciationInAdvance : Bool) : Bool :=
  renunciationInAdvance && (right != .other)

end QuebecLaw.Obligations
