namespace QuebecLaw.CivilProcedure

def article705ImmovableSeizureEffected
    (minutesRegisteredInLandRegister executionNoticeAccompaniedMinutes
      proofOfServiceOnDebtorAccompaniedMinutes : Bool) : Bool :=
  minutesRegisteredInLandRegister && executionNoticeAccompaniedMinutes &&
    proofOfServiceOnDebtorAccompaniedMinutes

def article705LandRegistrarRegisters (minutesAndNoticePresented : Bool) : Bool :=
  minutesAndNoticePresented

def article706SeparateSeizurePermitted
    (attachedMovableIsImmovableUnder903 creditorHasPriorityOrHypothec
      attachedPropertyBelongsToImmovableOwner : Bool) : Bool :=
  !attachedMovableIsImmovableUnder903 || creditorHasPriorityOrHypothec ||
    !attachedPropertyBelongsToImmovableOwner

structure BailiffSeizureMinutes where
  preparedByBailiff : Bool
  statesWhetherDebtorPresent : Bool
  seizureTitle : Bool
  executionNoticeDateAndCreditorName : Bool
  seizureDateTimeAndNature : Bool
  seizedPropertyDescription : Bool
  custodianNameAndApplicableCourtAuthorization : Bool
  movableSeizureWithInsufficientValue : Bool
  listAndMarketValueOfMovablesLeftWithDebtor : Bool

def article707SeizureMinutesComplete (facts : BailiffSeizureMinutes) : Bool :=
  facts.preparedByBailiff && facts.statesWhetherDebtorPresent && facts.seizureTitle &&
    facts.executionNoticeDateAndCreditorName && facts.seizureDateTimeAndNature &&
    facts.seizedPropertyDescription && facts.custodianNameAndApplicableCourtAuthorization &&
    (!facts.movableSeizureWithInsufficientValue || facts.listAndMarketValueOfMovablesLeftWithDebtor)

def article707SeizureMinutesNotificationComplete
    (debtorAndSeizingCreditorNotified rightsHoldingCreditorsNotified
      applicableThirdPersonCustodianNotified : Bool) : Bool :=
  debtorAndSeizingCreditorNotified && rightsHoldingCreditorsNotified &&
    applicableThirdPersonCustodianNotified

inductive MovableRegistryCheckClass where
  | enterpriseMovable
  | roadVehicle
  | otherMovableHypothecableUnderArticle2683Regulation
  | groupOfQualifyingMovables

def article708MovableRegistryCheckRequired (_class : MovableRegistryCheckClass) : Bool := true

def article709DebtorMaySellByAgreement
    (seizedImmovable hypothecated withinTwoMonthsOfSeizure : Bool) : Bool :=
  seizedImmovable && !hypothecated && withinTwoMonthsOfSeizure

def article709BailiffMaySellAfterDebtorOpportunity
    (debtorWaivedOrFailedToExerciseWithinTime : Bool) : Bool :=
  debtorWaivedOrFailedToExerciseWithinTime

def article709DebtorSaleMayConclude
    (bailiffApprovedCommerciallyReasonablePrice requiredRecipientsNotified
      tenDayOppositionPeriodExpired oppositionFiled : Bool) : Bool :=
  bailiffApprovedCommerciallyReasonablePrice && requiredRecipientsNotified &&
    tenDayOppositionPeriodExpired && !oppositionFiled

def article709SalePriceDepositRequired (debtorSaleConcluded : Bool) : Bool :=
  debtorSaleConcluded

def article710PaymentReleasesSeizure (beforeSale fullJudgmentAndExecutionCostsPaid : Bool) : Bool :=
  beforeSale && fullJudgmentAndExecutionCostsPaid

def article710ReplacementAvailable
    (seizureCausesPrejudice bailiffAuthorizes propertyIsHypothecated
      replacementSaleWouldFullySatisfyJudgment : Bool) : Bool :=
  seizureCausesPrejudice && bailiffAuthorizes && !propertyIsHypothecated &&
    replacementSaleWouldFullySatisfyJudgment

def article710BailiffMustAttestRelease (releaseObtainedBeforeSale interestedPersonRequests : Bool) :
    Bool :=
  releaseObtainedBeforeSale && interestedPersonRequests

def article710BailiffMustFileReleaseInEachRecord (releaseObtainedBeforeSale : Bool) : Bool :=
  releaseObtainedBeforeSale

structure GarnisheeDeclarationFields where
  presentOrPotentialDebtAmountCauseAndTerms : Bool
  propertyHeldDetailedAndTitleSpecified : Bool
  seizuresInGarnisheesHandsDisclosed : Bool

def article711DeclarationComplies (facts : GarnisheeDeclarationFields)
    (daysAfterExecutionNoticeServed : Nat) : Bool :=
  decide (daysAfterExecutionNoticeServed ≤ 10) && facts.presentOrPotentialDebtAmountCauseAndTerms &&
    facts.propertyHeldDetailedAndTitleSpecified && facts.seizuresInGarnisheesHandsDisclosed

def article711FilingAndNoticeComplete
    (filedAtCourtOffice seizingCreditorAndDebtorNotified multipleJudgmentsOrCreditors
      filedInEachConcernedRecord : Bool) : Bool :=
  filedAtCourtOffice && seizingCreditorAndDebtorNotified &&
    (!multipleJudgmentsOrCreditors || filedInEachConcernedRecord)

def article711DeclarationContestTimely (isDebtorOrSeizingCreditor : Bool)
    (daysSinceApplicableContestTrigger : Nat) : Bool :=
  isDebtorOrSeizingCreditor && decide (daysSinceApplicableContestTrigger ≤ 10)

def article712GarnisheeBecomesCustodian (propertySeizedInGarnisheesHands : Bool) : Bool :=
  propertySeizedInGarnisheesHands

def article712GarnisheeMustDeliverProperty (possessesDebtorProperty bailiffRequestedOrClerkOrdered :
    Bool) : Bool :=
  possessesDebtorProperty && bailiffRequestedOrClerkOrdered

def article712GarnisheeMustProvideDebtDocuments (bailiffRequestedRelevantDebtDocuments : Bool) :
    Bool :=
  bailiffRequestedRelevantDebtDocuments

def article712GarnisheeMustSubmitToExamination
    (seizingCreditorOrBailiffExpresslyRequestedToCompleteDeclaration : Bool) : Bool :=
  seizingCreditorOrBailiffExpresslyRequestedToCompleteDeclaration

def article713IncomeRemittanceTimely (seizablePortionRemittedToBailiff : Bool)
    (daysAfterNoticeServed : Nat) : Bool :=
  seizablePortionRemittedToBailiff && decide (daysAfterNoticeServed ≤ 10)

def article713BailiffAllocatesAmongGarnishees (multipleIncomeSources : Bool) : Bool :=
  multipleIncomeSources

def article713BailiffSetsDebtorPaymentSubjectToAgreement
    (incomeSourcesHardToIdentifyOrNonrecurring : Bool) : Bool :=
  incomeSourcesHardToIdentifyOrNonrecurring

def article713GarnisheePromptDisclosureRequired (substantiallyChangedOrEndedContract : Bool) : Bool :=
  substantiallyChangedOrEndedContract

def article713GarnisheeBearsBurdenOfNonretaliation
    (substantiallyChangedOrEndedContract disputeWithDebtor : Bool) : Bool :=
  substantiallyChangedOrEndedContract && disputeWithDebtor

def article713DamagesExposure
    (garnisheeBearsBurden provedChangeUnrelatedToSeizure : Bool) : Bool :=
  garnisheeBearsBurden && !provedChangeUnrelatedToSeizure

def article713IncomeSeizureRemainsBinding (incomeSourcesMaintained allFiledClaimsPaid : Bool) : Bool :=
  incomeSourcesMaintained && !allFiledClaimsPaid

def article714FairRemunerationApplicationAvailable
    (byBailiffOrCreditor garnisheeDeclaredUnpaidOrClearlyUnderpaidWork : Bool) : Bool :=
  byBailiffOrCreditor && garnisheeDeclaredUnpaidOrClearlyUnderpaidWork

def article714RemunerationDeemed (courtDeterminedAmount atOrAfterApplicationDate
    shownAmountShouldChange : Bool) : Bool :=
  courtDeterminedAmount && atOrAfterApplicationDate && !shownAmountShouldChange

def article714NoticeSufficient (debtorAndGarnisheeNotified : Bool) (leadDays : Nat) : Bool :=
  debtorAndGarnisheeNotified && decide (5 ≤ leadDays)

def article714DecisionAppealable : Bool := false

def article715FutureDebtPayableToBailiff (futureDebtReachedMaturity : Bool) : Bool :=
  futureDebtReachedMaturity

def article715ConditionalSeizureBinding
    (debtSubjectToConditionOrDebtorPerformance triggerSatisfied : Bool) : Bool :=
  debtSubjectToConditionOrDebtorPerformance && !triggerSatisfied

def article716ReleaseAndSeizingCreditorCostLiability
    (garnisheeDeclaredNoDebt contraryCannotBeProved requestedByDebtorOrGarnishee : Bool) : Bool :=
  garnisheeDeclaredNoDebt && contraryCannotBeProved && requestedByDebtorOrGarnishee

def article717GarnisheeMayBeOrderedToPayAsDebtor
    (failedToDeclareWithholdOrDeposit falseDeclaration : Bool) : Bool :=
  failedToDeclareWithholdOrDeposit || falseDeclaration

def article717LateDeclarationOrDepositAuthorizationAvailable
    (paidAllSumsThatShouldHaveBeenWithheldAndDepositedSinceNotice _judgmentAlreadyRendered : Bool) :
    Bool :=
  paidAllSumsThatShouldHaveBeenWithheldAndDepositedSinceNotice

def article717GarnisheePaysDefaultCosts (obtainedLateAuthorization : Bool) : Bool :=
  obtainedLateAuthorization

inductive JudgmentChangingGarnisheePayment where
  | familyPatrimonyPartition
  | supportAward
  | compensatoryAllowance

def article718BailiffMustAdviseParties (_judgment : JudgmentChangingGarnisheePayment)
    (seizureBindingOrStayed judgmentChangesAmount bailiffInformed : Bool) : Bool :=
  seizureBindingOrStayed && judgmentChangesAmount && bailiffInformed

inductive SupportSeizureBasis where
  | supportJudgment
  | familyOrdersAndAgreementsExecutionAssistanceAct

def article719SupportArrearsAndFuturePaymentsCovered (_basis : SupportSeizureBasis) : Bool := true

def article719ArrearsAmount (baseArrears : Nat) (indexedAmountIfApplicable : Option Nat) : Nat :=
  indexedAmountIfApplicable.getD baseArrears

def article719SupportSeizureRemainsBinding (releaseGiven : Bool) : Bool :=
  !releaseGiven

def article719SupportSeizureMayBeReleased
    (yearElapsedAfterPaymentOfAllArrears otherClaimInRecord executionWasStayed
      revenueMinisterActingUnderSupportPaymentAct : Bool) : Bool :=
  yearElapsedAfterPaymentOfAllArrears && !otherClaimInRecord && !executionWasStayed &&
    !revenueMinisterActingUnderSupportPaymentAct

def article720SupportSeizureStayAvailable
    (creditorExecutedSupportJudgmentByIncomeSeizure otherClaimInRecord debtorRequests
      arrearsPaid debtorUndertakesDirectTimelyPaymentsToBailiff guaranteesSufficient : Bool) : Bool :=
  creditorExecutedSupportJudgmentByIncomeSeizure && !otherClaimInRecord && debtorRequests &&
    arrearsPaid && debtorUndertakesDirectTimelyPaymentsToBailiff && guaranteesSufficient

def article720StayDurationWithinBounds
    (atLeastSixCalendarMonths noMoreThanOneCalendarYear : Bool) : Bool :=
  atLeastSixCalendarMonths && noMoreThanOneCalendarYear

def article720StayAdministrationComplies
    (bailiffAdvisedSupportCreditorOtherCreditorsAndGarnishee garnisheeCeasedDeposits
      sumsReceivedPaidToSupportCreditorAtLeastMonthly : Bool) : Bool :=
  bailiffAdvisedSupportCreditorOtherCreditorsAndGarnishee && garnisheeCeasedDeposits &&
    sumsReceivedPaidToSupportCreditorAtLeastMonthly

def article721SeizureBecomesEnforceableAgain
    (paymentMissedWhenDue thirdPartyClaimFiledInDebtorsRecord : Bool) : Bool :=
  paymentMissedWhenDue || thirdPartyClaimFiledInDebtorsRecord

def article721BailiffGrantsReleaseAtEndOfStay (stayEnded seizureBecameEnforceableAgain : Bool) :
    Bool :=
  stayEnded && !seizureBecameEnforceableAgain

def article721ResumedRemittanceComplies
    (bailiffAdvisedSupportCreditorOtherCreditorsAndGarnishee seizablePartRemitted : Bool)
    (daysAfterAdvice : Nat) : Bool :=
  bailiffAdvisedSupportCreditorOtherCreditorsAndGarnishee && seizablePartRemitted &&
    decide (daysAfterAdvice ≤ 10)

def article722BailiffMaySeekAuthorization (convincedDebtorHasValuablePropertyOnPerson : Bool) :
    Bool :=
  convincedDebtorHasValuablePropertyOnPerson

def article722ApplicationNoticeRequired : Bool := false

def article722SearchAuthorityRequirements
    (courtAuthorizedSeizure bailiffFirstRequestedDelivery debtorRefused
      rightsAndFreedomsIntrusionLimited : Bool) : Bool :=
  courtAuthorizedSeizure && bailiffFirstRequestedDelivery && debtorRefused &&
    rightsAndFreedomsIntrusionLimited

def article722MaySeekPeaceOfficerAssistance (includedInCourtAuthorization necessary : Bool) :
    Bool :=
  includedInCourtAuthorization && necessary

end QuebecLaw.CivilProcedure
