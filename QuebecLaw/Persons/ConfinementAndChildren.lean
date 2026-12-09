namespace QuebecLaw.Persons

inductive Article26ConsentSource where
  | person
  | holderOfParentalAuthority
  | adultMandataryOrTutor (adultUnableToExpressWishes : Bool)
  | none
  deriving Repr, DecidableEq

def article26ConfinementBasis (consent : Article26ConsentSource)
    (personObjects authorizedByLaw authorizedByCourt : Bool) : Bool :=
  authorizedByLaw || authorizedByCourt ||
    match consent with
    | .person => true
    | .holderOfParentalAuthority => !personObjects
    | .adultMandataryOrTutor eligible => eligible && !personObjects
    | .none => false

structure Article27AssessmentFacts where
  applicantIsPhysicianOrInterestedPerson : Bool
  courtHasSeriousReasonsToBelieveMentalStateCreatesDangerToSelfOrOthers : Bool
  previousApplicationRefused : Bool
  differentFactsAlleged : Bool
  deriving Repr

def article27CourtMayOrderTemporaryConfinement (facts : Article27AssessmentFacts) : Bool :=
  facts.applicantIsPhysicianOrInterestedPerson &&
    facts.courtHasSeriousReasonsToBelieveMentalStateCreatesDangerToSelfOrOthers &&
    (!facts.previousApplicationRefused || facts.differentFactsAlleged)

def article27CourtMayAuthorizeOtherExamination (facts : Article27AssessmentFacts)
    (otherExaminationNecessaryInCircumstances : Bool) : Bool :=
  article27CourtMayOrderTemporaryConfinement facts && otherExaminationNecessaryInCircumstances

def article27PreventiveConfinementAvailable
    (graveAndImmediateDanger requirementsOfProtectionActMet : Bool) : Bool :=
  graveAndImmediateDanger && requirementsOfProtectionActMet

inductive Article28DeadlineOrigin where
  | institutionalTakingInCharge
  | courtOrderWhenAlreadyPreventivelyConfined
  deriving Repr, DecidableEq

def article28FirstExamTimely (_origin : Article28DeadlineOrigin) (elapsedHours : Nat) : Bool :=
  decide (elapsedHours ≤ 24)

def article28SecondExamRequired (firstPhysicianConcludedNecessary : Bool) : Bool :=
  firstPhysicianConcludedNecessary

def article28SecondExamCompliant (origin : Article28DeadlineOrigin) (elapsedHours : Nat)
    (differentPhysician : Bool) : Bool :=
  let limit := match origin with
    | .institutionalTakingInCharge => 96
    | .courtOrderWhenAlreadyPreventivelyConfined => 48
  differentPhysician && decide (elapsedHours ≤ limit)

inductive Article28Conclusion where
  | pending
  | necessary
  | unnecessary
  deriving Repr, DecidableEq

def article28ImmediateReleaseRequired (first second : Article28Conclusion) : Bool :=
  first == .unnecessary || second == .unnecessary

/-- The elapsed time is measured from the legally applicable start of the
48-hour maintenance period. -/
def article28MayKeepWithoutConsentOrOrder (first second : Article28Conclusion)
    (elapsedMaintenanceHours : Nat) : Bool :=
  first == .necessary && second == .necessary && decide (elapsedMaintenanceHours < 48)

structure Article29ReportTopics where
  necessityInLightOfDangerFromMentalState : Bool
  abilityToCareForSelfOrAdministerProperty : Bool
  protectiveMeasureAdvisabilityWhereApplicable : Bool
  deriving Repr

def article29RequiredTopicsCovered (topics : Article29ReportTopics) : Bool :=
  topics.necessityInLightOfDangerFromMentalState &&
    topics.abilityToCareForSelfOrAdministerProperty &&
    topics.protectiveMeasureAdvisabilityWhereApplicable

def article29ReportTimely (elapsedDaysFromOrder : Nat) : Bool :=
  decide (elapsedDaysFromOrder ≤ 7)

def article29DisclosurePermitted (recipientIsParty courtAuthorized : Bool) : Bool :=
  recipientIsParty || courtAuthorized

structure Article30AuthorizationFacts where
  bothReportsConcludeConfinementNecessary : Bool
  courtHasSeriousReasonsToBelieveDangerous : Bool
  courtHasSeriousReasonsToBelieveConfinementNecessary : Bool
  deriving Repr

def article30CourtAuthorizationConditions (facts : Article30AuthorizationFacts) : Bool :=
  facts.bothReportsConcludeConfinementNecessary &&
    facts.courtHasSeriousReasonsToBelieveDangerous &&
    facts.courtHasSeriousReasonsToBelieveConfinementNecessary

def article30_1JudgmentSpecifiesDuration (duration : Option TimeSpan) : Bool :=
  duration.isSome

def article30_1ReleaseRequired (confinementStillJustified courtSetDurationElapsed
    extensionAuthorizedUnderArticle30 : Bool) : Bool :=
  !confinementStillJustified || (courtSetDurationElapsed && !extensionAuthorizedUnderArticle30)

def article30_1ExtensionConditions (authorization : Article30AuthorizationFacts) : Bool :=
  article30CourtAuthorizationConditions authorization

inductive Article31InformationRecipient where
  | person
  | qualifiedSubstituteConsenter
  deriving Repr, DecidableEq

inductive Article31InformationSubject where
  | establishedCarePlan
  | importantCarePlanChange
  | importantLivingConditionsChange
  deriving Repr, DecidableEq

def article31InformationRecipient (confinedAndReceivingCare : Bool) (ageYears : Nat)
    (incapableOfConsent : Bool) (_subject : Article31InformationSubject) :
    Option Article31InformationRecipient :=
  if !confinedAndReceivingCare then none
  else if ageYears < 14 || incapableOfConsent then some .qualifiedSubstituteConsenter
  else some .person

inductive Article32ChildRight where
  | protection
  | security
  | attention
  deriving Repr, DecidableEq

def article32ChildRightApplies (_right : Article32ChildRight)
    (parentsOrPersonsInTheirSteadAbleToProvide : Bool) : Bool :=
  parentsOrPersonsInTheirSteadAbleToProvide

inductive Article33ChildDecisionFactor where
  | moralNeeds | intellectualNeeds | emotionalNeeds | physicalNeeds
  | age | health | personality | familyEnvironment | familyViolence | spousalViolence
  | sexualViolence | otherAspectsOfSituation
  deriving Repr, DecidableEq

structure Article33ChildDecisionFacts where
  inChildsInterests : Prop
  respectsChildsRights : Prop
  considered : Article33ChildDecisionFactor → Prop

def article33ChildDecisionConditions (facts : Article33ChildDecisionFacts) : Prop :=
  facts.inChildsInterests ∧ facts.respectsChildsRights ∧ ∀ factor, facts.considered factor

def article34MustOfferHearing (applicationAffectsChildsInterests ageAndDiscernmentPermit : Bool) :
    Bool :=
  applicationAffectsChildsInterests && ageAndDiscernmentPermit

def article34_1PregnancyConditionForConceivedButUnborn
    (personWhoWillGiveBirthPregnantWithChild : Bool) : Bool :=
  personWhoWillGiveBirthPregnantWithChild

end QuebecLaw.Persons
