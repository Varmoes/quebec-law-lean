namespace QuebecLaw.Insurers.CorporateFinanceAndMutualShares

inductive ReservedExpression where
  | mutualCompany
  | reciprocalUnion

def reservedExpressionPermitted234 (isMutualCompany isReciprocalUnion : Bool) :
    ReservedExpression → Bool
  | .mutualCompany => isMutualCompany
  | .reciprocalUnion => isReciprocalUnion

def proceedingCanContinueUnderNewName235 (insuranceCompanyChangedName partyToProceeding : Bool) :
    Bool :=
  insuranceCompanyChangedName && partyToProceeding

def chapterRuleTakesPrecedence236 (chapterRuleApplies conflictingEnterprisePublicityRule : Bool) :
    Bool :=
  chapterRuleApplies && conflictingEnterprisePublicityRule

def segregatedFundFormationAvailable237 (authorizedForLifeInsurance boardResolution
    forComplianceWith76 : Bool) : Bool :=
  authorizedForLifeInsurance && boardResolution && forComplianceWith76

def separateEntityRequirementAvailable238 (nonInsurerActivity standaloneEnterprise
    authorityConsidersActDifficultOrIneffective : Bool) (grossRevenueShareBasisPoints : Nat) :
    Bool :=
  nonInsurerActivity && standaloneEnterprise && authorityConsidersActDifficultOrIneffective &&
    grossRevenueShareBasisPoints >= 200

def federationFormationPermitted239 (underInsurersAct : Bool) : Bool :=
  underInsurersAct

def sameClassControlPermitted240 (regulatedByThisTitle foreignConstituted
    ministerAuthorizedForCurrentPeriod undertakingToContinueBeforeExpiry : Bool) : Bool :=
  regulatedByThisTitle ||
    (foreignConstituted && ministerAuthorizedForCurrentPeriod && undertakingToContinueBeforeExpiry)

def nonInsuranceActivityPermitted241 (mutualIsFederationMember federationAuthorized : Bool) :
    Bool :=
  !mutualIsFederationMember || federationAuthorized

structure DebtIssue242 where
  shortTermLiquidityLoan : Bool
  unsecured : Bool
  aggregateUnsecuredDebtIssuancesWithinLimit : Bool
  boardResolutionSetsRequiredTerms : Bool
  memberOfFederation : Bool
  federationAuthorized : Bool

def debtIssueSufficient242 (f : DebtIssue242) : Bool :=
  (f.shortTermLiquidityLoan || f.unsecured) &&
    (!f.unsecured || f.aggregateUnsecuredDebtIssuancesWithinLimit) &&
    f.boardResolutionSetsRequiredTerms && (!f.memberOfFederation || f.federationAuthorized)

inductive SecurityPurpose243 where
  | shortTermLiquidityLoan
  | advanceUnder40_5
  | qualifyingOutsideQuebecDepositGuaranteeAdvance
  | qualifyingClearingMembershipAndAssurance
  | other
  deriving DecidableEq

def movableSecurityPermitted243 (authorityAuthorized : Bool) (purpose : SecurityPurpose243) :
    Bool :=
  authorityAuthorized || purpose != .other

def regulatedShareIssuePermitted244 (fullyPaid : Bool) : Bool :=
  fullyPaid

def sharePurchaseOrRedemptionPaymentBar245 (section95Ground reasonableGroundsAssetsOrCapitalInadequateNowOrAfterPayment : Bool) : Bool :=
  section95Ground || reasonableGroundsAssetsOrCapitalInadequateNowOrAfterPayment

def capitalReductionBar246 (section101Ground reasonableGroundsAssetsOrCapitalInadequateNowOrAfterReduction : Bool) : Bool :=
  section101Ground || reasonableGroundsAssetsOrCapitalInadequateNowOrAfterReduction

def dividendBar247 (shareOrShareAcquisitionRightsDividend section104Ground
    reasonableGroundsAssetsOrCapitalInadequateNowOrAfterPayment : Bool) : Bool :=
  !shareOrShareAcquisitionRightsDividend &&
    (section104Ground || reasonableGroundsAssetsOrCapitalInadequateNowOrAfterPayment)

def noticeRequired248 (intendsToAcquireSignificantInterest
    significantHolderWithoutControlIntendsToAcquireControl : Bool) : Bool :=
  intendsToAcquireSignificantInterest || significantHolderWithoutControlIntendsToAcquireControl

def noticeTimely248 (sentToAuthority : Bool) (daysInAdvance : Nat) : Bool :=
  sentToAuthority && daysInAdvance >= 30

inductive AcquirerDetails249 where
  | naturalPerson (resumeIncluded : Bool)
  | group (juridicalFormAndApplicableControllerIncluded : Bool)

def noticeContentsSufficient249 (nameAndAddress votingSharesDescribed : Bool)
    (details : AcquirerDetails249) : Bool :=
  nameAndAddress && votingSharesDescribed &&
    match details with
    | .naturalPerson resumeIncluded => resumeIncluded
    | .group formAndController => formAndController

def reportSufficient250 (corporationAndDevelopmentEffects industryEffectsInQuebec sentToMinister :
    Bool) : Bool :=
  corporationAndDevelopmentEffects && industryEffectsInQuebec && sentToMinister

def ministerApprovalAvailable251 (coveredAcquisition considersAdvisable : Bool) : Bool :=
  coveredAcquisition && considersAdvisable

def votingAdministrationOrderAvailable252 (holderOfSection248Interest ministerApproved : Bool) :
    Bool :=
  holderOfSection248Interest && !ministerApproved

def substituteVotingOrderAvailable253 (coveredControlOrSignificantInterest
    substitutesForSpecifiedAuthorizationMeasure : Bool) (yearsFromOrder : Nat) : Bool :=
  coveredControlOrSignificantInterest && substitutesForSpecifiedAuthorizationMeasure &&
    yearsFromOrder <= 5

def challengeAvailable254 (section252Or253Order challengeBeforeFinancialMarketsTribunal : Bool)
    (daysFromNotification : Nat) : Bool :=
  section252Or253Order && challengeBeforeFinancialMarketsTribunal && daysFromNotification <= 30

inductive ChallengeOutcome254 where
  | confirm
  | quash

def profitDistributionAvailable255 (regulatedCorporationControlledByMutual
    authorizedSameClass memberNotShareholder : Bool) : Bool :=
  regulatedCorporationControlledByMutual && authorizedSameClass && memberNotShareholder

def shareCapitalUnlimited256 : Bool := true

def mutualShareIssuePermitted257 (contributionPaidInMoney fullyPaid issuedUnderAmalgamation :
    Bool) : Bool :=
  contributionPaidInMoney && (fullyPaid || issuedUnderAmalgamation)

def mutualShareTermsSufficient258 (registeredForm confersMeetingOrOfficeRights : Bool) : Bool :=
  registeredForm && !confersMeetingOrOfficeRights

def liquidationReimbursementAvailable259 (liquidationOrDissolution otherObligationsProvidedFor :
    Bool) : Bool :=
  liquidationOrDissolution && otherObligationsProvidedFor

def ordinaryRedemptionPrice259 (redeemableUnderBylaws bylawsSpecifyDifferentPrice : Bool)
    (contributionPaid unpaidDeclaredInterest : Nat) : Option Nat :=
  if redeemableUnderBylaws && !bylawsSpecifyDifferentPrice then
    some (contributionPaid + unpaidDeclaredInterest)
  else none

def equalClassRightsRequired260 (sameShareClass : Bool) : Bool :=
  sameShareClass

def shareExistenceAttested261 (enteredInSecuritiesRegister : Bool) : Bool :=
  enteredInSecuritiesRegister

def ordinaryShareTransferAllowed262 (compliesWithBylaws : Bool) : Bool :=
  compliesWithBylaws

def successionTransmissionAllowed262 (heirOrLegateeByParticularTitle
    bylawsProvideRedemptionOnDeath : Bool) : Bool :=
  heirOrLegateeByParticularTitle && !bylawsProvideRedemptionOnDeath

structure ClassBylawContents263 where
  contribution : Bool
  maximumInterest : Bool
  transferConditionsAndMethod : Bool
  applicableRedemptionTerms : Bool
  liquidationRepaymentOrder : Bool
  otherClassRightsPrivilegesRestrictions : Bool

def classBylawSufficient263 (f : ClassBylawContents263) : Bool :=
  f.contribution && f.maximumInterest && f.transferConditionsAndMethod &&
    f.applicableRedemptionTerms && f.liquidationRepaymentOrder &&
    f.otherClassRightsPrivilegesRestrictions

def copySentToAuthority263 (sent : Bool) : Bool :=
  sent

end QuebecLaw.Insurers.CorporateFinanceAndMutualShares
