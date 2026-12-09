namespace QuebecLaw.Family

def article485ConventionalSeparationEstablished
    (declarationOfSeparationInMarriageContract : Bool) : Bool :=
  declarationOfSeparationInMarriageContract

inductive Article486PropertyPower where
  | administration
  | enjoyment
  | disposal
  deriving Repr, DecidableEq

/-- This is the allocation of powers under the separation regime. Mandatory
protections that restrict a specific transaction are assessed separately. -/
def article486SeparationRegimeAllocatesPower
    (separationOfProperty propertyBelongsToActingSpouse : Bool)
    (_power : Article486PropertyPower) : Bool :=
  separationOfProperty && propertyBelongsToActingSpouse

inductive Article487OwnershipPresumption where
  | noPresumptionEstablishedUnderThisArticle
  | undividedCoOwnershipOneHalfEach
  deriving Repr, DecidableEq

def article487OwnershipPresumption
    (firstSpouseEstablishedExclusiveOwnership secondSpouseEstablishedExclusiveOwnership : Bool) :
    Article487OwnershipPresumption :=
  if firstSpouseEstablishedExclusiveOwnership || secondSpouseEstablishedExclusiveOwnership then
    .noPresumptionEstablishedUnderThisArticle
  else .undividedCoOwnershipOneHalfEach

def article488SpouseMaySeekJudicialSeparation
    (applicantIsSpouse regimeRulesContraryToApplicantInterests
      regimeRulesContraryToFamilyInterests : Bool) : Bool :=
  applicantIsSpouse && (regimeRulesContraryToApplicantInterests || regimeRulesContraryToFamilyInterests)

inductive Article489JudicialSeparation (Date : Type) where
  | regimeDissolvedConventionalSeparationApplies
    (interSpousalEffectiveDate : Date)
  deriving Repr, DecidableEq

/-- The date set by the court on the exceptional branch is the date the spouses
ceased sharing a community of life. This is an inter-spousal effect. -/
def article489JudicialSeparationEffect
    (separationJudiciallyObtained : Bool) (applicationDate : Date)
    (courtOrderedCessationOfCommunityOfLifeDate : Option Date) :
    Option (Article489JudicialSeparation Date) :=
  if separationJudiciallyObtained then
    some (.regimeDissolvedConventionalSeparationApplies
      (courtOrderedCessationOfCommunityOfLifeDate.getD applicationDate))
  else none

inductive Article490CreditorAction where
  | seekSeparation
  | interveneInAction
  | challengeForFraudOnRights
  deriving Repr, DecidableEq

/-- Applies to a creditor of the spouses. The fraud input covers separation
pronounced or carried out in fraud of the creditor's rights. -/
def article490CreditorActionPermitted
    (actionPending separationPronouncedOrExecutedInFraudOfRights : Bool) :
    Article490CreditorAction → Bool
  | .seekSeparation => false
  | .interveneInAction => actionPending
  | .challengeForFraudOnRights => separationPronouncedOrExecutedInFraudOfRights

/-- The default bar is displaced if the marriage contract stipulates otherwise. -/
def article491SurvivorshipBarApplies
    (regimeDissolvedBySeparationOfProperty marriageContractStipulatesOtherwise : Bool) : Bool :=
  regimeDissolvedBySeparationOfProperty && !marriageContractStipulatesOtherwise

/-- The parties' elected community regime is supplemented, where necessary,
by the adapted rules of partnership of acquests. -/
def article492AdaptedAcquestsRulesSupplementAgreement
    (electedCommunityRegime agreementRequiresSupplement : Bool) : Bool :=
  electedCommunityRegime && agreementRequiresSupplement

inductive Article492FormerCommunityRuleKind where
  | dissolution
  | liquidation
  deriving Repr, DecidableEq

def article492MayInvokeAcquestsDissolutionOrLiquidationRule
    (formerLegalCommunityRegime acquestsRuleConsistentWithMatrimonialRegime : Bool)
    (_kind : Article492FormerCommunityRuleKind) : Bool :=
  formerLegalCommunityRegime && acquestsRuleConsistentWithMatrimonialRegime

end QuebecLaw.Family
