import Std.Internal.Rat

namespace QuebecLaw.TaxationAct.Provisions1941To2090

open Std.Internal (Rat)

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 459. Captures residency threshold and qualifying property dependency for sections 460–462. -/
def farmTransferChildResidenceGate (c : Context) (individualTransferredPropertyToChild childResidentInCanadaImmediatelyBeforeTransfer verifiedQualifyingProperty : Prop) : Prop :=
  c.sectionApplies "459" ∧
    (individualTransferredPropertyToChild ∧ childResidentInCanadaImmediatelyBeforeTransfer ∧ verifiedQualifyingProperty)

/-- Section 460. Captures individual transferor context for rollover calculation. -/
def farmTransferIndividualScope (c : Context) (coveredUnder459 individualTransferredPropertyToChild : Prop) : Prop :=
  c.sectionApplies "460" ∧
    (coveredUnder459 ∧ individualTransferredPropertyToChild)

/-- Section 461. Captures special proceeds override class. -/
def farmTransferProceedsOverrideGate (c : Context) (propertyUnder460bii1Or2 verifiedOrdinaryProceedsCondition : Prop) : Prop :=
  c.sectionApplies "461" ∧
    (propertyUnder460bii1Or2 ∧ verifiedOrdinaryProceedsCondition)

/-- Section 462. Captures child transferee context for property cost. -/
def farmTransferChildScope (c : Context) (coveredUnder459 childReceivedTransferredProperty : Prop) : Prop :=
  c.sectionApplies "462" ∧
    (coveredUnder459 ∧ childReceivedTransferredProperty)

/-- Section 462.0.1. Captures ordinary deemed payout equal to disposed Fund No. 2 balance. -/
def nisaDispositionDeemedPayment (c : Context) (disposingInterestInNisaFund2 verifiedException : Prop) (disposedBalance deemedPayment : Rat) : Prop :=
  c.sectionApplies "462.0.1" ∧
    (disposingInterestInNisaFund2 ∧ ¬ verifiedException ∧ deemedPayment = disposedBalance)

/-- Section 462.0.2. Captures ordinary deemed payout of disposed account balance. -/
def farmStabilizationAccountDeemedPayment (c : Context) (disposingFarmIncomeStabilizationInterest verifiedException : Prop) (disposedBalance deemedPayment : Rat) : Prop :=
  c.sectionApplies "462.0.2" ∧
    (disposingFarmIncomeStabilizationInterest ∧ ¬ verifiedException ∧ deemedPayment = disposedBalance)

/-- Section 462.1. Captures attribution gate excluding prescribed pension partition. -/
def spousalTransferAttributionGate (c : Context) (individualTransferredOrLoanedProperty excludedPensionPartition qualifyingSpousalContext : Prop) : Prop :=
  c.sectionApplies "462.1" ∧
    (individualTransferredOrLoanedProperty ∧ ¬ excludedPensionPartition ∧ qualifyingSpousalContext)

/-- Section 462.2. Captures property transfer or loan to qualifying person. -/
def minorTransferAttributionGate (c : Context) (directOrIndirectTransferOrLoan verifiedMinorRecipient : Prop) : Prop :=
  c.sectionApplies "462.2" ∧
    (directOrIndirectTransferOrLoan ∧ verifiedMinorRecipient)

/-- Section 462.3. Captures tracing rule context. -/
def substitutedPropertyAttributionScope (c : Context) (transferOrLoanOfProperty verifiedUseToAcquireOtherProperty : Prop) : Prop :=
  c.sectionApplies "462.3" ∧
    (transferOrLoanOfProperty ∧ verifiedUseToAcquireOtherProperty)

/-- Section 462.4. Captures proportional income/loss attribution. -/
def otherPropertyAttributionRatio (c : Context) (incomeOrLoss tracedFairMarketValue acquisitionCost attributed : Rat) : Prop :=
  c.sectionApplies "462.4" ∧
    (acquisitionCost ≠ 0 ∧ attributed = incomeOrLoss * tracedFairMarketValue / acquisitionCost)

/-- Section 462.5. Captures property transfer or loan triggering capital attribution inquiry. -/
def spousalCapitalAttributionGate (c : Context) (transferredOrLoanedProperty qualifyingSpousalRecipient : Prop) : Prop :=
  c.sectionApplies "462.5" ∧
    (transferredOrLoanedProperty ∧ qualifyingSpousalRecipient)

/-- Section 462.6. Captures existing deemed gain/loss prerequisite. -/
def capitalGainLossAttributionCoordination (c : Context) (deemedGainOrLossUnderNamedSections : Prop) : Prop :=
  c.sectionApplies "462.6" ∧
    (deemedGainOrLossUnderNamedSections)

/-- Section 462.6.1. Captures exclusion from section 462.5 absent qualifying joint election. -/
def recipient7852DispositionException (c : Context) (coveredDispositionUnder7852b validJointPost20061219FederalElection : Prop) : Prop :=
  c.sectionApplies "462.6.1" ∧
    (coveredDispositionUnder7852b ∧ ¬ validJointPost20061219FederalElection)

/-- Section 462.6.2. Captures assessment context overriding sections 1010–1011. -/
def consequentialAssessmentGate (c : Context) (applying46261 recipientTaxAssessment : Prop) : Prop :=
  c.sectionApplies "462.6.2" ∧
    (applying46261 ∧ recipientTaxAssessment)

/-- Section 462.7. Captures spouse as designated person. -/
def designatedPersonSpouseBranch (c : Context) (isSpouse : Prop) : Prop :=
  c.sectionApplies "462.7" ∧
    (isSpouse)

/-- Section 462.8. Captures shared gate for sections 462.9 and 462.10. -/
def designatedPersonTransferGate (c : Context) (propertyLoanedOrTransferredToOrForDesignatedPerson : Prop) : Prop :=
  c.sectionApplies "462.8" ∧
    (propertyLoanedOrTransferredToOrForDesignatedPerson)

/-- Section 462.9. Captures source income context for attribution. -/
def designatedPersonIncomeDeemingScope (c : Context) (describedIn4628 incomeFromPropertyLoanedOrTransferred : Prop) : Prop :=
  c.sectionApplies "462.9" ∧
    (describedIn4628 ∧ incomeFromPropertyLoanedOrTransferred)

/-- Section 462.10. Captures attribution under sections 462.5 and 462.6. -/
def designatedPersonCapitalDeemingScope (c : Context) (describedIn4628 verifiedTaxableGainOrAllowableLoss : Prop) : Prop :=
  c.sectionApplies "462.10" ∧
    (describedIn4628 ∧ verifiedTaxableGainOrAllowableLoss)

/-- Section 462.11. Captures consideration category for corporate attribution. -/
def excludedConsiderationScope (c : Context) (applying46212Through46214 verifiedExcludedConsideration : Prop) : Prop :=
  c.sectionApplies "462.11" ∧
    (applying46212Through46214 ∧ verifiedExcludedConsideration)

/-- Section 462.12. Captures corporate recipient and attribution context. -/
def corporateAttributionTransferGate (c : Context) (individualTransferredOrLoanedPropertyToCorporation verifiedCorporateAttributionConditions : Prop) : Prop :=
  c.sectionApplies "462.12" ∧
    (individualTransferredOrLoanedPropertyToCorporation ∧ verifiedCorporateAttributionConditions)

/-- Section 462.12.1. Captures purpose-test deeming in applicable corporate transaction. -/
def mainPurposeExceptionGate (c : Context) (coveredCorporateLoanOrTransfer verifiedConditionsForPurposeException : Prop) : Prop :=
  c.sectionApplies "462.12.1" ∧
    (coveredCorporateLoanOrTransfer ∧ verifiedConditionsForPurposeException)

/-- Section 462.13. Captures positive prescribed interest excess. -/
def corporateAttributionInterestExcess (c : Context) (prescribedInterest verifiedOffsetAmount attributed : Rat) : Prop :=
  c.sectionApplies "462.13" ∧
    (verifiedOffsetAmount < prescribedInterest ∧ attributed = prescribedInterest - verifiedOffsetAmount)

/-- Section 462.14. Captures one component of the aggregate offset. -/
def receivedInterestOffsetComponent (c : Context) (interestReceivedInYear qualifyingUnder46214a : Prop) : Prop :=
  c.sectionApplies "462.14" ∧
    (interestReceivedInYear ∧ qualifyingUnder46214a)

/-- Section 462.15. Captures fair value condition for attribution exception. -/
def fairValueTransferExceptionGate (c : Context) (verifiedRemainingExceptions : Prop) (transferredFairValue considerationFairValue : Rat) : Prop :=
  c.sectionApplies "462.15" ∧
    (verifiedRemainingExceptions ∧ transferredFairValue ≤ considerationFairValue)

/-- Section 462.16. Captures section 462.1 exclusion for qualifying separation period. -/
def separationIncomeAttributionException (c : Context) (periodThroughoutWhichSeparatedByMarriageBreakdown incomeOrLossAttributableToPeriod : Prop) : Prop :=
  c.sectionApplies "462.16" ∧
    (periodThroughoutWhichSeparatedByMarriageBreakdown ∧ incomeOrLossAttributableToPeriod)

/-- Section 462.17. Captures no corporate attribution inclusion during qualifying period. -/
def separatedSpouseCorporateAttributionExclusion (c : Context) (designatedPersonIsSpouse separatedThroughoutPeriodByMarriageBreakdown : Prop) : Prop :=
  c.sectionApplies "462.17" ∧
    (designatedPersonIsSpouse ∧ separatedThroughoutPeriodByMarriageBreakdown)

/-- Section 462.18. Captures one category of specified person. -/
def specifiedPersonDesignatedBranch (c : Context) (designatedPersonRelativeToIndividual : Prop) : Prop :=
  c.sectionApplies "462.18" ∧
    (designatedPersonRelativeToIndividual)

/-- Section 462.19. Captures interposed transfer sequence involving specified recipient. -/
def interposedPropertyTransferGate (c : Context) (firstLoanOrTransfer sameOrSubstitutedPropertyPassedOn qualifyingSpecifiedRecipient : Prop) : Prop :=
  c.sectionApplies "462.19" ∧
    (firstLoanOrTransfer ∧ sameOrSubstitutedPropertyPassedOn ∧ qualifyingSpecifiedRecipient)

/-- Section 462.20. Captures guarantee or other undertaking context. -/
def guaranteeOrUndertakingScope (c : Context) (individualObligatedAbsolutelyOrContingently qualifyingUndertaking : Prop) : Prop :=
  c.sectionApplies "462.20" ∧
    (individualObligatedAbsolutelyOrContingently ∧ qualifyingUndertaking)

/-- Section 462.21. Captures transfers mediated by a trust. -/
def interposedTrustTransferGate (c : Context) (propertyLoanedOrTransferredToTrust qualifyingOtherParticipant : Prop) : Prop :=
  c.sectionApplies "462.21" ∧
    (propertyLoanedOrTransferredToTrust ∧ qualifyingOtherParticipant)

/-- Section 462.23. Captures statutory main-reason exclusion from sections 462.1–462.14. -/
def purposeBasedAttributionExclusionGate (c : Context) (transferOrLoan reasonablyConcludedOneMainReasonWasReducingTaxOtherwisePayableOnPropertyIncomeOrGain : Prop) : Prop :=
  c.sectionApplies "462.23" ∧
    (transferOrLoan ∧ reasonablyConcludedOneMainReasonWasReducingTaxOtherwisePayableOnPropertyIncomeOrGain)

/-- Section 462.24. Captures premium transfer excluded from sections 462.1–462.10. -/
def retirementPremiumTransferException (c : Context) (individualTransferredPropertyAsQualifyingRegisteredRetirementPremium : Prop) : Prop :=
  c.sectionApplies "462.24" ∧
    (individualTransferredPropertyAsQualifyingRegisteredRetirementPremium)

/-- Section 462.24.1. Captures split-income exclusion from listed provisions. -/
def splitIncomeDisplacesAttribution (c : Context) (amountIncludedInSpecifiedIndividualSplitIncome : Prop) : Prop :=
  c.sectionApplies "462.24.1" ∧
    (amountIncludedInSpecifiedIndividualSplitIncome)

/-- Section 462.25. Captures scope of property transfer special rule. -/
def transferredPropertySpecialTreatmentContext (c : Context) (individualDirectlyOrIndirectlyTransferredOrLoanedProperty applyingEnumeratedProvisions : Prop) : Prop :=
  c.sectionApplies "462.25" ∧
    (individualDirectlyOrIndirectlyTransferredOrLoanedProperty ∧ applyingEnumeratedProvisions)

/-- Section 463. Captures below-fair-market transfer trigger. -/
def belowMarketChildTransfer (c : Context) (section459Applies : Prop) (transferAmount fairMarketValue : Rat) : Prop :=
  c.sectionApplies "463" ∧
    (section459Applies ∧ transferAmount < fairMarketValue)

/-- Section 467. Captures residency and creation timing of trust attribution inquiry. -/
def residentTrustAttributionGate (c : Context) (trustCreatedAfter1934 canadianResidentTrust verifiedPropertyAttributionCondition : Prop) : Prop :=
  c.sectionApplies "467" ∧
    (trustCreatedAfter1934 ∧ canadianResidentTrust ∧ verifiedPropertyAttributionCondition)

/-- Section 467.1. Captures a trust-held property exception category. -/
def registeredTrustExclusionGate (c : Context) (trustGovernedByCoveredRegisteredArrangement holdsPropertyInYear : Prop) : Prop :=
  c.sectionApplies "467.1" ∧
    (trustGovernedByCoveredRegisteredArrangement ∧ holdsPropertyInYear)

/-- Section 467.2. Captures qualifying annuity deduction dependency. -/
def qualifyingTrustAnnuityScope (c : Context) (paidToAcquireQualifyingTrustAnnuity deductibleUnder339f : Prop) : Prop :=
  c.sectionApplies "467.2" ∧
    (paidToAcquireQualifyingTrustAnnuity ∧ deductibleUnder339f)

/-- Section 469. Captures debt obligation and indemnity context. -/
def qualifyingForeignIndemnityAcquisition (c : Context) (acquiredDebtInstrument verifiedIndemnityCondition : Prop) : Prop :=
  c.sectionApplies "469" ∧
    (acquiredDebtInstrument ∧ verifiedIndemnityCondition)

/-- Section 470. Captures resident acquirer’s election gate. -/
def residentAcquirerFederalElection (c : Context) (acquisitionUnder469 taxpayerResidentInCanada validFederalElection : Prop) : Prop :=
  c.sectionApplies "470" ∧
    (acquisitionUnder469 ∧ taxpayerResidentInCanada ∧ validFederalElection)

/-- Section 471. Captures election authority and post-December 19, 2006 timing. -/
def post2006IndemnityFederalElection (c : Context) (validSection801Subsection2FederalElection : Prop) (electionDate : Nat) : Prop :=
  c.sectionApplies "471" ∧
    (validSection801Subsection2FederalElection ∧ 20061219 < electionDate)

/-- Section 472. Captures adjusted principal arithmetic before determining positive excess. -/
def adjustedIndemnityPrincipal (c : Context) (principal relevantTaxAggregate priorInterestAndPrincipal rawAdjustedPrincipal : Rat) : Prop :=
  c.sectionApplies "472" ∧
    (rawAdjustedPrincipal = principal + relevantTaxAggregate - priorInterestAndPrincipal)

/-- Section 473. Captures special rule trigger for concurrent payments. -/
def indemnitySimultaneousReceiptsGate (c : Context) (receivedInterestAndCapitalOnIndemnityAtSameTime : Prop) : Prop :=
  c.sectionApplies "473" ∧
    (receivedInterestAndCapitalOnIndemnityAtSameTime)

/-- Section 474. Captures calculation in indemnity currency. -/
def indemnityCurrencyConsistency (c : Context) (qualifyingIndemnity : Prop) (denomination calculationCurrency : String) : Prop :=
  c.sectionApplies "474" ∧
    (qualifyingIndemnity ∧ calculationCurrency = denomination)

/-- Section 475. Captures multiple indemnities context for specified calculation. -/
def multipleIndemnityCoordinationGate (c : Context) (qualifyingIndemnityCount : Nat) : Prop :=
  c.sectionApplies "475" ∧
    (2 ≤ qualifyingIndemnityCount)

/-- Section 476. Captures foreign affiliate election prerequisite. -/
def foreignAffiliateElectionEligibility (c : Context) (taxpayerResidentInCanada foreignAffiliateWouldBeAuthorizedToElect : Prop) : Prop :=
  c.sectionApplies "476" ∧
    (taxpayerResidentInCanada ∧ foreignAffiliateWouldBeAuthorizedToElect)

/-- Section 477. Captures in-kind dividend or benefit acquisition route. -/
def foreignPropertyDistributionRoute (c : Context) (propertyDescribedIn476 acquiredAsInKindDividendOrIncludableBenefit : Prop) : Prop :=
  c.sectionApplies "477" ∧
    (propertyDescribedIn476 ∧ acquiredAsInKindDividendOrIncludableBenefit)

/-- Section 478. Captures transfer by debt settlement route. -/
def foreignPropertyDebtSettlementRoute (c : Context) (propertyDescribedIn476 acquiredAsConsiderationForSettlementOrExtinctionOfDebt : Prop) : Prop :=
  c.sectionApplies "478" ∧
    (propertyDescribedIn476 ∧ acquiredAsConsiderationForSettlementOrExtinctionOfDebt)

/-- Section 479. Captures qualifying business acquisition context. -/
def foreignPropertyBusinessReorganizationRoute (c : Context) (propertyDescribedIn476 acquiredThroughWindingUpDiscontinuanceOrReorganization : Prop) : Prop :=
  c.sectionApplies "479" ∧
    (propertyDescribedIn476 ∧ acquiredThroughWindingUpDiscontinuanceOrReorganization)

/-- Section 481. Captures context for unpaid deductible outlay. -/
def nonArmLengthUnpaidExpenseContext (c : Context) (debtForDeductibleExpense counterpartyNotAtArmLength : Prop) : Prop :=
  c.sectionApplies "481" ∧
    (debtForDeductibleExpense ∧ counterpartyNotAtArmLength)

/-- Section 482. Captures deemed expense year for covered unpaid remuneration. -/
def unpaidRemunerationReallocated (c : Context) (coveredEmploymentExpense unpaid180DaysAfterIncurrenceYearEnd verifiedException : Prop) (paidTaxYear deemedIncurrenceTaxYear : Nat) : Prop :=
  c.sectionApplies "482" ∧
    (coveredEmploymentExpense ∧ unpaid180DaysAfterIncurrenceYearEnd ∧ ¬ verifiedException ∧ deemedIncurrenceTaxYear = paidTaxYear)

/-- Section 483. Captures late agreement trigger. -/
def lateUnpaidExpenseAgreementGate (c : Context) (agreementUnder481_1b filedAfterTimeLimit : Prop) : Prop :=
  c.sectionApplies "483" ∧
    (agreementUnder481_1b ∧ filedAfterTimeLimit)

/-- Section 483.1. Captures nonapplication of subsection 481(1) where section 482 applies. -/
def section482Displaces481 (c : Context) (section482Applies : Prop) : Prop :=
  c.sectionApplies "483.1" ∧
    (section482Applies)

/-- Section 483.2. Captures issuer residence and denomination context. -/
def foreignCurrencyNonresidentDebtGate (c : Context) (taxpayerNonresidentOfCanada foreignCurrencyObligation verifiedFirstTreatmentCase : Prop) : Prop :=
  c.sectionApplies "483.2" ∧
    (taxpayerNonresidentOfCanada ∧ foreignCurrencyObligation ∧ verifiedFirstTreatmentCase)

/-- Section 483.3. Captures nonresident foreign-debt context for alternative rule. -/
def alternativeForeignCurrencyNonresidentDebtGate (c : Context) (taxpayerNonresidentOfCanada foreignCurrencyObligation verifiedSecondTreatmentCase : Prop) : Prop :=
  c.sectionApplies "483.3" ∧
    (taxpayerNonresidentOfCanada ∧ foreignCurrencyObligation ∧ verifiedSecondTreatmentCase)

/-- Section 484. Captures extended creditor category. -/
def hypothecClaimCreditorScope (c : Context) (owedAmountUnderQualifyingHypothec : Prop) : Prop :=
  c.sectionApplies "484" ∧
    (owedAmountUnderQualifyingHypothec)

/-- Section 484.1. Captures beneficial-ownership event for surrender. -/
def surrenderBasedOnBeneficialOwnership (c : Context) (beneficialOwnershipTransferred verifiedDebtSurrenderCondition : Prop) : Prop :=
  c.sectionApplies "484.1" ∧
    (beneficialOwnershipTransferred ∧ verifiedDebtSurrenderCondition)

/-- Section 484.2. Captures surrender event for debtor treatment. -/
def debtorSurrenderToCreditorGate (c : Context) (debtorSurrenderedPropertyToCreditor : Prop) : Prop :=
  c.sectionApplies "484.2" ∧
    (debtorSurrenderedPropertyToCreditor)

/-- Section 484.3. Captures payment or satisfaction of specified debt amount. -/
def specifiedDebtAmountPaymentGate (c : Context) (paidOrSatisfiedVerifiedSpecifiedDebtAmount : Prop) : Prop :=
  c.sectionApplies "484.3" ∧
    (paidOrSatisfiedVerifiedSpecifiedDebtAmount)

/-- Section 484.4. Captures previously included amount linked to debt. -/
def previousIncomeInclusionDebtGate (c : Context) (includedUnder37Or111 reasonablyLinkedToSpecifiedDebtAmount : Prop) : Prop :=
  c.sectionApplies "484.4" ∧
    (includedUnder37Or111 ∧ reasonablyLinkedToSpecifiedDebtAmount)

/-- Section 484.5. Captures valuation inclusion trigger. -/
def specifiedDebtIncludedInValuationGate (c : Context) (includedUnder4842SecondParagraphAThroughD : Prop) : Prop :=
  c.sectionApplies "484.5" ∧
    (includedUnder4842SecondParagraphAThroughD)

/-- Section 484.6. Captures affected amount and currency scope. -/
def foreignCurrencyDebtValuationGate (c : Context) (foreignCurrencyDebt applying4842SecondParagraphAThroughD : Prop) : Prop :=
  c.sectionApplies "484.6" ∧
    (foreignCurrencyDebt ∧ applying4842SecondParagraphAThroughD)

/-- Section 484.7. Captures one specified cost branch. -/
def specifiedCostCapitalPropertyBranch (c : Context) (debtIsCapitalPropertyOfCreditor : Prop) : Prop :=
  c.sectionApplies "484.7" ∧
    (debtIsCapitalPropertyOfCreditor)

/-- Section 484.8. Captures seizure definition and statutory exclusion dependencies. -/
def propertySeizureDefinitionGate (c : Context) (verifiedCreditorDebtEvent section48481Exclusion : Prop) : Prop :=
  c.sectionApplies "484.8" ∧
    (verifiedCreditorDebtEvent ∧ ¬ section48481Exclusion)

/-- Section 484.8.1. Captures deemed nonseizure for qualifying foreign resource property. -/
def foreignResourcePropertyNonSeizure (c : Context) (foreignResourceProperty nonresidentIndividualCorporationOrPartnershipMember : Prop) : Prop :=
  c.sectionApplies "484.8.1" ∧
    (foreignResourceProperty ∧ nonresidentIndividualCorporationOrPartnershipMember)

/-- Section 484.9. Captures creditor seizure trigger for income computation. -/
def creditorSeizureIncomeContext (c : Context) (propertySeizedByCreditorInYearForDebt : Prop) : Prop :=
  c.sectionApplies "484.9" ∧
    (propertySeizedByCreditorInYearForDebt)

/-- Section 484.10. Captures creditor seizure and capital classification. -/
def creditorSeizedCapitalPropertyGate (c : Context) (propertySeizedForDebts wasCapitalProperty : Prop) : Prop :=
  c.sectionApplies "484.10" ∧
    (propertySeizedForDebts ∧ wasCapitalProperty)

/-- Section 484.11. Captures seizure trigger for creditor cost computation. -/
def creditorSeizureCostGate (c : Context) (propertySeizedByCreditorForDebt : Prop) : Prop :=
  c.sectionApplies "484.11" ∧
    (propertySeizedByCreditorForDebt)

/-- Section 484.12. Captures trigger for deemed disposition of the debt. -/
def creditorSeizureDeemedDebtDispositionGate (c : Context) (propertySeizedInYearForParticularDebt : Prop) : Prop :=
  c.sectionApplies "484.12" ∧
    (propertySeizedInYearForParticularDebt)

/-- Section 484.13. Captures barred creditor bad, doubtful or impaired debt deduction after seizure. -/
def creditorDebtDeductionBarGate (c : Context) (propertySeizedByCreditorForDebt soughtCreditorBadDoubtfulOrImpairedDebtDeduction : Prop) : Prop :=
  c.sectionApplies "484.13" ∧
    (propertySeizedByCreditorForDebt ∧ soughtCreditorBadDoubtfulOrImpairedDebtDeduction)

/-- Section 485. Captures issued obligation and interest dependency. -/
def commercialDebtDefinitionGate (c : Context) (obligationIssuedByDebtor verifiedInterestDeductibilityOrCounterfactual : Prop) : Prop :=
  c.sectionApplies "485" ∧
    (obligationIssuedByDebtor ∧ verifiedInterestDeductibilityOrCounterfactual)

/-- Section 485.1. Captures successor pool exception to section 485 definition. -/
def successorPoolOverrideGate (c : Context) (commercialObligation verifiedSpecifiedSuccessorPoolContext : Prop) : Prop :=
  c.sectionApplies "485.1" ∧
    (commercialObligation ∧ verifiedSpecifiedSuccessorPoolContext)

/-- Section 485.2. Captures exception to general loss balance definition. -/
def relevantLossBalanceOverrideGate (c : Context) (commercialObligation verifiedLossBalanceException : Prop) : Prop :=
  c.sectionApplies "485.2" ∧
    (commercialObligation ∧ verifiedLossBalanceException)

/-- Section 485.3. Captures statutory settlement definition context. -/
def issuedObligationSettlementGate (c : Context) (obligationIssuedByDebtor verifiedSettlementEvent : Prop) : Prop :=
  c.sectionApplies "485.3" ∧
    (obligationIssuedByDebtor ∧ verifiedSettlementEvent)

/-- Section 485.4. Captures settlement trigger for forgiven amount application. -/
def commercialSettlementForgivenAmountScope (c : Context) (debtorIssuedCommercialObligation obligationSettled : Prop) : Prop :=
  c.sectionApplies "485.4" ∧
    (debtorIssuedCommercialObligation ∧ obligationSettled)

/-- Section 485.5. Captures remaining unapplied amount context for applicable fraction. -/
def commercialSettlementFractionScope (c : Context) (debtorIssuedCommercialObligation obligationSettled remainingUnappliedForgivenAmount : Prop) : Prop :=
  c.sectionApplies "485.5" ∧
    (debtorIssuedCommercialObligation ∧ obligationSettled ∧ remainingUnappliedForgivenAmount)

/-- Section 485.6. Captures designated adjustment to capital and undepreciated capital costs from remaining forgiven amount. -/
def commercialSettlementUnappliedPortionScope (c : Context) (commercialDebtSettled qualifyingRemainingAmount designatedInPrescribedFormWithReturn : Prop) : Prop :=
  c.sectionApplies "485.6" ∧
    (commercialDebtSettled ∧ qualifyingRemainingAmount ∧ designatedInPrescribedFormWithReturn)

/-- Section 485.8. Captures remaining forgiven balance after settlement. -/
def commercialSettlementRemainingAmountRule (c : Context) (commercialDebtSettled qualifyingForgivenBalance : Prop) : Prop :=
  c.sectionApplies "485.8" ∧
    (commercialDebtSettled ∧ qualifyingForgivenBalance)

/-- Section 485.9. Captures designation and section 485.18 priority. -/
def settlementDesignationSection4859Gate (c : Context) (commercialDebtSettled debtorMadeDesignations section48518Override : Prop) : Prop :=
  c.sectionApplies "485.9" ∧
    (commercialDebtSettled ∧ debtorMadeDesignations ∧ ¬ section48518Override)

/-- Section 485.10. Captures timing, designation and override scope. -/
def taxYearSettlementDesignationGate (c : Context) (commercialDebtSettledInTaxYear debtorMadeDesignations section48518Override : Prop) : Prop :=
  c.sectionApplies "485.10" ∧
    (commercialDebtSettledInTaxYear ∧ debtorMadeDesignations ∧ ¬ section48518Override)

/-- Section 485.11. Captures designation prerequisites subject to section 485.18. -/
def taxYearDesignationForgivenAmountScope (c : Context) (commercialDebtSettledInTaxYear verifiedDesignation section48518Override : Prop) : Prop :=
  c.sectionApplies "485.11" ∧
    (commercialDebtSettledInTaxYear ∧ verifiedDesignation ∧ ¬ section48518Override)

/-- Section 485.12. Captures nonpartnership debtor and designation gate. -/
def nonPartnershipSettlementDesignationGate (c : Context) (commercialObligationSettledInYear partnership debtorMadeDesignations : Prop) : Prop :=
  c.sectionApplies "485.12" ∧
    (commercialObligationSettledInYear ∧ ¬ partnership ∧ debtorMadeDesignations)

/-- Section 485.13. Captures arithmetic (A+B−C−D) × E on verified amounts. -/
def commercialSettlementIncomeFormula (c : Context) (commercialDebtSettledInTaxYear : Prop) (unappliedAmount residualLimitedDesignations otherDeduction offset multiplier rawIncomeInclusion : Rat) : Prop :=
  c.sectionApplies "485.13" ∧
    (commercialDebtSettledInTaxYear ∧ rawIncomeInclusion = (unappliedAmount + residualLimitedDesignations - otherDeduction - offset) * multiplier)

/-- Section 485.14. Captures residual balance definition scope. -/
def residualBalanceContext (c : Context) (applyingSection48513 qualifyingCommercialSettlement : Prop) : Prop :=
  c.sectionApplies "485.14" ∧
    (applyingSection48513 ∧ qualifyingCommercialSettlement)

/-- Section 485.14.1. Captures directed persons’ gross attributes dependency. -/
def directedPersonsGrossAttributesScope (c : Context) (applyingSection48514 verifiedDirectedPersonAttributes : Prop) : Prop :=
  c.sectionApplies "485.14.1" ∧
    (applyingSection48514 ∧ verifiedDirectedPersonAttributes)

/-- Section 485.15. Captures partnership settlement category. -/
def partnershipDebtSettlementGate (c : Context) (commercialDebtIssuedByPartnership settled : Prop) : Prop :=
  c.sectionApplies "485.15" ∧
    (commercialDebtIssuedByPartnership ∧ settled)

/-- Section 485.16. Captures consequence-based application trigger. -/
def settlementConsequenceGate (c : Context) (commercialDebtSettledInTaxYear statutoryConsequenceFromSettlement : Prop) : Prop :=
  c.sectionApplies "485.16" ∧
    (commercialDebtSettledInTaxYear ∧ statutoryConsequenceFromSettlement)

/-- Section 485.18. Captures cutoff for partnership designation rule. -/
def post1994PartnershipDesignationGate (c : Context) (settledPartnershipCommercialObligation : Prop) (settlementDate : Nat) : Prop :=
  c.sectionApplies "485.18" ∧
    (settledPartnershipCommercialObligation ∧ 19941220 < settlementDate)

/-- Section 485.19. Captures alternative forgiven amount dependency. -/
def specialForgivenAmountContext (c : Context) (applyingSpecialSubdivision verifiedForgivenAmountDefinition : Prop) : Prop :=
  c.sectionApplies "485.19" ∧
    (applyingSpecialSubdivision ∧ verifiedForgivenAmountDefinition)

/-- Section 485.20. Captures corporate payment obligation scope. -/
def corporateIndebtednessSpecialRuleGate (c : Context) (corporateDebtor commercialOrOtherPaymentObligation : Prop) : Prop :=
  c.sectionApplies "485.20" ∧
    (corporateDebtor ∧ commercialOrOtherPaymentObligation)

/-- Section 485.21. Captures covered subsidiary wind-up and debt context. -/
def qualifyingSubsidiaryWindingUpDebtGate (c : Context) (subsidiaryWindingUpUnder556Through565 debtOrOtherObligation : Prop) : Prop :=
  c.sectionApplies "485.21" ∧
    (subsidiaryWindingUpUnder556Through565 ∧ debtOrOtherObligation)

/-- Section 485.22. Captures distress share and wind-up dependency. -/
def distressPreferredShareOnWindingUpGate (c : Context) (subsidiaryWindingUpUnderNamedProvisions distressShareArisesAsConsequence : Prop) : Prop :=
  c.sectionApplies "485.22" ∧
    (subsidiaryWindingUpUnderNamedProvisions ∧ distressShareArisesAsConsequence)

/-- Section 485.22.1. Captures sole-beneficiary qualifying structure. -/
def soleTrustBeneficiarySiftWindUpGate (c : Context) (siftWindUpTrust onlyBeneficiaryOfSubsidiaryTrust : Prop) : Prop :=
  c.sectionApplies "485.22.1" ∧
    (siftWindUpTrust ∧ onlyBeneficiaryOfSubsidiaryTrust)

/-- Section 485.23. Captures obligation classification dependency for debt parking. -/
def specifiedObligationScopeForParking (c : Context) (debtorIssuedObligation verifiedSpecifiedCriteria : Prop) : Prop :=
  c.sectionApplies "485.23" ∧
    (debtorIssuedObligation ∧ verifiedSpecifiedCriteria)

/-- Section 485.24. Captures statutory parking context. -/
def parkedObligationScope (c : Context) (debtorIssuedObligation verifiedDebtParkingCriteria : Prop) : Prop :=
  c.sectionApplies "485.24" ∧
    (debtorIssuedObligation ∧ verifiedDebtParkingCriteria)

/-- Section 485.25. Captures date, written-agreement exception and strict 80% cost gate. -/
def parkedDebtDeemedSettlement (c : Context) (commercialObligationBecameParked writtenAgreementBefore19940222 : Prop) (parkingDate : Nat) (specifiedCost principal : Rat) : Prop :=
  c.sectionApplies "485.25" ∧
    (commercialObligationBecameParked ∧ ¬ writtenAgreementBefore19940222 ∧ 19940221 < parkingDate ∧ specifiedCost * 100 < principal * 80)

/-- Section 485.26. Captures deemed settlement on prescription for qualifying unrelated debt. -/
def expiredLimitationDeemedSettlement (c : Context) (commercialDebtPayableToUnrelatedPerson unenforceableByStatutoryLimitation otherwiseSettledOrExtinguished : Prop) (eventDate : Nat) : Prop :=
  c.sectionApplies "485.26" ∧
    (commercialDebtPayableToUnrelatedPerson ∧ unenforceableByStatutoryLimitation ∧ ¬ otherwiseSettledOrExtinguished ∧ 19940221 < eventDate)

/-- Section 485.27. Captures first-deemed-settlement trigger. -/
def firstDeemedSettlementScope (c : Context) (commercialObligationFirstDeemedSettledBy48525Or48526 : Prop) : Prop :=
  c.sectionApplies "485.27" ∧
    (commercialObligationFirstDeemedSettledBy48525Or48526)

/-- Section 485.28. Captures foreign-denominated parked or prescribed obligation. -/
def foreignCurrencyDeemedSettlementGate (c : Context) (foreignCurrencyObligation deemedSettledBy48525Or48526 : Prop) : Prop :=
  c.sectionApplies "485.28" ∧
    (foreignCurrencyObligation ∧ deemedSettledBy48525Or48526)

/-- Section 485.29. Captures principal deemed equal to statutory issue amount. -/
def distressShareDeemedPrincipal (c : Context) (issuerOfDistressPreferredShare : Prop) (verifiedIssueAmount deemedPrincipal : Rat) : Prop :=
  c.sectionApplies "485.29" ∧
    (issuerOfDistressPreferredShare ∧ deemedPrincipal = verifiedIssueAmount)

/-- Section 485.30. Captures corporate consideration and commercial debt settlement. -/
def corporateDebtSettlementWithShareContext (c : Context) (corporationProvidedSettlementConsideration commercialObligationSettledOrExtinguished : Prop) : Prop :=
  c.sectionApplies "485.30" ∧
    (corporationProvidedSettlementConsideration ∧ commercialObligationSettledOrExtinguished)

/-- Section 485.31. Captures share settlement scenario. -/
def distressShareSettlementContext (c : Context) (corporationProvidedConsiderationForSettlementOfCoveredDistressShare : Prop) : Prop :=
  c.sectionApplies "485.31" ∧
    (corporationProvidedConsiderationForSettlementOfCoveredDistressShare)

/-- Section 485.32. Captures particular distress share transaction scope. -/
def particularDistressShareSettlementScope (c : Context) (corporationProvidedConsiderationForParticularDistressPreferredShare : Prop) : Prop :=
  c.sectionApplies "485.32" ∧
    (corporationProvidedConsiderationForParticularDistressPreferredShare)

/-- Section 485.33. Captures issued distress share settlement context. -/
def distressShareSettlementAlternativeScope (c : Context) (settledIssuedDistressShare corporateConsiderationProvided : Prop) : Prop :=
  c.sectionApplies "485.33" ∧
    (settledIssuedDistressShare ∧ corporateConsiderationProvided)

/-- Section 485.34. Captures trigger for application of sections 485–485.18 upon status change. -/
def distressShareStatusCessation (c : Context) (formerlyDistressPreferredShare nowOrdinaryNonDistressShare : Prop) : Prop :=
  c.sectionApplies "485.34" ∧
    (formerlyDistressPreferredShare ∧ nowOrdinaryNonDistressShare)

/-- Section 485.35. Captures share surrender rule scope excluding distress preferred shares. -/
def nondistressShareSurrenderCapitalGainGate (c : Context) (surrenderedCapitalPropertyShare distressPreferredShare : Prop) : Prop :=
  c.sectionApplies "485.35" ∧
    (surrenderedCapitalPropertyShare ∧ ¬ distressPreferredShare)

/-- Section 485.36. Captures statutory surrender definition context. -/
def shareSurrenderDefinitionGate (c : Context) (applyingSection48535 qualifyingTitleOrShareEvent : Prop) : Prop :=
  c.sectionApplies "485.36" ∧
    (applyingSection48535 ∧ qualifyingTitleOrShareEvent)

/-- Section 485.40. Captures property disposition and designation triggering deemed settlement. -/
def designationDeemedSettlementScope (c : Context) (propertyDisposedInTaxYear prescribedDesignationFiledWithReturn : Prop) : Prop :=
  c.sectionApplies "485.40" ∧
    (propertyDisposedInTaxYear ∧ prescribedDesignationFiledWithReturn)

/-- Section 485.41. Captures qualifying property disposal context. -/
def qualifiedFarmFishingDispositionGate (c : Context) (individualOrPartnership disposedQualifiedFarmOrFishingProperty : Prop) : Prop :=
  c.sectionApplies "485.41" ∧
    (individualOrPartnership ∧ disposedQualifiedFarmOrFishingProperty)

/-- Section 485.42. Captures original obligation settlement excluding recursive deeming. -/
def commercialSettlementOriginalObligationGate (c : Context) (commercialObligationSettled deemedIssuedUnderParagraphA : Prop) : Prop :=
  c.sectionApplies "485.42" ∧
    (commercialObligationSettled ∧ ¬ deemedIssuedUnderParagraphA)

/-- Section 485.43. Captures cross-reference to paragraphs a, b, k, m and o of section 485.3 first paragraph. -/
def eligibleTransferSubdivisionScope (c : Context) (applyingSection4853NamedSubparagraphs : Prop) : Prop :=
  c.sectionApplies "485.43" ∧
    (applyingSection4853NamedSubparagraphs)

/-- Section 485.44. Captures acquisition as consideration for agreement. -/
def eligibleTransfereeConsiderationAcquisitionGate (c : Context) (eligibleTransfereeAcquiredProperty considerationForAgreement : Prop) : Prop :=
  c.sectionApplies "485.44" ∧
    (eligibleTransfereeAcquiredProperty ∧ considerationForAgreement)

/-- Section 485.44.1. Captures valid filing framework for special transfer rule. -/
def eligibleAgreementFiledGate (c : Context) (debtorAndEligibleTransfereeEnteredAgreement properlyFiled : Prop) : Prop :=
  c.sectionApplies "485.44.1" ∧
    (debtorAndEligibleTransfereeEnteredAgreement ∧ properlyFiled)

/-- Section 485.45. Captures general agreement scope subject to partnership priority. -/
def eligibleTransferAgreementPriority (c : Context) (agreementRelatesToDebtorCommercialObligation section48546Override : Prop) : Prop :=
  c.sectionApplies "485.45" ∧
    (agreementRelatesToDebtorCommercialObligation ∧ ¬ section48546Override)

/-- Section 485.46. Captures settlement trigger for partnership assumption under section 485.45. -/
def partnershipAgreementFiscalPeriodScope (c : Context) (commercialObligationSettledDuringPartnershipFiscalPeriod : Prop) : Prop :=
  c.sectionApplies "485.46" ∧
    (commercialObligationSettledDuringPartnershipFiscalPeriod)

/-- Section 485.47. Captures later relatedness and main-purpose inquiry. -/
def relatedCorporationPurposeGate (c : Context) (corporationBecameRelatedToAnother reasonableToConsiderSpecifiedMainPurpose : Prop) : Prop :=
  c.sectionApplies "485.47" ∧
    (corporationBecameRelatedToAnother ∧ reasonableToConsiderSpecifiedMainPurpose)

/-- Section 485.48. Captures consequential assessment duty despite ordinary limits. -/
def consequentialAssessmentObligation (c : Context) (assessmentNeededUnderEligibleTransferSubdivision : Prop) : Prop :=
  c.sectionApplies "485.48" ∧
    (assessmentNeededUnderEligibleTransferSubdivision)

/-- Section 485.49. Captures filing trigger for liability rule. -/
def eligibleTransferSharedLiabilityGate (c : Context) (debtorAndEligibleTransfereeFiledAgreement : Prop) : Prop :=
  c.sectionApplies "485.49" ∧
    (debtorAndEligibleTransfereeFiledAgreement)

/-- Section 485.50. Captures overlapping liability context. -/
def taxInterestAndPenaltyCoordinationGate (c : Context) (taxInterestOrPenaltiesPayableUnderPart qualifyingOverlappingLiability : Prop) : Prop :=
  c.sectionApplies "485.50" ∧
    (taxInterestOrPenaltiesPayableUnderPart ∧ qualifyingOverlappingLiability)

/-- Section 485.51. Captures commercial agreement coverage and filing trigger. -/
def eligibleAgreementTaxLiabilityGate (c : Context) (debtorAndEligibleTransfereeFiledAgreement coveredCommercialObligation : Prop) : Prop :=
  c.sectionApplies "485.51" ∧
    (debtorAndEligibleTransfereeFiledAgreement ∧ coveredCommercialObligation)

/-- Section 485.52. Captures tiered membership scope for named provisions. -/
def tieredPartnershipMembershipScope (c : Context) (partnershipIsMemberOfAnotherPartnership applyingNamedParagraphs : Prop) : Prop :=
  c.sectionApplies "485.52" ∧
    (partnershipIsMemberOfAnotherPartnership ∧ applyingNamedParagraphs)

/-- Section 486. Captures historic year-end cutoff for the rule. -/
def historicTaxYearContractGate (c : Context) (coveredContract : Prop) (taxationYearEnd : Nat) : Prop :=
  c.sectionApplies "486" ∧
    (coveredContract ∧ taxationYearEnd ≤ 20061231)

/-- Section 486.1. Captures initial payment gate for subdivision. -/
def specifiedAmountContractPaymentGate (c : Context) (taxpayerPaidRecipientUnderContract verifiedQualifyingAmount : Prop) : Prop :=
  c.sectionApplies "486.1" ∧
    (taxpayerPaidRecipientUnderContract ∧ verifiedQualifyingAmount)

/-- Section 486.2. Captures special rule for payments in tax years beginning before 2008. -/
def pre2008PaymentYearGate (c : Context) (paidSpecifiedAmount : Prop) (taxYearStart : Nat) : Prop :=
  c.sectionApplies "486.2" ∧
    (paidSpecifiedAmount ∧ taxYearStart < 20080101)

/-- Section 486.3. Captures timing of incorporated rule. -/
def section144SpecifiedPaymentYearGate (c : Context) (applying144InYearOfSpecifiedPayment : Prop) : Prop :=
  c.sectionApplies "486.3" ∧
    (applying144InYearOfSpecifiedPayment)

/-- Section 486.4. Captures timing for recipient inclusion. -/
def recipientOriginalPaymentIncomeGate (c : Context) (originalAmountPaidInRelevantTaxYearOrFiscalPeriod verifiedInclusionCondition : Prop) : Prop :=
  c.sectionApplies "486.4" ∧
    (originalAmountPaidInRelevantTaxYearOrFiscalPeriod ∧ verifiedInclusionCondition)

/-- Section 486.5. Captures included or non-deducted portion dependency. -/
def recipientOriginalAmountComponent (c : Context) (applying4864 verifiedIncludedOrPreviouslyNonDeductedPortion : Prop) : Prop :=
  c.sectionApplies "486.5" ∧
    (applying4864 ∧ verifiedIncludedOrPreviouslyNonDeductedPortion)

/-- Section 486.6. Captures alternate original payment income rule scope. -/
def alternativeRecipientIncomeInclusionGate (c : Context) (receivedOriginalAmountInRelevantTaxYearOrFiscalPeriod verifiedSection4866Condition : Prop) : Prop :=
  c.sectionApplies "486.6" ∧
    (receivedOriginalAmountInRelevantTaxYearOrFiscalPeriod ∧ verifiedSection4866Condition)

/-- Section 486.7. Captures timing and priority of disallowed expenses. -/
def taxpayerSpecifiedAmountDeductionGate (c : Context) (specifiedAmountPaidInTaxationYear sections128Or129Override : Prop) : Prop :=
  c.sectionApplies "486.7" ∧
    (specifiedAmountPaidInTaxationYear ∧ ¬ sections128Or129Override)

/-- Section 486.8. Captures scope exclusions for the deemed payment rules. -/
def specifiedAmountDeemingScope (c : Context) (withinGeneralPartPurpose exceptedByNamedProvisions : Prop) : Prop :=
  c.sectionApplies "486.8" ∧
    (withinGeneralPartPurpose ∧ ¬ exceptedByNamedProvisions)

/-- Section 486.9. Captures full amount branch for qualifying provincial tax. -/
def eligibleAmountProvincialTaxBranch (c : Context) (originalAmountQualifyingProvincialTax otherParagraphAConditions : Prop) (specifiedAmount eligiblePortion : Rat) : Prop :=
  c.sectionApplies "486.9" ∧
    (originalAmountQualifyingProvincialTax ∧ otherParagraphAConditions ∧ eligiblePortion = specifiedAmount)

/-- Section 486.10. Captures original amount share context. -/
def taxpayerShareOfOriginalAmountGate (c : Context) (specifiedAmountPaidToRecipient inRespectOfProperty : Prop) : Prop :=
  c.sectionApplies "486.10" ∧
    (specifiedAmountPaidToRecipient ∧ inRespectOfProperty)

/-- Section 486.11. Captures application to referenced regulation. -/
def regulatedOriginalAmountScope (c : Context) (applyingRegulationTitleXVIChapterIII verifiedOriginalAmount : Prop) : Prop :=
  c.sectionApplies "486.11" ∧
    (applyingRegulationTitleXVIChapterIII ∧ verifiedOriginalAmount)

/-- Section 487. Captures forced destruction inclusion trigger. -/
def forcedDestructionFarmingReceiptGate (c : Context) (farmingIncomeIncludesAmountForForcedDestruction : Prop) : Prop :=
  c.sectionApplies "487" ∧
    (farmingIncomeIncludesAmountForForcedDestruction)

/-- Section 487.0.1. Captures breeding animal definition and strict age threshold. -/
def breedingAnimalDefinition (c : Context) (listedSpeciesOrGrazingUngulate keptForBreeding : Prop) (ageMonths : Nat) : Prop :=
  c.sectionApplies "487.0.1" ∧
    (listedSpeciesOrGrazingUngulate ∧ keptForBreeding ∧ 12 < ageMonths)

/-- Section 487.0.2. Captures 85% eligibility threshold and 30% or 90% deduction cap depending on herd level. -/
def farmingBreedingHerdReductionGate (c : Context) (qualifiedDroughtFloodOrExcessMoistureRegion : Prop) (herdAtStart herdAtEnd : Nat) (netBreedingAnimalSales breedingAnimalAcquisitionDeduction claimedDeduction : Rat) : Prop :=
  c.sectionApplies "487.0.2" ∧
    (qualifiedDroughtFloodOrExcessMoistureRegion ∧ herdAtEnd * 100 ≤ herdAtStart * 85 ∧ claimedDeduction ≤ (netBreedingAnimalSales - breedingAnimalAcquisitionDeduction) * (if herdAtStart * 70 < herdAtEnd * 100 then 30 else 90) / 100)

end QuebecLaw.TaxationAct.Provisions1941To2090
