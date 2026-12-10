namespace QuebecLaw.FinancialCooperatives.OriginalSecurityFundInvestments

inductive InvestmentClass where
  | demandDeposit
  | dayLoan
  | demandLoanSecuredByRatedSecurities (minimumRatingMet : Bool)
  | depositCertificate (termMonths : Nat)
  | guaranteedInvestmentCertificate
      (eligibleBankOrRegisteredInstitution issuerIsFundMemberCreditUnion : Bool)
  | nonSubordinatedBankDebt (negotiable schedule1Or2Bank minimumRatingMet : Bool)
  | quebecOrCanadaSecurity (issuedByOrIrrevocablyUnconditionallyGuaranteedByGovernment : Bool)
  | otherCanadianProvinceSecurity (issuedByOrQualifyingGuarantee minimumRatingMet : Bool)
  | unitedStatesSecurity (issuedByOrIrrevocablyUnconditionallyGuaranteedByGovernment : Bool)
  | quebecPublicLawEntitySecurity
  | subordinatedBankDebt (negotiable schedule1Or2Bank minimumRatingMet : Bool)
  | privateLawEntityDebt (negotiable minimumRatingMet : Bool)
  | canadianOrAmericanMoneyMarketFund
  | canadianOrAmericanBondOrMortgageMarketFund
  | canadianOrOtherOECDMarketEquityFund
  | eligibleUndercapitalizedCreditUnionShareOrDebt
  | derivative
  | canadianOrOtherOECDMarketShare
  | hedgeFund
  | other

/-- Eligibility under section 1 alone. Apply the section 2–5 controls separately. -/
def listedInvestmentEligible1 : InvestmentClass → Bool
  | .demandLoanSecuredByRatedSecurities rated => rated
  | .depositCertificate term => term <= 60
  | .guaranteedInvestmentCertificate eligible member => eligible && !member
  | .nonSubordinatedBankDebt negotiable listed rated
  | .subordinatedBankDebt negotiable listed rated => negotiable && listed && rated
  | .quebecOrCanadaSecurity eligible | .unitedStatesSecurity eligible => eligible
  | .otherCanadianProvinceSecurity eligible rated
  | .privateLawEntityDebt eligible rated => eligible && rated
  | .other => false
  | _ => true

/-- Use the most recent audited asset value and common monetary units. -/
def groupCreditUnionSecuritiesWithinCap2 (totalGroupExposure auditedAssets : Nat) : Bool :=
  totalGroupExposure * 100 <= auditedAssets * 30

def sameIssuerSecuritiesWithinCap3 (combinedSection1_11_12_18Exposure auditedAssets : Nat) :
    Bool :=
  combinedSection1_11_12_18Exposure * 100 <= auditedAssets * 5

def collectiveExposureWithinCap4 (combinedCoveredExposure auditedAssets : Nat) : Bool :=
  combinedCoveredExposure * 100 <= auditedAssets * 25

def relevantBondMarketFund4 (canadianOrAmerican madeUpOfBondsIssuedByPrivateLawEntities : Bool) :
    Bool :=
  canadianOrAmerican && madeUpOfBondsIssuedByPrivateLawEntities

inductive Counterparty5 where
  | bank
  | caisseCentraleDesjardins
  | federationDesCaissesDesjardinsDuQuebec
  | other
  deriving DecidableEq

def affiliateException5 (investment : InvestmentClass) (counterparty : Counterparty5)
    (fundInSameGroupAsCreditUnions : Bool) : Bool :=
  counterparty != .other && fundInSameGroupAsCreditUnions &&
    match investment with
    | .demandDeposit | .dayLoan | .derivative => true
    | _ => false

def affiliateRestrictionSatisfied5 (investment : InvestmentClass) (counterparty : Counterparty5)
    (controlledByFederationOrGroupCreditUnions fundInSameGroupAsCreditUnions : Bool) : Bool :=
  !controlledByFederationOrGroupCreditUnions ||
    affiliateException5 investment counterparty fundInSameGroupAsCreditUnions

/-- Section 6 links commencement to the enabling Act. O.C. 690-2001 fixed July 1, 2001. -/
def originalCommencementDate6 : Nat := 20010701

def originalVersionApplies (date : Nat) (originalVersionVerified : Bool) : Bool :=
  date >= originalCommencementDate6 && originalVersionVerified

end QuebecLaw.FinancialCooperatives.OriginalSecurityFundInvestments
