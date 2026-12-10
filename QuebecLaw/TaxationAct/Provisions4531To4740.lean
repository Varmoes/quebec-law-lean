import Std.Internal.Rat

namespace QuebecLaw.TaxationAct.Provisions4531To4740

open Std.Internal

/-- The caller verifies the edition and any governing transitional rules for the facts. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

private def smaller (a b : Rat) : Rat := if a < b then a else b

/-- I-3, s. 935.12. Uses referenced definitions of annuitant and benefit. -/
def retirementSavingsImportedDefinitions (law : Applicability)
    (annuitantDeterminedUnder9051b benefitDeterminedUnder9051 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (annuitantDeterminedUnder9051b ∧ benefitDeterminedUnder9051)

/-- I-3, s. 935.13. Identifies the person whose status is adjusted for eligible amount. -/
def eligibleAmountDeemedStatusGate (law : Applicability)
    (personWithin93512EligibleAmountRule statutoryDeemingConditions : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (personWithin93512EligibleAmountRule ∧ statutoryDeemingConditions)

/-- I-3, s. 935.14. Models one prescribed designation and lesser of two ceilings. -/
def singleAnnualDesignatedAmount (law : Applicability)
    (designationCount : Nat)
    (prescribedFormWithReturn : Prop)
    (firstCeiling secondCeiling designation : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (designationCount = 1 ∧ prescribedFormWithReturn ∧ designation ≤ smaller firstCeiling secondCeiling)

/-- I-3, s. 935.15. Identifies years subject to annual repayment income calculation. -/
def post2000AnnualRepaymentInclusionGateway (law : Applicability)
    (individual : Prop)
    (yearStart : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (individual ∧ 20001231 < yearStart)

/-- I-3, s. 935.16. Identifies residence cessation triggering inclusion. -/
def emigrationIncomeInclusionGateway (law : Applicability)
    (individual ceasedCanadianResidenceDuringYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individual ∧ ceasedCanadianResidenceDuringYear)

/-- I-3, s. 935.17. Identifies death year for required income inclusion. -/
def deathYearSavingsInclusionGateway (law : Applicability)
    (individualDiedDuringYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individualDiedDuringYear)

/-- I-3, s. 935.18. Identifies spouse residence and relationship conditions. -/
def residentSpouseDeathReliefGateway (law : Applicability)
    (survivingSpouse residentCanadaImmediatelyBeforeDeath : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (survivingSpouse ∧ residentCanadaImmediatelyBeforeDeath)

/-- I-3, s. 935.19. Identifies premium outside first 60 days for special treatment. -/
def lateYearPremiumGateway (law : Applicability)
    (individualPaidPremium paidInFirst60Days : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individualPaidPremium ∧ ¬ paidInFirst60Days)

/-- I-3, s. 935.20. Incorporates federal TFSA holder definition. -/
def tfsaHolderDefinition (law : Applicability)
    (holderUnderFederal1462Subsection1 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (holderUnderFederal1462Subsection1)

/-- I-3, s. 935.21. Ordinary TFSA trust income exemption. -/
def tfsaTrustOrdinaryExemption (law : Applicability)
    (trustGovernedByTFSA ordinaryExemption : Prop)
    (tax : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (trustGovernedByTFSA ∧ ordinaryExemption ∧ tax = 0)

/-- I-3, s. 935.22. Identifies taxable TFSA business-income branch. -/
def tfsaBusinessIncomeTaxGate (law : Applicability)
    (trustGovernedByTFSA carriesOnBusiness : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (trustGovernedByTFSA ∧ carriesOnBusiness)

/-- I-3, s. 935.23. Identifies taxable non-qualified TFSA holdings. -/
def tfsaNonQualifiedInvestmentTaxGate (law : Applicability)
    (trustGovernedByTFSA holdsNonQualifiedInvestment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (trustGovernedByTFSA ∧ holdsNonQualifiedInvestment)

/-- I-3, s. 935.24. Includes the specified dividend for taxable trust calculations. -/
def tfsaDividendIncomeInclusion (law : Applicability)
    (computesUnder93522Or93523 specifiedDividend includedInIncome : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((computesUnder93522Or93523 ∧ specifiedDividend) → includedInIncome)

/-- I-3, s. 935.24.1. Identifies business tax relevant to special liability rule. -/
def tfsaBusinessLiabilityGateway (law : Applicability)
    (taxPayableUnder93522 trustGovernedByTFSA : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (taxPayableUnder93522 ∧ trustGovernedByTFSA)

/-- I-3, s. 935.25. Classifies deposit interest or income credits. -/
def tfsaDepositCreditGateway (law : Applicability)
    (tfsaDeposit interestOrIncomeAdded : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (tfsaDeposit ∧ interestOrIncomeAdded)

/-- I-3, s. 935.26. Identifies trust losing TFSA status. -/
def tfsaTrustCessationGateway (law : Applicability)
    (arrangementGovernedTrust ceasedTFSA : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (arrangementGovernedTrust ∧ ceasedTFSA)

/-- I-3, s. 935.26.1. Identifies death-specific termination of TFSA trust status. -/
def tfsaDeathCessationGateway (law : Applicability)
    (arrangementGovernedTrust ceasedBecauseHolderDied : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (arrangementGovernedTrust ∧ ceasedBecauseHolderDied)

/-- I-3, s. 935.27. Identifies annuity contract losing TFSA status. -/
def tfsaAnnuityCessationGateway (law : Applicability)
    (annuityContract ceasesTFSA : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (annuityContract ∧ ceasesTFSA)

/-- I-3, s. 935.28. Identifies deposit losing TFSA status. -/
def tfsaDepositCessationGateway (law : Applicability)
    (deposit ceasesTFSA : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deposit ∧ ceasesTFSA)

/-- I-3, s. 935.29. Incorporates qualifying arrangement source. -/
def tfsaQualifyingArrangementGate (law : Applicability)
    (qualifyingArrangementUnderFederal1462 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingArrangementUnderFederal1462)

/-- I-3, s. 935.30. Identifies classes of FHSA beneficiary. -/
def fhsaBeneficiaryClasses (law : Applicability)
    (individualOrSuccession qualifiedDonee : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individualOrSuccession ∨ qualifiedDonee)

/-- I-3, s. 935.31. Ordinary FHSA trust tax exemption. -/
def fhsaTrustOrdinaryExemption (law : Applicability)
    (trustGovernedByFHSA ordinaryExemption : Prop)
    (tax : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (trustGovernedByFHSA ∧ ordinaryExemption ∧ tax = 0)

/-- I-3, s. 935.32. Identifies taxable FHSA business income case. -/
def fhsaBusinessIncomeTaxGateway (law : Applicability)
    (trustGovernedByFHSA carriesOnBusiness : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (trustGovernedByFHSA ∧ carriesOnBusiness)

/-- I-3, s. 935.33. Identifies taxable non-qualified investment case. -/
def fhsaNonQualifiedInvestmentGateway (law : Applicability)
    (trustGovernedByFHSA holdsNonQualifiedInvestment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (trustGovernedByFHSA ∧ holdsNonQualifiedInvestment)

/-- I-3, s. 935.34. Includes specified dividends in taxable trust calculations. -/
def fhsaDividendIncomeInclusion (law : Applicability)
    (computesUnder93532Or93533 specifiedDividend includedInIncome : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((computesUnder93532Or93533 ∧ specifiedDividend) → includedInIncome)

/-- I-3, s. 935.34.1. Identifies interest or income added to FHSA deposit. -/
def fhsaDepositCreditGateway (law : Applicability)
    (fhsaDeposit interestOrIncomeAdded : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (fhsaDeposit ∧ interestOrIncomeAdded)

/-- I-3, s. 935.35. Identifies special liability gateway. -/
def fhsaBusinessTaxLiabilityGate (law : Applicability)
    (trustGovernedByFHSA businessTaxUnder93532 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (trustGovernedByFHSA ∧ businessTaxUnder93532)

/-- I-3, s. 935.36. Matches provincial deduction to federal allowable amount. -/
def fhsaDeductionMatchesFederal (law : Applicability)
    (deductionUnderFederal1466Subsection5 provincialDeduction : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (provincialDeduction = deductionUnderFederal1466Subsection5)

/-- I-3, s. 935.37. Identifies FHSA amount potentially included in income. -/
def fhsaWithdrawalIncomeGateway (law : Applicability)
    (receivedInYear amountFromFHSA notExcludedWithdrawal : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (receivedInYear ∧ amountFromFHSA ∧ notExcludedWithdrawal)

/-- I-3, s. 935.38. Identifies transfer covered by second paragraph. -/
def fhsaTransferGateway (law : Applicability)
    (transferFromFHSA qualifyingTransferConditions : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (transferFromFHSA ∧ qualifyingTransferConditions)

/-- I-3, s. 935.39. Identifies alternate transfer rule from transferor FHSA. -/
def fhsaTransferorAccountGateway (law : Applicability)
    (transferFromFHSA statutoryTransferContext : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (transferFromFHSA ∧ statutoryTransferContext)

/-- I-3, s. 935.40. Classifies listed transfer destination types. -/
def fhsaEligibleDestinations (law : Applicability)
    (transferToFHSA transferToQualifiedRetirementPlan : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (transferToFHSA ∨ transferToQualifiedRetirementPlan)

/-- I-3, s. 935.41. Identifies loan security triggering special inclusion. -/
def fhsaLoanSecurityGateway (law : Applicability)
    (trustGovernedByFHSA usesPropertyAsLoanSecurity : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (trustGovernedByFHSA ∧ usesPropertyAsLoanSecurity)

/-- I-3, s. 935.42. Identifies change affecting earlier secured-loan treatment. -/
def fhsaLoanSecurityReleaseGateway (law : Applicability)
    (priorFHSASecurity loanRepaidOrSecurityReleased : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (priorFHSASecurity ∧ loanRepaidOrSecurityReleased)

/-- I-3, s. 935.43. Identifies designated successor holder at death. -/
def fhsaSuccessorHolderGateway (law : Applicability)
    (holderDied survivorDesignatedSuccessor : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (holderDied ∧ survivorDesignatedSuccessor)

/-- I-3, s. 935.44. Identifies death distribution subject to income treatment. -/
def fhsaDeathDistributionGateway (law : Applicability)
    (holderDied distributionBecauseOfDeath : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (holderDied ∧ distributionBecauseOfDeath)

/-- I-3, s. 935.45. Identifies special payee branch for death distribution. -/
def fhsaDeceasedHolderDistributionGateway (law : Applicability)
    (distributionFromDeceasedFHSA toStatutoryPayee : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (distributionFromDeceasedFHSA ∧ toStatutoryPayee)

/-- I-3, s. 935.46. Adopts federally specified end of FHSA qualification. -/
def fhsaStatusCessationTime (law : Applicability)
    (federalCessationTime provincialCessationTime : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (provincialCessationTime = federalCessationTime)

/-- I-3, s. 935.47. Triggers special tax rules upon cessation. -/
def fhsaCessationTaxGateway (law : Applicability)
    (arrangementCeasedFHSA : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (arrangementCeasedFHSA)

/-- I-3, s. 961.1.5. Identifies property held in connection with retirement income fund. -/
def rrifHeldPropertyDefinition (law : Applicability)
    (heldByFundCarrier relevantConnection : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (heldByFundCarrier ∧ relevantConnection)

/-- I-3, s. 961.1.5.0.1. Zero in creation year and A times B plus C thereafter. -/
def rrifOrdinaryMinimumFormula (law : Applicability)
    (creationYear : Bool)
    (marketValue factor annuityAmount minimum : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (minimum = (if creationYear then 0 else marketValue * factor + annuityAmount))

/-- I-3, s. 961.1.5.0.2. Applies 75 percent of ordinary minimum for 2008. -/
def rrif2008ReducedMinimum (law : Applicability)
    (ordinaryMinimum reduced : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (reduced = ordinaryMinimum * (75/100))

/-- I-3, s. 961.1.5.0.3. Applies 75 percent of ordinary minimum for 2020. -/
def rrif2020ReducedMinimum (law : Applicability)
    (ordinaryMinimum reduced : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (reduced = ordinaryMinimum * (75/100))

/-- I-3, s. 961.8. Identifies designated RRIF benefit received by representative. -/
def rrifDesignatedBenefitLegalRepresentative (law : Applicability)
    (designatedBenefit legalRepresentativeReceived : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (designatedBenefit ∧ legalRepresentativeReceived)

/-- I-3, s. 961.8.1. Identifies credited deposit amount under RRIF rule. -/
def rrifDepositaryCreditGateway (law : Applicability)
    (listedDepositary creditedAmountToDeposit : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (listedDepositary ∧ creditedAmountToDeposit)

/-- I-3, s. 961.9. Identifies revised or replacement registered fund for continuity. -/
def revisedRRIFContinuityGateway (law : Applicability)
    (fundRevisedOrSubstituted continuesToQualify : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (fundRevisedOrSubstituted ∧ continuesToQualify)

/-- I-3, s. 961.12. Ordinary RRIF trust exemption for covered period. -/
def rrifTrustOrdinaryExemption (law : Applicability)
    (trustGovernedByRRIF throughoutApplicablePeriod ordinaryExemption : Prop)
    (tax : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (trustGovernedByRRIF ∧ throughoutApplicablePeriod ∧ ordinaryExemption ∧ tax = 0)

/-- I-3, s. 961.13. Identifies trust taxable despite ordinary exemption. -/
def rrifTrustSpecificTaxGateway (law : Applicability)
    (trustGovernedByRRIF specialTaxLiabilityConditions : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (trustGovernedByRRIF ∧ specialTaxLiabilityConditions)

/-- I-3, s. 961.14. Identifies RRIF business-income rule outside section 961.13. -/
def rrifBusinessIncomeTaxGateway (law : Applicability)
    (trustGovernedByRRIF carriesBusiness section96113Applies : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (trustGovernedByRRIF ∧ carriesBusiness ∧ ¬ section96113Applies)

/-- I-3, s. 961.15. Identifies non-qualified RRIF holdings for taxable treatment. -/
def rrifNonqualifiedInvestmentGateway (law : Applicability)
    (trustGovernedByRRIF holdsNonQualifiedInvestment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (trustGovernedByRRIF ∧ holdsNonQualifiedInvestment)

/-- I-3, s. 961.16. Includes specified dividends in section 961.15 income. -/
def rrifSpecifiedDividendInclusion (law : Applicability)
    (computesUnder96115 dividendUnder501To503 included : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((computesUnder96115 ∧ dividendUnder501To503) → included)

/-- I-3, s. 961.16.1. Identifies overriding tax branch for RRIF trusts. -/
def rrifAdditionalTrustTaxGateway (law : Applicability)
    (trustGovernedByRRIF contrarySpecialTaxCondition : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (trustGovernedByRRIF ∧ contrarySpecialTaxCondition)

/-- I-3, s. 961.17. Identifies RRIF receipts included in individual income. -/
def rrifIncomeDistributionGateway (law : Applicability)
    (individual receivedInYear outOfOrUnderRRIF : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individual ∧ receivedInYear ∧ outOfOrUnderRRIF)

/-- I-3, s. 961.17.0.1. Identifies amount subject to spousal attribution. -/
def spousalRRIFAttributionGateway (law : Applicability)
    (spousalRRIF classifiedParticularAmount : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (spousalRRIF ∧ classifiedParticularAmount)

/-- I-3, s. 961.17.0.3. Identifies more than one covered premium for allocation rule. -/
def multiplePremiumAllocationGateway (law : Applicability)
    (premiumCount : Nat)
    (coveredPremiumClass : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (2 ≤ premiumCount ∧ coveredPremiumClass)

/-- I-3, s. 961.17.0.3.1. Identifies remuneration definition incorporated into attribution rule. -/
def withholdingRegulationRemunerationGateway (law : Applicability)
    (computesUnder9611701 remunerationUnderSpecifiedRegulation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (computesUnder9611701 ∧ remunerationUnderSpecifiedRegulation)

/-- I-3, s. 961.17.0.4. Disapplies spousal attribution during year individual dies. -/
def deathYearAttributionException (law : Applicability)
    (deathInYear section9611701Applies : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deathInYear → ¬ section9611701Applies)

/-- I-3, s. 961.17.0.5. Identifies amount eligible for special resulting adjustment. -/
def attributedAmountAdjustmentGateway (law : Applicability)
    (inclusionRequiredUnderIdentifiedProvision qualifyingAdjustment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (inclusionRequiredUnderIdentifiedProvision ∧ qualifyingAdjustment)

/-- I-3, s. 961.17.1. Triggers deemed RRIF receipt immediately before death. -/
def lastRRIFAnnuitantDeath (law : Applicability)
    (lastAnnuitantDied : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (lastAnnuitantDied)

/-- I-3, s. 961.18. Identifies nonmarket acquisition subject to deemed tax. -/
def rrifNonMarketAcquisitionGateway (law : Applicability)
    (trustGovernedByRRIF acquiredProperty atNonMarketConsideration : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (trustGovernedByRRIF ∧ acquiredProperty ∧ atNonMarketConsideration)

/-- I-3, s. 961.19. Identifies secured loan triggering special tax treatment. -/
def rrifPropertyUsedAsSecurity (law : Applicability)
    (trustGovernedByRRIF permittedPropertyAsLoanSecurity : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (trustGovernedByRRIF ∧ permittedPropertyAsLoanSecurity)

/-- I-3, s. 961.21. Identifies event affecting earlier security inclusion. -/
def rrifSecurityReleaseGateway (law : Applicability)
    (loanPreviouslySecuredByRRIFProperty qualifyingEvent : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (loanPreviouslySecuredByRRIFProperty ∧ qualifyingEvent)

/-- I-3, s. 961.21.0.1. Caps death-year deduction by A less B once payments complete. -/
def rrifDeathValueDeclineDeductionCap (law : Applicability)
    (lastAnnuitantDied allFundPaymentsMade : Prop)
    (aggregateIncluded offset deduction : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (lastAnnuitantDied ∧ allFundPaymentsMade ∧ deduction ≤ aggregateIncluded - offset)

/-- I-3, s. 961.21.0.2. Identifies amount subject to Minister’s written waiver. -/
def ministerWrittenRRIFWaiverGateway (law : Applicability)
    (waivedInWriting coveredAmount : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (waivedInWriting ∧ coveredAmount)

/-- I-3, s. 961.21.1. Bars deduction for covered transfers. -/
def rrifTransferNoDeduction (law : Applicability)
    (qualifyingTransferOnBehalfOfIndividual deducted : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingTransferOnBehalfOfIndividual → ¬ deducted)

/-- I-3, s. 961.23. Incorporates federal qualified trust definition. -/
def qualifiedTrustFederalDefinition (law : Applicability)
    (qualifiedUnderFederal259Subsection5 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedUnderFederal259Subsection5)

/-- I-3, s. 961.24. Identifies trust election within specified titles. -/
def qualifiedTrustElectionGateway (law : Applicability)
    (qualifiedTrust electionForCoveredTitle : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedTrust ∧ electionForCoveredTitle)

/-- I-3, s. 961.24.4. Requires notification after qualified trust election. -/
def qualifiedTrustElectionNotice (law : Applicability)
    (electionUnder96124 timelyNotification : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (electionUnder96124 → timelyNotification)

/-- I-3, s. 962. Identifies employer-funded supplementary unemployment arrangement. -/
def supplementaryUnemploymentPlanGateway (law : Applicability)
    (employerPaysToTrust arrangementForStatutoryBenefit : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (employerPaysToTrust ∧ arrangementForStatutoryBenefit)

/-- I-3, s. 963. Tax exemption for covered plan period. -/
def registeredUnemploymentTrustTaxExemption (law : Applicability)
    (governedByRegisteredSupplementaryUnemploymentPlan : Prop)
    (tax : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (governedByRegisteredSupplementaryUnemploymentPlan ∧ tax = 0)

/-- I-3, s. 964. Permits employer deduction for current year or within 30 days after, excluding prior deduction. -/
def supplementaryUnemploymentContributionDeadline (law : Applicability)
    (paidToCoveredTrust alreadyDeductible paidInYear : Prop)
    (daysAfterYearEnd : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (paidToCoveredTrust ∧ ¬ alreadyDeductible ∧ (paidInYear ∨ daysAfterYearEnd ≤ 30))

/-- I-3, s. 965. Identifies received benefit included in beneficiary income. -/
def supplementaryUnemploymentBenefitInclusion (law : Applicability)
    (beneficiary receivedDuringYear coveredBenefit : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (beneficiary ∧ receivedDuringYear ∧ coveredBenefit)

/-- I-3, s. 965.0.1. Incorporates federal defined benefit provision meaning. -/
def definedBenefitFederalReference (law : Applicability)
    (definedBenefitUnderFederalRegulations : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (definedBenefitUnderFederalRegulations)

/-- I-3, s. 965.0.1.1. References plan terms under which registration occurred. -/
def registeredPlanTermsReference (law : Applicability)
    (planTermsOnBasisOfRegistration : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (planTermsOnBasisOfRegistration)

/-- I-3, s. 965.0.2. Identifies post-1990 employer deduction years. -/
def post1990EmployerPensionDeductionGate (law : Applicability)
    (employer : Prop)
    (yearEnd : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (employer ∧ 19901231 < yearEnd)

/-- I-3, s. 965.0.3. Identifies qualifying employee deduction years. -/
def post1990IndividualPensionDeductionGate (law : Applicability)
    (individual : Prop)
    (yearEnd : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (individual ∧ 19901231 < yearEnd)

/-- I-3, s. 965.0.4.1. Applies special treatment to year of death and preceding year. -/
def deathYearPensionIncomeEligibilityPeriod (law : Applicability)
    (deathYear taxYear : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (taxYear = deathYear ∨ taxYear + 1 = deathYear)

/-- I-3, s. 965.0.5. Single member amount satisfying money purchase benefits transferred directly to eligible destination. -/
def pensionTransferFirstGateway (law : Applicability)
    (memberSingleAmount moneyPurchaseEntitlement directEligibleDestination : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (memberSingleAmount ∧ moneyPurchaseEntitlement ∧ directEligibleDestination)

/-- I-3, s. 965.0.6. Single money purchase member amount transferred directly to fund defined benefits under another registered plan. -/
def pensionTransferSecondGateway (law : Applicability)
    (memberSingleAmount moneyPurchaseEntitlement directToRegisteredDefinedBenefitProvision : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (memberSingleAmount ∧ moneyPurchaseEntitlement ∧ directToRegisteredDefinedBenefitProvision)

/-- I-3, s. 965.0.7. Models direct transfer of property associated with defined benefits to another defined benefit provision. -/
def transferorPlanBranch007 (law : Applicability)
    (singleAmount fromDefinedBenefitProperty directlyToOtherDefinedBenefitPlan : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (singleAmount ∧ fromDefinedBenefitProperty ∧ directlyToOtherDefinedBenefitPlan)

/-- I-3, s. 965.0.8. Models non-surplus single amount satisfying a member defined benefit within prescribed maximum. -/
def pensionTransferBranch008 (law : Applicability)
    (singleAmount actuarialSurplus satisfiesMemberDefinedBenefit prescribedMaximumRespected : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (singleAmount ∧ ¬ actuarialSurplus ∧ satisfiesMemberDefinedBenefit ∧ prescribedMaximumRespected)

/-- I-3, s. 965.0.8.1. Transfers defined-benefit actuarial surplus directly to registered money purchase member allocation. -/
def pensionTransferBranch0081 (law : Applicability)
    (definedBenefitActuarialSurplus directlyToRegisteredPlan allocatedUnderMoneyPurchase : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (definedBenefitActuarialSurplus ∧ directlyToRegisteredPlan ∧ allocatedUnderMoneyPurchase)

/-- I-3, s. 965.0.9. Models pension partition transfer by adjudicated or written instrument to spouse or former spouse. -/
def pensionTransferBranch009 (law : Applicability)
    (singleAmount actuarialSurplus spouseOrFormerSpouse entitledByPartitionInstrument : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (singleAmount ∧ ¬ actuarialSurplus ∧ spouseOrFormerSpouse ∧ entitledByPartitionInstrument)

/-- I-3, s. 965.0.10. Models direct transfer of returned pre-1991 defined benefit contributions or reasonable interest. -/
def pensionTransferBranch0010 (law : Applicability)
    (singleAmount memberReturnOfPre1991DefinedBenefitContributionsOrInterest directlyToEligiblePlan : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (singleAmount ∧ memberReturnOfPre1991DefinedBenefitContributionsOrInterest ∧ directlyToEligiblePlan)

/-- I-3, s. 965.0.11. Models non-surplus death entitlement of spouse or former spouse. -/
def pensionTransferBranch0011 (law : Applicability)
    (singleAmount actuarialSurplus entitledBecauseOfMemberDeath spouseOrFormerSpouseAtDeath : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (singleAmount ∧ ¬ actuarialSurplus ∧ entitledBecauseOfMemberDeath ∧ spouseOrFormerSpouseAtDeath)

/-- I-3, s. 965.0.11.1. Models transfer of money purchase surplus to another registered money purchase provision. -/
def pensionTransferBranch00111 (law : Applicability)
    (singleAmount fromMoneyPurchaseSurplus directlyToRegisteredMoneyPurchaseProvision : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (singleAmount ∧ fromMoneyPurchaseSurplus ∧ directlyToRegisteredMoneyPurchaseProvision)

/-- I-3, s. 965.0.12. Models single defined-benefit actuarial surplus transferred directly to registered money purchase provision. -/
def pensionTransferBranch0012 (law : Applicability)
    (singleAmount fromDefinedBenefitActuarialSurplus directlyToRegisteredMoneyPurchaseProvision : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (singleAmount ∧ fromDefinedBenefitActuarialSurplus ∧ directlyToRegisteredMoneyPurchaseProvision)

/-- I-3, s. 965.0.13. Bars inclusion solely by reason of qualifying transfer and deduction for amount. -/
def qualifiedPensionTransferTaxNeutrality (law : Applicability)
    (qualifyingTransfer includedSolelyBecauseOfTransfer deductedInRespectOfTransfer : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingTransfer → (¬ includedSolelyBecauseOfTransfer ∧ ¬ deductedInRespectOfTransfer))

/-- I-3, s. 965.0.14. Identifies individual pension transfer under special amount rule. -/
def pensionExcessTransferGateway (law : Applicability)
    (transferredOnBehalfOfIndividual fromRegisteredPensionPlan qualifiesForExcessRule : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (transferredOnBehalfOfIndividual ∧ fromRegisteredPensionPlan ∧ qualifiesForExcessRule)

/-- I-3, s. 965.0.15. Identifies selected retirement destinations for transfer rule. -/
def registeredPensionTransferDestination (law : Applicability)
    (destinationRegisteredPensionPlan destinationRegisteredRetirementPlan : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (destinationRegisteredPensionPlan ∨ destinationRegisteredRetirementPlan)

/-- I-3, s. 965.0.16. Identifies limit on calendar-year transfer for member. -/
def registeredPensionTransferAnnualLimitGate (law : Applicability)
    (transferOnBehalfOfMember applicableCalendarYear statutoryLimitApplies : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (transferOnBehalfOfMember ∧ applicableCalendarYear ∧ statutoryLimitApplies)

/-- I-3, s. 965.0.16.1. Matches eligible provincial deduction to federal amount. -/
def matchingFederalPensionDeduction (law : Applicability)
    (federalDeduction provincialDeduction : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (provincialDeduction = federalDeduction)

/-- I-3, s. 965.0.17. Identifies plan assets made available for benefits. -/
def pensionPropertyAvailableForBenefitsGate (law : Applicability)
    (heldWithPensionPlan madeAvailableForBenefits : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (heldWithPensionPlan ∧ madeAvailableForBenefits)

/-- I-3, s. 965.0.17.1. Identifies property connected with particular benefit provision. -/
def pensionBenefitProvisionPropertyGateway (law : Applicability)
    (heldWithBenefitProvision madeAvailableForBenefits : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (heldWithBenefitProvision ∧ madeAvailableForBenefits)

/-- I-3, s. 965.0.17.2. Identifies acquisition triggering special annuity rules. -/
def pensionAnnuityAcquisitionGateway (law : Applicability)
    (individualAcquires coveredAnnuity : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individualAcquires ∧ coveredAnnuity)

/-- I-3, s. 965.0.17.3. Identifies covered annuity contract amendment. -/
def pensionAnnuityAmendmentGateway (law : Applicability)
    (amendmentToCoveredAnnuity : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (amendmentToCoveredAnnuity)

/-- I-3, s. 965.0.17.4. Identifies substitution of original annuity under special rule. -/
def originalAnnuitySubstitutionGateway (law : Applicability)
    (originalCoveredAnnuity qualifyingReplacement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (originalCoveredAnnuity ∧ qualifyingReplacement)

/-- I-3, s. 965.0.19. Identifies the Canadian corporation branch of administrator definition. -/
def pooledPlanAdministratorCorporateGateway (law : Applicability)
    (corporation residentCanada responsiblePlanAdministration : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ residentCanada ∧ responsiblePlanAdministration)

/-- I-3, s. 965.0.20. Ordinary pooled registered pension plan trust exemption. -/
def pooledPlanTrustOrdinaryExemption (law : Applicability)
    (trustGovernedByPRPP ordinaryExemption : Prop)
    (tax : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (trustGovernedByPRPP ∧ ordinaryExemption ∧ tax = 0)

/-- I-3, s. 965.0.21. Identifies taxable business branch for PRPP trusts. -/
def pooledPlanBusinessIncomeGateway (law : Applicability)
    (trustGovernedByPRPP carriesBusiness : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (trustGovernedByPRPP ∧ carriesBusiness)

/-- I-3, s. 965.0.22. Identifies capital gains or losses relevant to tax computation. -/
def pooledPlanCapitalComputationGateway (law : Applicability)
    (computesUnder965021 capitalGainOrLossFromDisposition : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (computesUnder965021 ∧ capitalGainOrLossFromDisposition)

/-- I-3, s. 965.0.23. Matches eligible employer deduction to incorporated federal amount. -/
def pooledPlanEmployerDeduction (law : Applicability)
    (deductibleFederalAmount provincialDeduction : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (provincialDeduction = deductibleFederalAmount)

/-- I-3, s. 965.0.24. Identifies retirement savings provisions adapted for PRPP purposes. -/
def pooledPlanRegisteredSavingAdaptationGate (law : Applicability)
    (withinApplicableTitleOrReferencedParagraph notExcludedSection : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (withinApplicableTitleOrReferencedParagraph ∧ notExcludedSection)

/-- I-3, s. 965.0.24.1. Identifies member or employer event relevant to contribution treatment. -/
def pooledMemberOrEmployerEventGateway (law : Applicability)
    (memberOrEmployer qualifyingYearEvent : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (memberOrEmployer ∧ qualifyingYearEvent)

/-- I-3, s. 965.0.25. Identifies member death-year deduction case. -/
def pooledMemberDeathYearDeductionGate (law : Applicability)
    (memberDied deductionForDeathYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (memberDied ∧ deductionForDeathYear)

/-- I-3, s. 965.0.26. Identifies statutory written Minister waiver of covered amount. -/
def pooledPlanMinisterialWaiver (law : Applicability)
    (ministerWaivedInWriting coveredAmount : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ministerWaivedInWriting ∧ coveredAmount)

/-- I-3, s. 965.0.27. Identifies PRPP interest for excluded right classification. -/
def pooledAccountExcludedRightGateway (law : Applicability)
    (purposeUnderListedRules qualifyingPRPPInterest : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (purposeUnderListedRules ∧ qualifyingPRPPInterest)

/-- I-3, s. 965.0.28. Aggregates classified PRPP amounts included by member. -/
def pooledMemberIncomeSum (law : Applicability)
    (member : Prop)
    (coveredAmounts : List Rat)
    (income : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (member ∧ income = coveredAmounts.foldl (· + ·) 0)

/-- I-3, s. 965.0.29. Aggregates included PRPP employer amounts. -/
def pooledEmployerIncomeSum (law : Applicability)
    (employerOfMember : Prop)
    (coveredAmounts : List Rat)
    (income : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (employerOfMember ∧ income = coveredAmounts.foldl (· + ·) 0)

/-- I-3, s. 965.0.30. Computes pre-death distribution absent successor member. -/
def pooledDeathDistributionWithoutSuccessor (law : Applicability)
    (memberDied successorExists : Prop)
    (preDeathMarketValue section965032Distributions deemed : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (memberDied ∧ ¬ successorExists ∧ deemed = preDeathMarketValue - section965032Distributions)

/-- I-3, s. 965.0.31. Identifies death branch with successor member. -/
def pooledDeathWithSuccessorGateway (law : Applicability)
    (memberDied successorExists : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (memberDied ∧ successorExists)

/-- I-3, s. 965.0.32. Identifies qualifying death distribution. -/
def pooledDeathDistributionGateway (law : Applicability)
    (becauseOfMemberDeath distributedInTaxYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (becauseOfMemberDeath ∧ distributedInTaxYear)

/-- I-3, s. 965.0.33. Identifies distribution to legal representative for designation. -/
def pooledDeathLegalRepresentativeGateway (law : Applicability)
    (deceasedMemberAccount distributedToLegalRepresentative : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deceasedMemberAccount ∧ distributedToLegalRepresentative)

/-- I-3, s. 965.0.34. Identifies non-survivor income inclusion for PRPP receipt. -/
def pooledNonSurvivorInclusionGateway (law : Applicability)
    (notQualifyingSurvivor receivedCoveredAmount : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (notQualifyingSurvivor ∧ receivedCoveredAmount)

/-- I-3, s. 965.0.35. Identifies qualifying PRPP transfer. -/
def permittedPooledTransferGateway (law : Applicability)
    (transferFromMemberPRPP meetsStatutoryConditions : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (transferFromMemberPRPP ∧ meetsStatutoryConditions)

/-- I-3, s. 965.0.36. Identifies qualifying transfer on individual’s behalf. -/
def pooledTransferTreatmentGateway (law : Applicability)
    (transferUnder965035 onBehalfOfIndividual : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (transferUnder965035 ∧ onBehalfOfIndividual)

/-- I-3, s. 965.0.37. Identifies recipient income rule on acquisition of qualifying annuity. -/
def pooledTransferToAnnuityGateway (law : Applicability)
    (transferUnder965035 acquiredQualifyingAnnuity : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (transferUnder965035 ∧ acquiredQualifyingAnnuity)

/-- I-3, s. 965.0.38. Identifies contract meeting definition of advanced life deferred annuity. -/
def advancedLifeDeferredAnnuityGateway (law : Applicability)
    (annuityContract satisfiesStatutoryTerms : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (annuityContract ∧ satisfiesStatutoryTerms)

/-- I-3, s. 965.0.39. Aggregates classified advanced annuity income. -/
def advancedAnnuityIncomeAggregate (law : Applicability)
    (amountsReceivedOrDeemed : List Rat)
    (income : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (income = amountsReceivedOrDeemed.foldl (· + ·) 0)

/-- I-3, s. 965.0.40. Identifies death-related annuity receipt triggering inclusion. -/
def advancedAnnuityDeathReceiptGateway (law : Applicability)
    (deathCausedPayment taxpayerReceivedInYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deathCausedPayment ∧ taxpayerReceivedInYear)

/-- I-3, s. 965.0.41. Identifies statutory refund class for treatment. -/
def advancedAnnuityRefundGateway (law : Applicability)
    (refundUnderDefinitionParagraphG : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (refundUnderDefinitionParagraphG)

/-- I-3, s. 965.0.42. Identifies specific paragraph g(ii) refund subclass. -/
def advancedAnnuitySpecialRefundGateway (law : Applicability)
    (refundUnderDefinitionParagraphGii : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (refundUnderDefinitionParagraphGii)

/-- I-3, s. 965.0.43. Models five requirements for deemed receipt by beneficiary. -/
def advancedAnnuityBeneficiaryDesignation (law : Applicability)
    (definitionParagraphF paymentToRepresentative eligibleBeneficiary amountSatisfiesSuccessionRights jointlyDesignatedInPrescribedForm : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (definitionParagraphF ∧ paymentToRepresentative ∧ eligibleBeneficiary ∧ amountSatisfiesSuccessionRights ∧ jointlyDesignatedInPrescribedForm)

/-- I-3, s. 965.0.44. Identifies amendment that causes loss of qualifying contract status. -/
def advancedAnnuityContractAmendmentGate (law : Applicability)
    (contractAmended noLongerSatisfiesDefinition : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (contractAmended ∧ noLongerSatisfiesDefinition)

end QuebecLaw.TaxationAct.Provisions4531To4740
