namespace QuebecLaw.Persons

inductive LawfulDisintermentGround where
  | courtOrder
  | changeOfBurialPlaceDestination
  | reburialElsewhere
  | tombRepair
  | coronerOrder
  | other
  deriving Repr, DecidableEq

def article49DisintermentPermitted (statutoryRequirementsMet : Bool)
    (ground : LawfulDisintermentGround) : Bool :=
  statutoryRequirementsMet && ground != .other

structure CivilName where
  surname : String
  givenNames : List String
  usualGivenName : String
  deriving Repr, DecidableEq

/-- A name is assigned at birth and included in the act of birth. -/
def article50BirthNameRecorded (assignedAtBirth statedInActOfBirth : Bool) : Bool :=
  assignedAtBirth && statedInActOfBirth

def CivilName.article50NameForCivilRights (name : CivilName) : String :=
  name.usualGivenName

structure ChildNameSelectionFacts where
  givenNamePartCounts : List Nat
  surnamePartCount : Nat
  surnamePartsFromParentsSurnames : Bool
  usualGivenNameFromChosenNames : Bool
  deriving Repr

def ChildNameSelectionFacts.article51MeetsModeledRequirements (facts : ChildNameSelectionFacts) :
    Bool :=
  decide (1 ≤ facts.givenNamePartCounts.length ∧ facts.givenNamePartCounts.length ≤ 4) &&
    facts.givenNamePartCounts.all (fun count => decide (1 ≤ count ∧ count ≤ 2)) &&
    decide (1 ≤ facts.surnamePartCount ∧ facts.surnamePartCount ≤ 2) &&
    facts.surnamePartsFromParentsSurnames &&
    (decide (facts.givenNamePartCounts.length ≤ 1) || facts.usualGivenNameFromChosenNames)

inductive ChildNameDisagreement where
  | surname
  | givenNames
  | usualGivenName
  deriving Repr, DecidableEq

inductive RegistrarChildNameAssignment where
  | twoPartSurnameOnePartAccordingToEachParentsChoice
  | twoOrFourGivenNamesChosenRespectivelyByParents
  | usualGivenNameFromGivenNamesReceived
  deriving Repr, DecidableEq

def article52AssignmentRule : ChildNameDisagreement → RegistrarChildNameAssignment
  | .surname => .twoPartSurnameOnePartAccordingToEachParentsChoice
  | .givenNames => .twoOrFourGivenNamesChosenRespectivelyByParents
  | .usualGivenName => .usualGivenNameFromGivenNamesReceived

inductive ChildNameFiliationStatus where
  | noEstablishedFiliation
  | oneEstablishedParent
  | other
  deriving Repr, DecidableEq

inductive ChildNameFiliationRule where
  | nameAssignedByRegistrar
  | soleParentsSurnameAndOneToFourGivenNamesChosenByParentIncludingUsual
  deriving Repr, DecidableEq

def article53NameRule : ChildNameFiliationStatus → Option ChildNameFiliationRule
  | .noEstablishedFiliation => some .nameAssignedByRegistrar
  | .oneEstablishedParent => some .soleParentsSurnameAndOneToFourGivenNamesChosenByParentIncludingUsual
  | .other => none

def article54RegistrarMaySuggestChange (qualifyingNameClearlyInvitesRidiculeOrMayDiscreditChild :
    Bool) : Bool :=
  qualifyingNameClearlyInvitesRidiculeOrMayDiscreditChild

def article54DrawUpActAndNotifyAttorneyGeneral (parentsRefusedSuggestedChange : Bool) : Bool :=
  parentsRefusedSuggestedChange

inductive AttorneyGeneralChildNameSubstitution where
  | oneParentsSurname
  | twoCommonGivenNamesIncludingUsual
  deriving Repr, DecidableEq

/-- The time runs from registration of the act of birth. -/
def article54AttorneyGeneralMayApply (notified : Bool) (elapsedDays : Nat)
    (_requestedSubstitution : AttorneyGeneralChildNameSubstitution) : Bool :=
  notified && decide (elapsedDays ≤ 90)

def article54MustMentionNoticeOnIssuedDocuments (attorneyGeneralNotified proceedingsBrought
    applicationPeriodExpired judgmentFinal : Bool) : Bool :=
  attorneyGeneralNotified &&
    (if proceedingsBrought then !judgmentFinal else !applicationPeriodExpired)

def article55HasRightToRespectOfName (isPerson : Bool) : Bool :=
  isPerson

def article56Liable (usedNameOtherThanOwn resultingConfusionOrInjury : Bool) : Bool :=
  usedNameOtherThanOwn && resultingConfusionOrInjury

inductive NameUseClaimant where
  | holder
  | holdersSpouse
  | holdersCloseRelative
  | other
  deriving Repr, DecidableEq

def article56MayObjectAndSeekRedress (claimant : NameUseClaimant) : Bool :=
  claimant != .other

inductive UsualGivenNameSubstitutionPath where
  | byWrittenNotice
  | changeOfNameRulesWithAdaptations
  | noPathEstablished
  deriving Repr, DecidableEq

def article56_1SubstitutionPath (subsequentSubstitution usesAnotherGivenNameInActOfBirth
    domiciledInQuebecAtLeastOneYear underOneYearBornAndDomiciledInQuebec : Bool) :
    UsualGivenNameSubstitutionPath :=
  if subsequentSubstitution then .changeOfNameRulesWithAdaptations
  else if usesAnotherGivenNameInActOfBirth &&
      (domiciledInQuebecAtLeastOneYear || underOneYearBornAndDomiciledInQuebec) then
    .byWrittenNotice
  else .noPathEstablished

inductive MinorNameSubstitutionPresenter where
  | tutor
  | minor (completedYears : Nat)
  | other
  deriving Repr, DecidableEq

def article56_2MayPresentNotice : MinorNameSubstitutionPresenter → Bool
  | .tutor => true
  | .minor completedYears => decide (14 ≤ completedYears)
  | .other => false

def article56_2NotBarredForNoticeOrObjection
    (allApplicablePersonsNotified applicablePersonObjects compellingReason : Bool) : Bool :=
  compellingReason || (allApplicablePersonsNotified && !applicablePersonObjects)

def article56_2MayApplyBeforePresenting (applicablePersonObjects noticeNotYetPresented : Bool) :
    Bool :=
  applicablePersonObjects && noticeNotYetPresented

inductive UsualGivenNameSubstitutionEffectiveEvent where
  | fifteenthDayFollowingPublication
  | alterationOfCivilStatusRegister
  deriving Repr, DecidableEq

def article56_3EffectiveEvent (ministerGrantedGeneralInterestPublicationExemption
    clearlyRelatesToGenderIdentityModification concernsChildUnderSixMonths : Bool) :
    UsualGivenNameSubstitutionEffectiveEvent :=
  if ministerGrantedGeneralInterestPublicationExemption ||
      clearlyRelatesToGenderIdentityModification || concernsChildUnderSixMonths then
    .alterationOfCivilStatusRegister
  else .fifteenthDayFollowingPublication

inductive UsualGivenNameSubstitutionEffects where
  | adaptedChangeOfNameEffectsArticles68To70
  deriving Repr, DecidableEq

def article56_4Effects : UsualGivenNameSubstitutionEffects :=
  .adaptedChangeOfNameEffectsArticles68To70

end QuebecLaw.Persons
