namespace QuebecLaw.Securities.InvestmentScopeAndControl

inductive ExemptInvestmentCategory where
  | governmentDebt
  | section168CreditBalance
  | otherCoveredInvestment

/-- Section 1. Investment-contract test and statutory investment classes in a separate helper. -/
def investmentContract
    (ledToExpectProfits takesVentureRiskByCapitalOrLoan lacksRequiredKnowledge lacksDirectDecisionRight : Prop) : Prop :=
  ledToExpectProfits ∧ takesVentureRiskByCapitalOrLoan ∧ (lacksRequiredKnowledge ∨ lacksDirectDecisionRight)

/-- Section 2. Securities regime applies with necessary modifications to other listed investments, subject to express exemptions. -/
def adaptedSecuritiesSchemeApplies
    (otherInvestmentListedUnderSection1 expressExemption : Prop) : Prop :=
  otherInvestmentListedUnderSection1 ∧ ¬ expressExemption

/-- Section 2.1. Excludes derivatives under I-14.01. -/
def derivativeExcluded
    (derivativeWithinDerivativesAct : Prop) : Prop :=
  derivativeWithinDerivativesAct

/-- Section 3. Titles II–VIII exemption with retained Titles VI–VII for government debt and V–VII for §168 credit balances. -/
def titleExemptUnderSectionThree
    (category : ExemptInvestmentCategory) (titleNumber : Nat) : Prop :=
  2 ≤ titleNumber ∧ titleNumber ≤ 8 ∧ (match category with
    | .governmentDebt => titleNumber ≠ 6 ∧ titleNumber ≠ 7
    | .section168CreditBalance => titleNumber ≠ 5 ∧ titleNumber ≠ 6 ∧ titleNumber ≠ 7
    | .otherCoveredInvestment => True)

/-- Section 4. Declaration for control over more than 10% and distinct deadlines for control changes. -/
def initialPublicAgencyControlDeclarationRequired
    (coveredAgencyOrFund reportingIssuer : Prop) (votingBasisPoints : Nat) : Prop :=
  coveredAgencyOrFund ∧ reportingIssuer ∧ 1000 < votingBasisPoints

/-- Section 5. Adviser includes securities advice or portfolio management, including holding out. -/
def adviserDefinition
    (carriesOnOrHoldsOutAdvisingOnSecurities carriesOnOrHoldsOutManagingPortfolio : Prop) : Prop :=
  carriesOnOrHoldsOutAdvisingOnSecurities ∨ carriesOnOrHoldsOutManagingPortfolio

/-- Section 5.1. General person definition extends to listed unincorporated bodies and trustees, liquidators, executors or legal representatives. -/
def personIncludes
    (naturalOrLegalPerson listedNonIncorporatedGroup actsAsListedRepresentative : Prop) : Prop :=
  naturalOrLegalPerson ∨ listedNonIncorporatedGroup ∨ actsAsListedRepresentative

/-- Section 5.2. More-than-20% presumption, distinct from actual ability to materially affect control. -/
def controlPersonPresumed
    (heldAloneOrUnderConcertAgreement : Prop) (votingBasisPoints : Nat) : Prop :=
  heldAloneOrUnderConcertAgreement ∧ 2000 < votingBasisPoints

/-- Section 5.3. For non-fund issuer, significant expected price/value effect; fund reasonable-investor route modeled separately. -/
def issuerMaterialChange
    (businessOperationsOrCapitalChange significantEffectOnPriceOrValueExpected actualChange authorizedImplementationDecision : Prop) : Prop :=
  businessOperationsOrCapitalChange ∧ significantEffectOnPriceOrValueExpected ∧ (actualChange ∨ authorizedImplementationDecision)

/-- Section 5.4. Deems incorporated document fragment or provision an integral part of receiving document or law. -/
def incorporatedByReferenceIntegral
    (describedAsIncorporated qualifyingDocumentOrSecuritiesLawProvision : Prop) : Prop :=
  describedAsIncorporated ∧ qualifyingDocumentOrSecuritiesLawProvision

/-- Section 5.5. Statutory definitions control unless context requires otherwise. -/
def definedMeaningApplies
    (meaningDefinedInSections51To54 contextIndicatesOtherwise : Prop) : Prop :=
  meaningDefinedInSections51To54 ∧ ¬ contextIndicatesOtherwise

/-- Section 5.6. Regulation supplies meanings for both listed dealer categories. -/
def regulatedDealerDefinitionApplies
    (mutualFundOrScholarshipPlanDealerExpression : Prop) : Prop :=
  mutualFundOrScholarshipPlanDealerExpression

/-- Section 6. As-if legal personality and civil or penal action against persons in charge or qualifying partnership/partners. -/
def autonomousPatrimonyActionAvailable
    (autonomousPatrimony actRelatesToPatrimony personInCharge partnershipItself nonspecialPartner : Prop) : Prop :=
  autonomousPatrimony ∧ actRelatesToPatrimony ∧ (personInCharge ∨ partnershipItself ∨ nonspecialPartner)

/-- Section 7. Venture disclosure assigned to promoter/controllers except special §66 designation. -/
def investmentVentureDisclosureResponsible
    (promoterOrPersonInCharge authoritySpeciallyDesignatedSomeone designatedUnderSection66 : Prop) : Prop :=
  designatedUnderSection66 ∨ (promoterOrPersonInCharge ∧ ¬ authoritySpeciallyDesignatedSomeone)

/-- Section 8. Control by entitlement to elect majority of directors in every case. -/
def companyControl
    (ownsSecuritiesEntitlingElectionOfMajorityOfDirectorsInAllCases : Prop) : Prop :=
  ownsSecuritiesEntitlingElectionOfMajorityOfDirectorsInAllCases

/-- Section 9. Direct and indirect control and subsidiary-of-subsidiary deeming; affiliate tests separately modeled. -/
def subsidiary
    (controlledByParentOrParentControlledCompanies subsidiaryOfParentsSubsidiary : Prop) : Prop :=
  controlledByParentOrParentControlledCompanies ∨ subsidiaryOfParentsSubsidiary

/-- Section 10. Disregard contrary contractual ownership attribution when determining true ownership. -/
def ascribedOwnershipAgreementDisregarded
    (ownershipOfSecuritiesAtIssue assignsToPersonOtherThanTrueOwner : Prop) : Prop :=
  ownershipOfSecuritiesAtIssue ∧ assignsToPersonOtherThanTrueOwner

/-- Section 10.1. Deemed transfer on acceptance of subscription or sale/purchase offer. -/
def ownershipTransferDeemedComplete
    (purchaseOrDisposition acceptedSubscriptionOrSaleOrPurchaseOffer : Prop) : Prop :=
  purchaseOrDisposition ∧ acceptedSubscriptionOrSaleOrPurchaseOffer

/-- Section 10.6. Mandatory medium or technological means for covered filing/transmission where specified by regulation. -/
def transmissionMediumDutyMet
    (requiredToFileOrTransmit authorityRegulatesMediumOrMeans prescribedMediumOrMeansUsed : Prop) : Prop :=
  (requiredToFileOrTransmit ∧ authorityRegulatesMediumOrMeans) → prescribedMediumOrMeansUsed

/-- Section 10.7. Authority may make rules on transmitting and receiving covered documents. -/
def authorityMayRegulateTransmission
    (documentReferredToInActOrRegulation : Prop) : Prop :=
  documentReferredToInActOrRegulation

/-- Section 1. Principal statutory investment categories, including qualified compensation derivatives. -/
def listedInvestment (recognizedSecurity nonBondLoanInstrument qualifyingMoneyDeposit
    investmentClubShare qualifyingInvestmentContract qualifyingCompensationOrPaymentDerivative
    prescribedInvestment : Prop) : Prop :=
  recognizedSecurity ∨ nonBondLoanInstrument ∨ qualifyingMoneyDeposit ∨ investmentClubShare ∨
    qualifyingInvestmentContract ∨ qualifyingCompensationOrPaymentDerivative ∨ prescribedInvestment

/-- Section 4. Initial acquisitions must be reported by ten days after month-end. -/
def initialControlDeclarationTimely (daysAfterAcquisitionMonthEnd : Nat) : Prop :=
  daysAfterAcquisitionMonthEnd ≤ 10

def changeDeclarationTimely (changeBasisPoints daysAfterMonthEnd daysAfterYearEnd : Nat) : Prop :=
  if 100 < changeBasisPoints then daysAfterMonthEnd ≤ 10 else daysAfterYearEnd ≤ 60

/-- Section 5.2. Actual material control is distinct from the numerical presumption. -/
def actualControlPerson (heldAloneOrUnderConcertAgreement materiallyAffectsControl : Prop) :
    Prop :=
  heldAloneOrUnderConcertAgreement ∧ materiallyAffectsControl

/-- Section 5.3. Fund changes use the reasonable investor significance test. -/
def fundMaterialChange (businessOperationsOrAffairsChange importantToReasonableInvestor
    actualChange authorizedImplementationDecision : Prop) : Prop :=
  businessOperationsOrAffairsChange ∧ importantToReasonableInvestor ∧
    (actualChange ∨ authorizedImplementationDecision)

/-- Section 9. Affiliate status uses either subsidiary direction or a common parent/controller. -/
def affiliates (subsidiaryEitherDirection bothSubsidiariesOfSameCompany samePersonControls : Prop) :
    Prop :=
  subsidiaryEitherDirection ∨ bothSubsidiariesOfSameCompany ∨ samePersonControls

end QuebecLaw.Securities.InvestmentScopeAndControl
