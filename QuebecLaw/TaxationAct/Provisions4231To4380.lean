import Std.Internal.Rat

namespace QuebecLaw.TaxationAct.Provisions4231To4380

open Std.Internal

/-- The caller verifies the edition and any governing transitional rules for the facts. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

private def smaller (a b : Rat) : Rat := if a < b then a else b

/-- I-3, s. 851.22.22.9. Triggers tax adjustments when insurer status ceases. -/
def insurerCessationGateway (law : Applicability)
    (ceasedBeingInsurer : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ceasedBeingInsurer)

/-- I-3, s. 851.22.22.10. Identifies cessation other than listed reorganizations. -/
def taxpayerCessationOutsideReorganization (law : Applicability)
    (ceasedExistence eligibleAmalgamation eligibleWindingUp : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ceasedExistence ∧ ¬ eligibleAmalgamation ∧ ¬ eligibleWindingUp)

/-- I-3, s. 851.22.22.11. Identifies transition property conditions for annual treatment. -/
def transitionPropertyYearGateway (law : Applicability)
    (holdsTransitionProperty satisfiesAnnualConditions : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (holdsTransitionProperty ∧ satisfiesAnnualConditions)

/-- I-3, s. 851.22.23. Identifies post-February 22, 1994 status change. -/
def post1994FinancialStatusChange (law : Applicability)
    (beganOrCeasedFinancialInstitution : Prop)
    (date : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (beganOrCeasedFinancialInstitution ∧ 19940222 < date)

/-- I-3, s. 851.22.23.1. Identifies nonresident institution under first property transition rule. -/
def nonResidentInstitutionPropertyGateway (law : Applicability)
    (financialInstitution nonresident lifeInsuranceCorporation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (financialInstitution ∧ nonresident ∧ ¬ lifeInsuranceCorporation)

/-- I-3, s. 851.22.23.2. Identifies nonresident institution under second property transition rule. -/
def nonResidentInstitutionAlternatePropertyGateway (law : Applicability)
    (financialInstitution nonresident lifeInsuranceCorporation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (financialInstitution ∧ nonresident ∧ ¬ lifeInsuranceCorporation)

/-- I-3, s. 851.22.23.3. Requires modified mark-to-market definition for section 851.22.23.1. -/
def adaptedMarkToMarketDefinition (law : Applicability)
    (section85122231Applies usedAdaptedDefinition : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (section85122231Applies → usedAdaptedDefinition)

/-- I-3, s. 851.22.23.4. Identifies entry of property into mark-to-market treatment. -/
def markToMarketEntryGateway (law : Applicability)
    (financialInstitutionForYear propertyBecameMarkToMarket : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (financialInstitutionForYear ∧ propertyBecameMarkToMarket)

/-- I-3, s. 851.22.23.5. Identifies the related mark-to-market transition branch. -/
def markToMarketSpecialEntryGateway (law : Applicability)
    (financialInstitutionForYear propertyBecameMarkToMarket specialBranch : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (financialInstitutionForYear ∧ propertyBecameMarkToMarket ∧ specialBranch)

/-- I-3, s. 851.22.23.6. Identifies institution's share held at year end for special rule. -/
def yearEndFinancialInstitutionShareGateway (law : Applicability)
    (financialInstitutionForYear heldShareAtYearEnd : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (financialInstitutionForYear ∧ heldShareAtYearEnd)

/-- I-3, s. 851.22.24. Excludes covered deemed acquisitions and dispositions from acquisition-time determination. -/
def ignoreCoveredShareDeemedTransfer (law : Applicability)
    (determinesShareAcquisitionTime coveredDeemedTransfer ignored : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((determinesShareAcquisitionTime ∧ coveredDeemedTransfer) → ignored)

/-- I-3, s. 851.22.25. Excludes specified debt from institutional inventory. -/
def financialInventoryDebtExclusion (law : Applicability)
    (financialInstitutionForYear specifiedDebtObligation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (financialInstitutionForYear ∧ specifiedDebtObligation)

/-- I-3, s. 851.22.26. Identifies historical debt holdings at statutory date. -/
def historicInstitutionDebtHolding (law : Applicability)
    (financialInstitutionForYearIncludesCutoff heldSpecifiedDebtFebruary231994 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (financialInstitutionForYearIncludesCutoff ∧ heldSpecifiedDebtFebruary231994)

/-- I-3, s. 851.22.27. Identifies historical corporate debt outside mark-to-market. -/
def historicCorporateNonMarkDebt (law : Applicability)
    (corporateFinancialInstitution heldSpecifiedDebtFebruary231994 markToMarketForYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporateFinancialInstitution ∧ heldSpecifiedDebtFebruary231994 ∧ ¬ markToMarketForYear)

/-- I-3, s. 851.22.28. Identifies post-October 30 institutional disposition within exception analysis. -/
def historicalDispositionExceptionGate (law : Applicability)
    (financialInstitutionAtDisposition : Prop)
    (date : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (financialInstitutionAtDisposition ∧ 19941030 < date)

/-- I-3, s. 851.22.29. Identifies transition election for first year ending after February 22, 1994. -/
def historicalInstitutionElectionGate (law : Applicability)
    (financialInstitutionInFirstRelevantYear notifiedMinisterInWriting : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (financialInstitutionInFirstRelevantYear ∧ notifiedMinisterInWriting)

/-- I-3, s. 851.22.30. Identifies designation triggering second-paragraph treatment. -/
def historicalSecondParagraphDesignation (law : Applicability)
    (electionUnder8512229 propertyDesignatedUnderSecondParagraphD : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (electionUnder8512229 ∧ propertyDesignatedUnderSecondParagraphD)

/-- I-3, s. 851.22.31. Identifies designation triggering third-paragraph treatment. -/
def historicalThirdParagraphDesignation (law : Applicability)
    (electionUnder8512229 propertyDesignatedUnderThirdParagraphD : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (electionUnder8512229 ∧ propertyDesignatedUnderThirdParagraphD)

/-- I-3, s. 851.22.32. Identifies Canadian affiliate class of an entrant bank. -/
def canadianAffiliateThreshold (law : Applicability)
    (canadianCorporation immediatelyPriorCoveredRelationship : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (canadianCorporation ∧ immediatelyPriorCoveredRelationship)

/-- I-3, s. 851.22.33. Identifies bank formed through qualifying foreign merger. -/
def qualifyingForeignMergerBankGate (law : Applicability)
    (entrantBank formedByQualifyingForeignMerger : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (entrantBank ∧ formedByQualifyingForeignMerger)

/-- I-3, s. 851.22.34. Identifies transfer and immediate use for possible election. -/
def entrantBankPropertyTransferGate (law : Applicability)
    (affiliateTransfersToEntrantBank bankUsesImmediatelyAfter : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (affiliateTransfersToEntrantBank ∧ bankUsesImmediatelyAfter)

/-- I-3, s. 851.22.35. Identifies transferred property under valid election. -/
def entrantBankValidJointElection (law : Applicability)
    (validElectionUnder8512234 coveredPropertyTransfer : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (validElectionUnder8512234 ∧ coveredPropertyTransfer)

/-- I-3, s. 851.22.36. Identifies specified debt transferred to bank by electing affiliate. -/
def entrantBankSpecifiedDebtElection (law : Applicability)
    (canadianAffiliateTransfersSpecifiedDebt jointElection : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (canadianAffiliateTransfersSpecifiedDebt ∧ jointElection)

/-- I-3, s. 851.22.37. Identifies relevant federal transition period. -/
def entrantBankFederalPeriodGate (law : Applicability)
    (withinFederal1427Subsection11c : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (withinFederal1427Subsection11c)

/-- I-3, s. 851.22.38. Identifies property event subject to second paragraph. -/
def entrantBankDesignatedPropertyGateway (law : Applicability)
    (affiliateTransfersToBank classifiedProperty : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (affiliateTransfersToBank ∧ classifiedProperty)

/-- I-3, s. 851.22.39. Identifies covered event within federal transition window. -/
def entrantBankAlternateFederalPeriodGate (law : Applicability)
    (withinFederal1427Subsection11c qualifyingEvent : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (withinFederal1427Subsection11c ∧ qualifyingEvent)

/-- I-3, s. 851.22.40. Identifies affiliate dividend to entrant bank. -/
def entrantBankDividendGateway (law : Applicability)
    (affiliatePaysOrDeemedPaysDividend toEntrantBank : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (affiliatePaysOrDeemedPaysDividend ∧ toEntrantBank)

/-- I-3, s. 851.22.41. Identifies purpose of special entrant bank election. -/
def entrantBankTaxableIncomeSpecialPurpose (law : Applicability)
    (entrantBank computesTaxableIncomeUnderTitleVII : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (entrantBank ∧ computesTaxableIncomeUnderTitleVII)

/-- I-3, s. 851.22.42. Identifies either election triggering associated rules. -/
def entrantBankElectionConsequencesGate (law : Applicability)
    (jointElectionUnder8512234 jointElectionUnder8512241 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (jointElectionUnder8512234 ∨ jointElectionUnder8512241)

/-- I-3, s. 851.22.43. Identifies parties and incorporated eligibility conditions. -/
def entrantBankSpecialElectionGateway (law : Applicability)
    (affiliateAndBank meetCrossReferencedConditionsAAndB : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (affiliateAndBank ∧ meetCrossReferencedConditionsAAndB)

/-- I-3, s. 851.22.44. Identifies elections subject to this chapter-wide rule. -/
def entrantBankElectionPrescribedTreatment (law : Applicability)
    (electionUnderEnumeratedProvision : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (electionUnderEnumeratedProvision)

/-- I-3, s. 851.23. Defines adult by marriage or age eighteen. -/
def congregationAdultDefinition (law : Applicability)
    (married : Prop)
    (age : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (married ∨ 18 ≤ age)

/-- I-3, s. 851.24. Identifies businesses subject to sections 851.25–27. -/
def congregationBusinessScope (law : Applicability)
    (congregationOrBusinessAgency carriesOnCoveredBusiness : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (congregationOrBusinessAgency ∧ carriesOnCoveredBusiness)

/-- I-3, s. 851.25. Deems trust created at later of December 31, 1976 and congregation formation. -/
def congregationTrustCreationDate (law : Applicability)
    (congregationCreationDay deemedTrustCreationDay : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (deemedTrustCreationDay = max 19761231 congregationCreationDay)

/-- I-3, s. 851.26. Deems congregation acting as trust agent for businesses or other activities. -/
def congregationActsAsTrustAgent (law : Applicability)
    (congregationBusinessOrActivity actsAsTrustAgent : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (congregationBusinessOrActivity → actsAsTrustAgent)

/-- I-3, s. 851.27. Bars deduction for member compensation or benefits. -/
def trustDeductionBarForMemberPay (law : Applicability)
    (salaryWagesOrBenefit providedToCongregationMember deducted : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((salaryWagesOrBenefit ∧ providedToCongregationMember) → ¬ deducted)

/-- I-3, s. 851.28. Identifies election triggering sections 851.30 and 851.31. -/
def congregationFederalElectionGateway (law : Applicability)
    (trustUnder85125 validApplicableElection : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (trustUnder85125 ∧ validApplicableElection)

/-- I-3, s. 851.29. Identifies when election does not bind Minister. -/
def congregationElectionNonbindingGate (law : Applicability)
    (electionUnder85128 nonbindingStatutoryCondition : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (electionUnder85128 ∧ nonbindingStatutoryCondition)

/-- I-3, s. 851.30. Identifies allocation relevant to trust and beneficiary rules. -/
def congregationTrustIncomeAllocationGate (law : Applicability)
    (congregationTrust allocationUnderReferencedTrustRules : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (congregationTrust ∧ allocationUnderReferencedTrustRules)

/-- I-3, s. 851.31. Identifies trust year subject to elected treatment. -/
def congregationTaxYearElectionGateway (law : Applicability)
    (trustUnder85125 electedUnder85128 inRelevantTaxYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (trustUnder85125 ∧ electedUnder85128 ∧ inRelevantTaxYear)

/-- I-3, s. 851.33. Identifies gift subject to congregation's special eligible amount. -/
def congregationGiftSpecialAmountGateway (law : Applicability)
    (trustUnder85125 giftInTaxYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (trustUnder85125 ∧ giftInTaxYear)

/-- I-3, s. 851.33.1. Models association membership branch for individual athlete. -/
def amateurAthleteDefinitionBranch (law : Applicability)
    (individual notTrust memberRegisteredCanadianAmateurAthleticAssociation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individual ∧ notTrust ∧ memberRegisteredCanadianAmateurAthleticAssociation)

/-- I-3, s. 851.34. Identifies organization class in athlete trust formation rule. -/
def nationalSportOrganizationGateway (law : Applicability)
    (nationalSportOrganization registeredCanadianAmateurAthleticAssociation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (nationalSportOrganization ∧ registeredCanadianAmateurAthleticAssociation)

/-- I-3, s. 851.35. Aggregates qualifying distributions included by beneficiary. -/
def amateurAthleteTrustDistributionSum (law : Applicability)
    (distributedAmounts : List Rat)
    (included : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (included = distributedAmounts.foldl (· + ·) 0)

/-- I-3, s. 851.36. Identifies non-competition branch for deemed distribution. -/
def athleteNonCompetitionDistributionGateway (law : Applicability)
    (trustHoldsForBeneficiary noQualifiedInternationalCompetition : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (trustHoldsForBeneficiary ∧ noQualifiedInternationalCompetition)

/-- I-3, s. 851.37. Triggers deemed distribution immediately before beneficiary death. -/
def athleteDeathDeemedDistribution (law : Applicability)
    (trustHoldsForBeneficiary beneficiaryDied : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (trustHoldsForBeneficiary ∧ beneficiaryDied)

/-- I-3, s. 851.38. Defines expenditure using expense and property cost classes. -/
def expenditureDefinition (law : Applicability)
    (outlayOrExpense propertyCostOrCapitalCost : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (outlayOrExpense ∨ propertyCostOrCapitalCost)

/-- I-3, s. 851.39. Identifies expenditures subject to at-risk adjustment. -/
def atRiskAdjustmentGateway (law : Applicability)
    (taxpayerExpenditure excludedPartnershipCost : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (taxpayerExpenditure ∧ ¬ excludedPartnershipCost)

/-- I-3, s. 851.40. Identifies protective benefit inputs to section 851.39. -/
def atRiskBenefitAgreementGate (law : Applicability)
    (amountOrBenefitEntitled suppliedByAgreementOrArrangement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (amountOrBenefitEntitled ∧ suppliedByAgreementOrArrangement)

/-- I-3, s. 851.41. Identifies tax shelter expenditure subject to statutory reduction. -/
def taxShelterExpenditureAdjustmentGate (law : Applicability)
    (taxpayerExpenditure taxShelterInvestment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (taxpayerExpenditure ∧ taxShelterInvestment)

/-- I-3, s. 851.41.1. Aggregates classified limited-recourse gift debt. -/
def giftLimitedRecourseSum (law : Applicability)
    (limitedRecourseAmounts : List Rat)
    (aggregate : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (aggregate = limitedRecourseAmounts.foldl (· + ·) 0)

/-- I-3, s. 851.42. Deems unpaid debt principal limited recourse outside exception. -/
def unpaidPrincipalDeemedLimitedRecourse (law : Applicability)
    (unpaidPrincipal statutoryException : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (unpaidPrincipal ∧ ¬ statutoryException)

/-- I-3, s. 851.43. Identifies partnership debt subject to limited-recourse treatment. -/
def partnershipUnpaidPrincipalGateway (law : Applicability)
    (partnership unpaidPrincipal relevantPartnershipConnection : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (partnership ∧ unpaidPrincipal ∧ relevantPartnershipConnection)

/-- I-3, s. 851.44. Identifies repayment relevant to restored expenditure treatment. -/
def repaidTaxShelterPrincipalGateway (law : Applicability)
    (principalRepaid coveredDebt : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (principalRepaid ∧ coveredDebt)

/-- I-3, s. 851.45. Identifies repayment relevant to gift treatment. -/
def repaidGiftPrincipalGateway (law : Applicability)
    (principalRepaid coveredGiftDebt : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (principalRepaid ∧ coveredGiftDebt)

/-- I-3, s. 851.46. Sixty-day repayment exception with financing and series exclusions. -/
def promptPrincipalRepaymentException (law : Applicability)
    (solelyDeemedUnder42Or43 paidWithLimitedRecourse extendedSeries : Prop)
    (days : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (solelyDeemedUnder42Or43 ∧ days ≤ 60 ∧ ¬ paidWithLimitedRecourse ∧ ¬ extendedSeries)

/-- I-3, s. 851.47. Identifies denied ten-year repayment arrangement under statutory condition. -/
def tenYearArrangementDeemingGate (law : Applicability)
    (appliesFor85142ParagraphA statutoryDebtArrangementCondition : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (appliesFor85142ParagraphA ∧ statutoryDebtArrangementCondition)

/-- I-3, s. 851.48. Identifies unpaid debt deemed limited recourse in specified expenditure or gift case. -/
def expenditureGiftDebtGateway (law : Applicability)
    (unpaidPrincipal relatedToExpenditureOrGift statutoryRecourseCondition : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (unpaidPrincipal ∧ relatedToExpenditureOrGift ∧ statutoryRecourseCondition)

/-- I-3, s. 851.49. Identifies determination that triggers non-arm’s-length treatment. -/
def taxShelterNonArmLengthDeemingGate (law : Applicability)
    (reasonableStatutoryRelationshipFinding : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (reasonableStatutoryRelationshipFinding)

/-- I-3, s. 851.50. Identifies ministerial redetermination despite ordinary timing rule. -/
def taxShelterRedeterminationAuthority (law : Applicability)
    (neededToGiveEffectToTitle ministerRedetermined : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (neededToGiveEffectToTitle ∧ ministerRedetermined)

/-- I-3, s. 851.51. Identifies the statutory Laurentian Pilotage Authority. -/
def pilotageAuthorityDefinition (law : Applicability)
    (establishedUnderPilotage3Subsection1 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (establishedUnderPilotage3Subsection1)

/-- I-3, s. 851.52. Deems CPBSL payment an employer contribution for title purposes. -/
def cpbslEmployerContributionDeeming (law : Applicability)
    (cpbslPaidFund deemedEmployerContribution : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (cpbslPaidFund → deemedEmployerContribution)

/-- I-3, s. 851.53. Models CPHQ sole-purpose deeming for section 998. -/
def cphqSolePurposeDeeming (law : Applicability)
    (cphqForSection998c1 deemedIncorporatedSolelyToAdministerRegisteredPlan : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (cphqForSection998c1 → deemedIncorporatedSolelyToAdministerRegisteredPlan)

/-- I-3, s. 851.54. Identifies CPBSL payments while plan registered. -/
def cpbslRegisteredPlanFundsGateway (law : Applicability)
    (cpbslPaymentIntoFund yearPlanRegistered : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (cpbslPaymentIntoFund ∧ yearPlanRegistered)

/-- I-3, s. 851.55. Identifies non-bankrupt contingent amount class. -/
def contingentAmountClassGateway (law : Applicability)
    (taxpayerNotBankrupt meetsContingentAmountConditions : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (taxpayerNotBankrupt ∧ meetsContingentAmountConditions)

/-- I-3, s. 851.56. Lists computations subject to contingent amount chapter. -/
def contingencyComputationalScope (law : Applicability)
    (income taxableIncome taxPayable deemedPaid : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (income ∨ taxableIncome ∨ taxPayable ∨ deemedPaid)

/-- I-3, s. 851.57. Identifies expenditure portion removed by deeming. -/
def excludedExpenditurePortionGate (law : Applicability)
    (otherwiseExpenditure excludedUnderContingencyRule : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (otherwiseExpenditure ∧ excludedUnderContingencyRule)

/-- I-3, s. 851.58. Identifies own-share issuance relevant to expenditure adjustment. -/
def corporateIssuedShareExpenseGate (law : Applicability)
    (corporation issuedCapitalStock amountWouldBeExpenditure : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ issuedCapitalStock ∧ amountWouldBeExpenditure)

/-- I-3, s. 851.59. Identifies issued interest of non-corporate taxpayer in expense adjustment. -/
def nonCorporateIssuedInterestExpenseGate (law : Applicability)
    (notCorporation issuedInterest amountWouldBeExpenditure : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (notCorporation ∧ issuedInterest ∧ amountWouldBeExpenditure)

/-- I-3, s. 851.60. Uses lesser of unadjusted expense and expense net of classified contingency excess. -/
def contingentExpenseLimit (law : Applicability)
    (otherwiseAmount contingentExcess expenditure : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (expenditure = smaller otherwiseAmount (otherwiseAmount - contingentExcess))

/-- I-3, s. 851.61. Identifies later payment of contingency that reduced expense. -/
def paidContingentAmountGateway (law : Applicability)
    (paidContingency expenseReducedUnder85160 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (paidContingency ∧ expenseReducedUnder85160)

/-- I-3, s. 851.62. Identifies a later contingent amount adjustment after expenditure. -/
def laterContingencyEventGateway (law : Applicability)
    (laterTaxYear taxpayerOrRelevantOtherParty statutoryContingencyEvent : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (laterTaxYear ∧ taxpayerOrRelevantOtherParty ∧ statutoryContingencyEvent)

/-- I-3, s. 851.63. Identifies taxpayer or related person’s reduction right. -/
def nonArmLengthReductionRight (law : Applicability)
    (taxpayerOrRelatedParty rightToReduceExpense : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (taxpayerOrRelatedParty ∧ rightToReduceExpense)

/-- I-3, s. 851.64. Identifies exceptional assessment authority. -/
def contingencyAssessmentAuthority (law : Applicability)
    (necessaryToGiveEffectToChapter ministerAssessment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (necessaryToGiveEffectToChapter ∧ ministerAssessment)

/-- I-3, s. 852. Identifies beneficiary and time for exempt gain balance. -/
def profitSharingUnusedExemptGainBalanceGate (law : Applicability)
    (profitSharingBeneficiary qualifyingTrust relevantTaxTime : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (profitSharingBeneficiary ∧ qualifyingTrust ∧ relevantTaxTime)

/-- I-3, s. 853. Identifies express arrangement terms needed under section 852. -/
def profitBasedEmployerPaymentTerms (law : Applicability)
    (arrangementSpecificallyRequiresProfitBasedPayment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (arrangementSpecificallyRequiresProfitBasedPayment)

/-- I-3, s. 854. Identifies federally accepted plan within Québec treatment. -/
def federalProfitSharingPlanRecognition (law : Applicability)
    (acceptedForFederalActByMinister : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (acceptedForFederalActByMinister)

/-- I-3, s. 855. Exempts trust governed by profit sharing plan throughout year. -/
def profitSharingTrustTaxExemption (law : Applicability)
    (governedByProfitSharingPlanThroughoutYear : Prop)
    (tax : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (governedByProfitSharingPlanThroughoutYear ∧ tax = 0)

/-- I-3, s. 856. Ordinary deduction for current-year or timely payment not previously deductible. -/
def employerProfitSharingDeductionWindow (law : Applicability)
    (paidUnderPlan previouslyDeductible qualifiesSameYear : Prop)
    (daysAfterYearEnd : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (paidUnderPlan ∧ ¬ previouslyDeductible ∧ (qualifiesSameYear ∨ daysAfterYearEnd ≤ 120))

/-- I-3, s. 857. Identifies receipt generally included in beneficiary income. -/
def profitSharingReceiptInclusion (law : Applicability)
    (receivedFromTrusteeUnderPlan statutoryException : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (receivedFromTrusteeUnderPlan ∧ ¬ statutoryException)

/-- I-3, s. 858. Identifies noncash property received by beneficiary. -/
def profitSharingNoncashDistributionGate (law : Applicability)
    (beneficiary receivesFromPlan distributionIsNoncashProperty : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (beneficiary ∧ receivesFromPlan ∧ distributionIsNoncashProperty)

/-- I-3, s. 859. Identifies allocated amount within inclusion rule. -/
def profitSharingEmployeeAllocationGate (law : Applicability)
    (employeeBeneficiary allocationUnderPlan : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (employeeBeneficiary ∧ allocationUnderPlan)

/-- I-3, s. 860. Recognizes allocated gain or loss under deemed beneficiary treatment. -/
def allocatedCapitalGainOrLoss (law : Applicability)
    (trustDispositionProducesCapitalGainOrLoss allocatedToBeneficiary : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (trustDispositionProducesCapitalGainOrLoss ∧ allocatedToBeneficiary)

/-- I-3, s. 861. Identifies special treatment despite application-act rule. -/
def historicProfitSharingTrustElectionGate (law : Applicability)
    (trusteeUnderProfitSharingPlan qualifyingTransitionalDisposition : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (trusteeUnderProfitSharingPlan ∧ qualifyingTransitionalDisposition)

/-- I-3, s. 862. Defines election timing for taxation years ending after 1973. -/
def post1973ProfitSharingElection (law : Applicability)
    (prescribedElectionByTrustee : Prop)
    (taxYearEndYear : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (prescribedElectionByTrustee ∧ 1973 < taxYearEndYear)

/-- I-3, s. 863. Identifies trust's included qualifying Canadian taxable dividend. -/
def profitSharingDividendInclusionGate (law : Applicability)
    (trustGovernedByProfitSharingPlan includedTaxableCanadianCorporateDividend : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (trustGovernedByProfitSharingPlan ∧ includedTaxableCanadianCorporateDividend)

/-- I-3, s. 864. Identifies cessation without subsequent return to plan in statutory period. -/
def profitSharingBeneficiaryCessation (law : Applicability)
    (ceasedInTaxYear subsequentlyBecameBeneficiary : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ceasedInTaxYear ∧ ¬ subsequentlyBecameBeneficiary)

/-- I-3, s. 865. Identifies trust income designation after December 19, 2006. -/
def designatedForeignIncomeDate (law : Applicability)
    (trustUnderProfitSharingPlan designatedForYear : Prop)
    (designationDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (trustUnderProfitSharingPlan ∧ designatedForYear ∧ 20061219 < designationDate)

/-- I-3, s. 866. Models income portion excluded from deemed employee income. -/
def foreignIncomeResidualPortion (law : Applicability)
    (classifiedIncome deemedEmployeeIncome residual : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (residual = classifiedIncome - deemedEmployeeIncome)

/-- I-3, s. 867. Identifies beneficiary and deemed non-business income tax. -/
def profitSharingForeignTaxAttributionGate (law : Applicability)
    (employeeBeneficiary underProfitSharingPlan qualifyingNonBusinessTax : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (employeeBeneficiary ∧ underProfitSharingPlan ∧ qualifyingNonBusinessTax)

/-- I-3, s. 868. Models tax proportion using deemed income ratio. -/
def employeeForeignTaxProportion (law : Applicability)
    (baseTax deemedIncome totalIncome payable : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (0 < totalIncome ∧ payable = baseTax * deemedIncome / totalIncome)

/-- I-3, s. 869.1. Defines actuary by fellowship. -/
def actuaryDefinition (law : Applicability)
    (fellowCanadianInstituteOfActuaries : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (fellowCanadianInstituteOfActuaries)

/-- I-3, s. 869.2. Identifies employment and constitutive requirements. -/
def employeeLifeHealthTrustFormationGate (law : Applicability)
    (trustForEmployees participatingEmployer compliantTrustTerms : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (trustForEmployees ∧ participatingEmployer ∧ compliantTrustTerms)

/-- I-3, s. 869.3. Bars deduction where payment would be nondeductible if paid directly. -/
def ineligibleBenefitDeductionBar (law : Applicability)
    (employeeLifeAndHealthTrust providedBenefitNotDeductibleIfPaidDirectly deductibleUnder657a : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((employeeLifeAndHealthTrust ∧ providedBenefitNotDeductibleIfPaidDirectly) → ¬ deductibleUnder657a)

/-- I-3, s. 869.4. Identifies eligible contribution portion and employer. -/
def employerContributionDeductionGate (law : Applicability)
    (employer contributedToCoveredTrust eligiblePortion : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (employer ∧ contributedToCoveredTrust ∧ eligiblePortion)

/-- I-3, s. 869.5. Identifies report relevant to employer contributions. -/
def actuarialFundingReportGate (law : Applicability)
    (actuarialReport employerFundingObligation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (actuarialReport ∧ employerFundingObligation)

/-- I-3, s. 869.6. Identifies required payment under special deduction. -/
def mandatoryContributionEmployerDeductionGate (law : Applicability)
    (employer requiredToPay coveredTrustAmount : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (employer ∧ requiredToPay ∧ coveredTrustAmount)

/-- I-3, s. 869.7. Caps deduction at contributions less preceding deductions. -/
def employeeTrustEmployerDeductionLimit (law : Applicability)
    (aggregateContributions priorDeductions currentDeduction : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (currentDeduction ≤ aggregateContributions - priorDeductions)

/-- I-3, s. 869.8. Identifies funding debt instrument subject to special treatment. -/
def employeeTrustDebentureGateway (law : Applicability)
    (employer promissoryNoteOrEvidence toEmployeeLifeHealthTrust : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (employer ∧ promissoryNoteOrEvidence ∧ toEmployeeLifeHealthTrust)

/-- I-3, s. 869.9. Identifies relevant trust status for deduction. -/
def earlierTrustStatusDeductionGate (law : Applicability)
    (trustQualifiedAtStatutoryTime amountUnder8694 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (trustQualifiedAtStatutoryTime ∧ amountUnder8694)

/-- I-3, s. 869.10. Identifies employee contributions under special tax references. -/
def employeeTrustContributionCreditGateway (law : Applicability)
    (employeeContribution employeeLifeAndHealthTrust : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (employeeContribution ∧ employeeLifeAndHealthTrust)

/-- I-3, s. 869.11. Identifies payments potentially included under trust distribution rule. -/
def formerOrCurrentTrustDistributionGate (law : Applicability)
    (currentOrFormerEmployeeLifeHealthTrust paidDistribution : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (currentOrFormerEmployeeLifeHealthTrust ∧ paidDistribution)

/-- I-3, s. 869.12. Models separate trust deeming for multiple employer funding. -/
def multiEmployerTrustSeparateness (law : Applicability)
    (contributionsFromMultipleEmployers deemedSeparateForCoveredPurpose : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (contributionsFromMultipleEmployers → deemedSeparateForCoveredPurpose)

/-- I-3, s. 869.13. Restricts trust non-capital loss deductions to cited exceptions. -/
def employeeTrustNonCapitalLossRestriction (law : Applicability)
    (employeeLifeHealthTrust nonCapitalLoss exceptionUnder727Or7271 deducted : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((employeeLifeHealthTrust ∧ nonCapitalLoss ∧ ¬ exceptionUnder727Or7271) → ¬ deducted)

/-- I-3, s. 869.14. Triggers section 869.15 on valid federal election. -/
def federalEmployeeTrustElection (law : Applicability)
    (validElectionUnderFederal1441Subsection14d : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (validElectionUnderFederal1441Subsection14d)

/-- I-3, s. 869.15. Identifies trust subject to elected transitional deeming. -/
def electedTrustDeemingGate (law : Applicability)
    (section86914ConditionSatisfied : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (section86914ConditionSatisfied)

/-- I-3, s. 869.16. Identifies transfer into employee trust. -/
def employeeTrustPropertyTransferGate (law : Applicability)
    (transferorTrust propertyTransferred employeeLifeHealthTrustReceives : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (transferorTrust ∧ propertyTransferred ∧ employeeLifeHealthTrustReceives)

/-- I-3, s. 869.17. Qualifying property transfer not treated as contribution. -/
def qualifyingTransferNotContribution (law : Applicability)
    (section86916Applies treatedAsContribution : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (section86916Applies → ¬ treatedAsContribution)

/-- I-3, s. 869.18. Requires prescribed notice by first filing due date after 2021. -/
def employeeTrustNotificationCutoff (law : Applicability)
    (coveredTrust filedPrescribedNotice : Prop)
    (noticeDay firstFilingDueDateAfter2021 : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredTrust ∧ filedPrescribedNotice ∧ noticeDay ≤ firstFilingDueDateAfter2021)

/-- I-3, s. 870. Uses federal acceptance for plan definition. -/
def federalDeferredProfitSharingPlan (law : Applicability)
    (acceptedFederallyForRegistration : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (acceptedFederallyForRegistration)

/-- I-3, s. 871. Distinguishes qualifying beneficiary other than employee. -/
def otherBeneficiaryMeaning (law : Applicability)
    (employee amountPayableUnderCoveredRule : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ employee ∧ amountPayableUnderCoveredRule)

/-- I-3, s. 879. Identifies federal registration revocation. -/
def federalDeferredPlanRevocationGate (law : Applicability)
    (federalRegistrationRevokedUnderReferencedRule : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (federalRegistrationRevokedUnderReferencedRule)

/-- I-3, s. 880. Exempts trust for covered deferred profit-sharing period. -/
def deferredProfitSharingTrustExemption (law : Applicability)
    (governedByDeferredProfitSharingPlanDuringPeriod : Prop)
    (tax : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (governedByDeferredProfitSharingPlanDuringPeriod ∧ tax = 0)

/-- I-3, s. 881. Matches employer deduction to incorporated federal amount. -/
def deferredProfitSharingEmployerDeduction (law : Applicability)
    (federalAllowedUnder147Subsection8 provincialDeduction : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (provincialDeduction = federalAllowedUnder147Subsection8)

/-- I-3, s. 883. Identifies covered receipt for sections 884–886. -/
def deferredProfitSharingReceiptGateway (law : Applicability)
    (employeeOrOtherBeneficiary receivesFromTrusteeInYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (employeeOrOtherBeneficiary ∧ receivesFromTrusteeInYear)

/-- I-3, s. 884. Identifies amount subject to additional calculation for sections 885–886. -/
def deferredProfitSharingAlternateReceiptGateway (law : Applicability)
    (employeeOrOtherBeneficiary receivesCoveredAmountFromTrustee : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (employeeOrOtherBeneficiary ∧ receivesCoveredAmountFromTrustee)

/-- I-3, s. 885. Models excess included by beneficiary. -/
def deferredProfitSharingIncomeExcess (law : Applicability)
    (aggregate offsets included : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (included = aggregate - offsets)

/-- I-3, s. 885.1. Identifies specially classified federal beneficiary. -/
def federalBeneficiarySpecialGateway (law : Applicability)
    (beneficiaryUnderFederal1472k2 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (beneficiaryUnderFederal1472k2)

/-- I-3, s. 886. Identifies facts relevant to election on plan shares. -/
def deferredPlanShareElectionGateway (law : Applicability)
    (beneficiary residentAtReceipt coveredShareReceived : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (beneficiary ∧ residentAtReceipt ∧ coveredShareReceived)

/-- I-3, s. 888. Identifies single payment including covered shares. -/
def deferredPlanSingleSharePaymentGateway (law : Applicability)
    (deferredPlanTrustee singlePayment includesSpecifiedShares : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deferredPlanTrustee ∧ singlePayment ∧ includesSpecifiedShares)

/-- I-3, s. 888.1. Identifies shares whose elections affect annual inclusion. -/
def electedShareIncomeInclusionGate (law : Applicability)
    (ownsShare electedUnder886 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ownsShare ∧ electedUnder886)

/-- I-3, s. 888.4. Avoids deemed disposition when amendment solely defers start within age-71 limit. -/
def annuityDeferralNoDisposition (law : Applicability)
    (coveredAnnuity soleEffectDefersCommencement : Prop)
    (ageAtLatestCommencementYearEnd : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredAnnuity ∧ soleEffectDefersCommencement ∧ ageAtLatestCommencementYearEnd ≤ 71)

/-- I-3, s. 889. Identifies contributing employer or non-arm’s-length corporation. -/
def contributingEmployerRelatedCorporationGate (law : Applicability)
    (contributingEmployer relatedCorporation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (contributingEmployer ∨ relatedCorporation)

/-- I-3, s. 890. Identifies covered current and revoked plan trusts. -/
def revokedOrCurrentDeferredPlanTrustGate (law : Applicability)
    (deferredPlan federalRegistrationRevokedUnderListedRules : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deferredPlan ∨ federalRegistrationRevokedUnderListedRules)

/-- I-3, s. 890.0.1. Identifies permitted transfer from deferred profit sharing plan. -/
def permittedDeferredPlanTransferGate (law : Applicability)
    (transferFromDeferredPlan statutoryConditions : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (transferFromDeferredPlan ∧ statutoryConditions)

/-- I-3, s. 890.0.2. Bars inclusion solely from transfer and denies deduction. -/
def deferredPlanTransferTaxNeutrality (law : Applicability)
    (qualifyingTransfer includedSolelyDueToTransfer deductionForTransfer : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingTransfer → (¬ includedSolelyDueToTransfer ∧ ¬ deductionForTransfer))

/-- I-3, s. 890.0.3. Identifies exception or limit on qualifying transfer. -/
def qualifiedTransferLimitGateway (law : Applicability)
    (deferredPlanTransfer otherwiseQualifies statutoryRestriction : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deferredPlanTransfer ∧ otherwiseQualifies ∧ statutoryRestriction)

/-- I-3, s. 890.1. Identifies core subject property class. -/
def retirementArrangementSubjectProperty (law : Applicability)
    (heldInRelationToRetirementArrangement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (heldInRelationToRetirementArrangement)

/-- I-3, s. 890.2. Identifies subject property outside a governed trust for special treatment. -/
def retirementSubjectPropertyOutsideTrust (law : Applicability)
    (subjectProperty heldByGovernedTrust : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (subjectProperty ∧ ¬ heldByGovernedTrust)

/-- I-3, s. 890.3. Identifies benefits arrangement arising from employer obligation. -/
def employerObligationArrangementGateway (law : Applicability)
    (employerObliged benefitsUnderPlan : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (employerObliged ∧ benefitsUnderPlan)

/-- I-3, s. 890.4. Identifies corporate personal services business under arrangement provisions. -/
def personalServicesBusinessRetirementGateway (law : Applicability)
    (corporation carriedOnPersonalServicesBusiness : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ carriedOnPersonalServicesBusiness)

/-- I-3, s. 890.5. Identifies qualifying conversion event. -/
def employeeBenefitPlanConversionGate (law : Applicability)
    (becomesRetirementCompensationArrangement changeOfCustodian otherStatutoryCause : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (becomesRetirementCompensationArrangement ∧ (changeOfCustodian ∨ otherStatutoryCause))

/-- I-3, s. 890.6. Identifies contribution triggering specified treatment. -/
def residentContributionTreatmentGateway (law : Applicability)
    (residentContributionMade underCoveredPlanOrArrangement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (residentContributionMade ∧ underCoveredPlanOrArrangement)

/-- I-3, s. 890.6.1. Identifies classified portion of plan contribution for section 890.6. -/
def residentContributionDefinitionGateway (law : Applicability)
    (planOrArrangementContribution portionMeetsResidentCriteria : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (planOrArrangementContribution ∧ portionMeetsResidentCriteria)

end QuebecLaw.TaxationAct.Provisions4231To4380
