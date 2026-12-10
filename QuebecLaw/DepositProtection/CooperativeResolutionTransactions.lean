namespace QuebecLaw.DepositProtection.CooperativeResolutionTransactions

def amalgamationContinuanceAvailable40_26 (membersOfSameCooperativeGroupWithinAuthoritySelection
    continuesAsOneQuebecSavingsCompany articlesPrepared : Bool) : Bool :=
  membersOfSameCooperativeGroupWithinAuthoritySelection && continuesAsOneQuebecSavingsCompany &&
    articlesPrepared

structure Articles40_27 where
  titleIIIContentsExceptFounderParticulars : Bool
  conversionMethod : Bool
  incompleteConversion : Bool
  additionalOrReplacementPaymentSpecified : Bool
  fractionalShares : Bool
  substitutePaymentSpecified : Bool
  applicableIntragroupShares : Bool
  cancellationWithoutRepaymentOrConversionSpecified : Bool

def articlesSufficient40_27 (f : Articles40_27) : Bool :=
  f.titleIIIContentsExceptFounderParticulars && f.conversionMethod &&
    (!f.incompleteConversion || f.additionalOrReplacementPaymentSpecified) &&
    (!f.fractionalShares || f.substitutePaymentSpecified) &&
    (!f.applicableIntragroupShares || f.cancellationWithoutRepaymentOrConversionSpecified)

def certificateProcessSufficient40_28 (afterArticles preparedInDuplicate statesEffectiveDate
    copiesSentToRegistrar depositedInEnterpriseRegister : Bool) : Bool :=
  afterArticles && preparedInDuplicate && statesEffectiveDate &&
    copiesSentToRegistrar && depositedInEnterpriseRegister

def statutorySuccession40_29 (legalPersonInvolved effectiveDateReached : Bool) : Bool :=
  legalPersonInvolved && effectiveDateReached

inductive CompanyName where
  | predecessorCooperativeOrFund
  | nameAssignedInArticles
  deriving DecidableEq

def nameForExercise40_30 (rightOrObligationPredatesAmalgamation : Bool) : CompanyName :=
  if rightOrObligationPredatesAmalgamation then .predecessorCooperativeOrFund
  else .nameAssignedInArticles

def creditorMayUseEitherName40_30 (creditorOfCooperativeOrFundBeforeAmalgamation : Bool) : Bool :=
  creditorOfCooperativeOrFundBeforeAmalgamation

def headOfficeLocation40_31 (federationFormerHeadOffice : String) : String :=
  federationFormerHeadOffice

def formerDomicileForumAvailable40_31 (quebecCourt basedOnEarlierRightOrObligation
    courtOfPriorDomicile plaintiffSelects : Bool) : Bool :=
  quebecCourt && basedOnEarlierRightOrObligation && courtOfPriorDomicile && plaintiffSelects

def amalgamationWindingUpConditions40_32 (authorityReceiverUnder40_14
    includesWholeGroup declarationSpecifiesInvolvedLegalPersons : Bool) : Bool :=
  authorityReceiverUnder40_14 && (includesWholeGroup || declarationSpecifiesInvolvedLegalPersons)

def resolutionProvisionsContinue40_33 (continuationOfGroupMember
    formerGroupMemberAtGroupCessation notContinuedOrDissolvedAtCessation : Bool) : Bool :=
  continuationOfGroupMember ||
    (formerGroupMemberAtGroupCessation && notContinuedOrDissolvedAtCessation)

inductive BridgeKind where
  | financialServicesCooperative
  | quebecSavingsCompany
  | trustCompany

def bridgeAuthorizationRequired40_34 (_ : BridgeKind)
    (establishedToAssumeMemberDepositLiabilities : Bool) : Bool :=
  establishedToAssumeMemberDepositLiabilities

def depositorBecomesMember40_35 (cooperativeBridge assumedDepositorsMoneyDepositLiability :
    Bool) : Bool :=
  cooperativeBridge && assumedDepositorsMoneyDepositLiability

def bridgeCooperativeExclusions40_35 : List Nat :=
  [7, 8, 11, 12, 13, 14, 15, 33, 34, 35, 36, 37, 186, 187, 188, 189, 190, 195, 286]

def ordinaryConstitutionRulesDisapplied40_36 (authorityFoundingCorporation
    trustOrQuebecSavingsCompany : Bool) : Bool :=
  authorityFoundingCorporation && trustOrQuebecSavingsCompany

def trustAuthorizationRequired40_36 (authorityFoundedTrustCompany incorporated : Bool) : Bool :=
  authorityFoundedTrustCompany && incorporated

def contemplatedAssetManagementTransfer40_37 (assetOrLiabilityOfCooperativeGroupLegalPerson
    depositLiability : Bool) : Bool :=
  assetOrLiabilityOfCooperativeGroupLegalPerson && !depositLiability

inductive Receiver where
  | authority
  | designee
  deriving DecidableEq

def receiver40_38 (authorityDesignatedAnotherPerson : Bool) : Receiver :=
  if authorityDesignatedAnotherPerson then .designee else .authority

def specialPublicBodyGroundDisapplied40_39 (bridgeOrAssetManagementCompany
    basedOnListedPublicExpensesFundingOrCapitalGround : Bool) : Bool :=
  bridgeOrAssetManagementCompany && basedOnListedPublicExpensesFundingOrCapitalGround

def agencyStatusExcluded40_39 (bridgeOrAssetManagementCompany
    assertedMandataryOfAuthorityOrState : Bool) : Bool :=
  bridgeOrAssetManagementCompany && assertedMandataryOfAuthorityOrState

inductive ResolutionAct where
  | transfer
  | renunciation
  | concession

def resolutionActWithinScope40_40 (_ : ResolutionAct)
    (concernsAssetLiabilityOrRightOfCooperativeGroupLegalPerson : Bool) : Bool :=
  concernsAssetLiabilityOrRightOfCooperativeGroupLegalPerson

inductive ContractTermsMode where
  | authorityDeterminesUnilaterally
  | authorityMayAgreeOnBehalfOfLegalPerson
  deriving DecidableEq

def contractTermsMode40_41 (counterpartyAuthorityBridgeOrAssetManagementCompany : Bool) :
    ContractTermsMode :=
  if counterpartyAuthorityBridgeOrAssetManagementCompany then .authorityDeterminesUnilaterally
  else .authorityMayAgreeOnBehalfOfLegalPerson

def realRightPurged40_42 (assetTransferred authorityDecidesOtherwise assetPartOfUniversality
    rightSecuresLiabilityInSameUniversality : Bool) : Bool :=
  assetTransferred && !authorityDecidesOtherwise &&
    !(assetPartOfUniversality && rightSecuresLiabilityInSameUniversality)

def transactionDeemedMadeWithBridge40_43
    (allGuaranteedRecordedDepositsOfOneInstitutionTransferred priorTransactionNotYetRecorded
    transactionAfterEstablishment : Bool) : Bool :=
  allGuaranteedRecordedDepositsOfOneInstitutionTransferred &&
    (priorTransactionNotYetRecorded || transactionAfterEstablishment)

def fullDepositSubrogation40_44 (bridgeAssumesDepositLiability depositNotEntirelyGuaranteed :
    Bool) : Bool :=
  bridgeAssumesDepositLiability && depositNotEntirelyGuaranteed

def depositorBarLifted40_44 (bridgeReceivedAmountEqualToUnguaranteedPart : Bool) : Bool :=
  bridgeReceivedAmountEqualToUnguaranteedPart

def guaranteeWithinOriginalLimit40_45 (proposedGuarantee originalGuarantee : Nat) : Bool :=
  proposedGuarantee <= originalGuarantee

def successorCovered40_46 (acquiredGroupAssetsAndLiabilities becomesPartyToProceedingOrContract
    becomesMemberOfOrganization : Bool) : Bool :=
  acquiredGroupAssetsAndLiabilities && (becomesPartyToProceedingOrContract || becomesMemberOfOrganization)

def temporaryProtectionContinues40_46 (coveredSuccessor renounced : Bool)
    (daysSinceAcquisition : Nat) : Bool :=
  coveredSuccessor && !renounced && daysSinceAcquisition < 90

inductive ClearingUndertaking where
  | unconditionalGuarantee
  | ensureBridgeAssumption

def clearingSupportAvailable40_47 (_ : ClearingUndertaking) (paymentsCanadaMemberClearingForCoveredInstitution
    conformsToCanadianPaymentsActAndRules : Bool) : Bool :=
  paymentsCanadaMemberClearingForCoveredInstitution && conformsToCanadianPaymentsActAndRules

def financialObligationAvailable40_48 (neededToImplementResolutionPlan : Bool) : Bool :=
  neededToImplementResolutionPlan

def transferOrderAvailable40_49 (coveredSharesOrSubordinatedDebt issuedByGroupDepositInstitution
    acquirerAuthorityBridgeOrAssetManagementCompany : Bool) : Bool :=
  coveredSharesOrSubordinatedDebt && issuedByGroupDepositInstitution &&
    acquirerAuthorityBridgeOrAssetManagementCompany

def transferEffective40_49 (qualifyingTransfer enteredInIssuerRegister : Bool) : Bool :=
  qualifyingTransfer && enteredInIssuerRegister

def contributedCapitalConversionAvailable40_50 (qualifyingContributedCapitalDestination
    sharesIssuedByGroupDepositInstitution negotiableTransferableUnsecuredDebtInClassAtIssue :
    Bool) : Bool :=
  qualifyingContributedCapitalDestination &&
    (sharesIssuedByGroupDepositInstitution || negotiableTransferableUnsecuredDebtInClassAtIssue)

def indemnityEligible40_51 (holderOrCreditorEligibleUnderPlan
    worseBecauseOfResolutionThanOnLiquidationOrWindingUp : Bool) : Bool :=
  holderOrCreditorEligibleUnderPlan && worseBecauseOfResolutionThanOnLiquidationOrWindingUp

def notifyBoardRequired40_52 (authorityConsidersResolutionFinishedForGroupLegalPerson : Bool) :
    Bool :=
  authorityConsidersResolutionFinishedForGroupLegalPerson

def closureRequired40_53 (boardConsidersClosureForLegalPersonInPublicInterest : Bool) : Bool :=
  boardConsidersClosureForLegalPersonInPublicInterest

def closureOrderProcedureSufficient40_54 (recordedInWriting copySentToAuthority
    promptlyPublishedInBulletin : Bool) : Bool :=
  recordedInWriting && copySentToAuthority && promptlyPublishedInBulletin

def divisionCeasesToApply40_54 (namedLegalPerson closureDecisionPublished : Bool) : Bool :=
  namedLegalPerson && closureDecisionPublished

def costPriority40_55 (assetsOfCooperativeGroupLegalPerson properlyIncurredResolutionCosts :
    Bool) : Bool :=
  assetsOfCooperativeGroupLegalPerson && properlyIncurredResolutionCosts

end QuebecLaw.DepositProtection.CooperativeResolutionTransactions
