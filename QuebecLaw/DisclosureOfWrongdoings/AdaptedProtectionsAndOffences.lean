namespace QuebecLaw.DisclosureOfWrongdoings

inductive AdaptedDisclosureAuthority where
  | ethicsCommissioner
  | commissionMunicipaleDuQuebec
  | other
  deriving DecidableEq

inductive AdaptedDisclosureProvision where
  | section26_2
  | section27
  | section28
  | section29
  | section29_1
  | section32
  | section33_1
  | other
  deriving DecidableEq

def section30AdaptedProvisionApplies (authority : AdaptedDisclosureAuthority)
    (provision : AdaptedDisclosureProvision) (investigationOrOtherActUnderThisAct : Bool) : Bool :=
  decide (authority ≠ .other ∧ provision ≠ .other) && investigationOrOtherActUnderThisAct

inductive TreasuryBoardEthicsDirective where
  | termsForDesignation
  | functionsAndConditionsOfExercise
  | other
  deriving DecidableEq

def section31TreasuryBoardMayDirect (directive : TreasuryBoardEthicsDirective) : Bool :=
  decide (directive ≠ .other)

def section31DirectiveBinds (validDirective publicBodyConcerned : Bool) : Bool :=
  validDirective && publicBodyConcerned

inductive ReportPublication where
  | wholeReport
  | extractOrSummary (publishedInGoodFaith : Bool)
  | other

def section32CivilActionBarred
    (publicProtectorReportUnderAct actionArisesFromPublication : Bool)
    (publication : ReportPublication) : Bool :=
  publicProtectorReportUnderAct && actionArisesFromPublication &&
    match publication with
    | .wholeReport => true
    | .extractOrSummary goodFaith => goodFaith
    | .other => false

def section32_1CivilImmunityApplies
    (goodFaith madeDisclosureOrCooperatedInDisclosureBasedAuditOrInvestigation
      liabilityClaimedForThatConduct : Bool) : Bool :=
  goodFaith && madeDisclosureOrCooperatedInDisclosureBasedAuditOrInvestigation &&
    liabilityClaimedForThatConduct

inductive DisclosureOffenderKind where
  | naturalPerson
  | other
  deriving DecidableEq

structure DisclosureFineRange where
  minimum : Nat
  maximum : Nat
  deriving DecidableEq, Repr

def section33Offence
    (section6DisclosureKnownFalseOrMisleading contravenedProhibitionImposedUnderSection11_2 :
      Bool) : Bool :=
  section6DisclosureKnownFalseOrMisleading || contravenedProhibitionImposedUnderSection11_2

def section33Fine (offenceEstablished : Bool) (offender : DisclosureOffenderKind) :
    Option DisclosureFineRange :=
  if offenceEstablished then
    some (match offender with
    | .naturalPerson => ⟨5000, 30000⟩
    | .other => ⟨15000, 250000⟩)
  else none

inductive PublicProtectorRole where
  | deputyPublicProtector
  | publicServant
  | publicProtectorEmployee
  | other
  deriving DecidableEq

def section33_1Offence (role : PublicProtectorRole)
    (revealedInformationObtainedInExerciseOfFunctions dulyAuthorized : Bool) : Bool :=
  decide (role ≠ .other) && revealedInformationObtainedInExerciseOfFunctions && !dulyAuthorized

def section33_1Fine (offenceEstablished : Bool) : Option DisclosureFineRange :=
  if offenceEstablished then some ⟨5000, 30000⟩ else none

inductive DisclosureAuditInterference where
  | hinderedOrAttemptedToHinderListedAuthorityExercisingFunctions
  | refusedRequiredInformationDocumentOrAccess
  | concealedOrDestroyedDocumentRelevantToAuditOrInvestigation
  | other
  deriving DecidableEq

def section34Offence (interference : DisclosureAuditInterference) : Bool :=
  decide (interference ≠ .other)

def section34Fine (offenceEstablished : Bool) (offender : DisclosureOffenderKind) :
    Option DisclosureFineRange :=
  if offenceEstablished then
    some (match offender with
    | .naturalPerson => ⟨5000, 30000⟩
    | .other => ⟨15000, 100000⟩)
  else none

inductive AssistedDisclosureOffence where
  | section33
  | section33_1
  | section34
  deriving DecidableEq

def section35SameOffence (offence : AssistedDisclosureOffence)
    (helpedByActOrOmission inducedByEncouragementAdviceConsentAuthorizationOrOrder : Bool) :
    Option AssistedDisclosureOffence :=
  if helpedByActOrOmission || inducedByEncouragementAdviceConsentAuthorizationOrOrder then
    some offence
  else none

def section35_1AdjustedFine (subsequentOffence : Bool) (original : DisclosureFineRange) :
    DisclosureFineRange :=
  if subsequentOffence then ⟨2 * original.minimum, 2 * original.maximum⟩ else original

def section35_2ProceedingsWithinLimitation
    (withinThreeYearsOfProsecutorKnowledge noMoreThanSevenYearsAfterOffence : Bool) : Bool :=
  withinThreeYearsOfProsecutorKnowledge && noMoreThanSevenYearsAfterOffence

end QuebecLaw.DisclosureOfWrongdoings
