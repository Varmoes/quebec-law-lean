namespace QuebecLaw.Persons

def article153OfFullAge (yearsOfAge : Nat) : Bool :=
  decide (18 ≤ yearsOfAge)

inductive AdultCapacityLimitGround where
  | expressLegalProvision
  | judgmentEstablishingAdultTutorship
  | judgmentHomologatingProtectionMandate
  | judgmentAuthorizingTemporaryRepresentation
  | other
  deriving Repr, DecidableEq

def article154RecognizedCapacityLimitGround (ground : AdultCapacityLimitGround) : Bool :=
  ground != .other

def article155MinorMayExerciseRight (exerciseProvidedByLaw : Bool) : Bool :=
  exerciseProvidedByLaw

/-- Applies to a person still in minority. -/
def article156DeemedAdultForAct (yearsOfAge : Nat)
    (minorActConcernsEmploymentCraftOrProfession : Bool) : Bool :=
  decide (14 ≤ yearsOfAge) && minorActConcernsEmploymentCraftOrProfession

def article157MinorMayContractAlone (withinAgeAndDiscernment ordinaryAndUsualNeeds : Bool) :
    Bool :=
  withinAgeAndDiscernment && ordinaryAndUsualNeeds

def article158TutorRepresentationRequired (minorMayActAlone : Bool) : Bool :=
  !minorMayActAlone

/-- For an act that the minor may perform alone. -/
def article158RepresentativeMayAlsoAct (lawOrNatureOfActPrecludesRepresentation : Bool) :
    Bool :=
  !lawOrNatureOfActPrecludesRepresentation

inductive MinorJudicialMatter where
  | status
  | parentalAuthority
  | actMinorMayPerformAlone
  | other
  deriving Repr, DecidableEq

def article159MinorMayInstituteAlone (matter : MinorJudicialMatter) (courtAuthorized : Bool) :
    Bool :=
  matter != .other && courtAuthorized

/-- Classifies the subject matter for independent defence. Procedural authorization is assessed separately. -/
def article159DefenceMatterEligible (matter : MinorJudicialMatter) : Bool :=
  matter != .other

def article160MinorMayRaiseDefectAloneInDefence
    (lackOfRepresentationOrIncapacityFromMinority : Bool) : Bool :=
  lackOfRepresentationOrIncapacityFromMinority

def article161AbsolutelyNull
    (minorPerformedAlone lawPermitsActAlone lawPermitsActThroughRepresentative : Bool) : Bool :=
  minorPerformedAlone && !lawPermitsActAlone && !lawPermitsActThroughRepresentative

def article162AnnulmentGroundOnMinorsApplication
    (tutorPerformedAct courtAuthorizationRequired courtAuthorizationObtained : Bool) : Bool :=
  tutorPerformedAct && courtAuthorizationRequired && !courtAuthorizationObtained

inductive MinorActDisputedUnderArticle163 where
  | qualifyingActPerformedByMinorAlone
  | tutorActMissingRequiredCouncilAuthorization
  | other
  deriving Repr, DecidableEq

/-- Tests the injury prerequisite for a qualifying act on the minor's application. -/
def article163InjuryRequirementMet (act : MinorActDisputedUnderArticle163)
    (minorSufferedInjuryFromAct : Bool) : Bool :=
  act != .other && minorSufferedInjuryFromAct

def article164NullityOrReductionActionBarred (injuryCausedByFortuitousAndUnforeseenEvent :
    Bool) : Bool :=
  injuryCausedByFortuitousAndUnforeseenEvent

def article164ExtracontractualReparationDue (minorFaultCausedInjuryToAnother : Bool) : Bool :=
  minorFaultCausedInjuryToAnother

def article165MereDeclarationOfMajorityBarsRemedy : Bool :=
  false

inductive ActConfirmableAfterMinority where
  | aloneWhenRepresentationWasRequired
  | tutorOmittedFormalities (tutorshipAccountsRendered : Bool)
  | other
  deriving Repr, DecidableEq

def article166MayConfirm (hasAttainedFullAge : Bool) (act : ActConfirmableAfterMinority) : Bool :=
  hasAttainedFullAge &&
    match act with
    | .aloneWhenRepresentationWasRequired => true
    | .tutorOmittedFormalities accountsRendered => accountsRendered
    | .other => false

end QuebecLaw.Persons
