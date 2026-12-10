import Std.Internal.Rat

namespace QuebecLaw.TaxationAct.Provisions6241To6640

open Std.Internal

/-- The caller verifies the edition and any governing transitional rules for the facts. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

/-- I-3, s. 1029.8.36.59.54. Corporate legal repayment gateway for first contribution credit. -/
def firstContributionCorporateRepayment (law : Applicability)
    (corporation legalRepayment inRepaymentYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ legalRepayment ∧ inRepaymentYear)

/-- I-3, s. 1029.8.36.59.55. Identifies qualifying partnership period repayment. -/
def firstContributionPartnershipRepayment (law : Applicability)
    (partnership legalRepayment inRepaymentPeriod : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (partnership ∧ legalRepayment ∧ inRepaymentPeriod)

/-- I-3, s. 1029.8.36.59.56. Identifies corporate member at end of repayment period. -/
def firstContributionRepaymentPartner (law : Applicability)
    (corporateMemberAtRepaymentPeriodEnd priorExpenseAttribution : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporateMemberAtRepaymentPeriodEnd ∧ priorExpenseAttribution)

/-- I-3, s. 1029.8.36.59.57. Identifies assistance subject to repayment deeming. -/
def firstContributionDeemedRepayment (law : Applicability)
    (appliesUnder5954To5956 classifiedAssistanceRepayment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (appliesUnder5954To5956 ∧ classifiedAssistanceRepayment)

/-- I-3, s. 1029.8.36.59.58. Identifies eligible contribution scope. -/
def secondContributionEligibility (law : Applicability)
    (qualifiedCorporationOrPartnership contributionInCalendarYear coveredEmployee : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporationOrPartnership ∧ contributionInCalendarYear ∧ coveredEmployee)

/-- I-3, s. 1029.8.36.59.59. Identifies claimant and filing condition. -/
def secondContributionCreditFiling (law : Applicability)
    (qualifiedCorporation formAndInformationWithReturn : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ formAndInformationWithReturn)

/-- I-3, s. 1029.8.36.59.60. Identifies expenses subject to credit adjustment. -/
def secondContributionExpenseAdjustment (law : Applicability)
    (deemedPaymentUnder5959 eligibleExpenseAdjustment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deemedPaymentUnder5959 ∧ eligibleExpenseAdjustment)

/-- I-3, s. 1029.8.36.59.61. Identifies assistance to person or partnership affecting expenditure. -/
def secondContributionThirdPartyAssistance (law : Applicability)
    (qualifiedExpense obtainedOrReceivableAssistance : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedExpense ∧ obtainedOrReceivableAssistance)

/-- I-3, s. 1029.8.36.59.62. Identifies legal corporate repayment in repayment year. -/
def secondContributionCorporateRepayment (law : Applicability)
    (corporation legalRepayment inRepaymentYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ legalRepayment ∧ inRepaymentYear)

/-- I-3, s. 1029.8.36.59.63. Identifies legal partnership repayment in fiscal period. -/
def secondContributionPartnershipRepayment (law : Applicability)
    (partnership legalRepayment inRepaymentPeriod : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (partnership ∧ legalRepayment ∧ inRepaymentPeriod)

/-- I-3, s. 1029.8.36.59.64. Identifies corporation at end of partnership repayment period. -/
def secondContributionRepaymentCorporateMember (law : Applicability)
    (corporateMemberAtRepaymentPeriodEnd priorExpenseAttributed : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporateMemberAtRepaymentPeriodEnd ∧ priorExpenseAttributed)

/-- I-3, s. 1029.8.36.59.65. Identifies assistance covered by second repayment deeming. -/
def secondContributionDeemedRepayment (law : Applicability)
    (appliesUnder5962To5964 statutoryRepaymentEvent : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (appliesUnder5962To5964 ∧ statutoryRepaymentEvent)

/-- I-3, s. 1029.8.36.72.82.1. Identifies ordinary base amount branch outside amalgamation. -/
def regionalBaseNonAmalgamatedBranch (law : Applicability)
    (resultsFromAmalgamation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ resultsFromAmalgamation)

/-- I-3, s. 1029.8.36.72.82.1.1. Calculates base plus five percent of gross revenue weighted by qualifying regional payroll. -/
def regionalTaxAssistanceLimit (law : Applicability)
    (base grossRevenue regionalPay totalPay creditLimit : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (0 < totalPay ∧ creditLimit = base + (5/100) * grossRevenue * regionalPay / totalPay)

/-- I-3, s. 1029.8.36.72.82.1.2. Identifies allocated base amount branch for associated corporations. -/
def regionalBaseAssociatedGroupGate (law : Applicability)
    (associatedGroup memberAllocationApplicable : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (associatedGroup ∧ memberAllocationApplicable)

/-- I-3, s. 1029.8.36.72.82.1.3. Identifies associated-group failure to supply an allocation agreement. -/
def regionalBaseMissingAgreementGate (law : Applicability)
    (associatedGroupMember failedToFileAllocationAgreement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (associatedGroupMember ∧ failedToFileAllocationAgreement)

/-- I-3, s. 1029.8.36.72.82.1.4. Identifies special rule displacing sections 82.1.2 and 82.1.3. -/
def regionalBaseSpecialFiscalPeriods (law : Applicability)
    (associatedGroupMember specialYearConfiguration : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (associatedGroupMember ∧ specialYearConfiguration)

/-- I-3, s. 1029.8.36.72.82.2. Identifies unassociated long-operating qualified corporation. -/
def regionalUnassociatedLongOperatingCredit (law : Applicability)
    (qualifiedCorporation recognizedBusinessSinceMarch312008 associated : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ recognizedBusinessSinceMarch312008 ∧ ¬ associated)

/-- I-3, s. 1029.8.36.72.82.3. Identifies corresponding associated corporation branch. -/
def regionalAssociatedLongOperatingCredit (law : Applicability)
    (qualifiedCorporation recognizedBusinessSinceMarch312008 associated : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ recognizedBusinessSinceMarch312008 ∧ associated)

/-- I-3, s. 1029.8.36.72.82.3.1. Identifies statutory bar to long-operating credit. -/
def regionalLongOperatingCreditRestriction (law : Applicability)
    (ordinaryCreditUnder822Or823 classifiedBar : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ordinaryCreditUnder822Or823 ∧ classifiedBar)

/-- I-3, s. 1029.8.36.72.82.3.1.1. Identifies conditional exception to ordinary credit restriction. -/
def regionalLongOperatingCreditException (law : Applicability)
    (ordinaryCreditUnder822Or823 qualifyingException : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ordinaryCreditUnder822Or823 ∧ qualifyingException)

/-- I-3, s. 1029.8.36.72.82.3.2. Identifies unassociated year-end claimant. -/
def regionalUnassociatedCalendarYearCredit (law : Applicability)
    (qualifiedCorporation inQualifiedPeriod associatedAtYearEnd : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ inQualifiedPeriod ∧ ¬ associatedAtYearEnd)

/-- I-3, s. 1029.8.36.72.82.3.3. Identifies associated year-end claimant. -/
def regionalAssociatedCalendarYearCredit (law : Applicability)
    (qualifiedCorporation inQualifiedPeriod associatedAtYearEnd : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ inQualifiedPeriod ∧ associatedAtYearEnd)

/-- I-3, s. 1029.8.36.72.82.3.4. Subtracts statutory offsets from assistance ceiling. -/
def regionalTaxAssistanceBalance (law : Applicability)
    (assistanceLimit listedOffsets balance : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (balance = assistanceLimit - listedOffsets)

/-- I-3, s. 1029.8.36.72.82.4. Identifies paragraph a agreement for associated allocation. -/
def regionalMainAgreementGateway (law : Applicability)
    (under823Or8233 paragraphAAllocationAgreement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (under823Or8233 ∧ paragraphAAllocationAgreement)

/-- I-3, s. 1029.8.36.72.82.4.1. Identifies alternate agreement under section 82.3. -/
def regionalSecondAgreementGateway (law : Applicability)
    (under823 paragraphBAllocationAgreement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (under823 ∧ paragraphBAllocationAgreement)

/-- I-3, s. 1029.8.36.72.82.4.2. Identifies alternate agreement under section 82.3.3. -/
def regionalThirdAgreementGateway (law : Applicability)
    (under8233 paragraphBAllocationAgreement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (under8233 ∧ paragraphBAllocationAgreement)

/-- I-3, s. 1029.8.36.72.82.5. Identifies allocations exceeding applicable ceiling. -/
def regionalAgreementOverAllocationGate (law : Applicability)
    (attributedAmounts limit : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (limit < attributedAmounts)

/-- I-3, s. 1029.8.36.72.82.6. Identifies deduction or assistance adjustment to credit. -/
def regionalDeemedPaymentAdjustmentGateway (law : Applicability)
    (qualifiedCorporation computationForYear expenseAdjustmentApplies : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ computationForYear ∧ expenseAdjustmentApplies)

/-- I-3, s. 1029.8.36.72.82.6.1. Identifies special adjustment applying to tax-year credit. -/
def regionalSpecialDeemedPaymentAdjustment (law : Applicability)
    (qualifiedCorporation eligibleCredit specialAdjustment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ eligibleCredit ∧ specialAdjustment)

/-- I-3, s. 1029.8.36.72.82.6.2. Identifies additional calculation adjustment. -/
def regionalAlternateDeemedPaymentAdjustment (law : Applicability)
    (qualifiedCorporation eligibleCredit alternateAdjustment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ eligibleCredit ∧ alternateAdjustment)

/-- I-3, s. 1029.8.36.72.82.7. Identifies deemed assistance repayment for year. -/
def regionalDeemedAssistanceRepayment (law : Applicability)
    (qualifiedCorporation repaymentInCalendarYear statutorilyDeemedRepaid : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ repaymentInCalendarYear ∧ statutorilyDeemedRepaid)

/-- I-3, s. 1029.8.36.72.82.8. Identifies new corporation under amalgamation continuity rule. -/
def regionalAmalgamationGateway (law : Applicability)
    (newCorporation qualifyingAmalgamation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (newCorporation ∧ qualifyingAmalgamation)

/-- I-3, s. 1029.8.36.72.82.9. Identifies subsidiary winding-up transition. -/
def regionalWindingUpGateway (law : Applicability)
    (subsidiaryUnder556 windingUpBegun statutoryWindingUpRulesApply : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (subsidiaryUnder556 ∧ windingUpBegun ∧ statutoryWindingUpRulesApply)

/-- I-3, s. 1029.8.36.72.82.10. Identifies ordinary transfer branch outside amalgamation or winding-up. -/
def regionalBusinessTransferGateway (law : Applicability)
    (calendarYearEligible qualifyingTransfer supersedingReorganization : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (calendarYearEligible ∧ qualifyingTransfer ∧ ¬ supersedingReorganization)

/-- I-3, s. 1029.8.36.72.82.10.1. Identifies alternate transfer under same priority rules. -/
def regionalAlternateBusinessTransferGateway (law : Applicability)
    (calendarYearEligible qualifyingAlternateTransfer supersedingReorganization : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (calendarYearEligible ∧ qualifyingAlternateTransfer ∧ ¬ supersedingReorganization)

/-- I-3, s. 1029.8.36.72.82.10.2. Identifies relationship test for two transfer sections. -/
def regionalVendorPurchaserRelationshipGate (law : Applicability)
    (transferUnder8210Or82101 vendorPurchaserStatutoryRelationship : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (transferUnder8210Or82101 ∧ vendorPurchaserStatutoryRelationship)

/-- I-3, s. 1029.8.36.72.82.11. Recognizes assistance received, owed or reasonably expected. -/
def regionalAssistanceReceivableScope (law : Applicability)
    (received entitled reasonablyExpects : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (received ∨ entitled ∨ reasonablyExpects)

/-- I-3, s. 1029.8.36.72.82.12. Deems association at year end for credit-driven separation. -/
def regionalAntiFragmentation (law : Applicability)
    (mainPurposeObtainsOrIncreasesCredit deemedAssociatedAtYearEnd : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (mainPurposeObtainsOrIncreasesCredit → deemedAssociatedAtYearEnd)

/-- I-3, s. 1029.8.36.72.82.13. Identifies ordinary branch of second regional base definition. -/
def secondRegionalNonAmalgamatedBaseGate (law : Applicability)
    (resultsFromAmalgamation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ resultsFromAmalgamation)

/-- I-3, s. 1029.8.36.72.82.14. Identifies unassociated corporation within qualified calendar year. -/
def secondRegionalUnassociatedCredit (law : Applicability)
    (qualifiedCorporation inQualifiedPeriod associatedAtYearEnd : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ inQualifiedPeriod ∧ ¬ associatedAtYearEnd)

/-- I-3, s. 1029.8.36.72.82.15. Identifies associated credit branch. -/
def secondRegionalAssociatedCredit (law : Applicability)
    (qualifiedCorporation inQualifiedPeriod associatedAtYearEnd : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ inQualifiedPeriod ∧ associatedAtYearEnd)

/-- I-3, s. 1029.8.36.72.82.16. Identifies paragraph a allocation agreement. -/
def secondRegionalParagraphAAgreement (law : Applicability)
    (creditUnder8215 paragraphAAgreement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (creditUnder8215 ∧ paragraphAAgreement)

/-- I-3, s. 1029.8.36.72.82.16.1. Identifies paragraph b allocation agreement. -/
def secondRegionalParagraphBAgreement (law : Applicability)
    (creditUnder8215 paragraphBAgreement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (creditUnder8215 ∧ paragraphBAgreement)

/-- I-3, s. 1029.8.36.72.82.17. Identifies over-allocation across covered agreements. -/
def secondRegionalAgreementExcess (law : Applicability)
    (sumAllocated ceiling : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (ceiling < sumAllocated)

/-- I-3, s. 1029.8.36.72.82.18. Identifies reduction gateway for regional credit. -/
def secondRegionalCreditAdjustment (law : Applicability)
    (qualifiedCorporation deemedPayment requiresReduction : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ deemedPayment ∧ requiresReduction)

/-- I-3, s. 1029.8.36.72.82.19. Identifies deemed repayment under second program. -/
def secondRegionalRepaymentDeeming (law : Applicability)
    (qualifiedCorporation repaymentYear statutoryRepaymentEvent : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ repaymentYear ∧ statutoryRepaymentEvent)

/-- I-3, s. 1029.8.36.72.82.20. Identifies successor corporation under amalgamation rule. -/
def secondRegionalAmalgamationGate (law : Applicability)
    (newCorporation qualifyingAmalgamation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (newCorporation ∧ qualifyingAmalgamation)

/-- I-3, s. 1029.8.36.72.82.21. Identifies subsidiary winding-up gateway. -/
def secondRegionalWindingUpGate (law : Applicability)
    (qualifyingSubsidiary windingUpBegun : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingSubsidiary ∧ windingUpBegun)

/-- I-3, s. 1029.8.36.72.82.22. Identifies ordinary transfer outside continuity rules. -/
def secondRegionalOrdinaryTransferGate (law : Applicability)
    (qualifyingTransfer relevantCalendarYear supersededBy820Or821 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingTransfer ∧ relevantCalendarYear ∧ ¬ supersededBy820Or821)

/-- I-3, s. 1029.8.36.72.82.23. Identifies alternate transaction subject to transfer rule. -/
def secondRegionalAlternateTransferGate (law : Applicability)
    (qualifyingAlternateTransfer relevantCalendarYear supersededBy820Or821 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingAlternateTransfer ∧ relevantCalendarYear ∧ ¬ supersededBy820Or821)

/-- I-3, s. 1029.8.36.72.82.24. Identifies transaction parties subject to deemed relationship test. -/
def secondRegionalTransferPartyRelationship (law : Applicability)
    (coveredTransferUnder8222Or8223 statutoryVendorPurchaserRelationship : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredTransferUnder8222Or8223 ∧ statutoryVendorPurchaserRelationship)

/-- I-3, s. 1029.8.36.72.82.25. Identifies received or receivable nongovernment assistance. -/
def secondRegionalNongovernmentAssistanceScope (law : Applicability)
    (nongovernmentAssistance received entitled reasonablyExpects : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (nongovernmentAssistance ∧ (received ∨ entitled ∨ reasonablyExpects))

/-- I-3, s. 1029.8.36.72.82.26. Deems association at year end for credit-driven separation. -/
def secondRegionalAntiFragmentation (law : Applicability)
    (mainPurposeObtainsOrIncreasesCredit deemedAssociatedAtYearEnd : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (mainPurposeObtainsOrIncreasesCredit → deemedAssociatedAtYearEnd)

/-- I-3, s. 1029.8.36.166.40. Identifies aluminum-producing corporate class for original credit. -/
def originalInvestmentCreditAluminumClassGate (law : Applicability)
    (corporation statutoryAluminumProducerStatus : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ statutoryAluminumProducerStatus)

/-- I-3, s. 1029.8.36.166.40.1. Unassociated corporate expense balance uses $75 million minus classified prior amounts. -/
def originalInvestmentCorporateLimit (law : Applicability)
    (unassociated : Prop)
    (priorEligibleAmounts balance : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (unassociated ∧ balance = 75000000 - priorEligibleAmounts)

/-- I-3, s. 1029.8.36.166.40.2. Identifies corporate allocation failure requiring statutory handling. -/
def originalInvestmentMissingGroupAgreement (law : Applicability)
    (associatedGroupMember failedToFileAgreement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (associatedGroupMember ∧ failedToFileAgreement)

/-- I-3, s. 1029.8.36.166.40.3. Partnership balance uses $75 million less classified prior eligible amounts. -/
def originalInvestmentPartnershipLimit (law : Applicability)
    (priorEligibleAmounts balance : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (balance = 75000000 - priorEligibleAmounts)

/-- I-3, s. 1029.8.36.166.40.4. Joint venture balance uses $75 million less classified participant expenses. -/
def originalInvestmentJointVentureLimit (law : Applicability)
    (priorEligibleAmounts balance : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (balance = 75000000 - priorEligibleAmounts)

/-- I-3, s. 1029.8.36.166.42. Identifies statutory calculation of original investment maximum. -/
def originalInvestmentMaximumCreditScope (law : Applicability)
    (corporation underlyingDefinedMaximumCreditAmount : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ underlyingDefinedMaximumCreditAmount)

/-- I-3, s. 1029.8.36.166.42.1. Deems corporations associated for credit-driven separation. -/
def originalInvestmentAntiFragmentation (law : Applicability)
    (creditDrivenSeparation deemedAssociated : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (creditDrivenSeparation → deemedAssociated)

/-- I-3, s. 1029.8.36.166.43. Identifies corporation direct-credit claimant. -/
def originalInvestmentDirectCreditGateway (law : Applicability)
    (qualifiedCorporation attachedRequiredDocuments : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ attachedRequiredDocuments)

/-- I-3, s. 1029.8.36.166.44. Identifies qualified partner claim. -/
def originalInvestmentPartnerCreditGateway (law : Applicability)
    (qualifiedCorporation qualifiedPartnership memberAtPeriodEnd : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ qualifiedPartnership ∧ memberAtPeriodEnd)

/-- I-3, s. 1029.8.36.166.45. Identifies subparagraph i rate branch. -/
def originalInvestmentRateFirstComponent (law : Applicability)
    (appliesUnder16643Or16644 eligiblePropertyFirstComponent : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (appliesUnder16643Or16644 ∧ eligiblePropertyFirstComponent)

/-- I-3, s. 1029.8.36.166.45.1. Identifies subparagraph ii rate branch. -/
def originalInvestmentRateSecondComponent (law : Applicability)
    (appliesUnder16643Or16644 eligiblePropertySecondComponent : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (appliesUnder16643Or16644 ∧ eligiblePropertySecondComponent)

/-- I-3, s. 1029.8.36.166.45.2. Identifies subparagraph iii rate branch. -/
def originalInvestmentRateThirdComponent (law : Applicability)
    (appliesUnder16643Or16644 eligiblePropertyThirdComponent : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (appliesUnder16643Or16644 ∧ eligiblePropertyThirdComponent)

/-- I-3, s. 1029.8.36.166.46. Identifies claim subject to first control-change restriction. -/
def originalInvestmentCarryCreditFiling (law : Applicability)
    (corporation prescribedFormFiled section16649Bar : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ prescribedFormFiled ∧ ¬ section16649Bar)

/-- I-3, s. 1029.8.36.166.47. Identifies post-March 13, 2008 year for alternate carry credit. -/
def originalInvestmentHistoricCarryCredit (law : Applicability)
    (corporation prescribedFormFiled section16650Bar : Prop)
    (yearEnd : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ prescribedFormFiled ∧ ¬ section16650Bar ∧ 20080313 < yearEnd)

/-- I-3, s. 1029.8.36.166.48. Identifies statutory bar to deemed payment. -/
def originalInvestmentDeemedPaymentExclusion (law : Applicability)
    (qualifiedCorporation otherwiseClaimable barredBy16648 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ otherwiseClaimable ∧ barredBy16648)

/-- I-3, s. 1029.8.36.166.49. Identifies control-change restriction affecting section 166.46. -/
def originalInvestmentControlChangeFirstRestriction (law : Applicability)
    (controlAcquired otherwiseCreditUnder16646 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (controlAcquired ∧ otherwiseCreditUnder16646)

/-- I-3, s. 1029.8.36.166.50. Identifies control-change restriction affecting section 166.47. -/
def originalInvestmentControlChangeSecondRestriction (law : Applicability)
    (controlAcquired otherwiseCreditUnder16647 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (controlAcquired ∧ otherwiseCreditUnder16647)

/-- I-3, s. 1029.8.36.166.51. Identifies statutory deemed acquisition. -/
def originalInvestmentDeemedAcquisitionGateway (law : Applicability)
    (corporationOrPartnership propertyDeemedAcquiredUnderReferencedRule : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporationOrPartnership ∧ propertyDeemedAcquiredUnderReferencedRule)

/-- I-3, s. 1029.8.36.166.52. Identifies eligible expense reduction under investment program. -/
def originalInvestmentExpenseAdjustment (law : Applicability)
    (corporateDeemedPayment coveredEligibleExpenseAdjustment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporateDeemedPayment ∧ coveredEligibleExpenseAdjustment)

/-- I-3, s. 1029.8.36.166.53. Identifies modified calculation in carry claim. -/
def originalInvestmentCarryComputationScope (law : Applicability)
    (deemedPaymentUnder16646 calculatedWithAdjustedAmounts : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deemedPaymentUnder16646 ∧ calculatedWithAdjustedAmounts)

/-- I-3, s. 1029.8.36.166.54. Identifies eligible expenses subject to substituted calculation. -/
def originalInvestmentEarlierExpenseRecalculation (law : Applicability)
    (applies16653 qualifyingEarlierEligibleExpenses : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (applies16653 ∧ qualifyingEarlierEligibleExpenses)

/-- I-3, s. 1029.8.36.166.55. Identifies legal repayment of assistance by corporation. -/
def originalInvestmentCorporateRepayment (law : Applicability)
    (corporation paysUnderLegalObligation inRepaymentYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ paysUnderLegalObligation ∧ inRepaymentYear)

/-- I-3, s. 1029.8.36.166.56. Identifies legal partnership repayment. -/
def originalInvestmentPartnershipRepayment (law : Applicability)
    (partnership paysUnderLegalObligation inRepaymentPeriod : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (partnership ∧ paysUnderLegalObligation ∧ inRepaymentPeriod)

/-- I-3, s. 1029.8.36.166.57. Identifies corporate member in partnership repayment branch. -/
def originalInvestmentPartnerRepaymentGateway (law : Applicability)
    (corporationMemberAtRepaymentPeriodEnd priorQualifiedExpense : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporationMemberAtRepaymentPeriodEnd ∧ priorQualifiedExpense)

/-- I-3, s. 1029.8.36.166.58. Identifies assistance deemed repaid. -/
def originalInvestmentDeemedRepaymentGateway (law : Applicability)
    (coveredBy16655To16657 meetsRepaymentDeeming : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredBy16655To16657 ∧ meetsRepaymentDeeming)

/-- I-3, s. 1029.8.36.166.59. Identifies special carry-amount adjustment. -/
def originalInvestmentCarryAdjustedAmountGate (law : Applicability)
    (deemedPaymentUnder16646 adjustmentApplies : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deemedPaymentUnder16646 ∧ adjustmentApplies)

/-- I-3, s. 1029.8.36.166.60. Identifies assistance for qualified investment expense. -/
def originalInvestmentThirdPartyAssistance (law : Applicability)
    (qualifiedClaimant eligibleExpensesAndQualifiedProperty thirdPartyAssistance : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedClaimant ∧ eligibleExpensesAndQualifiedProperty ∧ thirdPartyAssistance)

/-- I-3, s. 1029.8.36.166.60.1. Identifies aluminum producer class for building credit. -/
def buildingCreditAluminumClassGateway (law : Applicability)
    (corporation meetsAluminumProducerCriteria : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ meetsAluminumProducerCriteria)

/-- I-3, s. 1029.8.36.166.60.2. Standalone corporate limit is $150,000 net of classified prior qualified building expenses. -/
def buildingCreditStandaloneBalance (law : Applicability)
    (unassociated : Prop)
    (netEarlierExpense balance : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (unassociated ∧ balance = 150000 - netEarlierExpense)

/-- I-3, s. 1029.8.36.166.60.3. Identifies missing allocation agreement in association group. -/
def buildingCreditAgreementDefault (law : Applicability)
    (associatedCorporation noFiledAgreement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (associatedCorporation ∧ noFiledAgreement)

/-- I-3, s. 1029.8.36.166.60.4. Identifies partnership credits subject to cumulative building limit. -/
def buildingCreditPartnershipBalanceGateway (law : Applicability)
    (qualifiedPartnership earlierBuildingExpenseNetOfRepayments : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedPartnership ∧ earlierBuildingExpenseNetOfRepayments)

/-- I-3, s. 1029.8.36.166.60.5. Identifies nonassociated paid-up capital branch. -/
def buildingCreditStandaloneCapitalGateway (law : Applicability)
    (corporation associatedGroupMember : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ ¬ associatedGroupMember)

/-- I-3, s. 1029.8.36.166.60.6. Identifies association within relevant year. -/
def buildingCreditAssociationDefinition (law : Applicability)
    (corporationsAssociatedAtAnyTimeInYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporationsAssociatedAtAnyTimeInYear)

/-- I-3, s. 1029.8.36.166.60.7. Deems association where credit is a main reason for separation. -/
def buildingCreditAntiFragmentation (law : Applicability)
    (creditDrivenSeparation deemedAssociated : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (creditDrivenSeparation → deemedAssociated)

/-- I-3, s. 1029.8.36.166.60.8. Identifies direct corporate credit claimant. -/
def buildingCreditDirectGateway (law : Applicability)
    (qualifiedCorporation attachedRequiredDocuments : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ attachedRequiredDocuments)

/-- I-3, s. 1029.8.36.166.60.9. Identifies corporate member claiming building credit through partnership. -/
def buildingCreditPartnershipGateway (law : Applicability)
    (qualifiedCorporation memberOfQualifiedPartnershipAtEnd : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ memberOfQualifiedPartnershipAtEnd)

/-- I-3, s. 1029.8.36.166.60.10. Identifies applicable building rate determination. -/
def buildingCreditRateGateway (law : Applicability)
    (creditUnder608Or609 qualifiedPropertyRateClass : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (creditUnder608Or609 ∧ qualifiedPropertyRateClass)

/-- I-3, s. 1029.8.36.166.60.11. Identifies barred building deemed tax payments. -/
def buildingCreditDeemedPaymentBar (law : Applicability)
    (otherwiseBuildingCredit classifiedExclusion : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (otherwiseBuildingCredit ∧ classifiedExclusion)

/-- I-3, s. 1029.8.36.166.60.12. Identifies statutory acquisition for building credit. -/
def buildingCreditDeemedAcquisition (law : Applicability)
    (corporationOrPartnership propertyDeemedAcquired : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporationOrPartnership ∧ propertyDeemedAcquired)

/-- I-3, s. 1029.8.36.166.60.13. Identifies costs subject to adjustment in building credit. -/
def buildingCreditExpenseAdjustment (law : Applicability)
    (deemedCorporatePayment eligibleExpenseAdjustment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deemedCorporatePayment ∧ eligibleExpenseAdjustment)

/-- I-3, s. 1029.8.36.166.60.14. Identifies legal corporate repayment before 2020. -/
def buildingCreditCorporateRepaymentCutoff (law : Applicability)
    (paidUnderLegalObligation : Prop)
    (date : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (paidUnderLegalObligation ∧ date < 20200101)

/-- I-3, s. 1029.8.36.166.60.15. Identifies legal partnership repayment before 2020. -/
def buildingCreditPartnershipRepaymentCutoff (law : Applicability)
    (partnershipPaidUnderLegalObligation : Prop)
    (date : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (partnershipPaidUnderLegalObligation ∧ date < 20200101)

/-- I-3, s. 1029.8.36.166.60.16. Identifies corporate member repayment branch with pre-2020 cutoff. -/
def buildingCreditPartnerRepaymentCutoff (law : Applicability)
    (corporateMemberAtPeriodEnd : Prop)
    (periodEnd : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporateMemberAtPeriodEnd ∧ periodEnd < 20200101)

/-- I-3, s. 1029.8.36.166.60.17. Identifies deemed building assistance repayment. -/
def buildingCreditDeemedRepaymentGateway (law : Applicability)
    (appliesToBuildingRepayment classifiedDeemingEvent : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (appliesToBuildingRepayment ∧ classifiedDeemingEvent)

/-- I-3, s. 1029.8.36.166.60.18. Identifies assistance affecting qualified building expense. -/
def buildingCreditOtherAssistance (law : Applicability)
    (qualifiedClaimant qualifiedExpenseOfProperty assistanceReceivedOrReceivable : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedClaimant ∧ qualifiedExpenseOfProperty ∧ assistanceReceivedOrReceivable)

/-- I-3, s. 1029.8.36.166.60.19. Identifies aluminum producer class for technology credit definitions. -/
def technologyCreditAluminumClassGateway (law : Applicability)
    (corporation meetsAluminumProducerCriteria : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ meetsAluminumProducerCriteria)

/-- I-3, s. 1029.8.36.166.60.20. Standalone corporate limit is $312,500 less classified prior technology expenses net of adjustments. -/
def technologyCreditStandaloneBalance (law : Applicability)
    (unassociated : Prop)
    (netEarlierTechnologyExpenses balance : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (unassociated ∧ balance = 312500 - netEarlierTechnologyExpenses)

/-- I-3, s. 1029.8.36.166.60.21. Identifies association agreement default. -/
def technologyCreditAgreementDefault (law : Applicability)
    (associatedCorporation failedToFileAgreement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (associatedCorporation ∧ failedToFileAgreement)

/-- I-3, s. 1029.8.36.166.60.22. Identifies classified inputs for partnership technology limit. -/
def technologyCreditPartnershipLimitGateway (law : Applicability)
    (qualifiedPartnership qualifyingPriorTechnologyExpense : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedPartnership ∧ qualifyingPriorTechnologyExpense)

/-- I-3, s. 1029.8.36.166.60.23. Identifies standalone capital branch in technology credit. -/
def technologyCreditStandaloneCapitalGate (law : Applicability)
    (corporation notAssociated : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ notAssociated)

/-- I-3, s. 1029.8.36.166.60.24. Identifies associated group membership timing. -/
def technologyCreditGroupDefinition (law : Applicability)
    (corporationsAssociatedAtAnyTimeInYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporationsAssociatedAtAnyTimeInYear)

/-- I-3, s. 1029.8.36.166.60.25. Deems association for credit-driven corporate separation. -/
def technologyCreditAntiFragmentation (law : Applicability)
    (creditDrivenSeparation deemedAssociated : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (creditDrivenSeparation → deemedAssociated)

/-- I-3, s. 1029.8.36.166.60.26. Identifies attribution of partnership amount to corporate member. -/
def technologyCreditCorporatePartnerShareGate (law : Applicability)
    (corporationMemberOfPartnership relevantAmount : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporationMemberOfPartnership ∧ relevantAmount)

/-- I-3, s. 1029.8.36.166.60.27. Identifies direct technology claimant and filing requirement. -/
def technologyCreditDirectClaimGateway (law : Applicability)
    (qualifiedCorporation attachedRequiredDocuments : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ attachedRequiredDocuments)

/-- I-3, s. 1029.8.36.166.60.28. Identifies corporate member technology claim. -/
def technologyCreditPartnerClaimGateway (law : Applicability)
    (qualifiedCorporation memberOfQualifiedPartnershipAtEnd : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ memberOfQualifiedPartnershipAtEnd)

/-- I-3, s. 1029.8.36.166.60.29. Identifies rate calculation under technology credit sections. -/
def technologyCreditRateGateway (law : Applicability)
    (deemedPaymentUnder6027Or6028 classifiedRateConditions : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deemedPaymentUnder6027Or6028 ∧ classifiedRateConditions)

/-- I-3, s. 1029.8.36.166.60.30. Identifies expenses subject to credit reduction. -/
def technologyCreditExpenseAdjustment (law : Applicability)
    (technologyCreditComputation eligibleExpenseAdjustment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (technologyCreditComputation ∧ eligibleExpenseAdjustment)

/-- I-3, s. 1029.8.36.166.60.31. Identifies legal corporate repayment before 2023. -/
def technologyCorporateRepayment (law : Applicability)
    (corporationPaysLegally : Prop)
    (date : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporationPaysLegally ∧ date < 20230101)

/-- I-3, s. 1029.8.36.166.60.32. Identifies legal partnership repayment before 2023. -/
def technologyPartnershipRepayment (law : Applicability)
    (partnershipPaysLegally : Prop)
    (date : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (partnershipPaysLegally ∧ date < 20230101)

/-- I-3, s. 1029.8.36.166.60.33. Identifies corporate partner under pre-2023 repayment rule. -/
def technologyPartnerRepayment (law : Applicability)
    (corporateMemberAtEnd : Prop)
    (periodEnd : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporateMemberAtEnd ∧ periodEnd < 20230101)

/-- I-3, s. 1029.8.36.166.60.34. Identifies assistance deemed repaid for technology credit. -/
def technologyDeemedRepayment (law : Applicability)
    (linkedTechnologyRepayment statutoryRepaymentDeeming : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (linkedTechnologyRepayment ∧ statutoryRepaymentDeeming)

/-- I-3, s. 1029.8.36.166.60.35. Identifies third-party assistance relating to eligible integration expenses. -/
def technologyCreditThirdPartyAssistance (law : Applicability)
    (eligibleExpensesForTechnologyContract thirdPartyAssistance : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (eligibleExpensesForTechnologyContract ∧ thirdPartyAssistance)

/-- I-3, s. 1029.8.36.166.60.36. Identifies aluminum producer among modern investment credit definitions. -/
def modernInvestmentAluminumClassGateway (law : Applicability)
    (corporation aluminumProducingUnderStatute : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ aluminumProducingUnderStatute)

/-- I-3, s. 1029.8.36.166.60.37. Identifies corporate group by association in relevant year. -/
def modernInvestmentAssociatedGroupDefinition (law : Applicability)
    (corporationsAssociatedInYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporationsAssociatedInYear)

/-- I-3, s. 1029.8.36.166.60.38. Standalone modern investment limit is $100 million less classified preceding amounts. -/
def modernInvestmentStandaloneBalance (law : Applicability)
    (unassociated : Prop)
    (classifiedPriorAmount balance : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (unassociated ∧ balance = 100000000 - classifiedPriorAmount)

/-- I-3, s. 1029.8.36.166.60.39. Identifies corporation without required allocation agreement. -/
def modernInvestmentGroupAgreementGateway (law : Applicability)
    (groupMember missingRequiredAgreement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (groupMember ∧ missingRequiredAgreement)

/-- I-3, s. 1029.8.36.166.60.40. Identifies specified expenses for partnership cumulative limit. -/
def modernInvestmentPartnershipLimitGateway (law : Applicability)
    (qualifiedPartnership classifiedPriorExpenseAmount : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedPartnership ∧ classifiedPriorExpenseAmount)

/-- I-3, s. 1029.8.36.166.60.41. Identifies eligible expenses for joint venture limit. -/
def modernInvestmentJointVentureLimitGateway (law : Applicability)
    (jointVenture qualifyingParticipantExpenses : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (jointVenture ∧ qualifyingParticipantExpenses)

/-- I-3, s. 1029.8.36.166.60.42. Identifies filed corporate statements as asset source. -/
def modernInvestmentFinancialStatementAssets (law : Applicability)
    (corporateYear amountsInApplicableFinancialStatements : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporateYear ∧ amountsInApplicableFinancialStatements)

/-- I-3, s. 1029.8.36.166.60.43. Identifies asset-based adjustment scope. -/
def modernInvestmentAssociatedAssetsGateway (law : Applicability)
    (qualifiedCorporationOrGroup specialAssetConditions : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporationOrGroup ∧ specialAssetConditions)

/-- I-3, s. 1029.8.36.166.60.44. Identifies yearly gross revenue as measurement basis. -/
def modernInvestmentGrossRevenueBasis (law : Applicability)
    (relevantYearGrossRevenue adjustmentsApplied : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (relevantYearGrossRevenue ∧ adjustmentsApplied)

/-- I-3, s. 1029.8.36.166.60.45. Applies proportional maximum credit calculation to statutory tax difference. -/
def modernInvestmentMaximumCredit (law : Applicability)
    (ratio hypotheticalCredit totalTaxes deemedPaidUnder6051 maximum : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (maximum = ratio * (hypotheticalCredit - (totalTaxes - deemedPaidUnder6051)))

/-- I-3, s. 1029.8.36.166.60.46. Deems association for separation mainly motivated by the credit. -/
def modernInvestmentAntiFragmentation (law : Applicability)
    (creditDrivenSeparation deemedAssociated : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (creditDrivenSeparation → deemedAssociated)

/-- I-3, s. 1029.8.36.166.60.47. Identifies amount for allocation to corporation member. -/
def modernInvestmentCorporatePartnerShare (law : Applicability)
    (corporationMember relevantPartnershipAmount : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporationMember ∧ relevantPartnershipAmount)

/-- I-3, s. 1029.8.36.166.60.48. Identifies direct modern investment credit gateway. -/
def modernInvestmentDirectCreditGateway (law : Applicability)
    (qualifiedCorporation attachedRequiredDocuments : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ attachedRequiredDocuments)

/-- I-3, s. 1029.8.36.166.60.49. Identifies modern investment partner claimant. -/
def modernInvestmentPartnerCreditGateway (law : Applicability)
    (qualifiedCorporation memberOfQualifiedPartnershipAtEnd : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ memberOfQualifiedPartnershipAtEnd)

/-- I-3, s. 1029.8.36.166.60.50. Models three rates in low-economic-vitality territory. -/
def modernInvestmentLowVitalityRates (law : Applicability)
    (mainlyLowVitality : Prop)
    (fourthParagraphExpenses fifthParagraphExpenses : Bool)
    (rate : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (mainlyLowVitality ∧ rate = (if fourthParagraphExpenses then 40/100 else if fifthParagraphExpenses then 25/100 else 20/100))

/-- I-3, s. 1029.8.36.166.60.51. Identifies first carry claim subject to control-change bar. -/
def modernInvestmentCarryCreditFirstGateway (law : Applicability)
    (corporation prescribedForm section6054Bar : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ prescribedForm ∧ ¬ section6054Bar)

/-- I-3, s. 1029.8.36.166.60.52. Identifies alternate carry claim for year ending after March 10, 2020. -/
def modernInvestmentCarryCreditSecondGateway (law : Applicability)
    (corporation prescribedForm section6055Bar : Prop)
    (yearEnd : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ prescribedForm ∧ ¬ section6055Bar ∧ 20200310 < yearEnd)

/-- I-3, s. 1029.8.36.166.60.53. Identifies no-payment branch in modern investment program. -/
def modernInvestmentCreditBarGateway (law : Applicability)
    (otherwiseQualified modernInvestmentStatutoryBar : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (otherwiseQualified ∧ modernInvestmentStatutoryBar)

/-- I-3, s. 1029.8.36.166.60.54. Identifies acquisition of control limiting first carry claim. -/
def modernInvestmentFirstControlChangeRestriction (law : Applicability)
    (controlAcquired otherwisePaymentUnder6051 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (controlAcquired ∧ otherwisePaymentUnder6051)

/-- I-3, s. 1029.8.36.166.60.55. Identifies acquisition of control limiting alternate carry claim. -/
def modernInvestmentSecondControlChangeRestriction (law : Applicability)
    (controlAcquired otherwisePaymentUnder6052 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (controlAcquired ∧ otherwisePaymentUnder6052)

/-- I-3, s. 1029.8.36.166.60.56. Identifies deemed acquisition under incorporated provision. -/
def modernInvestmentDeemedAcquisitionGate (law : Applicability)
    (corporationOrPartnership deemedAcquiredProperty : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporationOrPartnership ∧ deemedAcquiredProperty)

/-- I-3, s. 1029.8.36.166.60.57. Identifies expenses subject to modern investment offset. -/
def modernInvestmentCurrentExpenseAdjustment (law : Applicability)
    (corporateDeemedPayment classifiedExpenseAdjustment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporateDeemedPayment ∧ classifiedExpenseAdjustment)

/-- I-3, s. 1029.8.36.166.60.58. Identifies carry-credit adjustment gateway. -/
def modernInvestmentCarryExpenseAdjustment (law : Applicability)
    (deemedPaymentUnder6051 qualifyingAdjustment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deemedPaymentUnder6051 ∧ qualifyingAdjustment)

/-- I-3, s. 1029.8.36.166.60.59. Identifies prior expenses in recalculating carry treatment. -/
def modernInvestmentPriorExpenseAdjustment (law : Applicability)
    (appliesUnder6058 priorSpecifiedExpenses : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (appliesUnder6058 ∧ priorSpecifiedExpenses)

/-- I-3, s. 1029.8.36.166.60.60. Identifies qualifying legal corporate repayment. -/
def modernInvestmentCorporateRepayment (law : Applicability)
    (corporation legalRepayment inRepaymentYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ legalRepayment ∧ inRepaymentYear)

/-- I-3, s. 1029.8.36.166.60.61. Identifies qualifying partnership repayment. -/
def modernInvestmentPartnershipRepayment (law : Applicability)
    (partnership legalRepayment inRepaymentPeriod : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (partnership ∧ legalRepayment ∧ inRepaymentPeriod)

/-- I-3, s. 1029.8.36.166.60.62. Identifies corporate member repayment branch for prior expense. -/
def modernInvestmentCorporatePartnerRepayment (law : Applicability)
    (corporationMemberAtPeriodEnd priorQualifiedExpense : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporationMemberAtPeriodEnd ∧ priorQualifiedExpense)

/-- I-3, s. 1029.8.36.166.60.63. Identifies deemed repayment of assistance. -/
def modernInvestmentDeemedRepayment (law : Applicability)
    (coveredBy6060To6062 statutoryDeemingCondition : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredBy6060To6062 ∧ statutoryDeemingCondition)

/-- I-3, s. 1029.8.36.166.60.64. Identifies additional carry amount adjustment. -/
def modernInvestmentAdditionalCarryAdjustment (law : Applicability)
    (deemedPaymentUnder6051 statutoryAdjustment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deemedPaymentUnder6051 ∧ statutoryAdjustment)

/-- I-3, s. 1029.8.36.166.60.65. Identifies assistance relevant to specified property expense. -/
def modernInvestmentThirdPartyAssistance (law : Applicability)
    (qualifiedCorporationOrPartnership specifiedPropertyExpense outsideAssistance : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporationOrPartnership ∧ specifiedPropertyExpense ∧ outsideAssistance)

end QuebecLaw.TaxationAct.Provisions6241To6640
