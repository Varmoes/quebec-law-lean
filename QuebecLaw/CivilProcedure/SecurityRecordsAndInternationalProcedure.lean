namespace QuebecLaw.CivilProcedure

/-- Article 480. -/
def securityApplicationHasRequiredRegisterStatement
    (fromAppropriateRegister recent certifiedByRegistrar : Bool) : Bool :=
  fromAppropriateRegister && recent && certifiedByRegistrar

structure ForcedSurrenderJudgment where
  specifiesTime : Bool
  specifiesManner : Bool
  designatesRecipient : Bool
  ordersApplicableEvictionOrRemovalIfDefault : Bool

/-- Article 481. -/
def ForcedSurrenderJudgment.meetsArticle481 (facts : ForcedSurrenderJudgment) : Bool :=
  facts.specifiesTime && facts.specifiesManner && facts.designatesRecipient &&
    facts.ordersApplicableEvictionOrRemovalIfDefault

/-- Article 482. Deadline runs from notification of the surrender order. -/
def courtMayAnnulEarlySurrenderOrder
    (orderBeforeHypothecaryNoticeExpiry applicantPossessesOrHoldsProperty
      originalAllegationsInsufficientOrFalse notifiedAllParties : Bool)
    (daysAfterOrderNotification : Nat) : Bool :=
  orderBeforeHypothecaryNoticeExpiry && applicantPossessesOrHoldsProperty &&
    originalAllegationsInsufficientOrFalse && notifiedAllParties &&
    decide (daysAfterOrderNotification ≤ 5)

inductive EarlySurrenderRestitution where
  | returnProperty
  | repayAlienationPrice
  deriving DecidableEq

def restitutionAfterSurrenderOrderAnnulled (propertyWasAlienated : Bool) :
    EarlySurrenderRestitution :=
  if propertyWasAlienated then .repayAlienationPrice else .returnProperty

/-- Article 483. -/
def courtMayAuthorizeHypothecaryExerciseWhenOwnerUncertain
    (ownerIdentityUnknownOrUncertain applicationNotifiedByPublicNotice
      anyoneContests anyoneExercisesProtectedRights : Bool) : Bool :=
  ownerIdentityUnknownOrUncertain && applicationNotifiedByPublicNotice &&
    !anyoneContests && !anyoneExercisesProtectedRights

inductive NotarialRecordsHolder where
  | notary
  | recordsAssignee
  | provisionalCustodian
  | legalDepositary
  | notariesActSection89Mandatary
  | other

inductive NotarialActAccessGround where
  | publicationRequired (partyHeirOrRepresentative : Bool)
  | nonPublishedActParty
  | nonPublishedProtectionMandate (unrevoked incapacityEstablishedToNotarysSatisfaction
      eligibleRelativeConnectionOrSpecialInterest : Bool)
  | nonPublishedTestamentaryAct (unrevoked deathProved eligibleSuccessionRole : Bool)
  | nonPublishedAccessProvidedByLaw
  | other

/-- Article 484. Covered records holders must provide a copy, extract or other access.
    The protection mandate finding concerns possible need for civil-rights representation. -/
def notarialRecordsHolderMustProvideAccess
    (holder : NotarialRecordsHolder) (ground : NotarialActAccessGround)
    (actInCoveredRecords feesAndExpensesPaid : Bool) : Bool :=
  actInCoveredRecords && feesAndExpensesPaid &&
    (match holder with | .other => false | _ => true) &&
    match ground with
    | .publicationRequired eligible => eligible
    | .nonPublishedActParty | .nonPublishedAccessProvidedByLaw => true
    | .nonPublishedProtectionMandate unrevoked established eligible =>
      unrevoked && established && eligible
    | .nonPublishedTestamentaryAct unrevoked deathProved eligible =>
      unrevoked && deathProved && eligible
    | .other => false

/-- Article 485. -/
def personMaySeekOrderForNotarialAccess
    (notaryRefusesOrFailsToRespond rightOrInterestEstablished : Bool) : Bool :=
  notaryRefusesOrFailsToRespond && rightOrInterestEstablished

def notarialAccessOrderImplementedAsRequired
    (orderSpecifiesDateAndTime notifiedToNotaryInTime notaryCertifiesCourtOrderOnAct : Bool) :
    Bool :=
  orderSpecifiesDateAndTime && notifiedToNotaryInTime && notaryCertifiesCourtOrderOnAct

/-- Article 486. The authentic copy or extract is deposited with the designated officer. -/
def applicantMaySeekDepositOfReplacementOriginal
    (originalAuthenticActOrPublicRegisterLostDestroyedOrRemoved
      applicantHoldsAuthenticCopyOrExtract applicantInterested : Bool) : Bool :=
  originalAuthenticActOrPublicRegisterLostDestroyedOrRemoved &&
    (applicantHoldsAuthenticCopyOrExtract || applicantInterested)

def replacementOriginalApplicantMeetsObligations
    (depositFeePaid newCopyProvidedToCopyHolder holderDisbursementsCompensated : Bool) : Bool :=
  depositFeePaid && newCopyProvidedToCopyHolder && holderDisbursementsCompensated

/-- Article 487. -/
def publicOfficerMustEstablishAndImplementReconstitution
    (authenticActOrPublicRegisterCannotBeReplaced : Bool) : Bool :=
  authenticActOrPublicRegisterCannotBeReplaced

def interestedPersonMaySeekReconstitutionAppointee
    (reconstitutionRequired publicOfficerDelayed applicantInterested : Bool) : Bool :=
  reconstitutionRequired && publicOfficerDelayed && applicantInterested

def courtMustHomologateValidReconstitution
    (procedureSuitable procedureProvidesValidReconstitution : Bool) : Bool :=
  procedureSuitable && procedureProvidesValidReconstitution

/-- Article 488. -/
def reconstitutedDocumentServesAsOriginal (homologated : Bool) : Bool := homologated

def homologatedDocumentDepositMeetsArticle488
    (depositedWithFormerCustodianOrTransferee : Bool) : Bool :=
  depositedWithFormerCustodianOrTransferee

def interestedPersonMayContestOrSeekChangesToReconstitutedDocument
    (interestedPerson : Bool) : Bool :=
  interestedPerson

inductive InternationalProcedureCapacityGround where
  | applicableCapacityLaw (authorizesProceedings representationAssistanceOrAuthorizationNeeded
      compliesWithApplicableOrQuebecLaw : Bool)
  | foreignLawConfersCapacity (proceedingInSameCapacity : Bool)
  | groupAuthorizedByConstitutingAct

/-- Article 489. -/
def InternationalProcedureCapacityGround.permitsQuebecProceedings :
    InternationalProcedureCapacityGround → Bool
  | .applicableCapacityLaw authorized safeguardsNeeded complies =>
    authorized && (!safeguardsNeeded || complies)
  | .foreignLawConfersCapacity same => same
  | .groupAuthorizedByConstitutingAct => true

/-- Article 490. Ordinary periods are 30 days to answer and three months from service
    of the originating application for the case protocol. -/
def internationalProcedureSpecialDeadlinesApply
    (quebecCourtSeized disputeHasForeignElement defendantHasNoQuebecDomicileResidenceOrEstablishment :
      Bool) : Bool :=
  quebecCourtSeized && disputeHasForeignElement &&
    defendantHasNoQuebecDomicileResidenceOrEstablishment

def internationalProcedureDeadlinesMayBeShortened
    (partiesConsent urgent judgeOrdersShortening : Bool) : Bool :=
  partiesConsent || (urgent && judgeOrdersShortening)

def unshortenedInternationalAnswerWithinDeadline (days : Nat) : Bool :=
  decide (days ≤ 30)

/-- Article 491. This covers declining jurisdiction, staying the ruling or dismissal
    for want of international jurisdiction. -/
def internationalJurisdictionChallengeMeetsFilingForm (madeAsPreliminaryException : Bool) :
    Bool :=
  madeAsPreliminaryException

def internationalJurisdictionRulingConsidersRequiredRules
    (civilCode proceduralGuidingPrinciples : Bool) : Bool :=
  civilCode && proceduralGuidingPrinciples

inductive CostSuretyshipExclusion where
  | familyMatter
  | childAbductionAct
  | franceQuebecJudicialAssistanceAct
  | noneApplies

/-- Articles 492–493. Place means residence for a natural person and domicile
    for a legal person. Apply at any stage of the proceeding. -/
def defendantMaySeekInternationalCostSuretyship
    (defendantRequested plaintiffOutsideQuebecForApplicableTest
      representativeOrMandatorOutsideQuebecForApplicableTest : Bool)
    (exclusion : CostSuretyshipExclusion) : Bool :=
  defendantRequested &&
    (plaintiffOutsideQuebecForApplicableTest || representativeOrMandatorOutsideQuebecForApplicableTest) &&
    match exclusion with
    | .noneApplies => true
    | _ => false

structure InternationalCostSuretyshipReview where
  caseNatureComplexityImportanceAndCostsConsidered : Bool
  plaintiffsFinancialSituationAndQuebecPropertyConsidered : Bool
  applicableMandatorsFinancialSituationConsidered : Bool

def InternationalCostSuretyshipReview.considersRequiredFactors
    (facts : InternationalCostSuretyshipReview) : Bool :=
  facts.caseNatureComplexityImportanceAndCostsConsidered &&
    facts.plaintiffsFinancialSituationAndQuebecPropertyConsidered &&
    facts.applicableMandatorsFinancialSituationConsidered

def courtMayVaryCostSuretyship
    (partyRequested caseDevelopmentsOrPlaintiffCircumstancesWarrant : Bool) : Bool :=
  partyRequested && caseDevelopmentsOrPlaintiffCircumstancesWarrant

inductive InternationalNotificationMethod where
  | hagueServiceConvention
  | bookOneProcedure
  | lawOfPlaceOfNotification
  | otherCourtAuthorizedMethod (requested circumstancesRequire authorized : Bool)

/-- Article 494. The alternative order is modeled separately from either ordinary route. -/
def internationalNotificationMethodPermitted
    (statePartyToHagueConvention : Bool) (method : InternationalNotificationMethod) : Bool :=
  match method with
  | .hagueServiceConvention => statePartyToHagueConvention
  | .bookOneProcedure | .lawOfPlaceOfNotification => !statePartyToHagueConvention
  | .otherCourtAuthorizedMethod requested required authorized => requested && required && authorized

def internationalNotificationCertificateSentCorrectly
    (sentToNotifyingParty sameChannelsAsRequest : Bool) : Bool :=
  sentToNotifyingParty && sameChannelsAsRequest

end QuebecLaw.CivilProcedure
