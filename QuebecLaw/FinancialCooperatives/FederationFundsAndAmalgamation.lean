namespace QuebecLaw.FinancialCooperatives.FederationFundsAndAmalgamation

/-- C-67.3, s. 411. Three events making deposits payable. -/
def fundDepositPayable (federationWindingUp creditUnionDeposit unionWindingUp unionLeftFederation : Prop) : Prop :=
  federationWindingUp ∨ (creditUnionDeposit ∧ (unionWindingUp ∨ unionLeftFederation))

/-- C-67.3, s. 412. By-law exception to the ordinary lack of separation. -/
def federationFundAssetsSeparate (byLawsEstablishSeparateFund : Prop) : Prop :=
  byLawsEstablishSeparateFund

/-- C-67.3, s. 413. Authorization, conditions and written undertaking for all or part of fund management. -/
def fundManagementDelegationComplies (authorityAuthorized conditionsMet writtenStatementAndAccessUndertaking : Prop) : Prop :=
  authorityAuthorized ∧ conditionsMet ∧ writtenStatementAndAccessUndertaking

/-- C-67.3, s. 414. Two sources of investment-fund assets. -/
def investmentFundReceives (shareConsideration fundOperationsRevenue : Prop) : Prop :=
  shareConsideration ∨ fundOperationsRevenue

/-- C-67.3, s. 415. Permitted forms of payment and noninterest, no-par-value attributes. -/
def investmentFundShareIssueComplies (paidCashUnder48 paidByConvertingOrExchangingFederationShares nonInterestBearing noParValue : Prop) : Prop :=
  (paidCashUnder48 ∨ paidByConvertingOrExchangingFederationShares) ∧ nonInterestBearing ∧ noParValue

/-- C-67.3, s. 417. Holder entitled to share of net assets and net revenue. -/
def investmentFundHolderEntitled (holdsInvestmentFundShare : Prop) : Prop :=
  holdsInvestmentFundShare

/-- C-67.3, s. 420. Two purchase categories for a separate fund established by by-laws. -/
def sharePurchaseFundPurchaseAuthorized (fundEstablishedUnderByLaws creditUnionCapitalOrInvestmentShare federationSharePreviouslyIssuedToQualifyingMember : Prop) : Prop :=
  fundEstablishedUnderByLaws ∧ (creditUnionCapitalOrInvestmentShare ∨ federationSharePreviouslyIssuedToQualifyingMember)

/-- C-67.3, s. 421. Borrowings and sale proceeds paid into the section 420 fund. -/
def sharePurchaseFundReceives (fundingLoan saleProceedsOfFundShares : Prop) : Prop :=
  fundingLoan ∨ saleProceedsOfFundShares

/-- C-67.3, s. 422. Winding-up exception to segregation of the share purchase fund. -/
def section420BalanceMayPayOtherFederationDebts (networkWoundUp allFundDebtsPaid positiveBalance : Prop) : Prop :=
  networkWoundUp ∧ allFundDebtsPaid ∧ positiveBalance

/-- C-67.3, s. 423. Subdivision 1 carve-out for share purchases. -/
def subdivisionOneExcludedForPurchases (section420Fund concernsSharePurchase : Prop) : Prop :=
  section420Fund ∧ concernsSharePurchase

/-- C-67.3, s. 424. Selected annual report requirements, net value, and audited consolidation. -/
def federationAnnualReportSelectedContent (baseFinancialDisclosures depositByClass creditOrInvestmentsByClass netFundValueAndMethod consolidatedAccountsAudited : Prop) : Prop :=
  baseFinancialDisclosures ∧ depositByClass ∧ creditOrInvestmentsByClass ∧ netFundValueAndMethod ∧ consolidatedAccountsAudited

/-- C-67.3, s. 425. Member’s free report copy on request from the tenth day before presentation. -/
def freeAnnualReportCopyAvailable (member requested atOrAfterTenthDayBeforeMeeting : Prop) : Prop :=
  member ∧ requested ∧ atOrAfterTenthDayBeforeMeeting

/-- C-67.3, s. 426. Quarterly capital and asset adequacy reporting by federation or non-federated credit union. -/
def quarterlyAdequacyReportingComplies (federationOrNonFederatedUnion reportsToAuthorityEveryThreeMonths capitalAdequacy assetsAdequacy otherRequiredReports : Prop) : Prop :=
  federationOrNonFederatedUnion ∧ reportsToAuthorityEveryThreeMonths ∧ capitalAdequacy ∧ assetsAdequacy ∧ otherRequiredReports

/-- C-67.3, s. 427. Annual statements for controlled holding companies and quarterly consolidated and unconsolidated statements. -/
def federationFinancialReportingComplies (annualControlledHoldingsStatements quarterlyConsolidated quarterlyUnconsolidated : Prop) : Prop :=
  annualControlledHoldingsStatements ∧ quarterlyConsolidated ∧ quarterlyUnconsolidated

/-- C-67.3, s. 428. At least two federations and agreement in duplicate with required particulars. -/
def amalgamationAgreementComplies (federationCount : Nat) (duplicate requiredParticulars : Prop) : Prop :=
  2 ≤ federationCount ∧ duplicate ∧ requiredParticulars

/-- C-67.3, s. 429. Four categories of optional agreement provisions. -/
def amalgamationOptionalSubjectAllowed (commonCharacteristic surplusAllocation sections294Through297 completionOrGovernance : Prop) : Prop :=
  commonCharacteristic ∨ surplusAllocation ∨ sections294Through297 ∨ completionOrGovernance

/-- C-67.3, s. 430. Adoption at each federation’s special meeting, designation and attestation. -/
def amalgamationAdoptionComplies (eachFederationSpecialResolution eachMeetingSpecial designatesSigningPerson secretaryAttestsVote : Prop) : Prop :=
  eachFederationSpecialResolution ∧ eachMeetingSpecial ∧ designatesSigningPerson ∧ secretaryAttestsVote

/-- C-67.3, s. 431. Notice discloses the right to a free copy of the agreement. -/
def amalgamationNoticeComplies (statesAgreementAvailableFree : Prop) : Prop :=
  statesAgreementAvailableFree

/-- C-67.3, s. 432. Joint articles after adoption with constituting details plus name and district. -/
def amalgamationArticlesComply (allAdopted preparedJointly constitutionDetailsExcludingFounders containsNameAndDistrict : Prop) : Prop :=
  allAdopted ∧ preparedJointly ∧ constitutionDetailsExcludingFounders ∧ containsNameAndDistrict

/-- C-67.3, s. 433. Authorized signatures and nine-month transmission deadline. -/
def amalgamationArticlesTransmittedProperly (duplicate signedByEachAuthorizedPerson sentToAuthorityWithinNineMonthsOfFirstResolution : Prop) : Prop :=
  duplicate ∧ signedByEachAuthorizedPerson ∧ sentToAuthorityWithinNineMonthsOfFirstResolution

/-- C-67.3, s. 434. Seven accompanying document categories. -/
def amalgamationSupportingDocumentsComplete (signedJointApplication agreement certifiedResolutionsAndAttestations signedReasonsAndObjectives headOfficeNotice fiscalYearAndAuditorNotice firstYearBudgetedStatements : Prop) : Prop :=
  signedJointApplication ∧ agreement ∧ certifiedResolutionsAndAttestations ∧ signedReasonsAndObjectives ∧ headOfficeNotice ∧ fiscalYearAndAuditorNotice ∧ firstYearBudgetedStatements

/-- C-67.3, s. 435. Additional material identified by the Authority for examination. -/
def additionalAmalgamationMaterialMayBeRequired (neededForApplicationExamination : Prop) : Prop :=
  neededForApplicationExamination

/-- C-67.3, s. 436. Authority’s discretion on completed application, fees and requested material. -/
def amalgamationAuthorizationGrounds (articlesAndDocumentsReceived feesReceived additionalRequiredMaterialReceived authorityConsidersAdvisable : Prop) : Prop :=
  articlesAndDocumentsReceived ∧ feesReceived ∧ additionalRequiredMaterialReceived ∧ authorityConsidersAdvisable

/-- C-67.3, s. 437. Effective-date trigger for continuation, patrimonial merger and succession. -/
def ordinaryAmalgamationEffectsAttach (officialEffectiveDateReached : Prop) : Prop :=
  officialEffectiveDateReached

/-- C-67.3, s. 438. Absorbed member deposits cannot exceed one-quarter of absorbing member deposits. -/
def absorptionLiabilityThresholdMet (absorbingMemberDeposits absorbedMemberDeposits : Nat) : Prop :=
  4 * absorbedMemberDeposits ≤ absorbingMemberDeposits

/-- C-67.3, s. 439. Specifies the range adapted to amalgamation by absorption. -/
def amalgamationRuleAdaptedToAbsorption (sectionNumber : Nat) : Prop :=
  428 ≤ sectionNumber ∧ sectionNumber ≤ 436

/-- C-67.3, s. 440. Effective-date trigger continuing the absorbed federation as the absorbing federation. -/
def absorptionEffectsAttach (officialEffectiveDateReached : Prop) : Prop :=
  officialEffectiveDateReached

end QuebecLaw.FinancialCooperatives.FederationFundsAndAmalgamation
