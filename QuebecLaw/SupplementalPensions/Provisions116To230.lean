import Std.Internal.Rat

namespace QuebecLaw.SupplementalPensions.Provisions116To230

open Std.Internal

/-- The caller verifies the edition and any governing transitional rules for the facts. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

inductive FundingDeficiency where
  | technical | stabilization | improvement
  deriving DecidableEq

/-- R-15.1, s. 90. Bars ending the spouse pension solely for the listed new relationships. -/
def spousePensionContinues (law : Applicability)
    (remarried civilUnion conjugalRelationship ceasedSolelyForStatus : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((remarried ∨ civilUnion ∨ conjugalRelationship) → ¬ ceasedSolelyForStatus)

/-- R-15.1, s. 90.1. Models the basic plan and person gates for variable benefits. -/
def definedContributionVariableBenefitGateway (law : Applicability)
    (definedContribution allowedByPlan formerActiveMember spouseOfDeceasedMember : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (definedContribution ∧ allowedByPlan ∧ (formerActiveMember ∨ spouseOfDeceasedMember))

/-- R-15.1, s. 90.2. Identifies beneficiaries for a plan-provided variable payment life pension. -/
def lifePensionEligibilityGateway (law : Applicability)
    (definedContribution allowedByPlan formerActiveMember spouseOfDeceasedMember : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (definedContribution ∧ allowedByPlan ∧ (formerActiveMember ∨ spouseOfDeceasedMember))

/-- R-15.1, s. 90.3. Specifies the destination for payment under section 90.2. -/
def lifePensionFundDestination (law : Applicability)
    (pensionUnder902 goesToPlanVariablePaymentFund : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (pensionUnder902 → goesToPlanVariablePaymentFund)

/-- R-15.1, s. 90.4. A variable payment life pension fund leaves plan type unchanged. -/
def planTypePreserved (law : Applicability)
    (before after : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (before = after)

/-- R-15.1, s. 90.5. Requires regulatory valuation. -/
def variableFundValuation (law : Applicability)
    (valuedUnderPrescribedRules : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (valuedUnderPrescribedRules)

/-- R-15.1, s. 90.6. Transfers between multiple funds depend on prescribed conditions. -/
def interFundTransfer (law : Applicability)
    (fundCount : Nat)
    (transferPermittedUnderRegulation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (1 < fundCount ∧ transferPermittedUnderRegulation)

/-- R-15.1, s. 90.7. Classifies variable life pension as retirement pension with variable periodic payments. -/
def periodicAmountMayVary (law : Applicability)
    (retirementPension periodicVariationPermitted : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (retirementPension ∧ periodicVariationPermitted)

/-- R-15.1, s. 90.8. Excludes section 58 lifetime exceptions for the fund’s pensions. -/
def lifetimeExceptionExcluded (law : Applicability)
    (variableLifeFundPension reliesOnSection58Exception : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (variableLifeFundPension → ¬ reliesOnSection58Exception)

/-- R-15.1, s. 90.9. Requires a ten-year payment guarantee option. -/
def requiredTenYearOption (law : Applicability)
    (offersTenYearGuarantee : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (offersTenYearGuarantee)

/-- R-15.1, s. 90.10. Status fixed at qualifying benefit commencement. -/
def spousalStatusDate (law : Applicability)
    (statutoryBenefitStart spouseStatusDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (spouseStatusDate = statutoryBenefitStart)

/-- R-15.1, s. 90.11. Requires prescribed rules for redetermination. -/
def lifePensionRedetermination (law : Applicability)
    (redeterminationUnder891 compliedWithRegulation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (redeterminationUnder891 → compliedWithRegulation)

/-- R-15.1, s. 90.12. Requires prescribed standards for variable payment life funds. -/
def variableFundRequirements (law : Applicability)
    (compliesWithPrescribedFundRequirements : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (compliesWithPrescribedFundRequirements)

/-- R-15.1, s. 90.13. Prohibits dividing the fund itself. -/
def indivisibleVariableFund (law : Applicability)
    (variableFund divided : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (variableFund → ¬ divided)

/-- R-15.1, s. 90.14. Identifies the multi-employer withdrawal and fund snapshot. -/
def multiEmployerWithdrawalFundGate (law : Applicability)
    (withdrawalFromMultiEmployerPlan fundIncludedAtWithdrawal : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (withdrawalFromMultiEmployerPlan ∧ fundIncludedAtWithdrawal)

/-- R-15.1, s. 90.15. Identifies termination with variable fund assets and benefits. -/
def terminationFundValuationGate (law : Applicability)
    (planTerminated variableFundIncluded : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (planTerminated ∧ variableFundIncluded)

/-- R-15.1, s. 90.16. Applies the subdivision to the specified fund winding-up. -/
def windUpSubdivisionGate (law : Applicability)
    (planTerminated windingUpVariableFundWithinPlan : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (planTerminated ∧ windingUpVariableFundWithinPlan)

/-- R-15.1, s. 90.17. Requires ongoing pensions until the benefit-payment date. -/
def continueFundPensions (law : Applicability)
    (awaitingBenefitPayment continuesPensionPayments : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (awaitingBenefitPayment → continuesPensionPayments)

/-- R-15.1, s. 90.18. Applies prescribed valuation and payment rules. -/
def fundWindUpPaymentRegulation (law : Applicability)
    (payingWindUpBenefits followedPrescribedValuationAndConditions : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (payingWindUpBenefits → followedPrescribedValuationAndConditions)

/-- R-15.1, s. 90.19. Identifies amendment and termination procedure potentially governing the fund. -/
def amendmentTerminationProcedureGateway (law : Applicability)
    (requiredProcedureForVariableFund : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (requiredProcedureForVariableFund)

/-- R-15.1, s. 90.20. Models the conditions for the section 146.3 consultation exemption. -/
def surplusAmendmentConsultationExemption (law : Applicability)
    (amendsSurplusAppropriationOrAllocation atEstablishmentAmendment identicalEffectForBeneficiaries : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (amendsSurplusAppropriationOrAllocation ∧ atEstablishmentAmendment ∧ identicalEffectForBeneficiaries)

/-- R-15.1, s. 91.1. Baseline conditions for replacement in whole or part. -/
def pensionReplacementGateway (law : Applicability)
    (memberOrSpouse entitledToPension meetsPrescribedConditions : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (memberOrSpouse ∧ entitledToPension ∧ meetsPrescribedConditions)

/-- R-15.1, s. 92. Personal and regulatory conditions for this replacement entitlement. -/
def replacementAnnuityGateway (law : Applicability)
    (memberOrSpouse entitledToPension prescribedConditions : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (memberOrSpouse ∧ entitledToPension ∧ prescribedConditions)

/-- R-15.1, s. 92.1. Gate for the guarantee election before payment begins. -/
def prePaymentGuaranteeElection (law : Applicability)
    (memberEntitled pensionPaymentStarted longerGuarantee : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (memberEntitled ∧ ¬ pensionPaymentStarted ∧ ¬ longerGuarantee)

/-- R-15.1, s. 93. Permitted elective replacement before first payment. -/
def planPermittedReplacement (law : Applicability)
    (allowsPlanReplacement memberOrSpouse entitled paymentStarted : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (allowsPlanReplacement ∧ memberOrSpouse ∧ entitled ∧ ¬ paymentStarted)

/-- R-15.1, s. 93.1. Bars replacement of the section 67.2 pension. -/
def section672ReplacementBar (law : Applicability)
    (entitledUnder672 attemptsReplacement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (entitledUnder672 → ¬ attemptsReplacement)

/-- R-15.1, s. 94. Identifies a pension plan integrating a public-plan benefit. -/
def integrationWithPublicPlanGate (law : Applicability)
    (normalPensionUsesPublicPlanBenefit : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (normalPensionUsesPublicPlanBenefit)

/-- R-15.1, s. 95. Identifies when estimation of a public plan deduction is needed. -/
def estimatedPublicPlanDeduction (law : Applicability)
    (deductionRequired estimationNecessary : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deductionRequired ∧ estimationNecessary)

/-- R-15.1, s. 96. Bars taking the amendment into account if it reduces the benefit. -/
def publicPlanAmendmentReductionBar (law : Applicability)
    (amendmentWouldReduceBenefit takesAmendmentIntoAccount : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (amendmentWouldReduceBenefit → ¬ takesAmendmentIntoAccount)

/-- R-15.1, s. 97. Precludes reducing the integrated normal pension a second time on the specified basis. -/
def publicPlanSecondReductionBar (law : Applicability)
    (alreadyIntegrated reducedAgainForPublicPlan : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (alreadyIntegrated → ¬ reducedAgainForPublicPlan)

/-- R-15.1, s. 98. Identifies member transfer conditioned on chapter prerequisites. -/
def memberTransferGateway (law : Applicability)
    (member applicableTimeAndConditions : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (member ∧ applicableTimeAndConditions)

/-- R-15.1, s. 99. Ordinary transfer threshold of at least ten years below plan normal age. -/
def ordinaryTransferAgeGateway (law : Applicability)
    (age normalRetirementAge : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (age + 10 ≤ normalRetirementAge)

/-- R-15.1, s. 101. Applies member and beneficiary payment requirements to transferred amounts. -/
def transferredAmountsPaymentConditions (law : Applicability)
    (transferredAmount meetsSections143To146 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (transferredAmount → meetsSections143To146)

/-- R-15.1, s. 102. Models ordinary conditions for refund of transferred amount. -/
def inactiveMemberTransferRefundGate (law : Applicability)
    (ceasedActive requiresPensionPurchase : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ceasedActive ∧ ¬ requiresPensionPurchase)

/-- R-15.1, s. 103. Plan rate must be at least the statutory transferred-amount rate in the ordinary branch. -/
def transferredAmountInterestFloor (law : Applicability)
    (statutoryRate planRate : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (statutoryRate ≤ planRate)

/-- R-15.1, s. 104. Entitlement to purchased pension on commencement subject to the section 67.2 exclusion. -/
def transferPurchasedPensionStarts (law : Applicability)
    (pensionStarts pensionUnder672 coveredTransfer : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (pensionStarts ∧ ¬ pensionUnder672 ∧ coveredTransfer)

/-- R-15.1, s. 105. Identifies computation rule for pensions bought with transfers. -/
def transferredPensionAmountBasis (law : Applicability)
    (purchasedWithTransferredAmounts meetsPrescribedBasis : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (purchasedWithTransferredAmounts → meetsPrescribedBasis)

/-- R-15.1, s. 106. Identifies this member-requested transfer under a general agreement. -/
def transferAgreementGateway (law : Applicability)
    (memberRequested generalTransferAgreement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (memberRequested ∧ generalTransferAgreement)

/-- R-15.1, s. 107. Classifies the formal events relevant to partition. -/
def formalPartitionEvents (law : Applicability)
    (separation divorce annulmentMarriage nonDeathDissolutionCivilUnion annulmentCivilUnion : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (separation ∨ divorce ∨ annulmentMarriage ∨ nonDeathDissolutionCivilUnion ∨ annulmentCivilUnion)

/-- R-15.1, s. 108. Identifies request for a statement in a qualifying proceeding. -/
def partitionApplicationStatementGate (law : Applicability)
    (applicationForListedProceeding : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (applicationForListedProceeding)

/-- R-15.1, s. 109. Identifies amounts subject to restricted uses. -/
def awardedSpousalBenefitUseConstraint (law : Applicability)
    (awardedOnPartitionOrAllowance exceptionByRegulation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (awardedOnPartitionOrAllowance ∧ ¬ exceptionByRegulation)

/-- R-15.1, s. 110. Identifies covered cessation of conjugal relationship. -/
def formerConjugalRelationshipPartitionGateway (law : Applicability)
    (relationshipCeased spouseUnder85Paragraph2 planMember : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (relationshipCeased ∧ spouseUnder85Paragraph2 ∧ planMember)

/-- R-15.1, s. 110.1. Two expense categories potentially recoverable from spouses. -/
def spousalCostRecoveryCategories (law : Applicability)
    (statementCost transferExpense : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (statementCost ∨ transferExpense)

/-- R-15.1, s. 111. Requires written summary for member or eligible employee. -/
def writtenPlanSummary (law : Applicability)
    (eligibleEmployeeOrMember furnishedWrittenSummary : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (eligibleEmployeeOrMember → furnishedWrittenSummary)

/-- R-15.1, s. 111.1. Triggers disclosure for plans directly or indirectly reducing benefits by reference to a public plan. -/
def publicPlanIntegrationDisclosure (law : Applicability)
    (reductionByPublicPlanReference notified : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (reductionByPublicPlanReference → notified)

/-- R-15.1, s. 112. Nine-month annual disclosure deadline. -/
def annualFiscalDisclosureDeadline (law : Applicability)
    (monthsAfterFiscalEnd : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (monthsAfterFiscalEnd ≤ 9)

/-- R-15.1, s. 113. Sixty-day deadline running from committee knowledge. -/
def cessationStatementDeadline (law : Applicability)
    (daysSinceCommitteeLearned : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (daysSinceCommitteeLearned ≤ 60)

/-- R-15.1, s. 113.1. Identifies the association notice trigger. -/
def notificationOfUncertifiedGroup (law : Applicability)
    (formedAssociation representsUncertifiedActiveMembers committeeNotified : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (formedAssociation ∧ representsUncertifiedActiveMembers ∧ committeeNotified)

/-- R-15.1, s. 113.2. Requires informing persons when association requests name and address. -/
def disclosureRequestNotice (law : Applicability)
    (eligibleAssociationRequestsContactDetails informedAffectedPersons : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (eligibleAssociationRequestsContactDetails → informedAffectedPersons)

/-- R-15.1, s. 114. Thirty-day inspection period after written request. -/
def inspectionDeadline (law : Applicability)
    (writtenRequest withinEligibleClass : Prop)
    (days : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (writtenRequest ∧ withinEligibleClass ∧ days ≤ 30)

/-- R-15.1, s. 115. Identifies repeat requests for which free provision is no longer required. -/
def documentFreeCopyLimit (law : Applicability)
    (alreadyProvidedFreeWithin12Months : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (alreadyProvidedFreeWithin12Months)

/-- R-15.1, s. 116. Models the first insured-plan exclusion from the chapter. -/
def insuredPlanChapterExclusion (law : Applicability)
    (insurerPaysAllCosts insurerSatisfiesTerminationRights : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (insurerPaysAllCosts ∧ insurerSatisfiesTerminationRights)

/-- R-15.1, s. 118. Requires valuation when plan becomes effective. -/
def initialActuarialValuationDate (law : Applicability)
    (effectiveDate valuationDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (effectiveDate = valuationDate)

/-- R-15.1, s. 119. Requires filed report for each section 118 valuation. -/
def valuationReportTransmission (law : Applicability)
    (valuationUnder118 deliveredToRetraiteQuebec : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (valuationUnder118 → deliveredToRetraiteQuebec)

/-- R-15.1, s. 119.1. Identifies the alternative annual reporting trigger. -/
def fiscalYearAlternativeFilingGate (law : Applicability)
    (noRequiredValuationAtYearEnd : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (noRequiredValuationAtYearEnd)

/-- R-15.1, s. 120. Requires funding to be based on the filed plan valuation report. -/
def fundingReportBasis (law : Applicability)
    (requestedByCommittee transmittedToRetraiteQuebec fundingBasedOnReport : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (requestedByCommittee ∧ transmittedToRetraiteQuebec ∧ fundingBasedOnReport)

/-- R-15.1, s. 121. Bounds first consideration of funding amendments by the applicable latest date. -/
def considerFundingAmendmentDeadline (law : Applicability)
    (impactOnFunding : Prop)
    (dateConsidered latestStatutoryDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (impactOnFunding ∧ dateConsidered ≤ latestStatutoryDate)

/-- R-15.1, s. 122. Requires certification reflecting plan position at valuation date. -/
def partialValuationCertification (law : Applicability)
    (partialValuation certificationReflectsPositionAtValuation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (partialValuation → certificationReflectsPositionAtValuation)

/-- R-15.1, s. 122.1. Models parallel reductions by the same statutory total. -/
def deductSameValueFromAssetsAndLiabilities (law : Applicability)
    (assets liabilities deduction netAssets netLiabilities : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (netAssets = assets - deduction ∧ netLiabilities = liabilities - deduction)

/-- R-15.1, s. 122.2. Limits included employer letters of credit to 15 percent of liabilities. -/
def letterOfCreditAssetCap (law : Applicability)
    (lettersIncluded liabilities : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (lettersIncluded ≤ liabilities * (15/100))

/-- R-15.1, s. 123. Funding liabilities correspond to classified plan obligations. -/
def fundingLiabilityBasis (law : Applicability)
    (obligations liabilities : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (liabilities = obligations)

/-- R-15.1, s. 124. Models both valuation adjustments and funding ratio with a positive denominator. -/
def fundingAssetAdjustments (law : Applicability)
    (baseAssets improvementPayment liabilities extraObligations assetValue liabilityValue fundingRatio : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (assetValue = baseAssets + improvementPayment ∧ liabilityValue = liabilities + extraObligations ∧ 0 < liabilityValue ∧ fundingRatio = assetValue / liabilityValue)

/-- R-15.1, s. 125. Requires stabilization provision with regulated target. -/
def stabilizationProvision (law : Applicability)
    (hasProvision targetPrescribedByRegulation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (hasProvision ∧ targetPrescribedByRegulation)

/-- R-15.1, s. 126. Requires accepted actuarial principles and perpetual-plan assumption. -/
def fundingMethodRequirements (law : Applicability)
    (acceptedActuarialPrinciples assumesPerpetuity : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (acceptedActuarialPrinciples ∧ assumesPerpetuity)

/-- R-15.1, s. 127. Caps the smoothing horizon at five years. -/
def assetSmoothingMaximum (law : Applicability)
    (years : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (years ≤ 5)

/-- R-15.1, s. 128. Minimum equals the sum of statutory components. -/
def currentServiceContributionFloor (law : Applicability)
    (calculatedRequiredSum currentServiceContribution : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (calculatedRequiredSum ≤ currentServiceContribution)

/-- R-15.1, s. 129. Identifies escalating obligations subject to the valuation rule. -/
def progressiveObligationValuationGate (law : Applicability)
    (obligationUnder123124Or128 increasesUnderPlan : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (obligationUnder123124Or128 ∧ increasesUnderPlan)

/-- R-15.1, s. 130. Records the three statutory funding deficiency categories. -/
def fundingDeficiencyCategories (law : Applicability)
    (category : FundingDeficiency) : Prop :=
  law.verifiedArchivedApplicability ∧ (category = .technical ∨ category = .stabilization ∨ category = .improvement)

/-- R-15.1, s. 131. Technical deficiency as positive excess of liabilities over adjusted assets. -/
def technicalDeficiencyAmount (law : Applicability)
    (liabilities adjustedAssets deficiency : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (deficiency = (if adjustedAssets < liabilities then liabilities - adjustedAssets else 0))

/-- R-15.1, s. 132. Identifies the date and positive excess triggering a stabilization deficiency. -/
def stabilizationDeficiencyGate (law : Applicability)
    (valuationDateEstablished statutoryExcessExists : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (valuationDateEstablished ∧ statutoryExcessExists)

/-- R-15.1, s. 133. Applies the valuation liability interest rate to improvement payments. -/
def improvementPaymentsInterestRate (law : Applicability)
    (rateForPayments rateForLiabilities : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (rateForPayments = rateForLiabilities)

/-- R-15.1, s. 134. Identifies amendment obligations entering improvement liability. -/
def improvementLiabilityGateway (law : Applicability)
    (additionalObligationsFromPlanAmendment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (additionalObligationsFromPlanAmendment)

/-- R-15.1, s. 135. Identifies prior outstanding amortization payments entering the restriction. -/
def priorImprovementAmountsGateway (law : Applicability)
    (priorImprovementLiability remainingPayments : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (priorImprovementLiability ∧ remainingPayments)

/-- R-15.1, s. 136. Splits deficiency into as many amounts as full months. -/
def amortizationAmountCount (law : Applicability)
    (wholeMonths amountCount : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (amountCount = wholeMonths)

/-- R-15.1, s. 137. Models a fixed monthly amount for the relevant fiscal year or part. -/
def fixedMonthlyAmortizationInFiscalYear (law : Applicability)
    (amount : Rat)
    (payments : List Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (∀ payment ∈ payments, payment = amount)

/-- R-15.1, s. 138. Starts amortization at the determining valuation date. -/
def amortizationStart (law : Applicability)
    (determiningValuationDate startDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (startDate = determiningValuationDate)

/-- R-15.1, s. 139. Below 90 percent funding, additional obligations and target stabilization sum are payable next day. -/
def specialImprovementPayment (law : Applicability)
    (fundingWithoutAmendment extraObligations stabilizationTarget payment : Rat)
    (valuationDate dueDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (fundingWithoutAmendment < 9/10 ∧ payment = extraObligations + stabilizationTarget ∧ dueDate = valuationDate + 1)

/-- R-15.1, s. 140. Requires contribution determination in valuation. -/
def currentServiceContributionReport (law : Applicability)
    (actuarialValuation includesCurrentServiceContribution : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (actuarialValuation → includesCurrentServiceContribution)

/-- R-15.1, s. 141. Uses the classified liquidation value of assets for solvency. -/
def solvencyAssetLiquidationBasis (law : Applicability)
    (liquidationValue assets : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (assets = liquidationValue)

/-- R-15.1, s. 142. Models asset and liability adjustments and the solvency ratio with a positive denominator. -/
def solvencyAssetAdjustment (law : Applicability)
    (baseAssets improvementPayment liabilities nextValuationObligations assetValue liabilityValue solvencyRatio : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (assetValue = baseAssets + improvementPayment ∧ liabilityValue = liabilities + nextValuationObligations ∧ 0 < liabilityValue ∧ solvencyRatio = assetValue / liabilityValue)

/-- R-15.1, s. 142.1. Identifies express plan language triggering the solvency rule. -/
def postEmploymentSalaryLinkGate (law : Applicability)
    (planExpresslyLinksPensionToLaterPayProgression : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (planExpresslyLinksPensionToLaterPayProgression)

/-- R-15.1, s. 142.2. Includes the applicable insured refund or benefit value in solvency liabilities. -/
def insuredBenefitLiabilityInclusion (law : Applicability)
    (guaranteedByInsurer includedInSolvencyLiabilities : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (guaranteedByInsurer → includedInSolvencyLiabilities)

/-- R-15.1, s. 142.3. Uses incorporated valuation rules with necessary modifications. -/
def windingUpValuationRulesAdapted (law : Applicability)
    (solvencyValue usesSpecifiedSections211And212And2121 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (solvencyValue → usesSpecifiedSections211And212And2121)

/-- R-15.1, s. 142.4. Applies regulatory funding requirements to covered payments. -/
def annuityPolicyFundingRequirement (law : Applicability)
    (paymentUnderAnnuityPurchasePolicy satisfiesPrescribedFunding : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (paymentUnderAnnuityPurchasePolicy → satisfiesPrescribedFunding)

/-- R-15.1, s. 142.5. Establishment, review and transmission of a compliant written policy. -/
def writtenFundingPolicy (law : Applicability)
    (amendmentAuthority hasWrittenPolicy meetsRegulation regularlyReviewed transmitted : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (amendmentAuthority → (hasWrittenPolicy ∧ meetsRegulation ∧ regularlyReviewed ∧ transmitted))

/-- R-15.1, s. 143. Full payment of the voluntary-contribution component. -/
def fullPaymentForVoluntaryContributions (law : Applicability)
    (voluntaryContributionComponent : Prop)
    (value paid : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (voluntaryContributionComponent ∧ paid = value)

/-- R-15.1, s. 144. Requires actuarial determination on the specified transferable benefits. -/
def actuaryTransferPaymentDetermination (law : Applicability)
    (transferableUnderAgreement actuaryMadeDetermination : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (transferableUnderAgreement → actuaryMadeDetermination)

/-- R-15.1, s. 145. Caps discretionary payment at five percent of QPP maximum pensionable earnings. -/
def smallBenefitDiscretionaryPaymentCap (law : Applicability)
    (otherwiseUnpayable : Prop)
    (payable maximumPensionableEarnings : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (otherwiseUnpayable ∧ payable ≤ maximumPensionableEarnings * (5/100))

/-- R-15.1, s. 145.1. Minimum payout must meet contributions plus statutory additional amount. -/
def paidBenefitMinimum (law : Applicability)
    (contributions statutoryAdditionalAmount paid : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (contributions + statutoryAdditionalAmount ≤ paid)

/-- R-15.1, s. 146. Requires payment and funding of remainder within five years. -/
def unpaidBalanceFundingDeadline (law : Applicability)
    (yearsSinceInitialPayment : Rat)
    (funded paid : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (yearsSinceInitialPayment ≤ 5 ∧ funded ∧ paid)

/-- R-15.1, s. 146.1. Classifies authorized subjects of surplus appropriation during the plan. -/
def surplusAppropriationPurposes (law : Applicability)
    (contributionRefundOrPayment amendmentObligation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (contributionRefundOrPayment ∨ amendmentObligation)

/-- R-15.1, s. 146.2. Requires grouping the surplus terms in an identifiable section. -/
def groupSurplusProvisions (law : Applicability)
    (surplusAppropriationProvisions groupedInIdentifiableSection : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (surplusAppropriationProvisions → groupedInIdentifiableSection)

/-- R-15.1, s. 146.3. Requires information and consultation before the specified amendment. -/
def preAmendmentConsultation (law : Applicability)
    (amendmentUnder1462 informedMembersAndBeneficiaries consultedMembersAndBeneficiaries : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (amendmentUnder1462 → (informedMembersAndBeneficiaries ∧ consultedMembersAndBeneficiaries))

/-- R-15.1, s. 146.4. Requires consultation notice to each member and beneficiary. -/
def consultationWrittenNotice (law : Applicability)
    (upcomingConsultation noticeSentToEveryMemberAndBeneficiary : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (upcomingConsultation → noticeSentToEveryMemberAndBeneficiary)

/-- R-15.1, s. 146.5. Computes the thirty-percent opposition threshold without division. -/
def oppositionThreshold (law : Applicability)
    (population opposed : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (population > 0 ∧ opposed ≤ population ∧ 100 * opposed ≥ 30 * population)

/-- R-15.1, s. 146.5.1. Identifies the employer subject to the additional notice rule. -/
def employerNoticeGateway (law : Applicability)
    (mustSendOrPublish1464Notice delegatedPowers : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (mustSendOrPublish1464Notice ∧ ¬ delegatedPowers)

/-- R-15.1, s. 146.6. Identifies plans subject to the subdivision’s appropriation rule. -/
def surplusFundingScope (law : Applicability)
    (chapterXApplies targetBenefitPlan : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (chapterXApplies ∧ ¬ targetBenefitPlan)

/-- R-15.1, s. 146.7. Uses the lesser of two statutory valuation amounts. -/
def surplusUseMaximum (law : Applicability)
    (firstStatutoryAmount secondStatutoryAmount maximumUse : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (maximumUse = (if firstStatutoryAmount < secondStatutoryAmount then firstStatutoryAmount else secondStatutoryAmount))

/-- R-15.1, s. 146.8. Requires first application according to specified plan priority. -/
def surplusFiscalYearPriority (law : Applicability)
    (surplusUsable followsPlanPriority : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (surplusUsable → followsPlanPriority)

end QuebecLaw.SupplementalPensions.Provisions116To230
