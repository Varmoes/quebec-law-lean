namespace QuebecLaw.CitiesAndTowns.Provisions1016To1050

/-- C-19 s. 533. The redeemer need not be authorized. -/
def thirdPartyRedemption (deedUnderSection525Para2 inFormerOwnerName
    forFormerOwnerBenefit : Prop) : Prop :=
  ¬ deedUnderSection525Para2 ∧ inFormerOwnerName ∧ forFormerOwnerBenefit

/-- C-19 s. 534. The owner reimburses the amount paid with interest at 8%. -/
def redemptionReimbursementRatePercent : Nat := 8

/-- C-19 s. 534.1. Count any fraction of a year as a full year. -/
def repairInterestPercent (completedYears : Nat) (partialYear : Bool) : Nat :=
  10 * (completedYears + if partialYear then 1 else 0)

def purchaserMayRetain (redeemed necessaryWorkClaim paid : Prop) : Prop :=
  redeemed ∧ necessaryWorkClaim ∧ ¬ paid

/-- C-19 s. 536. Special immediate-payment exception at tax sale. -/
def municipalTaxSaleBidWithoutImmediatePayment (immovableInMunicipality
    municipalOrSchoolTaxSale councilAuthorized mayorOrOtherAuthorizedPerson : Prop) : Prop :=
  immovableInMunicipality ∧ municipalOrSchoolTaxSale ∧ councilAuthorized ∧
    mayorOrOtherAuthorizedPerson

def municipalityMayAcquireAtJudicialSale (immovableInMunicipality
    judicialSaleOrEquivalent : Prop) : Prop :=
  immovableInMunicipality ∧ judicialSaleOrEquivalent

/-- C-19 s. 537. Roll entry and ordinary tax treatment after acquisition. -/
def acquiredImmovableTreatment (putInMunicipalNameOnValuationAndCollectionRolls
    putInMunicipalNameOnSpecialApportionmentRolls taxableAsOtherImmovables
    remainsSubjectToMunicipalAndSchoolTax : Prop) : Prop :=
  putInMunicipalNameOnValuationAndCollectionRolls ∧
    putInMunicipalNameOnSpecialApportionmentRolls ∧ taxableAsOtherImmovables ∧
    remainsSubjectToMunicipalAndSchoolTax

/-- C-19 s. 538. One-year redemption window runs from adjudication. -/
def deedAndRegistrationRequired (yearFromAdjudicationElapsed redeemedWithinYear : Prop) :
    Prop :=
  yearFromAdjudicationElapsed ∧ ¬ redeemedWithinYear

/-- C-19 s. 540. Include only claims of prior or equal rank in the additional amount. -/
def disasterLoanBidAllowed (hypothecForStatutoryDisasterLoan judicialSaleOrEquivalent : Prop)
    (bid ownPrincipalInterestCosts priorOrEqualClaims : Nat) : Prop :=
  hypothecForStatutoryDisasterLoan ∧ judicialSaleOrEquivalent ∧
    bid ≤ ownPrincipalInterestCosts + priorOrEqualClaims

/-- C-19 s. 541. Auction terms must appear in the duly published notice. -/
def disasterPropertyAuctionTerms (termYears : Nat)
    (conditionsFixedByResolution resolutionConditionsInDulyPublishedNotice : Prop) : Prop :=
  conditionsFixedByResolution ∧ resolutionConditionsInDulyPublishedNotice ∧ termYears ≤ 20

def disasterPropertyPrivateSaleConditions (resolution passedDescriptivePublicNotice
    oppositionInstructions ministerApproved : Prop) (daysSincePublication : Nat) : Prop :=
  resolution ∧ passedDescriptivePublicNotice ∧ oppositionInstructions ∧
    15 < daysSincePublication ∧ ministerApproved

/-- C-19 s. 542. Council discretion to exempt the municipality's poor. -/
def poorResidentTaxExemptionByResolution (poorOfTerritory resolution : Prop) : Prop :=
  poorOfTerritory ∧ resolution

/-- C-19 s. 543. Municipal competence limits borrowing objects. -/
def municipalBorrowingObjectAllowed (withinMunicipalJurisdiction : Prop) : Prop :=
  withinMunicipalJurisdiction

/-- C-19 s. 544. Ordinary loan by-law contents. -/
def ordinaryLoanBylawContents (objectSpecified detailedExpenditure amountGiven termGiven :
    Prop) : Prop :=
  objectSpecified ∧ detailedExpenditure ∧ amountGiven ∧ termGiven

def capitalLoanAbbreviatedContentsAllowed (population annualTotal standardizedValue : Nat)
    (capitalExpenditures legislativelyExemptFromVoterApproval
      generalRevenueOrTerritoryWideValuationTax : Prop) : Prop :=
  capitalExpenditures ∧
    ((100000 ≤ population ∧ legislativelyExemptFromVoterApproval) ∨
      (generalRevenueOrTerritoryWideValuationTax ∧
        (annualTotal ≤ 100000 ∨ 200 * annualTotal ≤ 3 * standardizedValue)))

/-- C-19 s. 544.0.1. The restriction concerns a loan by-law notice of motion. -/
def section356Para9Excluded (loanBylawNoticeOfMotion : Prop) : Prop :=
  loanBylawNoticeOfMotion

/-- C-19 s. 544.1. Reserved amounts and authorized expenditure use the same units. -/
def preCommencementExpenditureReserveAuthorized (reserved authorizedExpenditure : Nat)
    (inForceLoanBylaw relatedPreCommencementExpenditure reimbursesGeneralFund
      municipalContractException civilProtectionContractException : Prop) : Prop :=
  inForceLoanBylaw ∧ relatedPreCommencementExpenditure ∧ reimbursesGeneralFund ∧
    ¬ municipalContractException ∧ ¬ civilProtectionContractException ∧
    100 * reserved ≤ 15 * authorizedExpenditure

/-- C-19 s. 547. Funding at 3.5% annual compound interest is supplied as a fact. -/
def sinkingFundProvision (annualSpecialTaxOrGeneralRevenue
    sufficientAtThreeAndAHalfPercent financedInterestExpense : Prop) : Prop :=
  annualSpecialTaxOrGeneralRevenue ∧ sufficientAtThreeAndAHalfPercent ∧
    financedInterestExpense

/-- C-19 s. 547.1. The by-law must provide for the exemption. -/
def sinkingFundExemptionPayment (qualifyingTaxOrCompensation exemptionProvidedInBylaw
    oneInstalmentCorrectCapitalShare beforeBylawDate : Prop) : Prop :=
  qualifyingTaxOrCompensation ∧ exemptionProvidedInBylaw ∧
    oneInstalmentCorrectCapitalShare ∧ beforeBylawDate

/-- C-19 s. 547.2. Apply s. 547.1 with adaptation issue by issue. -/
def sinkingFundRulesApplyPerIssue (successiveNegotiableIssuesUnderDebtActS2
    shorterThanBylawTerm : Prop) : Prop :=
  successiveNegotiableIssuesUnderDebtActS2 ∧ shorterThanBylawTerm

/-- C-19 s. 547.3. The exemption is limited to the remainder of the by-law loan term. -/
def sinkingFundExemptionContinues (paidUnder5471Or5472 withinRemainingLoanTerm : Prop) :
    Prop :=
  paidUnder5471Or5472 ∧ withinRemainingLoanTerm

/-- C-19 s. 548. Distinct uses of the sinking fund by repayment schedule. -/
def sinkingFundUseComplies (annualSemiannualOrAnnuities : Bool)
    (annualPrincipalRepayment statutoryDepositOrInvestment : Prop) : Prop :=
  if annualSemiannualOrAnnuities then annualPrincipalRepayment
  else statutoryDepositOrInvestment

/-- C-19 s. 549. Signature alternatives cover council-designated substitutes. -/
def municipalBondExecution (municipalSeal mayorSigned treasurerSigned
    statutorySubstitutionGround designatedMunicipalSubstituteSigned : Prop) : Prop :=
  municipalSeal ∧ mayorSigned ∧
    (treasurerSigned ∨ (statutorySubstitutionGround ∧ designatedMunicipalSubstituteSigned))

/-- C-19 s. 550. Six mandatory particulars. -/
def municipalBondDisclosures (municipality bylaw amount annualInterestRate
    paymentTimeAndPlace issueDate : Prop) : Prop :=
  municipality ∧ bylaw ∧ amount ∧ annualInterestRate ∧ paymentTimeAndPlace ∧ issueDate

/-- C-19 s. 551. The coupon belongs to the person entitled when interest falls due. -/
def municipalBondCouponPayable (sectionApplies validCoupon interestDue
    personEntitledToInterest : Prop) : Prop :=
  sectionApplies ∧ validCoupon ∧ interestDue ∧ personEntitledToInterest

/-- C-19 s. 552. The general funds secure both components. -/
def municipalBondSecurity (principalSecuredByGeneralFunds
    interestSecuredByGeneralFunds : Prop) : Prop :=
  principalSecuredByGeneralFunds ∧ interestSecuredByGeneralFunds

end QuebecLaw.CitiesAndTowns.Provisions1016To1050
