namespace QuebecLaw.FinancialCooperatives.CooperativePracticesAndReserves

/-- C-67.3, s. 63. Federation power to pay interest on a member credit union’s shares. -/
def federationMayPayMemberShareInterest (issuerIsMemberCreditUnion : Prop) : Prop :=
  issuerIsMemberCreditUnion

/-- C-67.3, s. 63.1. Network capital, credit-union asset and federation capital or liquidity bars to determining or paying interest. -/
def networkInterestProhibited (reasonableGroundsNetworkCapitalFailure creditUnionPaysOwnShares reasonableGroundsUnionAssetFailure federationPaysCoveredShares reasonableGroundsFederationCapitalFailure reasonableGroundsFederationLiquidityFailure : Prop) : Prop :=
  reasonableGroundsNetworkCapitalFailure ∨ (creditUnionPaysOwnShares ∧ reasonableGroundsUnionAssetFailure) ∨ (federationPaysCoveredShares ∧ (reasonableGroundsFederationCapitalFailure ∨ reasonableGroundsFederationLiquidityFailure))

/-- C-67.3, s. 63.2. Non-network cooperative’s capital and asset bars to determining or paying interest. -/
def nonNetworkInterestProhibited (nonNetworkCooperative ownCapitalShares reasonableGroundsCapitalFailure reasonableGroundsAssetFailure : Prop) : Prop :=
  nonNetworkCooperative ∧ ownCapitalShares ∧ (reasonableGroundsCapitalFailure ∨ reasonableGroundsAssetFailure)

/-- C-67.3, s. 65. Extraprovincial capacity to exercise activities. -/
def mayPursueActivitiesOutsideQuebec (financialServicesCooperative : Prop) : Prop :=
  financialServicesCooperative

/-- C-67.3, s. 66. Sound management and credit union’s standards compliance. -/
def managementPracticesComply (soundAndPrudent creditUnion compliesWithFederationStandards : Prop) : Prop :=
  soundAndPrudent ∧ (creditUnion → compliesWithFederationStandards)

/-- C-67.3, s. 66.1. Fair treatment through information, complaint policy and register. -/
def commercialPracticesComply (soundAndFair appropriateInformation complaintAndDisputePolicy registerKept : Prop) : Prop :=
  soundAndFair ∧ appropriateInformation ∧ complaintAndDisputePolicy ∧ registerKept

/-- C-67.3, s. 66.2. Evidence of both practice standards to the relevant bodies. -/
def demonstrationDutyMet (demonstratesToAuthority federationMember demonstratesToFederation : Prop) : Prop :=
  demonstratesToAuthority ∧ (federationMember → demonstratesToFederation)

/-- C-67.3, s. 69. Withholding and set-off criteria, with the qualifying-share redemption exception. -/
def cooperativeSetOffAvailable (debtorIsMemberOrDepositor specificClaim liquidClaim exigibleClaim moneyOwedToDebtor involvesRedemptionOfOwnQualifyingShares : Prop) : Prop :=
  debtorIsMemberOrDepositor ∧ specificClaim ∧ liquidClaim ∧ exigibleClaim ∧ moneyOwedToDebtor ∧ ¬ involvesRedemptionOfOwnQualifyingShares

/-- C-67.3, s. 70. Registration or legal availability alone does not establish presumed knowledge. -/
def documentKnowledgeNotPresumed (dealsWithCooperative onlyRegistrationOrAvailability exceptionsApply : Prop) : Prop :=
  dealsWithCooperative ∧ onlyRegistrationOrAvailability ∧ ¬ exceptionsApply

/-- C-67.3, s. 71. Protection for outsiders on eligible presumptions. -/
def presumptionAvailable (dealsWithCooperative qualifyingSubject exceptionsApply : Prop) : Prop :=
  dealsWithCooperative ∧ qualifyingSubject ∧ ¬ exceptionsApply

/-- C-67.3, s. 72. Three grounds for loss of sections 70–71 protections. -/
def outsiderProtectionExceptionApplies (badFaith shouldKnowThroughPosition shouldKnowThroughDealings : Prop) : Prop :=
  badFaith ∨ shouldKnowThroughPosition ∨ shouldKnowThroughDealings

/-- C-67.3, s. 73. Two limited non-third-person categories for mutual communication and use. -/
def treatedAsNonThirdPerson (aboutPartnershipOrLegalPerson personalInfo networkSupplyInformation groupFinancialRiskInformation : Prop) : Prop :=
  aboutPartnershipOrLegalPerson ∧ ¬ personalInfo ∧ (networkSupplyInformation ∨ groupFinancialRiskInformation)

/-- C-67.3, s. 76. Absence of obligation to account for a trust on a deposit. -/
def trustNeedNotBeTakenIntoAccount (cooperative depositSubjectToTrust : Prop) : Prop :=
  cooperative ∧ depositSubjectToTrust

/-- C-67.3, s. 77. Express inclusion of financing and suretyship. -/
def creditIncludes (financing suretyship : Prop) : Prop :=
  financing ∨ suretyship

/-- C-67.3, s. 79. Federation approval for inter-credit-union credit within a network. -/
def inNetworkUnionCreditProhibited (recipientCreditUnionInSameNetwork federationAuthorized : Prop) : Prop :=
  recipientCreditUnionInSameNetwork ∧ ¬ federationAuthorized

/-- C-67.3, s. 80. Bars extending credit against two categories of shares. -/
def shareSecurityProhibited (securityOverOwnShares securityOverOtherNetworkCooperativeShares : Prop) : Prop :=
  securityOverOwnShares ∨ securityOverOtherNetworkCooperativeShares

/-- C-67.3, s. 81. Authority permission route and four live exceptions for a federation’s movable property. -/
def federationMovableSecurityPermitted (authorityPermission shortTermLiquidityOrBankOfCanadaLoan qualifyingDepositProtectionAdvance clearingMembershipAndGuarantees clearingOnBehalfOfMembersOrUsers : Prop) : Prop :=
  authorityPermission ∨ shortTermLiquidityOrBankOfCanadaLoan ∨ qualifyingDepositProtectionAdvance ∨ clearingMembershipAndGuarantees ∨ clearingOnBehalfOfMembersOrUsers

/-- C-67.3, s. 81.1. Ministerial authorization to adopt a financing resolution for a covered federal transaction. -/
def federalFinancingResolutionGrounds (authorityRequest federalCounterparty coveredTransaction : Prop) : Prop :=
  authorityRequest ∧ federalCounterparty ∧ coveredTransaction

/-- C-67.3, s. 82. Federation approval for members and Authority approval for nonmembers. -/
def unionSecurityAuthorizationMet (federationMember federationAuthorized authorityAuthorized : Prop) : Prop :=
  (federationMember ∧ federationAuthorized) ∨ (¬ federationMember ∧ authorityAuthorized)

/-- C-67.3, s. 83. Federation security for credit union obligations despite sections 81–82. -/
def federationMaySecureUnionObligations (actorFederation guaranteesUnionObligations : Prop) : Prop :=
  actorFederation ∧ guaranteesUnionObligations

/-- C-67.3, s. 84. General meeting and federation board decision routes for surplus allocation. -/
def allocationDecisionMakerProper (federationOrMember federationReservedPurpose federationBoardDecides annualGeneralMeetingDecides : Prop) : Prop :=
  ((federationOrMember ∧ federationReservedPurpose) → federationBoardDecides) ∧ (¬ (federationOrMember ∧ federationReservedPurpose) → annualGeneralMeetingDecides)

/-- C-67.3, s. 85. Exception permitting capital share interest from the general reserve. -/
def generalReserveInterestUseAllowed (federationOrMember section62_1Circumstances interestOnOwnCapitalShares : Prop) : Prop :=
  federationOrMember ∧ section62_1Circumstances ∧ interestOnOwnCapitalShares

/-- C-67.3, s. 86. By-laws or federation standards may specify allocation and computation. -/
def generalReserveAllocationMayBePrescribed (prescribedByByLaw prescribedByFederationStandard : Prop) : Prop :=
  prescribedByByLaw ∨ prescribedByFederationStandard

/-- C-67.3, s. 87. Required reservation of investment fund share or qualifying security value increases. -/
def valueIncreaseAllocationRequired (surplusPortionFromInvestmentFundSharesOrDesignatedSecurity : Prop) : Prop :=
  surplusPortionFromInvestmentFundSharesOrDesignatedSecurity

end QuebecLaw.FinancialCooperatives.CooperativePracticesAndReserves
