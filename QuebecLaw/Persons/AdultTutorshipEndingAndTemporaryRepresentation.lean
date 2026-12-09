namespace QuebecLaw.Persons

def article289AdultRetainsAdministrationOfWorkProceeds (courtDecidedOtherwise : Bool) : Bool :=
  !courtDecidedOtherwise

inductive Article289_1Transaction where
  | loan (significantRelativeToPatrimony : Bool)
  | security
  | alienation (importantFamilyPropertyOrImmovableOrEnterprise : Bool)
  | partition (definitivePartitionOfUndividedImmovables : Bool)
  deriving Repr, DecidableEq

inductive Article289_1Authorizer where
  | council
  | courtSeekingCouncilAdvice
  deriving Repr, DecidableEq

def article289_1RequiredAuthorizer (transaction : Article289_1Transaction)
    (classifiedPropertyOrSecurityValueExceeds40000 : Bool) : Option Article289_1Authorizer :=
  let covered := match transaction with
    | .loan significant | .alienation significant | .partition significant => significant
    | .security => true
  if !covered then none
  else if classifiedPropertyOrSecurityValueExceeds40000 then some .courtSeekingCouncilAdvice
  else some .council

structure ProtectivePropertyAuthorizationFacts where
  necessaryForEducationAndMaintenance : Bool
  necessaryToPayDebts : Bool
  necessaryToMaintainProperty : Bool
  necessaryToPreservePatrimonyValue : Bool
  reflectsAdultsWish : Bool
  riskOfSeriousInjury : Bool
  deriving Repr

def ProtectivePropertyAuthorizationFacts.hasGround (facts : ProtectivePropertyAuthorizationFacts) :
    Bool :=
  facts.necessaryForEducationAndMaintenance || facts.necessaryToPayDebts ||
    facts.necessaryToMaintainProperty || facts.necessaryToPreservePatrimonyValue ||
    (facts.reflectsAdultsWish && !facts.riskOfSeriousInjury)

inductive ProtectivePropertyAuthorizationSubject where
  | loan (amountAndConditionsStated : Bool)
  | alienationForValue (propertyAndConditionsStated : Bool)
  | security (propertyAndConditionsStated : Bool)
  deriving Repr, DecidableEq

def ProtectivePropertyAuthorizationSubject.detailsStated :
    ProtectivePropertyAuthorizationSubject → Bool
  | .loan details | .alienationForValue details | .security details => details

def article289_1LoanOnerousAlienationOrSecurityConditions
    (facts : ProtectivePropertyAuthorizationFacts)
    (subject : ProtectivePropertyAuthorizationSubject) : Bool :=
  facts.hasGround && subject.detailsStated

def article290PreTutorshipReliefAvailable (actPrecededTutorship
    incapacityNotoriousAtAct incapacityKnownToOtherContractingPartyAtAct : Bool) : Bool :=
  actPrecededTutorship && (incapacityNotoriousAtAct || incapacityKnownToOtherContractingPartyAtAct)

def article295AdultTutorshipEnds (releaseJudgment adultDied
    prescribedContestationPeriodForQualifyingReportExpired : Bool) : Bool :=
  releaseJudgment || adultDied || prescribedContestationPeriodForQualifyingReportExpired

def article296MayConfirmOtherwiseNullAct (releasedFromTutorship accountingRequired
    tutorRenderedAccount : Bool) : Bool :=
  releasedFromTutorship && (!accountingRequired || tutorRenderedAccount)

def article296_1TutorMayRenounce (replacementAccepted : Bool) : Bool :=
  replacementAccepted

def article296_1TutorMayApplyForRelease (replacementAccepted seriousReason
    applicationInopportune councilNotified : Bool) : Bool :=
  !replacementAccepted && seriousReason && !applicationInopportune && councilNotified

structure Article296_2ReplacementFacts where
  replacementAcceptanceFiledInCourt : Bool
  clerkNotifiedAdultOriginalTutorAndQualifiedInterveners : Bool
  thirtyDayPeriodAfterNoticeExpired : Bool
  objectionWithinPeriod : Bool
  deriving Repr

def article296_2ReplacementTakesEffect (facts : Article296_2ReplacementFacts) : Bool :=
  facts.replacementAcceptanceFiledInCourt &&
    facts.clerkNotifiedAdultOriginalTutorAndQualifiedInterveners &&
    facts.thirtyDayPeriodAfterNoticeExpired && !facts.objectionWithinPeriod

def article296_2AttestationDutyDischarged (clerkDrewAttestation
    transmittedWithoutDelayToAdultBothTutorsCouncilAndCurator : Bool) : Bool :=
  clerkDrewAttestation && transmittedWithoutDelayToAdultBothTutorsCouncilAndCurator

/-- A vacancy is independent of the grounds for termination in article 295. -/
def article297TutorshipContinuesDuringVacancy (independentTerminationGroundApplies : Bool) : Bool :=
  !independentTerminationGroundApplies

inductive Article297VacancyResponse where
  | replacementMayAccept
  | councilMustInitiateAndInterestedPersonMayInitiate
  deriving Repr, DecidableEq

/-- A vacancy alone does not terminate tutorship. This classifies the steps
available during the vacancy. -/
def article297VacancyResponse (replacementAcceptsOffice : Bool) : Article297VacancyResponse :=
  if replacementAcceptsOffice then .replacementMayAccept
  else .councilMustInitiateAndInterestedPersonMayInitiate

def article297_1CourtMayAuthorizeSpecificAct (establishedIncapacity
    temporaryRepresentationNeededForAct : Bool) : Bool :=
  establishedIncapacity && temporaryRepresentationNeededForAct

def article297_1IncapacityApplies [DecidableEq Act] (orderedAct actInQuestion : Act)
    (representationStillInForce assertedInFavourOfAdult : Bool) : Bool :=
  decide (orderedAct = actInQuestion) && representationStillInForce && assertedInFavourOfAdult

inductive Article297_2Person where
  | adultConcerned
  | spouse
  | closeRelativeOrAlly
  | speciallyInterestedPerson
  | otherInterestedPerson
  | designatedMandatary
  | publicCurator
  | unqualified
  deriving Repr, DecidableEq

def article297_2MayApply (person : Article297_2Person) : Bool :=
  person != .unqualified

def article297_2MayBeDesignated (person : Article297_2Person) : Bool :=
  article297_2MayApply person && person != .adultConcerned

def article297_3CourtProcessCompliant (medicalAssessmentConsidered
    psychosocialAssessmentConsidered healthRequiresRepresentative
    opportunityToBeHeardPersonallyOnBothIssues
    opportunityToBeHeardThroughRepresentativeOnBothIssues : Bool) : Bool :=
  medicalAssessmentConsidered && psychosocialAssessmentConsidered &&
    if healthRequiresRepresentative then opportunityToBeHeardThroughRepresentativeOnBothIssues
    else opportunityToBeHeardPersonallyOnBothIssues

inductive Article297_4AccountRecipient where
  | spouse
  | closeRelative
  | speciallyInterestedPerson
  | publicCurator
  | other
  deriving Repr, DecidableEq

def article297_4CourtFixesExerciseTerms (modalitiesAndConditionsFixed : Bool) : Bool :=
  modalitiesAndConditionsFixed

def article297_4AccountingRecipientAvailable (recipient : Article297_4AccountRecipient)
    (spouseCloseRelativeOrSpeciallyInterestedPersonAvailable : Bool) : Bool :=
  match recipient with
  | .spouse | .closeRelative | .speciallyInterestedPerson => true
  | .publicCurator => !spouseCloseRelativeOrSpeciallyInterestedPersonAvailable
  | .other => false

def article297_5PropertyTransactionConditions (facts : ProtectivePropertyAuthorizationFacts)
    (subject : ProtectivePropertyAuthorizationSubject) : Bool :=
  facts.hasGround && subject.detailsStated

structure Article297_6DecisionFacts where
  inAdultsInterest : Bool
  respectsRights : Bool
  safeguardsAutonomy : Bool
  wishesAndPreferencesConsidered : Bool
  participationSecuredSoFarAsPossible : Bool
  adultInformedWithoutDelay : Bool
  deriving Repr

def article297_6DecisionCompliant (facts : Article297_6DecisionFacts) : Bool :=
  facts.inAdultsInterest && facts.respectsRights && facts.safeguardsAutonomy &&
    facts.wishesAndPreferencesConsidered && facts.participationSecuredSoFarAsPossible &&
    facts.adultInformedWithoutDelay

def article297_7InjuryConditionForRelief (adultActedAlone requiredRepresentationForAct
    adultSufferedResultingInjury : Bool) : Bool :=
  adultActedAlone && requiredRepresentationForAct && adultSufferedResultingInjury

inductive Article297_8MinorTutorshipRuleKind where
  | officeOfTutor
  | replacementOfTutor
  | other
  deriving Repr, DecidableEq

def article297_8MinorTutorshipRuleExtends (kind : Article297_8MinorTutorshipRuleKind) : Bool :=
  kind != .other

def article297_9RepresentationEnds (specificActPerformed tutorshipInstituted
    protectionMandateHomologated : Bool) : Bool :=
  specificActPerformed || tutorshipInstituted || protectionMandateHomologated

def article297_9CompletionNoticeCompliant (specificActPerformed writtenNoticeToAdult
    writtenNoticeToPublicCurator : Bool) : Bool :=
  !specificActPerformed || (writtenNoticeToAdult && writtenNoticeToPublicCurator)

end QuebecLaw.Persons
