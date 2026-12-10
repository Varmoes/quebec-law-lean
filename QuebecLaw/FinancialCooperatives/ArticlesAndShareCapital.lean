namespace QuebecLaw.FinancialCooperatives.ArticlesAndShareCapital

inductive ArchiveEdition where
  | french
  | english

def federationApprovalRequired38 (edition : ArchiveEdition) (memberOfFederation isCreditUnion
    terminatesCreditUnionMembership : Bool) : Bool :=
  memberOfFederation && !terminatesCreditUnionMembership &&
    match edition with
    | .french => true
    | .english => isCreditUnion

def resolutionSufficient38 (specialResolution designatesSigner federationApprovalNeeded
    submittedForFederationApproval : Bool) : Bool :=
  specialResolution && designatesSigner && (!federationApprovalNeeded || submittedForFederationApproval)

def articlesTransmissionSufficient39 (duplicateToAuthority authoritySentCopyToRegistrar
    registrarDepositedCopy : Bool) : Bool :=
  duplicateToAuthority && authoritySentCopyToRegistrar && registrarDepositedCopy

def applicationDocumentsSufficient40 (signedByAuthorizedPerson certifiedSpecialResolution
    federationApprovalApplicable certifiedFederationResolution : Bool) : Bool :=
  signedByAuthorizedPerson && certifiedSpecialResolution &&
    (!federationApprovalApplicable || certifiedFederationResolution)

def nameConsentRequired41 (edition : ArchiveEdition) (creditUnionNameChange
    previousNameIncludesRegulatedExpression proposedNameIncludesRegulatedExpression : Bool) :
    Bool :=
  creditUnionNameChange && match edition with
  | .french => proposedNameIncludesRegulatedExpression
  | .english => previousNameIncludesRegulatedExpression

def addedMaterialCanBeRequired42 (additionalDocumentOrInformationForReview : Bool) : Bool :=
  additionalDocumentOrInformationForReview

def articlesChangeAvailable43 (articlesAndAttachmentsReceived feesReceived
    requestedAdditionalMaterialReceived authorityConsidersAdvisable : Bool) : Bool :=
  articlesAndAttachmentsReceived && feesReceived && requestedAdditionalMaterialReceived &&
    authorityConsidersAdvisable

def certificateSufficient43 (properEndorsement duplicateCertificateStatesDate
    copyDepositedByRegistrar : Bool) : Bool :=
  properEndorsement && duplicateCertificateStatesDate && copyDepositedByRegistrar

inductive ShareKind where
  | qualifying
  | capital
  | investment
  deriving DecidableEq

def kindAllowed44 (bylawsAllowSpecificKind : Bool) : ShareKind → Bool
  | .qualifying => true
  | _ => bylawsAllowSpecificKind

def shareFormSufficient45 (registered : Bool) : Bool :=
  registered

def paymentTermsSufficient47 (underBoardResolution creditUnionMemberOfFederation
    submittedForFederationApproval : Bool) : Bool :=
  underBoardResolution && (!creditUnionMemberOfFederation || submittedForFederationApproval)

inductive NoncashIssueGround48 where
  | dividendOrPatronageReturn
  | redemptionExchangeOrConversionOfShares
  | amalgamationAgreement
  | conversionOfDebt
  | other
  deriving DecidableEq

def paymentMethodSufficient48 (paidInCash : Bool) (ground : NoncashIssueGround48) : Bool :=
  paidInCash || ground != .other

def issuanceAttested49 (certificateIssued registeredUnderSection133 : Bool) : Bool :=
  certificateIssued || registeredUnderSection133

def ownershipProvedByAccountEntry49 (bookBasedAccountEntry : Bool) : Bool :=
  bookBasedAccountEntry

def qualifyingIssueSufficient50 (recipientMember creditUnionMemberOfFederation
    priceSetByCooperativeBylaw priceSetByFederationBylaw : Bool) : Bool :=
  recipientMember &&
    (if creditUnionMemberOfFederation then priceSetByFederationBylaw else priceSetByCooperativeBylaw)

def qualifyingInterestPermitted51 : Bool := false

def creditUnionQualifyingRedemptionAvailable52 (memberDiedWithdrewOrExpelled
    creditUnionWoundUpInsolventOrDissolved : Bool) : Bool :=
  memberDiedWithdrewOrExpelled || creditUnionWoundUpInsolventOrDissolved

def federationQualifyingRedemptionAvailable53 (memberWithdrewOrExpelled membersAmalgamated
    memberOrFederationWoundUpInsolventOrDissolved : Bool) : Bool :=
  memberWithdrewOrExpelled || membersAmalgamated || memberOrFederationWoundUpInsolventOrDissolved

inductive PaymentBasis54 where
  | discretionaryInterest
  | obligatedInterest
  deriving DecidableEq

def interestBasis54 : ShareKind → Option PaymentBasis54
  | .capital => some .discretionaryInterest
  | .investment => some .obligatedInterest
  | .qualifying => none

def deemedCommonShares54 (cdpqAcquireOrHoldDebtOfDesjardins
    capitalSharesOfFederationOrNonAuxiliaryMember : Bool) : Bool :=
  cdpqAcquireOrHoldDebtOfDesjardins && capitalSharesOfFederationOrNonAuxiliaryMember

inductive Acquirer55 where
  | member
  | memberBenefitFund
  | cooperativeGroupSecurityFund
  | section475Issuer
  | memberOfCreditUnionInIssuingFederation
  | federationOfIssuingCreditUnion
  | other
  deriving DecidableEq

def issueRecipientPermitted55 (otherStatutoryPermission : Bool) (recipient : Acquirer55) : Bool :=
  otherStatutoryPermission || recipient != .other

def seriesResolutionSufficient56 (edition : ArchiveEdition) (requiredBoardTermsSpecified
    issuedByCreditUnion approvedByFederation : Bool) : Bool :=
  requiredBoardTermsSpecified &&
    match edition with
    | .french => approvedByFederation
    | .english => !issuedByCreditUnion || approvedByFederation

def prohibitedSeriesPreference57 (seriesGivenRepurchasePriorityOverPreviouslyIssuedSeries :
    Bool) : Bool :=
  seriesGivenRepurchasePriorityOverPreviouslyIssuedSeries

inductive ShareTransfer59 where
  | betweenMembers
  | betweenCreditUnionMemberAndFederation
  | transferToThirdPartyFromMemberSecurity
  | retransferFromFederationOrThirdPartyToMember
  | retransferFromFederationToMemberBenefitFund
  | other
  deriving DecidableEq

def transferPermitted59 (capitalOrInvestmentShare : Bool) (transfer : ShareTransfer59) : Bool :=
  capitalOrInvestmentShare && transfer != .other

def shareRepaymentMayPrecedeDebt60 : Bool := false

def relativeShareRank60 (creditUnionOutsideFederation : Bool) : ShareKind → Nat
  | .investment => 1
  | .capital => if creditUnionOutsideFederation then 1 else 2
  | .qualifying => 2

inductive IssuerPosition61 where
  | federatedCreditUnion
  | otherCreditUnion
  | federationShareHeldByMemberCreditUnion
  | otherFederationShare

def approvalGateSatisfied61 (federationStandardsMet authorityAuthorized : Bool) :
    IssuerPosition61 → Bool
  | .federatedCreditUnion => federationStandardsMet
  | .otherCreditUnion | .otherFederationShare => authorityAuthorized
  | .federationShareHeldByMemberCreditUnion => true

inductive NetworkMemberClass61_1 where
  | creditUnion (assetsInadequate : Bool)
  | federation (ownCapitalInadequate liquidAssetsInadequate : Bool)

def networkPurchaseBar61_1 (reasonableGrounds networkCapitalInadequate : Bool)
    (memberClass : NetworkMemberClass61_1) : Bool :=
  reasonableGrounds && (networkCapitalInadequate || match memberClass with
    | .creditUnion inadequate => inadequate
    | .federation capital liquidity => capital || liquidity)

def nonNetworkPurchaseBar61_2 (reasonableGrounds capitalInadequate assetsInadequate : Bool) :
    Bool :=
  reasonableGrounds && (capitalInadequate || assetsInadequate)

def authorityApprovalBar61_3 (prohibitedUnder61_1 prohibitedUnder61_2 : Bool) : Bool :=
  prohibitedUnder61_1 || prohibitedUnder61_2

inductive InterestDecisionMaker62 where
  | issuerBoard
  | federationBoard
  | annualGeneralMeeting
  deriving DecidableEq

def ordinaryInterestDecisionMaker62 (federationMember : Bool) : InterestDecisionMaker62 :=
  if federationMember then .federationBoard else .issuerBoard

def additionalInterestDecisionMaker62 (creditUnionOutsideFederation : Bool) :
    Option InterestDecisionMaker62 :=
  if creditUnionOutsideFederation then some .annualGeneralMeeting else none

inductive ReserveSource62_1 where
  | surplusEarnings
  | stabilizationReserve
  | generalReserve

def interestFundingAllowed62_1 (federationOrMemberIssuer additionalInterest
    surplusAndStabilizationInsufficient : Bool) : ReserveSource62_1 → Bool
  | .surplusEarnings => federationOrMemberIssuer || additionalInterest
  | .stabilizationReserve => true
  | .generalReserve => federationOrMemberIssuer && surplusAndStabilizationInsufficient

end QuebecLaw.FinancialCooperatives.ArticlesAndShareCapital
