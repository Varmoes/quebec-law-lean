namespace QuebecLaw.MunicipalCode.Provisions1441To1485

/-- C-27.1, s. 1061.1. -/
def SubsidyLoanLimit1061_1
    (subsidyPaymentAssured loanTermMatchesPaymentPeriod : Prop) (loanCents subsidyCents necessaryInterestAndFinancingCents : Nat) : Prop :=
  subsidyPaymentAssured ∧
    loanTermMatchesPaymentPeriod ∧ (loanCents ≤ subsidyCents ∨ (loanCents = subsidyCents + necessaryInterestAndFinancingCents ∧ 10 * necessaryInterestAndFinancingCents ≤ subsidyCents))

/-- C-27.1, s. 1062. -/
def LoanReferendumVotes1062 (votesFor votesAgainst totalVotesCast statutoryTurnoutBase : Nat) : Prop :=
  votesAgainst < votesFor ∧ (statutoryTurnoutBase + 9) / 10 ≤ totalVotesCast

/-- C-27.1, s. 1063. -/
def CapitalLoanSimplifiedCeiling1063
    (repaymentFromAnnualGeneralRevenueOrValuationTaxOnAllImmovables : Prop) (loansInFiscalYearCents standardizedValueCents : Nat) : Prop :=
  repaymentFromAnnualGeneralRevenueOrValuationTaxOnAllImmovables ∧
    (loansInFiscalYearCents ≤ 10000000 ∨ 1000 * loansInFiscalYearCents ≤ 15 * standardizedValueCents)

/-- C-27.1, s. 1063.0.1. -/
def LoanMotionNoticeExcluded1063_0_1 (isNoticeOfMotionForLoanBylaw : Prop) : Prop :=
  isNoticeOfMotionForLoanBylaw

/-- C-27.1, s. 1063.1. -/
def PriorExpenseRepaymentReserve1063_1
    (bylawInForce relatedExpensePredatesCommencement coveredContractException : Prop) (reservedCents authorizedExpenditureCents : Nat) : Prop :=
  bylawInForce ∧
    relatedExpensePredatesCommencement ∧ ¬ coveredContractException ∧ 100 * reservedCents ≤ 15 * authorizedExpenditureCents

/-- C-27.1, s. 1064. -/
def BondContent1064
    (issuer authorizingBylaw amount annualInterestRate principalAndInterestTimeAndPlace issueDate requiredSignatures : Prop) : Prop :=
  issuer ∧
    authorizingBylaw ∧ amount ∧ annualInterestRate ∧ principalAndInterestTimeAndPlace ∧ issueDate ∧ requiredSignatures

/-- C-27.1, s. 1065. -/
def BondTender1065
    (priorMinisterialAuthorizationForAlternativeSale
    writtenTender compliantNotice takenIntoConsiderationAtPublicSitting
    priorMinisterialAuthorizationForAlternateAward mostAdvantageousTimelyTender : Prop) : Prop :=
  (priorMinisterialAuthorizationForAlternativeSale ∨
    writtenTender ∧ compliantNotice ∧ takenIntoConsiderationAtPublicSitting) ∧
    (priorMinisterialAuthorizationForAlternateAward ∨ mostAdvantageousTimelyTender)

/-- C-27.1, s. 1066. -/
def FinanceMinisterMandate1066
    (certifiedCommissionResolutionReceived certifiedContraryResolutionReceived : Prop) : Prop :=
  certifiedCommissionResolutionReceived ∧ ¬ certifiedContraryResolutionReceived

/-- C-27.1, s. 1066.1. -/
def ClerkTreasurerTenderAward1066_1
    (delegationByBylaw meetsDelegationConditions entitledRecipientUnder1065 : Prop) : Prop :=
  delegationByBylaw ∧ meetsDelegationConditions ∧ entitledRecipientUnder1065

/-- C-27.1, s. 1066.2. -/
def NoteTenderProcedure1066_2 (loanByIssueOfNotes adapted1065TenderProcedure : Prop) : Prop :=
  loanByIssueOfNotes ∧ adapted1065TenderProcedure

/-- C-27.1, s. 1068. -/
def CouponPrimaFacieEvidence1068 (couponInClerkTreasurerPossession : Prop) : Prop :=
  couponInClerkTreasurerPossession

/-- C-27.1, s. 1069. -/
def MunicipalBondGeneralSecurity1069 (municipalityIssuedBond : Prop) : Prop :=
  municipalityIssuedBond

/-- C-27.1, s. 1070. -/
def IssuanceProceedingsNeedNotBeProved1070 (actionUponBond : Prop) : Prop :=
  actionUponBond

/-- C-27.1, s. 1071. -/
def BondValidityFormalities1071 (questionConcerningBondValidityFormalities : Prop) : Prop :=
  questionConcerningBondValidityFormalities

/-- C-27.1, s. 1071.1. -/
def FinanceApprovalNotRequired1071_1
    (issueOfBonds issueOfNotes article1065TenderUsed : Prop) (loanCents : Nat) : Prop :=
  issueOfBonds ∨ (issueOfNotes ∧ (article1065TenderUsed ∨ loanCents < 10000000))

/-- C-27.1, s. 1072. -/
def SinkingFundFunding1072
    (annualGeneralRevenueAppropriation annualSpecialTaxOnStatutoryProperties localMunicipality : Prop) : Prop :=
  annualGeneralRevenueAppropriation ∨ (annualSpecialTaxOnStatutoryProperties ∧ localMunicipality)

/-- C-27.1, s. 1072.1. -/
def SinkingFundPrepayment1072_1
    (qualifyingNonValueTaxOrCompensation bylawPermitsExemption paidRequiredCapitalShareInOneInstalment beforeBylawDate : Prop) : Prop :=
  qualifyingNonValueTaxOrCompensation ∧
    bylawPermitsExemption ∧ paidRequiredCapitalShareInOneInstalment ∧ beforeBylawDate

/-- C-27.1, s. 1072.2. -/
def SuccessiveIssuePrepayment1072_2
    (successiveIssuesUnderD7Section2 issueTermShorterThanBylawTerm : Prop) : Prop :=
  successiveIssuesUnderD7Section2 ∧ issueTermShorterThanBylawTerm

/-- C-27.1, s. 1072.3. -/
def RemainderOfLoanExemption1072_3
    (paymentUnder1072_1Or1072_2 remainderOfBylawLoanTerm : Prop) : Prop :=
  paymentUnder1072_1Or1072_2 ∧ remainderOfBylawLoanTerm

/-- C-27.1, s. 1073. -/
def SpecialCollectionRoll1073
    (bondsNotYetPaidOrRedeemed annualApportionmentOnTaxableImmovables : Prop) : Prop :=
  bondsNotYetPaidOrRedeemed ∧ annualApportionmentOnTaxableImmovables

/-- C-27.1, s. 1075. -/
def LoanBylawTransmission1075
    (certifiedCopySentToMinister requestedDocumentsAndInformationSupplied : Prop) : Prop :=
  certifiedCopySentToMinister ∧ requestedDocumentsAndInformationSupplied

/-- C-27.1, s. 1076. -/
def LoanBylawAmendmentWithoutApproval1076
    (sameLoanObject noIncreaseInRatepayerBurden increaseSolelyFromInterestRateOrShorterTerm methodChangeAddsOnlyAdministrativeExpense : Prop) : Prop :=
  sameLoanObject ∧
    (noIncreaseInRatepayerBurden ∨ increaseSolelyFromInterestRateOrShorterTerm ∨ methodChangeAddsOnlyAdministrativeExpense)

/-- C-27.1, s. 1082. -/
def KnowingImproperBorrowing1082
    (councilMemberKnowinglyAuthorizesOrContracts approvedAmountExceeded requiredApprovalMissing : Prop) : Prop :=
  councilMemberKnowinglyAuthorizesOrContracts ∧ (approvedAmountExceeded ∨ requiredApprovalMissing)

/-- C-27.1, s. 1084. -/
def LocalizedDebtTax1084
    (repaymentByPartTerritoryOrBeneficiaries taxedOnlyConcernedImmovables enoughForInterestAndPrincipal : Prop) : Prop :=
  repaymentByPartTerritoryOrBeneficiaries ∧
    taxedOnlyConcernedImmovables ∧ enoughForInterestAndPrincipal

/-- C-27.1, s. 1084.1. -/
def SectorApprovalSubmission1084_1
    (loanBylawUnder1084 sentToMinister submittedToQualifiedSectorVoters : Prop) : Prop :=
  loanBylawUnder1084 ∧ sentToMinister ∧ submittedToQualifiedSectorVoters

/-- C-27.1, s. 1084.2. -/
def SectorReferendumVotes1084_2
    (votesFor votesAgainst totalVotesCast qualifiedDomiciledVoters : Nat) : Prop :=
  votesAgainst < votesFor ∧ qualifiedDomiciledVoters < 2 * totalVotesCast

/-- C-27.1, s. 1084.3. -/
def SectorApprovalExtension1084_3
    (qualifyingTerritorialOrBeneficiaryGroup : Prop) (groupRepaymentCents totalLoanRepaymentCents : Nat) : Prop :=
  qualifyingTerritorialOrBeneficiaryGroup ∧
    0 < totalLoanRepaymentCents ∧ 3 * totalLoanRepaymentCents ≤ 4 * groupRepaymentCents

/-- C-27.1, s. 1085. -/
def BondGeneralFundSecurity1085 (isCoveredMunicipalBond : Prop) : Prop :=
  isCoveredMunicipalBond

/-- C-27.1, s. 1087. -/
def RegisteredBondTransfer1087
    (registeredUnderD7 registrationCorrectedToTransfereeOrBearer : Prop) : Prop :=
  registeredUnderD7 ∧ registrationCorrectedToTransfereeOrBearer

/-- C-27.1, s. 1088. -/
def BondTransfereeRights1088 (transferCompliesWithApplicableT11_002Or1087 : Prop) : Prop :=
  transferCompliesWithApplicableT11_002Or1087

/-- C-27.1, s. 1089. -/
def BelowParBondRecoverable1089
    (municipalBond subjectToAndConsistentWith1072 negotiatedBelowPar : Prop) : Prop :=
  municipalBond ∧ subjectToAndConsistentWith1072 ∧ negotiatedBelowPar

/-- C-27.1, s. 1093. -/
def TemporaryMunicipalLoan1093
    (resolutionForCurrentAdministrationOrAssuredSubsidy costsRelatedToLoanBylaw : Prop) : Prop :=
  resolutionForCurrentAdministrationOrAssuredSubsidy ∨ costsRelatedToLoanBylaw

end QuebecLaw.MunicipalCode.Provisions1441To1485
