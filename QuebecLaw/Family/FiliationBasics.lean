namespace QuebecLaw.Family

/-- The common rights and obligations apply once filiation is established. -/
def article522EqualRightsAndObligations (filiationEstablished : Bool) : Bool :=
  filiationEstablished

def article522_1ProvedByBirthAct (birthActProvesFiliation : Bool) : Bool :=
  birthActProvesFiliation

def article522_2RightToEstablishmentUnderChapter (childMeetsChapterConditions : Bool) : Bool :=
  childMeetsChapterConditions

inductive BirthFiliationClaim where
  | parentWhoGaveBirth (gaveBirthToChild : Bool)
  | otherParent (qualifyingAcknowledgmentInBirthDeclaration
      uninterruptedPossessionOfStatus : Bool)
  deriving Repr, DecidableEq

def article523FiliationEstablished : BirthFiliationClaim → Bool
  | .parentWhoGaveBirth gaveBirth => gaveBirth
  | .otherParent acknowledged possession => acknowledged || possession

structure PossessionOfFiliationStatusFacts where
  sufficientFactsIndicateParentalRelationship : Bool
  conductBeganAtBirth : Bool
  continuousConductDurationInCompletedMonths : Nat
  exceptionalCircumstancesExcuseOrdinaryTiming : Bool
  moreThanOnePersonExercisesStatusSimultaneously : Bool
  deriving Repr

def PossessionOfFiliationStatusFacts.article524Established
    (facts : PossessionOfFiliationStatusFacts) : Bool :=
  facts.sufficientFactsIndicateParentalRelationship &&
    !facts.moreThanOnePersonExercisesStatusSimultaneously &&
    ((facts.conductBeganAtBirth && decide (24 ≤ facts.continuousConductDurationInCompletedMonths)) ||
      facts.exceptionalCircumstancesExcuseOrdinaryTiming)

inductive BirthRelativeToUnion where
  | duringMarriageCivilUnionOrDeFactoUnion
  | afterQualifyingEndOfUnion (elapsedDaysToBirth : Nat)
  | other
  deriving Repr, DecidableEq

structure SpouseFiliationPresumptionFacts where
  timing : BirthRelativeToUnion
  laterQualifyingUnionBeforeBirth : Bool
  bornOverThreeHundredDaysAfterSeparationJudgment : Bool
  communityOfLifeVoluntarilyResumedBeforeBirth : Bool
  assistedProcreationAfterSpouseDeath : Bool
  deriving Repr

/-- Considers the particular spouse or former spouse whose filiation is in question. -/
def SpouseFiliationPresumptionFacts.article525PresumptionApplies
    (facts : SpouseFiliationPresumptionFacts) : Bool :=
  let qualifiesByUnion := match facts.timing with
    | .duringMarriageCivilUnionOrDeFactoUnion => true
    | .afterQualifyingEndOfUnion days => decide (days ≤ 300) && !facts.laterQualifyingUnionBeforeBirth
    | .other => false
  qualifiesByUnion &&
    !(facts.bornOverThreeHundredDaysAfterSeparationJudgment &&
      !facts.communityOfLifeVoluntarilyResumedBeforeBirth) &&
    !facts.assistedProcreationAfterSpouseDeath

end QuebecLaw.Family
