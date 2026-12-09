namespace QuebecLaw.Obligations

/-- Transfer of the seller's rights over the land is immaterial to this requirement. -/
def article1785PreliminaryContractRequired (existingOrPlannedResidentialImmovable
    builderOrDeveloperSells naturalPersonAcquiresForOwnOccupancy : Bool) : Bool :=
  existingOrPlannedResidentialImmovable && builderOrDeveloperSells &&
    naturalPersonAcquiresForOwnOccupancy

def article1785WithdrawalClausesSufficient (statesTenDaysFromSigning
    memorandumRequired statesExtendedWithdrawalForLateMemorandum : Bool) : Bool :=
  statesTenDaysFromSigning && (!memorandumRequired || statesExtendedWithdrawalForLateMemorandum)

inductive Article1785MemorandumStatus where
  | notRequiredOrDeliveredAtSigning
  | requiredNotYetReceived
  | requiredReceivedLate (withinTenDaysOfReceipt : Bool)
  deriving Repr, DecidableEq

def article1785WithdrawalPeriodOpen (withinTenDaysOfSigning : Bool)
    (memorandum : Article1785MemorandumStatus) : Bool :=
  withinTenDaysOfSigning || match memorandum with
    | .notRequiredOrDeliveredAtSigning => false
    | .requiredNotYetReceived => true
    | .requiredReceivedLate withinTenDays => withinTenDays

structure PreliminaryContractContentFacts where
  identifiesSellerAndPromisorWithAddresses : Bool
  statesWorkPriceDeliveryDateAndChargingRealRights : Bool
  providesUsefulPropertyCharacteristics : Bool
  providesPriceReviewTermsIfRevisable : Bool
  includesApplicableRegulatoryInformation : Bool
  deriving Repr

def PreliminaryContractContentFacts.compliesWithArticle1786
    (facts : PreliminaryContractContentFacts) : Bool :=
  facts.identifiesSellerAndPromisorWithAddresses && facts.statesWorkPriceDeliveryDateAndChargingRealRights &&
    facts.providesUsefulPropertyCharacteristics && facts.providesPriceReviewTermsIfRevisable &&
    facts.includesApplicableRegulatoryInformation

/-- Both amounts use the same unit; 0.5% is exactly one two-hundredth. -/
def article1786WithdrawalIndemnityWithinLimit (indemnity agreedSalePrice : Nat) : Bool :=
  decide (200 * indemnity ≤ agreedSalePrice)

inductive Article1787SaleSubject where
  | dividedCoOwnershipFraction
  | undividedResidentialImmovableShare
  | residenceInDevelopmentWithCommonFacilities
  | fractionWithPeriodicSuccessiveEnjoymentForSeveralPurchasers
  | other
  deriving Repr, DecidableEq

/-- The memorandum is to be delivered when the preliminary contract is signed. -/
def Article1787SaleSubject.requiresMemorandum (subject : Article1787SaleSubject) : Bool :=
  match subject with
  | .other => false
  | _ => true

structure Article1788MemorandumFacts where
  includesPrescribedInformation : Bool
  identifiesArchitectsEngineersBuildersAndDevelopers : Bool
  includesOverallPlanAndApplicableDevelopmentPlanAndSpecificationsSummary : Bool
  containsBudgetFacilitiesAndManagementInformation : Bool
  statesApplicableEmphyteusisOrSuperficies : Bool
  describesApplicableGuaranteePlanAndHowToConsultIt : Bool
  appendsCoOwnershipDeclarationOrIndivisionAgreementAndByLaws : Bool
  deriving Repr

/-- The annexes may be copies or summaries, including drafts. -/
def Article1788MemorandumFacts.complies (facts : Article1788MemorandumFacts) : Bool :=
  facts.includesPrescribedInformation && facts.identifiesArchitectsEngineersBuildersAndDevelopers &&
    facts.includesOverallPlanAndApplicableDevelopmentPlanAndSpecificationsSummary &&
    facts.containsBudgetFacilitiesAndManagementInformation &&
    facts.statesApplicableEmphyteusisOrSuperficies &&
    facts.describesApplicableGuaranteePlanAndHowToConsultIt &&
    facts.appendsCoOwnershipDeclarationOrIndivisionAgreementAndByLaws

def article1789MemorandumCompliesForDividedFraction (listsDeveloperOrBuilderLeases
    statesMaximumFractionsIntendedForLease : Bool) : Bool :=
  listsDeveloperOrBuilderLeases && statesMaximumFractionsIntendedForLease

def article1790SyndicateMaySeekResiliation (developerOrBuilderExceededMaximum
    notifiedLessor notifiedLessee : Bool) : Bool :=
  developerOrBuilderExceededMaximum && notifiedLessor && notifiedLessee

/--
Selects the excess leases first from relevant leases ordered newest to oldest,
assuming each lease in the list counts as one fraction toward the maximum.
-/
def article1790LeasePriority {LeaseId : Type} (leasesNewestFirst : List LeaseId)
    (maximumFractions : Nat) : List LeaseId :=
  leasesNewestFirst.take (leasesNewestFirst.length - maximumFractions)

structure Article1791BudgetFacts where
  basedOnYearOfFullOccupancy : Bool
  startsAtCoOwnershipRegistrationWhenApplicable : Bool
  includesDebtsClaimsRevenuesExpendituresAndCommonExpenses : Bool
  statesFractionLevelTaxesTaxRatesAndAnnualContributions : Bool
  deriving Repr

def Article1791BudgetFacts.hasRequiredBasisAndContent (facts : Article1791BudgetFacts) : Bool :=
  facts.basedOnYearOfFullOccupancy && facts.startsAtCoOwnershipRegistrationWhenApplicable &&
    facts.includesDebtsClaimsRevenuesExpendituresAndCommonExpenses &&
    facts.statesFractionLevelTaxesTaxRatesAndAnnualContributions

def article1791ContingencyContributionComplies (contribution reconstructionCost : Nat)
    (followsContingencyFundStudy : Bool) : Bool :=
  decide (200 * contribution = reconstructionCost) || followsContingencyFundStudy

/--
Use comparable forecast and actual expenses, with actual amounts from the
first full fiscal year after loss of control. The excluded amount must be
attributed to syndicate decisions on or after appointment of the new board.
-/
def article1791DeveloperReimbursement (forecast actual attributedToLaterDecisions : Nat) : Nat :=
  if 100 * forecast < 90 * actual then actual - forecast - attributedToLaterDecisions
  else 0

theorem article1791_reimbursementLeDifference (forecast actual later : Nat) :
    article1791DeveloperReimbursement forecast actual later ≤ actual - forecast := by
  unfold article1791DeveloperReimbursement
  split
  · exact Nat.sub_le _ _
  · exact Nat.zero_le _

inductive Article1791_1ProtectionMethod where
  | guaranteePlan
  | insurance
  | suretyship
  | trustAccountOfProfessionalOrderMember
  | otherPrescribedMethod
  deriving Repr, DecidableEq

/--
For a covered builder or developer deposit. Supply coverage from compliant
methods without overlap and disregard any agreement reducing protection.
-/
def article1791_1DepositFullyProtected (depositAmount coveredAmountWithoutOverlap : Nat)
    (compliantMethods : List Article1791_1ProtectionMethod) : Bool :=
  !compliantMethods.isEmpty && decide (depositAmount ≤ coveredAmountWithoutOverlap)

/-- Payment goes back to the depositor subject to the prescribed terms and conditions. -/
def article1791_1DepositMustBeReturned (coveredDeposit fractionNotDeliveredByAgreedDate
    regulatoryReturnConditionsMet : Bool) : Bool :=
  coveredDeposit && fractionNotDeliveredByAgreedDate && regulatoryReturnConditionsMet

/-- Registration and deadline facts are measured from legal registrability of the declaration. -/
def article1792MayResolveWithoutFormality (saleOfCoOwnershipFraction
    thirtyDayPeriodFromRegistrabilityExpired registeredWithinPeriod : Bool) : Bool :=
  saleOfCoOwnershipFraction && thirtyDayPeriodFromRegistrabilityExpired && !registeredWithinPeriod

inductive Article1793Remedy where
  | annulmentAndDamages
  | maintainSaleAndReduceObligationByRecoverableDamages
  | requirementsNotEstablished
  deriving Repr, DecidableEq

/--
Timeliness is classified under the legally applicable 90-day window. The
renderings differ in how they connect the sale and art. 1104 meeting anchors.
-/
def article1793Remedy (requiredDocumentMissingOrDefective seriousResultingInjury
    filedWithinApplicablePeriod buyerPrefersMaintainingSale : Bool) : Article1793Remedy :=
  if requiredDocumentMissingOrDefective && seriousResultingInjury && filedWithinApplicablePeriod then
    if buyerPrefersMaintainingSale then .maintainSaleAndReduceObligationByRecoverableDamages
    else .annulmentAndDamages
  else .requirementsNotEstablished

/-- Refers covered sales to the warranties of contracts of enterprise or services, as adapted. -/
def article1794EnterpriseWarrantyRulesApply (developerSale
    contractorSellsOwnedLandWithExistingOrPlannedResidentialImmovable : Bool) : Bool :=
  developerSale || contractorSellsOwnedLandWithExistingOrPlannedResidentialImmovable

def article1795IsExchange (reciprocalTransfersOfOwnership eachSubjectIsPropertyOtherThanMoney :
    Bool) : Bool :=
  reciprocalTransfersOfOwnership && eachSubjectIsPropertyOtherThanMoney

inductive Article1796ExchangeEffect where
  | returnReceivedPropertyWithoutDeliveringPromisedProperty
  | cannotBeCompelledToDeliverPromisedProperty
  | ruleNotTriggered
  deriving Repr, DecidableEq

def article1796ExchangeEffect (provedOtherPartyWasNotOwner alreadyReceivedOtherProperty : Bool) :
    Article1796ExchangeEffect :=
  if provedOtherPartyWasNotOwner then
    if alreadyReceivedOtherProperty then .returnReceivedPropertyWithoutDeliveringPromisedProperty
    else .cannotBeCompelledToDeliverPromisedProperty
  else .ruleNotTriggered

end QuebecLaw.Obligations
