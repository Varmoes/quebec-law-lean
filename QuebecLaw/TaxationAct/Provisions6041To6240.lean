import Std.Internal.Rat

namespace QuebecLaw.TaxationAct.Provisions6041To6240

open Std.Internal

/-- The caller verifies the edition and any governing transitional rules for the facts. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

/-- I-3, s. 1029.8.36.0.106.10.1. Identifies the classified statutory component of the older credit. -/
def legacyBiofuelSpecialAmountScope (law : Applicability)
    (amountUnder1069 relevantEligibleProduction : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (amountUnder1069 ∧ relevantEligibleProduction)

/-- I-3, s. 1029.8.36.0.106.11. Identifies qualified production barred from the older credit. -/
def legacyBiofuelCreditExclusion (law : Applicability)
    (otherwiseDeemedPaid statutoryProductionExclusion : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (otherwiseDeemedPaid ∧ statutoryProductionExclusion)

/-- I-3, s. 1029.8.36.0.106.12. Aggregates amounts reducing the legacy credit. -/
def legacyBiofuelCreditReductionSum (law : Applicability)
    (classifiedAmounts : List Rat)
    (aggregate : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (aggregate = classifiedAmounts.foldl (· + ·) 0)

/-- I-3, s. 1029.8.36.0.106.13. Identifies later-year repayment restoring eligible credit. -/
def legacyBiofuelSubsequentRepaymentGate (law : Applicability)
    (legacyCreditPreviouslyClaimed prescribedFormFiled qualifyingRepaymentOrAdjustment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (legacyCreditPreviouslyClaimed ∧ prescribedFormFiled ∧ qualifyingRepaymentOrAdjustment)

/-- I-3, s. 1029.8.36.0.106.14. Classifies deemed paid amounts for older credit repayment. -/
def legacyBiofuelDeemedRepaymentGateway (law : Applicability)
    (corporationPersonOrPartnership amountMeets10613Deeming : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporationPersonOrPartnership ∧ amountMeets10613Deeming)

/-- I-3, s. 1029.8.36.0.106.15. Identifies participants in yearly associated group. -/
def biofuelAssociatedGroupGateway (law : Applicability)
    (corporation meetsStatutoryAssociationAndActivityCriteria : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ meetsStatutoryAssociationAndActivityCriteria)

/-- I-3, s. 1029.8.36.0.106.16. Identifies post-March 2023 mixed storage for tax attribution. -/
def postMarch2023MixedStorageTaxGateway (law : Applicability)
    (qualifiedCorporation quebecEligibleFuel classifiedMixedStorage : Prop)
    (date : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ quebecEligibleFuel ∧ classifiedMixedStorage ∧ 20230331 < date)

/-- I-3, s. 1029.8.36.0.106.17. Identifies claimant and documentation for post-2023 credit. -/
def biofuelCreditFilingGateway (law : Applicability)
    (qualifiedCorporation attachedRequiredDocuments : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ attachedRequiredDocuments)

/-- I-3, s. 1029.8.36.0.106.18. Identifies quantity subject to specialized tax treatment. -/
def biofuelEligibleQuantityAdjustmentScope (law : Applicability)
    (monthlyQuantity classifiedUnder10617ParagraphA : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (monthlyQuantity ∧ classifiedUnder10617ParagraphA)

/-- I-3, s. 1029.8.36.0.106.19. Applies three statutory monetary tiers using certified tax inputs. -/
def biofuelCreditRateTiers (law : Applicability)
    (difference certifiedReductionFraction certifiedHeatingValue perLitreCredit : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (perLitreCredit = difference * (if certifiedReductionFraction ≤ 45/100 then 30/(45/100) * certifiedReductionFraction else if certifiedReductionFraction ≤ 70/100 then 30 + 30/(25/100) * (certifiedReductionFraction - 45/100) else 60 + 65/(30/100) * (certifiedReductionFraction - 70/100)) * certifiedHeatingValue / 1000000)

/-- I-3, s. 1029.8.36.0.106.20. Identifies large-project exclusion from monthly credit. -/
def biofuelLargeProjectCreditExclusion (law : Applicability)
    (productionFromEligibleLargeProjectActivities : Prop)
    (applicationDate certificateEffectiveDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (productionFromEligibleLargeProjectActivities ∧ (20180327 < applicationDate ∨ 20180327 < certificateEffectiveDate))

/-- I-3, s. 1029.8.36.0.106.21. Aggregates statutory amounts reducing the post-2023 credit. -/
def biofuelCreditReductionSum (law : Applicability)
    (classifiedAmounts : List Rat)
    (aggregate : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (aggregate = classifiedAmounts.foldl (· + ·) 0)

/-- I-3, s. 1029.8.36.0.106.22. Identifies qualifying later-year restoration branch. -/
def biofuelSubsequentRepaymentGateway (law : Applicability)
    (earlierCreditUnder10617 filedPrescribedForm qualifyingRepaymentOrAdjustment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (earlierCreditUnder10617 ∧ filedPrescribedForm ∧ qualifyingRepaymentOrAdjustment)

/-- I-3, s. 1029.8.36.0.106.23. Identifies deemed payments for credit restoration. -/
def biofuelDeemedRepaymentGateway (law : Applicability)
    (amountUnder10622 meetsStatutoryDeeming : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (amountUnder10622 ∧ meetsStatutoryDeeming)

/-- I-3, s. 1029.8.36.0.107. Identifies statutory threshold-balance definition. -/
def lodgingExpenseThresholdBalanceGate (law : Applicability)
    (corporation fiscalYear eligibleExpenseThreshold : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ fiscalYear ∧ eligibleExpenseThreshold)

/-- I-3, s. 1029.8.36.0.107.1. Identifies a component of the threshold balance. -/
def lodgingThresholdComponentGateway (law : Applicability)
    (balanceUnder107 qualifyingComponent : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (balanceUnder107 ∧ qualifyingComponent)

/-- I-3, s. 1029.8.36.0.108. Identifies work covered by accommodation expenditure rules. -/
def eligibleLodgingWorkGateway (law : Applicability)
    (qualifiedTouristAccommodation qualifiedCorporation eligibleWork : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedTouristAccommodation ∧ qualifiedCorporation ∧ eligibleWork)

/-- I-3, s. 1029.8.36.0.109. Identifies claimant's Québec activity and exemption status. -/
def quebecLodgingCorporationCreditGateway (law : Applicability)
    (businessInQuebec quebecEstablishment excludedCorporation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (businessInQuebec ∧ quebecEstablishment ∧ ¬ excludedCorporation)

/-- I-3, s. 1029.8.36.0.110. Sets $750,000 for partnership or unassociated claimant and apportioned amount or zero for associated claimant. -/
def lodgingExpenditureLimit (law : Applicability)
    (partnershipOrUnassociated : Bool)
    (attributedByAgreement : Option Rat)
    (limit : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (limit = (if partnershipOrUnassociated then 750000 else attributedByAgreement.getD 0))

/-- I-3, s. 1029.8.36.0.111. Models joint allocation agreement gateway. -/
def lodgingAssociatedGroupAgreementGate (law : Applicability)
    (allRelevantCorporations agreedAllocation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (allRelevantCorporations ∧ agreedAllocation)

/-- I-3, s. 1029.8.36.0.112. Identifies missing agreement obligations in associated group. -/
def lodgingAllocationDefaultGate (law : Applicability)
    (groupMember failedRequiredAgreementCondition : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (groupMember ∧ failedRequiredAgreementCondition)

/-- I-3, s. 1029.8.36.0.113. Identifies branch overriding ordinary associated allocations. -/
def lodgingAssociatedFiscalYearOverrideGate (law : Applicability)
    (groupMember specialTaxYearConfiguration : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (groupMember ∧ specialTaxYearConfiguration)

/-- I-3, s. 1029.8.36.0.114. Deems corporations associated where a main purpose of separation is obtaining or increasing this credit. -/
def lodgingAntiFragmentationDeeming (law : Applicability)
    (separateExistenceMainPurposeStartsOrIncreasesCredit deemedAssociated : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (separateExistenceMainPurposeStartsOrIncreasesCredit → deemedAssociated)

/-- I-3, s. 1029.8.36.0.115. Identifies eligible expense subject to credit adjustment. -/
def lodgingCreditExpenseAdjustmentGate (law : Applicability)
    (computesUnder109 expenseRequiresStatutoryAdjustment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (computesUnder109 ∧ expenseRequiresStatutoryAdjustment)

/-- I-3, s. 1029.8.36.0.116. Identifies compensation received or available by person or partnership. -/
def lodgingExternalAssistanceGateway (law : Applicability)
    (qualifiedExpense qualifyingOtherAssistance : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedExpense ∧ qualifyingOtherAssistance)

/-- I-3, s. 1029.8.36.0.117. Identifies prior credit and subsequent qualifying repayment. -/
def lodgingCreditRepaymentGateway (law : Applicability)
    (previousDeemedPaymentUnder109 repaidRelevantAssistance : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (previousDeemedPaymentUnder109 ∧ repaidRelevantAssistance)

/-- I-3, s. 1029.8.36.0.117.1. Identifies assistance or corporation's share affected by follow-on treatment. -/
def lodgingAssistanceAdditionalEventGateway (law : Applicability)
    (governmentOrNongovernmentAssistance taxableShareClassified : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (governmentOrNongovernmentAssistance ∧ taxableShareClassified)

/-- I-3, s. 1029.8.36.0.118. Applies deemed repayment for section 117 purposes. -/
def lodgingDeemedAssistanceRepayment (law : Applicability)
    (coveredCorporationOrPartnership meetsRepaymentDeemingConditions : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredCorporationOrPartnership ∧ meetsRepaymentDeemingConditions)

/-- I-3, s. 1029.8.36.0.119. Identifies compliance certificate in relation to eligible property. -/
def qualifiedPropertyCertificateGateway (law : Applicability)
    (qualifiedProperty certificateIssuedToCorporation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedProperty ∧ certificateIssuedToCorporation)

/-- I-3, s. 1029.8.36.0.120. Identifies certified claimant eligible in principle. -/
def certificationCreditEligibilityGateway (law : Applicability)
    (qualifiedCorporation validCertificateForYear filedDocuments : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ validCertificateForYear ∧ filedDocuments)

/-- I-3, s. 1029.8.36.0.121. Identifies deemed payment under credit calculation. -/
def certificationDeemedPaymentGateway (law : Applicability)
    (deemedPaymentUnderDivision applicableYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deemedPaymentUnderDivision ∧ applicableYear)

/-- I-3, s. 1029.8.36.0.122. Identifies certification expenses for statutory reduction. -/
def certificationCostAdjustmentsGateway (law : Applicability)
    (qualifiedCorporation certificationCost subjectToReduction : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ certificationCost ∧ subjectToReduction)

/-- I-3, s. 1029.8.36.0.123. Models legal repayment before January 1, 2018. -/
def certificationRepaymentCutoff (law : Applicability)
    (legalRepayment : Prop)
    (date : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (legalRepayment ∧ date < 20180101)

/-- I-3, s. 1029.8.36.0.124. Identifies certification assistance deemed repaid. -/
def certificationDeemedRepaymentGateway (law : Applicability)
    (amountRelevantTo123 statutoryDeemedRepayment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (amountRelevantTo123 ∧ statutoryDeemedRepayment)

/-- I-3, s. 1029.8.36.0.125. Identifies third-party assistance affecting credit. -/
def certificationThirdPartyAssistanceGateway (law : Applicability)
    (eligibleCertificationCost otherPersonOrPartnershipObtainsAssistance : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (eligibleCertificationCost ∧ otherPersonOrPartnershipObtainsAssistance)

/-- I-3, s. 1029.8.36.4. Identifies apparent-payment cost category. -/
def designOutsideConsultantApparentPaymentGateway (law : Applicability)
    (qualifiedOutsideConsultant paidOrPayable coveredUseOfPremisesOrEquipment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedOutsideConsultant ∧ paidOrPayable ∧ coveredUseOfPremisesOrEquipment)

/-- I-3, s. 1029.8.36.5. Identifies certified corporation for annual design credit. -/
def designCorporationAnnualCertificateGateway (law : Applicability)
    (qualifiedCorporation ministerIssuedYearCertificate : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ ministerIssuedYearCertificate)

/-- I-3, s. 1029.8.36.6. Identifies certified partnership fiscal period. -/
def designPartnershipAnnualCertificateGateway (law : Applicability)
    (qualifiedPartnership ministerIssuedFiscalPeriodCertificate : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedPartnership ∧ ministerIssuedFiscalPeriodCertificate)

/-- I-3, s. 1029.8.36.7. Identifies partial-year certification for corporation. -/
def designCorporationPartYearCertificateGateway (law : Applicability)
    (qualifiedCorporation ministerIssuedPartYearCertificate : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ ministerIssuedPartYearCertificate)

/-- I-3, s. 1029.8.36.7.1. Identifies partial-period partnership certification. -/
def designPartnershipPartPeriodCertificateGateway (law : Applicability)
    (qualifiedPartnership ministerIssuedPartPeriodCertificate : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedPartnership ∧ ministerIssuedPartPeriodCertificate)

/-- I-3, s. 1029.8.36.7.2. Identifies qualifying replacement employee condition. -/
def replacementEmployeeDesignCreditGateway (law : Applicability)
    (employeeReplacedCoveredWorker withinRelevantYearOrPeriod : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (employeeReplacedCoveredWorker ∧ withinRelevantYearOrPeriod)

/-- I-3, s. 1029.8.36.10. Identifies claimant subject to asset-based design rate. -/
def designCreditAssetBandGateway (law : Applicability)
    (claimantUnderListedCreditProvision computedRelevantAssets : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (claimantUnderListedCreditProvision ∧ computedRelevantAssets)

/-- I-3, s. 1029.8.36.11. Identifies statutory adjustment to qualifying assets. -/
def designCreditAssetComputationGateway (law : Applicability)
    (calculatingAssetsUnder3610 qualifyingAdjustment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (calculatingAssetsUnder3610 ∧ qualifyingAdjustment)

/-- I-3, s. 1029.8.36.12. Identifies associated entity whose assets affect threshold. -/
def designAssociatedAssetsGateway (law : Applicability)
    (entityAssociatedDuringYearOrPeriod coveredAssetAggregation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (entityAssociatedDuringYearOrPeriod ∧ coveredAssetAggregation)

/-- I-3, s. 1029.8.36.15. Identifies special asset measurement case. -/
def designSpecialAssetMeasurementGateway (law : Applicability)
    (claimantUnder365Or367 specialAssetContext : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (claimantUnder365Or367 ∧ specialAssetContext)

/-- I-3, s. 1029.8.36.18. Identifies reduction of otherwise eligible credit. -/
def designCreditAssistanceAdjustmentGate (law : Applicability)
    (qualifiedCorporation otherwiseCreditableAmount reductionApplies : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ otherwiseCreditableAmount ∧ reductionApplies)

/-- I-3, s. 1029.8.36.18.1. Identifies adjusted design contract computation. -/
def designContractCreditAdjustmentGateway (law : Applicability)
    (qualifiedCorporation eligibleDesignContract adjustmentApplies : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ eligibleDesignContract ∧ adjustmentApplies)

/-- I-3, s. 1029.8.36.18.2. Identifies contract assistance adjustment involving consultant. -/
def designConsultantThirdPartyAssistanceGateway (law : Applicability)
    (contractWithOutsideConsultant designActivity assistanceObtainedOrAvailable : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (contractWithOutsideConsultant ∧ designActivity ∧ assistanceObtainedOrAvailable)

/-- I-3, s. 1029.8.36.18.3. Identifies assistance tied to eligible worker employment. -/
def designEmploymentThirdPartyAssistanceGateway (law : Applicability)
    (employedAsQualifiedDesignerOrCoveredWorker qualifiedCorporationOrPartnership assistanceObtainedOrAvailable : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (employedAsQualifiedDesignerOrCoveredWorker ∧ qualifiedCorporationOrPartnership ∧ assistanceObtainedOrAvailable)

/-- I-3, s. 1029.8.36.20. Identifies repayment applying corporate credit rule. -/
def designCorporateRepaymentGateway (law : Applicability)
    (qualifiedCorporationOrOutsideConsultant legalRepayment duringRepaymentYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporationOrOutsideConsultant ∧ legalRepayment ∧ duringRepaymentYear)

/-- I-3, s. 1029.8.36.21. Identifies qualifying fiscal period repayment. -/
def designPartnershipRepaymentGateway (law : Applicability)
    (qualifiedPartnershipOrOutsideConsultant legalRepayment duringRepaymentPeriod : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedPartnershipOrOutsideConsultant ∧ legalRepayment ∧ duringRepaymentPeriod)

/-- I-3, s. 1029.8.36.22. Identifies corporate partner’s treatment of repayment period. -/
def designCorporatePartnerRepaymentGateway (law : Applicability)
    (qualifiedCorporationMemberOfPartnership qualifyingRepaymentPeriod : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporationMemberOfPartnership ∧ qualifyingRepaymentPeriod)

/-- I-3, s. 1029.8.36.23. Identifies legal repayment under separate corporate rule. -/
def designCorporateLegalRepaymentGateway (law : Applicability)
    (qualifiedCorporation paysUnderLegalObligation duringRepaymentYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ paysUnderLegalObligation ∧ duringRepaymentYear)

/-- I-3, s. 1029.8.36.23.1. Identifies partnership legal repayment case. -/
def designPartnershipLegalRepaymentGateway (law : Applicability)
    (qualifiedPartnership paysUnderLegalObligation duringRepaymentPeriod : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedPartnership ∧ paysUnderLegalObligation ∧ duringRepaymentPeriod)

/-- I-3, s. 1029.8.36.23.2. Identifies corporate member of partnership for related repayment rule. -/
def designPartnerLegalRepaymentGateway (law : Applicability)
    (qualifiedCorporationMember qualifyingPartnershipRepaymentPeriod : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporationMember ∧ qualifyingPartnershipRepaymentPeriod)

/-- I-3, s. 1029.8.36.24. Identifies deemed repayments for first set of restoration rules. -/
def designFirstRepaymentDeemingGateway (law : Applicability)
    (relevantUnder3620To3622 statutoryDeemedPayment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (relevantUnder3620To3622 ∧ statutoryDeemedPayment)

/-- I-3, s. 1029.8.36.25. Identifies deemed repayments for second set of rules. -/
def designSecondRepaymentDeemingGateway (law : Applicability)
    (relevantUnder3623To36232 statutoryDeemedPayment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (relevantUnder3623To36232 ∧ statutoryDeemedPayment)

/-- I-3, s. 1029.8.36.26. Reduces expenditure for sections 36.5 and 36.6 by classified amount. -/
def designExpenditureReduction (law : Applicability)
    (otherwiseExpenditure reduction adjustedExpenditure : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (adjustedExpenditure = otherwiseExpenditure - reduction)

/-- I-3, s. 1029.8.36.52. Aggregates classified Part III.12 credit components. -/
def partIII12TaxCreditAggregate (law : Applicability)
    (amounts : List Rat)
    (aggregate : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (aggregate = amounts.foldl (· + ·) 0)

/-- I-3, s. 1029.8.36.53. Excludes exempt taxpayers from credit deeming. -/
def partIII12DeemedPaymentGateway (law : Applicability)
    (taxpayerExempt satisfiesOtherConditions : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ taxpayerExempt ∧ satisfiesOtherConditions)

/-- I-3, s. 1029.8.36.53.20.1. Identifies eligibility period definition scope. -/
def qualifiedFinancingEligibilityPeriodGate (law : Applicability)
    (qualifiedFinancing eligibleTaxpayerOrPartnership : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedFinancing ∧ eligibleTaxpayerOrPartnership)

/-- I-3, s. 1029.8.36.53.20.2. Credits 40 percent of paid eligible financing expenses. -/
def qualifiedFinancingStandaloneCredit (law : Applicability)
    (eligibleTaxpayer prescribedFormFiled : Prop)
    (paidEligibleExpenses deemedPaid : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (eligibleTaxpayer ∧ prescribedFormFiled ∧ deemedPaid = paidEligibleExpenses * (40/100))

/-- I-3, s. 1029.8.36.53.20.3. Identifies corporate or individual member eligible for allocated amount. -/
def qualifiedFinancingPartnerGateway (law : Applicability)
    (memberAtFiscalPeriodEnd qualifiedPartnership prescribedFormFiled : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (memberAtFiscalPeriodEnd ∧ qualifiedPartnership ∧ prescribedFormFiled)

/-- I-3, s. 1029.8.36.53.20.4. Identifies adjustments to creditable financing expenses. -/
def qualifiedFinancingExpenseAdjustmentGateway (law : Applicability)
    (eligibleExpenses classifiedAssistanceOrOtherAdjustment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (eligibleExpenses ∧ classifiedAssistanceOrOtherAdjustment)

/-- I-3, s. 1029.8.36.53.20.5. Identifies assistance passed through other parties. -/
def qualifiedFinancingThirdPartyAssistanceGate (law : Applicability)
    (taxpayerOrPartnershipEligibleExpense assistanceAvailableToOther : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (taxpayerOrPartnershipEligibleExpense ∧ assistanceAvailableToOther)

/-- I-3, s. 1029.8.36.53.20.6. Models repayment by taxpayer before 2037 restoring eligible financing expenses. -/
def qualifiedFinancingTaxpayerRepaymentCutoff (law : Applicability)
    (legalRepayment earlierCreditExpenseReduced : Prop)
    (date : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (legalRepayment ∧ earlierCreditExpenseReduced ∧ date < 20370101)

/-- I-3, s. 1029.8.36.53.20.7. Identifies partnership legal repayment before 2037. -/
def qualifiedFinancingPartnershipRepaymentCutoff (law : Applicability)
    (partnershipPaidUnderLegalObligation : Prop)
    (date : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (partnershipPaidUnderLegalObligation ∧ date < 20370101)

/-- I-3, s. 1029.8.36.53.20.8. Identifies eligible partner in repayment period. -/
def qualifiedFinancingPartnerRepaymentGateway (law : Applicability)
    (taxpayerMemberAtRepaymentPeriodEnd : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (taxpayerMemberAtRepaymentPeriodEnd)

/-- I-3, s. 1029.8.36.53.20.9. Identifies deemed assistance repayments for sections 53.20.6–8. -/
def qualifiedFinancingDeemedRepaymentGateway (law : Applicability)
    (repaymentsWithinLinkedSections statutoryDeemingConditions : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (repaymentsWithinLinkedSections ∧ statutoryDeemingConditions)

/-- I-3, s. 1029.8.36.54. Identifies cost relevant to vessel credit apparent payment. -/
def vesselCreditApparentPaymentDefinitionGateway (law : Applicability)
    (personOrPartnership paidOrPayable qualifyingUseCost : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (personOrPartnership ∧ paidOrPayable ∧ qualifyingUseCost)

/-- I-3, s. 1029.8.36.55. Identifies corporation's vessel construction tax credit gateway. -/
def quebecVesselConstructionCreditGateway (law : Applicability)
    (qualifiedCorporation constructsEligibleVesselInQuebec filedRequiredEnclosures : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ constructsEligibleVesselInQuebec ∧ filedRequiredEnclosures)

/-- I-3, s. 1029.8.36.55.1. Identifies corporation's vessel conversion tax credit gateway. -/
def quebecVesselConversionCreditGateway (law : Applicability)
    (qualifiedCorporation convertsEligibleVesselInQuebec filedRequiredEnclosures : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ convertsEligibleVesselInQuebec ∧ filedRequiredEnclosures)

/-- I-3, s. 1029.8.36.56. Identifies barred vessel deemed payment. -/
def vesselCreditBarGateway (law : Applicability)
    (otherwiseEligible statutoryCreditBar : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (otherwiseEligible ∧ statutoryCreditBar)

/-- I-3, s. 1029.8.36.57. Identifies creditable expense class. -/
def vesselExpenseClassificationGateway (law : Applicability)
    (qualifiedCorporation qualifiedConstructionOrConversionExpense : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ qualifiedConstructionOrConversionExpense)

/-- I-3, s. 1029.8.36.58. Identifies assistance affecting vessel construction or conversion. -/
def vesselThirdPartyAssistanceGateway (law : Applicability)
    (eligibleVesselConstructionOrConversion assistanceToPersonOrPartnership : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (eligibleVesselConstructionOrConversion ∧ assistanceToPersonOrPartnership)

/-- I-3, s. 1029.8.36.59.32. Incorporates investment-under-plan definition. -/
def cooperativeInvestmentPlanDefinition (law : Applicability)
    (investmentUnder11291212Paragraph1 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (investmentUnder11291212Paragraph1)

/-- I-3, s. 1029.8.36.59.33. Identifies workers cooperative tax credit claimant. -/
def shareholdingWorkersCooperativeCreditGateway (law : Applicability)
    (qualifiedCooperative shareholdingWorkersCooperative : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCooperative ∧ shareholdingWorkersCooperative)

/-- I-3, s. 1029.8.36.59.33.1. Identifies alternate worker cooperative credit route. -/
def additionalWorkersCooperativeCreditGateway (law : Applicability)
    (qualifiedCooperative shareholdingWorkersCooperative meetsAlternateConditions : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCooperative ∧ shareholdingWorkersCooperative ∧ meetsAlternateConditions)

/-- I-3, s. 1029.8.36.59.34. Identifies deemed payment under the cooperative credit. -/
def cooperativeCreditDeemedPaidGateway (law : Applicability)
    (qualifiedCooperative deemedMinisterPayment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCooperative ∧ deemedMinisterPayment)

/-- I-3, s. 1029.8.36.59.42. Identifies one excluded corporation class. -/
def exemptCorporationExclusion (law : Applicability)
    (corporation exemptUnderBookVIII : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ exemptUnderBookVIII)

/-- I-3, s. 1029.8.36.59.42.1. Identifies transitional amalgamation branch. -/
def post2012AmalgamatedCorporationGateway (law : Applicability)
    (noYearEndedBefore2013 aroseFromQualifyingLaterAmalgamation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (noYearEndedBefore2013 ∧ aroseFromQualifyingLaterAmalgamation)

/-- I-3, s. 1029.8.36.59.43. Annualizes qualified expense of short pre-2013 final tax year. -/
def pre2013ShortYearAnnualizedExpense (law : Applicability)
    (lastYearEndedBefore2013 : Prop)
    (days ordinaryExpense adjustedExpense : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (lastYearEndedBefore2013 ∧ 0 < days ∧ days < 365 ∧ adjustedExpense = ordinaryExpense * 365 / days)

/-- I-3, s. 1029.8.36.59.44. Identifies claimant and filing condition for covered credit. -/
def qualifiedCorporationExpenseCreditGate (law : Applicability)
    (qualifiedCorporation filedPrescribedFormWithReturn : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ filedPrescribedFormWithReturn)

/-- I-3, s. 1029.8.36.59.45. Identifies adjustments for deemed payment calculation. -/
def resourceToExpenseCreditAdjustmentGateway (law : Applicability)
    (creditUnder5944 statutoryAdjustmentApplies : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (creditUnder5944 ∧ statutoryAdjustmentApplies)

/-- I-3, s. 1029.8.36.59.46. Identifies third-party assistance affecting expense credit. -/
def corporateExpenseThirdPartyAssistanceGate (law : Applicability)
    (qualifiedCorporateExpense personOrPartnershipAssistance : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporateExpense ∧ personOrPartnershipAssistance)

/-- I-3, s. 1029.8.36.59.47. Models legal repayment before 2018 for expense credit. -/
def corporateExpenseCreditRepaymentCutoff (law : Applicability)
    (legalRepayment : Prop)
    (date : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (legalRepayment ∧ date < 20180101)

/-- I-3, s. 1029.8.36.59.48. Identifies deemed repayments under expense program. -/
def corporateExpenseDeemedRepaymentGateway (law : Applicability)
    (coveredUnder5947 meetsDeemingConditions : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredUnder5947 ∧ meetsDeemingConditions)

/-- I-3, s. 1029.8.36.59.49. Identifies eligible contribution in relevant calendar year. -/
def employeeContributionEligibilityGateway (law : Applicability)
    (qualifiedCorporationOrPartnership calendarYear eligibleContributionType : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporationOrPartnership ∧ calendarYear ∧ eligibleContributionType)

/-- I-3, s. 1029.8.36.59.49.1. Identifies standalone branch of paid-up capital attribution. -/
def standaloneCorporatePaidUpCapitalGateway (law : Applicability)
    (corporation associated : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ ¬ associated)

/-- I-3, s. 1029.8.36.59.49.2. Identifies statutory treatment of corporate paid-up capital. -/
def paidUpCapitalCalculationGateway (law : Applicability)
    (calculationUnder59491 statutoryAdjustment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (calculationUnder59491 ∧ statutoryAdjustment)

/-- I-3, s. 1029.8.36.59.49.3. Identifies corporation in relevant associated group. -/
def associatedGroupDefinitionGateway (law : Applicability)
    (corporation meetsAssociationConditionsInYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ meetsAssociationConditionsInYear)

/-- I-3, s. 1029.8.36.59.50. Identifies filing condition for contribution credit. -/
def employeeContributionCreditFilingGateway (law : Applicability)
    (qualifiedCorporation prescribedFormWithReturn : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedCorporation ∧ prescribedFormWithReturn)

/-- I-3, s. 1029.8.36.59.51. Caps per-employee annual expenses using positive statutory rates. -/
def employeeContributionExpenseCaps (law : Applicability)
    (eligibleRate specifiedRate qualifiedExpense specifiedExpense : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (0 < eligibleRate ∧ 0 < specifiedRate ∧ qualifiedExpense ≤ 1875/eligibleRate ∧ specifiedExpense ≤ 1250/specifiedRate)

/-- I-3, s. 1029.8.36.59.52. Identifies expense adjustment in contribution credit. -/
def employeeContributionCreditReductionGateway (law : Applicability)
    (deemedPaymentUnder5950 coveredExpenseReduction : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deemedPaymentUnder5950 ∧ coveredExpenseReduction)

/-- I-3, s. 1029.8.36.59.53. Identifies external assistance affecting eligible employee contribution expense. -/
def employeeContributionThirdPartyAssistanceGate (law : Applicability)
    (qualifiedOrSpecifiedExpense qualifyingOtherAssistance : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifiedOrSpecifiedExpense ∧ qualifyingOtherAssistance)

end QuebecLaw.TaxationAct.Provisions6041To6240
