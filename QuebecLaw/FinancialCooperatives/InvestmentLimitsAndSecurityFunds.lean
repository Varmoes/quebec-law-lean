namespace QuebecLaw.FinancialCooperatives.InvestmentLimitsAndSecurityFunds

/-- Section 468. Matching maturities, diversification, authorized transaction types and limits. -/
def investmentPolicyContents
    (matchesMaturities appropriateDiversification describesAuthorizedTypesAndLimits : Prop) : Prop :=
  matchesMaturities ∧ appropriateDiversification ∧ describesAuthorizedTypesAndLimits

/-- Section 469. Federation establishes and adopts binding member investment policy. -/
def federationAdoptsMemberPolicy
    (established adopted : Prop) : Prop :=
  established ∧ adopted

/-- Section 470. Unaffiliated credit union must establish and adopt its own policy. -/
def standaloneUnionPolicyCompliant
    (unaffiliatedCreditUnion established adopted : Prop) : Prop :=
  unaffiliatedCreditUnion → established ∧ adopted

/-- Section 471. On request, own policy and, for federation, member policy transmission. -/
def investmentPoliciesReported
    (authorityRequests memberCreditUnion federation ownPolicySent memberPolicySent : Prop) : Prop :=
  authorityRequests → ((¬ memberCreditUnion → ownPolicySent) ∧ (federation → memberPolicySent))

/-- Section 473. Either value or vote holdings above 30% exceed ordinary securities limit. -/
def ordinarySecuritiesLimitExceeded
    (valueBasisPoints votingBasisPoints : Nat) : Prop :=
  3000 < valueBasisPoints ∨ 3000 < votingBasisPoints

/-- Section 473.1. Qualifying writing for four listed capital interests. -/
def contributedCapitalSecurity
    (writingAttests corporateShare jointStockShare cooperativeOrMutualShare generalPartnerOrLimitedSpecialPartnerShare : Prop) : Prop :=
  writingAttests ∧ (corporateShare ∨ jointStockShare ∨ cooperativeOrMutualShare ∨ generalPartnerOrLimitedSpecialPartnerShare)

/-- Section 474. Control or prescribed acquisition exception with member-union authorization gate. -/
def acquisitionException
    (postAcquisitionControl prescribedCase memberCreditUnion federationAuthorized : Prop) : Prop :=
   (postAcquisitionControl ∨ prescribedCase) ∧ (memberCreditUnion → federationAuthorized)

/-- Section 474.1. Sections 473 and 474 disapplied to specified federation holdings or acquisitions. -/
def participatingAuxiliarySecuritiesExempt
    (federation issuedByItsParticipatingAuxiliaryMember : Prop) : Prop :=
  federation ∧ issuedByItsParticipatingAuxiliaryMember

/-- Section 475. Member union exclusion and federation Division VI constraint. -/
def issuingCorporationSecuritiesPermittedUnderInvestmentDivision
    (holderIsMemberUnion holderIsFederation compliesWithDivisionSix : Prop) : Prop :=
  ¬ holderIsMemberUnion ∧ (holderIsFederation → compliesWithDivisionSix)

/-- Section 476. Issuing corporation classification. -/
def issuingCorporation
    (businessCorporationConstitutedOrContinuedUnderAct articlesLimitActivitiesToAuthorizedPublicIssuesAndExchanges allVotingSharesHeldByFederation issuerOfExchangeSecuritiesIsFederationOrItsMemberUnion : Prop) : Prop :=
  businessCorporationConstitutedOrContinuedUnderAct ∧ articlesLimitActivitiesToAuthorizedPublicIssuesAndExchanges ∧ allVotingSharesHeldByFederation ∧ issuerOfExchangeSecuritiesIsFederationOrItsMemberUnion

/-- Section 477. Accessory guarantee ground for obtaining otherwise contravening property. -/
def accessoryGuaranteeException
    (obtainsOrPreservesAccessoryGuarantee forInvestmentOrOtherFinancialTransaction : Prop) : Prop :=
  obtainsOrPreservesAccessoryGuarantee ∧ forInvestmentOrOtherFinancialTransaction

/-- Section 478. Authority power where both links in specified control chain hold. -/
def authorityMayRegulateHoldingCompany
    (cooperativeControlsHoldingCompany holdingCompanyConstitutedUnderBusinessCorporationsAct holdingCompanyControlsFinancialInstitution : Prop) : Prop :=
  cooperativeControlsHoldingCompany ∧ holdingCompanyConstitutedUnderBusinessCorporationsAct ∧ holdingCompanyControlsFinancialInstitution

/-- Section 479. Federation’s investment-compliance instructions power for group entities. -/
def writtenInvestmentInstructionsAllowed
    (recipientCreditUnionOrLegalPerson recipientInFinancialGroup issuedToEnsureActCompliance : Prop) : Prop :=
  recipientCreditUnionOrLegalPerson ∧ recipientInFinancialGroup ∧ issuedToEnsureActCompliance

/-- Section 479.1. Dispose of noncompliant holdings as soon as markets permit. -/
def disposalIsDue
    (propertyHeldInContraventionOf473 marketConditionsPermit : Prop) : Prop :=
  propertyHeldInContraventionOf473 ∧ marketConditionsPermit

/-- Section 479.2. Joint and several officer liability for agreed contravention causing cooperative loss. -/
def officerSolidarilyLiable
    (officer agreedToContraventionOf473 resultingCooperativeLoss : Prop) : Prop :=
  officer ∧ agreedToContraventionOf473 ∧ resultingCooperativeLoss

/-- Section 480. Federation holds all voting shares directly and Authority approves qualifying articles deposit. -/
def issuingCorporationStructuralCompliance
    (directlyHoldsAllVotesAtAllTimes depositingArticlesWithObjects authorityApprovedDeposit : Prop) : Prop :=
  directlyHoldsAllVotesAtAllTimes ∧ (depositingArticlesWithObjects → authorityApprovedDeposit)

/-- Section 481. Public issue and its amount and terms require prior controlling-federation resolution. -/
def publicIssueApproval
    (issuerWithin475 federationIsController priorApprovalByResolution approvesIssueAmountAndTerms : Prop) : Prop :=
  issuerWithin475 ∧ federationIsController ∧ priorApprovalByResolution ∧ approvesIssueAmountAndTerms

/-- Section 482. Expedient public-issue allotment to security fund and fund purchase obligation. -/
def securityFundIssueCompliant
    (publicIssue issuanceToFundExpedient issuedToFund fundAcquiredSecurities : Prop) : Prop :=
   (publicIssue ∧ issuanceToFundExpedient → issuedToFund) ∧ (issuedToFund → fundAcquiredSecurities)

/-- Section 483. Invest proceeds according to previously approved policy. -/
def issuingCorporationInvestmentCompliant
    (authorityApprovedPolicyBeforehand investedReceiptsInAccordanceWithPolicy : Prop) : Prop :=
  authorityApprovedPolicyBeforehand ∧ investedReceiptsInAccordanceWithPolicy

/-- Section 484. Grounds for solidary director liability for noncompliant investment. -/
def directorLiabilityGrounds
    (directorOfIssuingCorporationOrHoldingCompany authorizedNoncompliantInvestment resultingLoss : Prop) : Prop :=
  directorOfIssuingCorporationOrHoldingCompany ∧ authorizedNoncompliantInvestment ∧ resultingLoss

/-- Section 485. Direct claim or mandatary routes after the required formal notice and neglect. -/
def rightOfActionExercisable
    (byAffectedCorporationOrCompany byControllingCooperative neglectedAfterCooperativeNotice byAuthority bothNeglectedAfterAuthorityNotice : Prop) : Prop :=
  byAffectedCorporationOrCompany ∨ (byControllingCooperative ∧ neglectedAfterCooperativeNotice) ∨ (byAuthority ∧ bothNeglectedAfterAuthorityNotice)

/-- Section 486. Compliance alone does not release the underlying obligations. -/
def obligationsPersistDespiteInvestmentCompliance
    (underlyingDirectorOrOfficerObligation compliantInvestments : Prop) : Prop :=
  underlyingDirectorOrOfficerObligation ∧ compliantInvestments

/-- Section 486.1. Reasonable prudence and diligence exclude liability under section 484. -/
def directorProtectedByPrudence
    (reasonablyPrudent reasonablyDiligent : Prop) : Prop :=
  reasonablyPrudent ∧ reasonablyDiligent

/-- Section 487. Government constitution and advisory prerequisite. -/
def securityFundConstitutionGate
    (federationApplied authorityOpinionObtainedBeforeRecommendation : Prop) : Prop :=
  federationApplied ∧ authorityOpinionObtainedBeforeRecommendation

/-- Section 488. Application to Authority with certified and properly specified board resolution. -/
def securityFundApplicationCompliant
    (submittedToAuthority certifiedBoardResolution resolutionAuthorizesApplication namesFund statesHeadOfficeLocation : Prop) : Prop :=
  submittedToAuthority ∧ certifiedBoardResolution ∧ resolutionAuthorizesApplication ∧ namesFund ∧ statesHeadOfficeLocation

/-- Section 489. Section 17 naming rules apply to a security fund. -/
def securityFundNameMeetsGeneralRequirements
    (nameConsistentWithSection17 : Prop) : Prop :=
  nameConsistentWithSection17

/-- Section 490. Required designation and federation identification. -/
def securityFundNameMeetsSpecialRequirements
    (containsSecurityFund containsFederationName identifiesFederation : Prop) : Prop :=
  containsSecurityFund ∧ (containsFederationName ∨ identifiesFederation)

/-- Section 491. Restricted use of security fund designation by legal persons. -/
def legalPersonNameRestriction
    (usesSecurityFund constitutedUnderDivision : Prop) : Prop :=
  usesSecurityFund → constitutedUnderDivision

/-- Section 492. Section 23 naming remedy with necessary modifications. -/
def securityFundNamingRemedyAvailable
    (securityFundNameAtIssue section23ConditionsWithAdaptations : Prop) : Prop :=
  securityFundNameAtIssue ∧ section23ConditionsWithAdaptations

/-- Section 468. The ordinary duty to follow an investment policy. -/
def investmentPolicyFollowed (financialServicesCooperative followsPolicy : Prop) : Prop :=
  financialServicesCooperative → followsPolicy

/-- Section 468. French and English archives differ in the position of the negative. -/
inductive FundPolicyEdition where
  | french
  | english

def generalPolicyAppliesToFund (edition : FundPolicyEdition) (fundUnder408 specificPolicyUnder409 :
    Prop) : Prop :=
  fundUnder408 ∧
    (match edition with
      | .french => ¬ specificPolicyUnder409
      | .english => specificPolicyUnder409)

/-- Section 473. Aggregate the relevant ownership share with that of the financial group. -/
def ordinaryCoOwnershipBandProhibited (ownershipBasisPoints : Nat) : Prop :=
  3000 < ownershipBasisPoints ∧ ownershipBasisPoints ≤ 5000

/-- Section 478. The Authority publishes its decision in its bulletin. -/
def holdingCompanyDecisionPublicationCompliant (madeDecision publishedInBulletin : Prop) : Prop :=
  madeDecision → publishedInBulletin

/-- Section 481. Apportionment resolution specifies applicable security-fund amounts. -/
def issueApportionmentCompliant (boardDeterminedCreditUnionApportionment
    securityFundSubscriptionApplies determinedSubscriptionAmount : Prop) : Prop :=
  boardDeterminedCreditUnionApportionment ∧
    (securityFundSubscriptionApplies → determinedSubscriptionAmount)

def apportionmentBindsCreditUnion (validBoardResolution allocatedToCreditUnion : Prop) : Prop :=
  validBoardResolution ∧ allocatedToCreditUnion

def permissibleImplementationActDeemedCreditUnionAct (expedientToImplementResolution
    performedByFederationInCreditUnionName : Prop) : Prop :=
  expedientToImplementResolution ∧ performedByFederationInCreditUnionName

/-- Section 485. A cooperative issuing formal notice sends a copy to the Authority. -/
def cooperativeFormalNoticeCopyCompliant (gaveFormalNotice sentAuthorityCopy : Prop) : Prop :=
  gaveFormalNotice → sentAuthorityCopy

/-- Section 486.1. The court may grant whole or partial equitable relief. -/
def directorCourtReliefAvailable (courtConsideredCircumstances appearsReasonableHonestAndLoyal
    courtViewsExcuseAsFair : Prop) : Prop :=
  courtConsideredCircumstances ∧ appearsReasonableHonestAndLoyal ∧ courtViewsExcuseAsFair

/-- Section 488. Fund membership follows founder-federation membership for credit unions. -/
def creditUnionIsFundMember (creditUnionMemberOfFounderFederation : Prop) : Prop :=
  creditUnionMemberOfFounderFederation

end QuebecLaw.FinancialCooperatives.InvestmentLimitsAndSecurityFunds
