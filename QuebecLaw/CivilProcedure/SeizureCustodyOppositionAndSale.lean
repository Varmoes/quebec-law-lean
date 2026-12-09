namespace QuebecLaw.CivilProcedure

structure Article729SafeSeizureFacts where
  safeOrBoxOpenedAndBailiffDrewUpMinutes : Bool
  identifiesPersonsPresent : Bool
  describesContentsAndSeizedProperty : Bool
  creditorDebtorAndApplicableLessorNotifiedOfMinutes : Bool
  deriving Repr

def Article729SafeSeizureFacts.requirementsMet (facts : Article729SafeSeizureFacts) : Bool :=
  facts.safeOrBoxOpenedAndBailiffDrewUpMinutes && facts.identifiesPersonsPresent &&
    facts.describesContentsAndSeizedProperty && facts.creditorDebtorAndApplicableLessorNotifiedOfMinutes

def article729CourtMayAuthorizeOpening
    (bailiffCouldNotObtainDebtorCooperation applicationMade : Bool) : Bool :=
  bailiffCouldNotObtainDebtorCooperation && applicationMade

def article729OpeningApplicationNotificationComplete
    (debtorNotified applicableLessorAndOtherLesseesNotified : Bool) : Bool :=
  debtorNotified && applicableLessorAndOtherLesseesNotified

def article729LessorBarredFromGrantingAccess
    (openingApplicationNotified bailiffAbsent : Bool) : Bool :=
  openingApplicationNotified && bailiffAbsent

def article730RegisteredVehicleNoticeRequirementsMet
    (executionNoticeToSaaq plateNumber vehicleIdentificationNumber model year : Bool) : Bool :=
  executionNoticeToSaaq && plateNumber && vehicleIdentificationNumber && model && year

def article730RegistrationTransferBarApplies
    (executionNoticeNotifiedToSaaq bailiffInformedSaaqOfGrantedRelease : Bool) : Bool :=
  executionNoticeNotifiedToSaaq && !bailiffInformedSaaqOfGrantedRelease

inductive Article731OrdinaryCustodian where
  | debtor
  | officersOfLegalPersonDebtor
  deriving Repr, DecidableEq

def article731OrdinaryCustodian (debtorIsLegalPerson : Bool) : Article731OrdinaryCustodian :=
  if debtorIsLegalPerson then .officersOfLegalPersonDebtor else .debtor

def article731DebtorMustAcceptCustody (custodyEntrustedToDebtor : Bool) : Bool :=
  custodyEntrustedToDebtor

structure Article731OtherCustodianFacts where
  courtAuthorized : Bool
  proposedCustodianSolvent : Bool
  custodyDoesNotCreateConflictOfInterestRisk : Bool
  custodyCostsReasonable : Bool
  seizingCreditorLawyerSpouseOrQualifyingRelativeOrConnection : Bool
  proposedCustodianAlreadyPossessesProperty : Bool
  proposedCustodianConsentsToSeizure : Bool
  deriving Repr

/-- The relationship class includes the seizing creditor, counsel, their
spouses and relatives or connections through the fourth degree. -/
def Article731OtherCustodianFacts.allowed (facts : Article731OtherCustodianFacts) : Bool :=
  facts.courtAuthorized && facts.proposedCustodianSolvent &&
    facts.custodyDoesNotCreateConflictOfInterestRisk && facts.custodyCostsReasonable &&
    (!facts.seizingCreditorLawyerSpouseOrQualifyingRelativeOrConnection ||
      (facts.proposedCustodianAlreadyPossessesProperty && facts.proposedCustodianConsentsToSeizure))

def article731CustodianMustDiscloseLossRiskToBailiff (situationMayCauseLossOfProperty : Bool) :
    Bool :=
  situationMayCauseLossOfProperty

def article732BailiffMaySeekSequestrator (seizureAgainstImmovable : Bool) : Bool :=
  seizureAgainstImmovable

def article732SequestratorRequirementsMet
    (accountableToBailiff interestedPersonsAdvisedBeforeCollection : Bool) : Bool :=
  accountableToBailiff && interestedPersonsAdvisedBeforeCollection

/-- The net amount remains immobilized for distribution in the same manner
as the sale proceeds. -/
def article732NetReceiptsImmobilized (collectedFruitsAndRevenues expenses : Nat) : Nat :=
  collectedFruitsAndRevenues - expenses

def article733CustodianMayMoveProperty (bailiffConsented : Bool) : Bool :=
  bailiffConsented

def article733CustodianMustProduceProperty (bailiffRequested : Bool) : Bool :=
  bailiffRequested

def article733CustodianEntitledToReceiptOrDischarge (propertyProducedToBailiff : Bool) : Bool :=
  propertyProducedToBailiff

inductive Article733CustodyViolation where
  | movedWithoutConsent
  | failedToProduce
  | damagedProperty
  | failedToDiscloseSituationResultingInLoss
  deriving Repr, DecidableEq

def article733ReparationRequired (violation : Option Article733CustodyViolation)
    (resultingPrejudice : Bool) : Bool :=
  violation.isSome && resultingPrejudice

def article733ConductPotentiallyContempt (violation : Option Article733CustodyViolation) : Bool :=
  violation.isSome

def article734BailiffMayReplaceCustodian
    (custodianIsDebtor custodianBecameInsolvent custodianRequestsDischargeOnSufficientCause :
      Bool) : Bool :=
  !custodianIsDebtor && (custodianBecameInsolvent || custodianRequestsDischargeOnSufficientCause)

def article734ConditionReportRequiredBeforeHandover (propertyToBeEntrustedToNewCustodian : Bool) :
    Bool :=
  propertyToBeEntrustedToNewCustodian

inductive Article735OrdinaryOppositionGround where
  | propertyExemptFromSeizure
  | debtExtinguished
  | proposedSalePriceNotCommerciallyReasonable
  | irregularityCausingSeriousPrejudice
  | rightToRevendicateSeizedPropertyOrPart
  deriving Repr, DecidableEq

def article735MaySeekAnnulmentInWholeOrPart
    (opposerEntitledToRaiseOrdinaryGrounds : Bool) (_ground : Article735OrdinaryOppositionGround) :
    Bool :=
  opposerEntitledToRaiseOrdinaryGrounds

def article735CourtMayAllowRemedyOfIrregularity (irregularityCausingSeriousPrejudice : Bool) :
    Bool :=
  irregularityCausingSeriousPrejudice

def article735DebtorCreditorMayOppose
    (opposesProposedSale priceNotCommerciallyReasonable saleMayHaveSeriousIrregularities : Bool) :
    Bool :=
  opposesProposedSale && (priceNotCommerciallyReasonable || saleMayHaveSeriousIrregularities)

def article735EncumbranceHolderMayOpposeSale
    (encumbranceInHoldersFavour omittedFromSaleAdvertisement wouldBeDischargedBySale : Bool) :
    Bool :=
  encumbranceInHoldersFavour && omittedFromSaleAdvertisement && wouldBeDischargedBySale

def article735MayOpposeSaleSubjectToAdvertisedEncumbrance
    (advertisedEncumbranceAdverselyAffectsInterest securitySufficientForPaymentOfClaim : Bool) :
    Bool :=
  advertisedEncumbranceAdverselyAffectsInterest && !securitySufficientForPaymentOfClaim

inductive Article736OppositionTimeTrigger where
  | minutesOfSeizureNotified
  | noticeOfSaleNotified
  | seizureInHandsOfThirdPersonNotified
  deriving Repr, DecidableEq

def article736OppositionRequirementsMet (_trigger : Article736OppositionTimeTrigger)
    (daysFromNotification : Nat) (bailiffDebtorSeizingCreditorAndGarnisheeServed
      otherCreditorsAndRegisteredRightHoldersNotified : Bool) : Bool :=
  decide (daysFromNotification ≤ 15) && bailiffDebtorSeizingCreditorAndGarnisheeServed &&
    otherCreditorsAndRegisteredRightHoldersNotified

inductive Article737Opposition where
  | timelyGeneralOpposition
  | timelyPartialReductionOrWithdrawal (courtStayedAllProceedings : Bool)
  | lateNotifiedBeforeSale (courtOrderedStayOnSufficientCause : Bool)
  | other
  deriving Repr, DecidableEq

inductive Article737ExecutionEffect where
  | executionStayed
  | executeUncontestedClaimOrRealizeUncontestedProperty
  | saleStayedByCourt
  | saleNotStayed
  | noEffectEstablished
  deriving Repr, DecidableEq

def article737ExecutionEffect : Article737Opposition → Article737ExecutionEffect
  | .timelyGeneralOpposition | .timelyPartialReductionOrWithdrawal true => .executionStayed
  | .timelyPartialReductionOrWithdrawal false => .executeUncontestedClaimOrRealizeUncontestedProperty
  | .lateNotifiedBeforeSale true => .saleStayedByCourt
  | .lateNotifiedBeforeSale false => .saleNotStayed
  | .other => .noEffectEstablished

/-- For an income-seizure opposition, the special stay concerns distribution,
rather than execution in general. -/
def article738DistributionOfSeizedIncomeStayed
    (oppositionToSeizureOfIncome judgmentAwardsSupport
      courtOrderedStayForExceptionalReasons : Bool) : Bool :=
  oppositionToSeizureOfIncome && (!judgmentAwardsSupport || courtOrderedStayForExceptionalReasons)

def article739BailiffContinuesForOtherCreditors
    (creditorsWithInstructionsOrClaims : Nat)
    (oppositionConcernsInstructionsOfOneCreditor continuedExecutionPossible opposerAdvised : Bool) :
    Bool :=
  decide (2 ≤ creditorsWithInstructionsOrClaims) && oppositionConcernsInstructionsOfOneCreditor &&
    continuedExecutionPossible && opposerAdvised

/-- Amounts are those attributable to the stay, as separately assessed. -/
def article740DismissedOpposerLiability
    (oppositionDismissed : Bool) (interestOnAmountDue safekeepingCostsDuringStay : Nat) :
    Option Nat :=
  if oppositionDismissed then some (interestOnAmountDue + safekeepingCostsDuringStay) else none

def article741RepeatOppositionStaysExecution
    (samePersonEarlierOppositionDismissed basedOnFactsAfterEarlierOppositionMade
      courtOrderedStay : Bool) : Bool :=
  samePersonEarlierOppositionDismissed && basedOnFactsAfterEarlierOppositionMade &&
    courtOrderedStay

def article741StayApplicationNoticeRequirementMet
    (courtDispensedWithNotice seizingCreditorNotified : Bool) (daysOfAdvanceNotice : Nat) :
    Bool :=
  courtDispensedWithNotice || (seizingCreditorNotified && decide (2 ≤ daysOfAdvanceNotice))

inductive Article742JudicialSaleBasis where
  | propertySeizedToExecuteJudgment
  | propertySurrenderedOrOrderedSurrenderedUnderHypothecaryRights
  deriving Repr, DecidableEq

inductive Article742JudicialSaleRegime where
  | bailiffUnderThisTitle
  | civilCodeDesignatedPersonUnderCodeAndAdaptedTitle
  deriving Repr, DecidableEq

def article742JudicialSaleRegime : Article742JudicialSaleBasis → Article742JudicialSaleRegime
  | .propertySeizedToExecuteJudgment => .bailiffUnderThisTitle
  | .propertySurrenderedOrOrderedSurrenderedUnderHypothecaryRights =>
    .civilCodeDesignatedPersonUnderCodeAndAdaptedTitle

structure Article743BailiffSaleDuties where
  responsibleForSaleOperations : Bool
  capacityDisclosedToInterestedPersonsAndPurchaserAtSale : Bool
  creditorDebtorAndRequestingInterestedPersonsKeptInformed : Bool
  recordsSufficientForAccounting : Bool
  deriving Repr

def Article743BailiffSaleDuties.requirementsMet (facts : Article743BailiffSaleDuties) : Bool :=
  facts.responsibleForSaleOperations &&
    facts.capacityDisclosedToInterestedPersonsAndPurchaserAtSale &&
    facts.creditorDebtorAndRequestingInterestedPersonsKeptInformed && facts.recordsSufficientForAccounting

def article743BailiffMaySeekCourtInstructionsOrOrder (bailiffConsidersNecessary : Bool) : Bool :=
  bailiffConsidersNecessary

inductive Article744JudicialSaleMethod where
  | byAgreement
  | tenders
  | auction
  deriving Repr, DecidableEq

def article744SaleMethodRequirementsMet (_method : Article744JudicialSaleMethod)
    (termsSetByBailiff inDebtorAndCreditorsInterests commerciallyReasonablePrice
      mostAppropriateMethodInCircumstances : Bool) : Bool :=
  termsSetByBailiff && inDebtorAndCreditorsInterests && commerciallyReasonablePrice &&
    mostAppropriateMethodInCircumstances

def article745ImmediateSaleWithoutFormalitiesPermitted
    (movable perishableRapidlyDepreciatingOrCostlyToPreserve : Bool) : Bool :=
  movable && perishableRapidlyDepreciatingOrCostlyToPreserve

def article746MultipleItemQuantityLimitMet (severalSeizedItems necessaryForPrincipalInterestAndCosts
    debtorConsentedInWritingToSaleOfAllSeizedProperty : Bool) : Bool :=
  !severalSeizedItems || necessaryForPrincipalInterestAndCosts ||
    debtorConsentedInWritingToSaleOfAllSeizedProperty

def article746DebtorMaySetSaleOrder (hypothecaryCreditorStatutoryRightsPreventOrder : Bool) :
    Bool :=
  !hypothecaryCreditorStatutoryRightsPreventOrder

end QuebecLaw.CivilProcedure
