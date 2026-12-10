import Std

namespace QuebecLaw.SupplementalPensions.Exemptions119To170

/-- R-15.1, r. 7, s. 90. Models statement presentation of member contributions. -/
def contributionsWithoutTypeInStatements (verifiedApplicableVersion : Prop)
    (benefitStatement memberContributionsShown classifiedAsServiceOrAmortization : Prop) : Prop :=
  verifiedApplicableVersion ∧ (benefitStatement → memberContributionsShown ∧ ¬ classifiedAsServiceOrAmortization)

/-- R-15.1, r. 7, s. 91. Models both funding levels in the statement. -/
def annualStatementBothFundingLevels (verifiedApplicableVersion : Prop)
    (annualStatementSecondPart fundingWithIndexation fundingWithoutIndexation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (annualStatementSecondPart → fundingWithIndexation ∧ fundingWithoutIndexation)

/-- R-15.1, r. 7, s. 92. Models the two additional annual agenda items. -/
def annualMeetingRetentionRiskAgenda (verifiedApplicableVersion : Prop)
    (planAllowsMaintainingBenefitsAfterWithdrawal mainRisksOnAgenda lastYearMitigationOnAgenda : Prop) : Prop :=
  verifiedApplicableVersion ∧ (planAllowsMaintainingBenefitsAfterWithdrawal → mainRisksOnAgenda ∧ lastYearMitigationOnAgenda)

/-- R-15.1, r. 7, s. 93. Models timing of the valuation under Act section 118 first paragraph subparagraph 2. -/
def valuationFiscalYearEnd (verifiedApplicableVersion : Prop)
    (ordinaryActuarialValuation : Prop) (valuationDay fiscalYearEndDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (ordinaryActuarialValuation → valuationDay = fiscalYearEndDay)

/-- R-15.1, r. 7, s. 94. Models the additional funding-level disclosures. -/
def actuarialReportFundingLevels (verifiedApplicableVersion : Prop)
    (valuationReport fundingWithIndexation fundingWithoutIndexation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (valuationReport → fundingWithIndexation ∧ fundingWithoutIndexation)

/-- R-15.1, r. 7, s. 95. Models reporting of funding policy criteria and maintenance determination. -/
def actuarialReportRetentionCriteria (verifiedApplicableVersion : Prop)
    (currentOrPotentialMaintenance reportIdentifiesPolicyCriteria determinesMaintenanceAtValuationDate : Prop) : Prop :=
  verifiedApplicableVersion ∧ (currentOrPotentialMaintenance → reportIdentifiesPolicyCriteria ∧ determinesMaintenanceAtValuationDate)

/-- R-15.1, r. 7, s. 96. Models the cross-reference for the maximum surplus available. -/
def actuarialReportAppropriationMaximum (verifiedApplicableVersion : Prop)
    (actuarialReportUnderAct118FirstParagraph5 : Prop) (reportedMaximum section111Maximum : Nat) : Prop :=
  verifiedApplicableVersion ∧ (actuarialReportUnderAct118FirstParagraph5 → reportedMaximum = section111Maximum)

/-- R-15.1, r. 7, s. 97. Models the deadline and existence of notification. -/
def memberContributionChangeNotice (verifiedApplicableVersion : Prop)
    (changeFromValuation notifiedRequiredRecipients : Prop) (daysAfterReport : Nat) : Prop :=
  verifiedApplicableVersion ∧ (changeFromValuation → notifiedRequiredRecipients ∧ daysAfterReport ≤ 30)

/-- R-15.1, r. 7, s. 98. Models the specific stabilization-provision exemption. -/
def memberFundedPlanStabilizationExemption (verifiedApplicableVersion : Prop)
    (memberFundedPlan section125StabilizationRequired : Prop) : Prop :=
  verifiedApplicableVersion ∧ (memberFundedPlan → ¬ section125StabilizationRequired)

/-- R-15.1, r. 7, s. 99. Models the indexation requirement for funding methodology. -/
def includePensionIndexationAssumption (verifiedApplicableVersion : Prop)
    (section126FundingMethod assumptionUnderFundingRulesIncluded : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section126FundingMethod → assumptionUnderFundingRulesIncluded)

/-- R-15.1, r. 7, s. 100. Models exclusion of indexation assumptions for funding deficiencies. -/
def deficiencyWithoutIndexation (verifiedApplicableVersion : Prop)
    (fundingDeficiencyCalculation includesSection99Indexation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (fundingDeficiencyCalculation → ¬ includesSection99Indexation)

/-- R-15.1, r. 7, s. 101. Models exclusion with the named amendment exception. -/
def noImprovementUnfundedLiability (verifiedApplicableVersion : Prop)
    (memberFundedPlan section68Exception establishesImprovementUnfundedLiability : Prop) : Prop :=
  verifiedApplicableVersion ∧ (memberFundedPlan ∧ ¬ section68Exception → ¬ establishesImprovementUnfundedLiability)

/-- R-15.1, r. 7, s. 102. Models the alternative distribution method. -/
def amortizationDistributionByPlan (verifiedApplicableVersion : Prop)
    (coveredAmortization distributedAccordingToPlanConditions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredAmortization ∧ distributedAccordingToPlanConditions)

/-- R-15.1, r. 7, s. 103. Models the permitted fixed-per-active-member expression. -/
def fixedPerMemberContribution (verifiedApplicableVersion : Prop)
    (fixedAmountPerActiveMember activeMembers total : Nat) : Prop :=
  verifiedApplicableVersion ∧ (total = fixedAmountPerActiveMember * activeMembers)

/-- R-15.1, r. 7, s. 104. Models the imported valuation rules for solvency values. -/
def solvencyUnderSection121 (verifiedApplicableVersion : Prop)
    (solvencyDetermination usesSection121 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (solvencyDetermination → usesSection121)

/-- R-15.1, r. 7, s. 105. Models the two required thresholds and their minimum. -/
def fundingPolicyThresholdsForRetention (verifiedApplicableVersion : Prop)
    (bothThresholdsSpecified : Prop) (minimumOfferPercent mandatorySettlementPercent : Nat) : Prop :=
  verifiedApplicableVersion ∧ (bothThresholdsSpecified ∧ 100 ≤ minimumOfferPercent ∧ 100 ≤ mandatorySettlementPercent)

/-- R-15.1, r. 7, s. 106. Models the prohibition on payment under the Act’s annuity purchasing policy. -/
def noAnnuityPurchasingPolicyPayment (verifiedApplicableVersion : Prop)
    (memberFundedPlan paymentUnderAct142point4Policy : Prop) : Prop :=
  verifiedApplicableVersion ∧ (memberFundedPlan → ¬ paymentUnderAct142point4Policy)

/-- R-15.1, r. 7, s. 107. Models uncapped payment solvency. -/
def paymentSolvencyNoCap (verifiedApplicableVersion : Prop)
    (memberFundedPlan paymentSolvencyCapped : Prop) : Prop :=
  verifiedApplicableVersion ∧ (memberFundedPlan → ¬ paymentSolvencyCapped)

/-- R-15.1, r. 7, s. 108. Models gross contribution refund inclusive of accrued interest. -/
def voluntaryContributionRefundWithInterest (verifiedApplicableVersion : Prop)
    (contributions accruedInterest refund : Nat) : Prop :=
  verifiedApplicableVersion ∧ (refund = contributions + accruedInterest)

/-- R-15.1, r. 7, s. 109. Models application of the special subdivision and suspension of the general regime. -/
def inLifeSurplusRules (verifiedApplicableVersion : Prop)
    (surplusDuringMemberFundedPlan usesSubdivision generalAct146point1RegimeApplies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (surplusDuringMemberFundedPlan → usesSubdivision ∧ ¬ generalAct146point1RegimeApplies)

/-- R-15.1, r. 7, s. 110. Models permissible use categories, including full indexation gate. -/
def surplusAppropriationPurposes (verifiedApplicableVersion : Prop)
    (accordingToPlan indexationPurpose pensionsFullyIndexed contributionOrAdditionalObligationPurpose : Prop) : Prop :=
  verifiedApplicableVersion ∧ (accordingToPlan ∧ (indexationPurpose ∨ (pensionsFullyIndexed ∧ contributionOrAdditionalObligationPurpose)))

/-- R-15.1, r. 7, s. 111. Models the gate and ceiling for section 110 paragraph 2 uses. -/
def nonIndexationSurplusCap (verifiedApplicableVersion : Prop)
    (fullyFunded solvent fullyIndexed : Prop) (fundingSurplus solvencySurplus appropriated : Nat) : Prop :=
  verifiedApplicableVersion ∧ (fullyFunded ∧ solvent ∧ fullyIndexed ∧ appropriated ≤ min fundingSurplus solvencySurplus)

/-- R-15.1, r. 7, s. 112. Models both date bounds with verified calendar inputs. -/
def indexationAmendmentEffectiveWindow (verifiedApplicableVersion : Prop)
    (effectiveDay latestValuationDay oneYearAfterValuationDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (latestValuationDay ≤ effectiveDay ∧ effectiveDay ≤ oneYearAfterValuationDay)

/-- R-15.1, r. 7, s. 113. Models the stop-use trigger. -/
def stopSurplusTowardMemberContributions (verifiedApplicableVersion : Prop)
    (valuationOrSection119point1Notice showsEligibilityLost ceasesFromThatDate : Prop) : Prop :=
  verifiedApplicableVersion ∧ (valuationOrSection119point1Notice ∧ showsEligibilityLost → ceasesFromThatDate)

/-- R-15.1, r. 7, s. 114. Models amendment restriction. -/
def surplusAmendmentSubdivisionCompliance (verifiedApplicableVersion : Prop)
    (amendmentOnSurplusAppropriation conformsToSubdivision : Prop) : Prop :=
  verifiedApplicableVersion ∧ (amendmentOnSurplusAppropriation → conformsToSubdivision)

/-- R-15.1, r. 7, s. 115. Models which specified amounts receive the adjustment. -/
def indexationAdjustsSpecifiedAmounts (verifiedApplicableVersion : Prop)
    (section112Indexation appliesToAmountsUnderR6Sections15point3And54And56point0point3 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section112Indexation → appliesToAmountsUnderR6Sections15point3And54And56point0point3)

/-- R-15.1, r. 7, s. 116. Models the division and merger prohibitions. -/
def barDivisionOrMergerWithOtherPlanType (verifiedApplicableVersion : Prop)
    (memberFundedPlan coveredDivisionOrMergerInvolvesNonMemberFundedPlan authorized : Prop) : Prop :=
  verifiedApplicableVersion ∧ (memberFundedPlan ∧ coveredDivisionOrMergerInvolvesNonMemberFundedPlan → ¬ authorized)

/-- R-15.1, r. 7, s. 117. Models the express exclusions. -/
def excludeSpecifiedSection196Paragraphs (verifiedApplicableVersion : Prop)
    (memberFundedPlan section196Paragraph2Or3Or5Applies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (memberFundedPlan → ¬ section196Paragraph2Or3Or5Applies)

/-- R-15.1, r. 7, s. 118. Models exclusion of active members employed by another participating employer. -/
def withdrawalUnaffectedContinuingMembers (verifiedApplicableVersion : Prop)
    (activeAtOtherParticipatingEmployerOnWithdrawal affectedByWithdrawal : Prop) : Prop :=
  verifiedApplicableVersion ∧ (activeAtOtherParticipatingEmployerOnWithdrawal → ¬ affectedByWithdrawal)

/-- R-15.1, r. 7, s. 119. Models the exception to the post-event insurance bar. -/
def guaranteeAfterWithdrawalOrTermination (verifiedApplicableVersion : Prop)
    (afterRelevantEvent affectedPension guaranteedByInsurer qualifiesForPaymentUnderSubdivision : Prop) : Prop :=
  verifiedApplicableVersion ∧ (afterRelevantEvent ∧ affectedPension ∧ guaranteedByInsurer → qualifiesForPaymentUnderSubdivision)

/-- R-15.1, r. 7, s. 120. Models exemption from the specified employer-debt subdivision. -/
def excludeWindingUpEmployerDebtsSubdivision (verifiedApplicableVersion : Prop)
    (memberFundedPlan employerDebtSubdivisionApplies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (memberFundedPlan → ¬ employerDebtSubdivisionApplies)

/-- R-15.1, r. 7, s. 121. Models both date outcomes using a verified branch selection. -/
def valuationDateForAffectedBenefits (verifiedApplicableVersion : Prop)
    (useCessationBranch : Bool) (activeCessationDay withdrawalOrTerminationDay valuationDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (valuationDay = (if useCessationBranch then activeCessationDay else withdrawalOrTerminationDay))

/-- R-15.1, r. 7, s. 122. Models the express uniformity exception. -/
def uniformAmendmentExemptFromSection216 (verifiedApplicableVersion : Prop)
    (withdrawalOrTermination uniformAmendment section216Applies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (withdrawalOrTermination ∧ uniformAmendment → ¬ section216Applies)

/-- R-15.1, r. 7, s. 123. Models deemed withdrawal after a qualifying decision. -/
def deemedWithdrawalForEligibilityDecision (verifiedApplicableVersion : Prop)
    (ceasesActiveEligibilityBecauseOfSpecifiedDecision deemedWithdrawal : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ceasesActiveEligibilityBecauseOfSpecifiedDecision → deemedWithdrawal)

/-- R-15.1, r. 7, s. 124. Models inclusion regardless of which employer was connected to accrued benefits. -/
def multiEmployerAccruedBenefitsIncluded (verifiedApplicableVersion : Prop)
    (employerWithdraws memberWorkedForSeveralParticipatingEmployers countsAllAccruedBenefits : Prop) : Prop :=
  verifiedApplicableVersion ∧ (employerWithdraws ∧ memberWorkedForSeveralParticipatingEmployers → countsAllAccruedBenefits)

/-- R-15.1, r. 7, s. 125. Models end of the fiscal year following the last contribution-required fiscal year. -/
def latestWithdrawalDate (verifiedApplicableVersion : Prop)
    (withdrawalDay endOfFollowingFiscalYear : Nat) : Prop :=
  verifiedApplicableVersion ∧ (withdrawalDay ≤ endOfFollowingFiscalYear)

/-- R-15.1, r. 7, s. 126. Models when maintained benefits may be offered. -/
def maintainedBenefitOfferConditions (verifiedApplicableVersion : Prop)
    (conformingPolicy inPaymentOrPolicyAllowsPersonEntitledOnRequest fundingAtLeastPolicyLimit noOtherDisqualifyingCriteriaMet : Prop) : Prop :=
  verifiedApplicableVersion ∧ (conformingPolicy ∧ inPaymentOrPolicyAllowsPersonEntitledOnRequest ∧ fundingAtLeastPolicyLimit ∧ noOtherDisqualifyingCriteriaMet)

/-- R-15.1, r. 7, s. 127. Models the required solvency-based payment notice. -/
def withdrawalNoticeSolvencyContent (verifiedApplicableVersion : Prop)
    (section200WithdrawalNotice explainsSolvencyBasedPayment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section200WithdrawalNotice → explainsSolvencyBasedPayment)

/-- R-15.1, r. 7, s. 128. Models sending and choice windows. -/
def withdrawalStatementAndChoicePeriods (verifiedApplicableVersion : Prop)
    (statementAndChoiceInformationSent : Prop) (daysAfterNotice daysAllowedForChoice : Nat) : Prop :=
  verifiedApplicableVersion ∧ (statementAndChoiceInformationSent ∧ daysAfterNotice ≤ 60 ∧ 30 ≤ daysAllowedForChoice)

/-- R-15.1, r. 7, s. 129. Models statement content for specified recipients where benefits cannot be maintained. -/
def cannotMaintainStatementPaymentMethods (verifiedApplicableVersion : Prop)
    (benefitsCannotBeMaintained coveredNonactiveMemberOrBeneficiary describesSection127Methods : Prop) : Prop :=
  verifiedApplicableVersion ∧ (benefitsCannotBeMaintained ∧ coveredNonactiveMemberOrBeneficiary → describesSection127Methods)

/-- R-15.1, r. 7, s. 130. Models required disclosure of the no-election default. -/
def maintainableBenefitsDefaultDisclosure (verifiedApplicableVersion : Prop)
    (maintenanceAvailable section126SecondParagraphPerson statementDisclosesMaintenanceOnNoOtherSelection : Prop) : Prop :=
  verifiedApplicableVersion ∧ (maintenanceAvailable ∧ section126SecondParagraphPerson → statementDisclosesMaintenanceOnNoOtherSelection)

/-- R-15.1, r. 7, s. 131. Models the permission gate for an alternate valuation date. -/
def alternateBenefitValuationDate (verifiedApplicableVersion : Prop)
    (usesAlternateDate authorizedByAgency meetsAgencyConditions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (usesAlternateDate → authorizedByAgency ∧ meetsAgencyConditions)

/-- R-15.1, r. 7, s. 132. Models payment proportional to verified solvency before rounding. -/
def withdrawalPaymentSolvencyRatio (verifiedApplicableVersion : Prop)
    (benefitValue solvencyNumerator solvencyDenominator amountPaid : Nat) : Prop :=
  verifiedApplicableVersion ∧ (0 < solvencyDenominator ∧ amountPaid * solvencyDenominator = benefitValue * solvencyNumerator)

/-- R-15.1, r. 7, s. 133. Models the required valuation date and whole-plan basis. -/
def withdrawalReportWholePlanSolvency (verifiedApplicableVersion : Prop)
    (withdrawalReport usesWholePlanSolvencyOnBenefitValuationDate : Prop) : Prop :=
  verifiedApplicableVersion ∧ (withdrawalReport → usesWholePlanSolvencyOnBenefitValuationDate)

/-- R-15.1, r. 7, s. 134. Models the triggering condition for settlement. -/
def settlePreviouslyMaintainedBenefits (verifiedApplicableVersion : Prop)
    (previouslyMaintained valuationReportShowsFundingBelowLimitOrOtherCriteriaMet mustSettle : Prop) : Prop :=
  verifiedApplicableVersion ∧ (previouslyMaintained ∧ valuationReportShowsFundingBelowLimitOrOtherCriteriaMet → mustSettle)

/-- R-15.1, r. 7, s. 135. Models the notice deadline. -/
def settlementNoticeDeadline (verifiedApplicableVersion : Prop)
    (sentToAffectedMembersAndBeneficiaries : Prop) (daysAfterReport : Nat) : Prop :=
  verifiedApplicableVersion ∧ (sentToAffectedMembersAndBeneficiaries ∧ daysAfterReport ≤ 30)

/-- R-15.1, r. 7, s. 136. Models two express date substitutions. -/
def settlementUsesActuarialValuationDate (verifiedApplicableVersion : Prop)
    (settlementAfterMaintenance : Prop) (actuarialValuationDay deemedWithdrawalDay benefitsValuationDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (settlementAfterMaintenance → deemedWithdrawalDay = actuarialValuationDay ∧ benefitsValuationDay = actuarialValuationDay)

/-- R-15.1, r. 7, s. 137. Models the allocation of termination authority to the plan-designated actor. -/
def planDesignatesTerminationAuthority (verifiedApplicableVersion : Prop)
    (hasRightUnderSection204 namedByPlanText : Prop) : Prop :=
  verifiedApplicableVersion ∧ (hasRightUnderSection204 → namedByPlanText)

/-- R-15.1, r. 7, s. 138. Models proportional allocation where a balance remains, before rounding. -/
def remainingBalanceProportionalAllocation (verifiedApplicableVersion : Prop)
    (balance personBenefitValue totalBenefitValue allocation : Nat) : Prop :=
  verifiedApplicableVersion ∧ (0 < totalBenefitValue ∧ allocation * totalBenefitValue = balance * personBenefitValue)

/-- R-15.1, r. 7, s. 139. Models one reporting modification. -/
def terminationReportNoEmployerOrCategoryBreakdown (verifiedApplicableVersion : Prop)
    (terminationReport distributesRequiredSubparagraph7InfoByEmployerOrCategory : Prop) : Prop :=
  verifiedApplicableVersion ∧ (terminationReport → ¬ distributesRequiredSubparagraph7InfoByEmployerOrCategory)

/-- R-15.1, r. 7, s. 140. Models disclosure of the allocated amount in the statement. -/
def terminationStatementIncludesSurplusShare (verifiedApplicableVersion : Prop)
    (terminationStatement surplusAllocatedUnderSection138 includesCorrespondingBenefitValue : Prop) : Prop :=
  verifiedApplicableVersion ∧ (terminationStatement ∧ surplusAllocatedUnderSection138 → includesCorrespondingBenefitValue)

/-- R-15.1, r. 7, s. 141. Models the required payment priority including recovery after termination. -/
def recoveredEmployerContributionsPaymentPriority (verifiedApplicableVersion : Prop)
    (employerAmountPaid appliedToMembersAndBeneficiariesAccordingToAct218 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (employerAmountPaid → appliedToMembersAndBeneficiariesAccordingToAct218)

end QuebecLaw.SupplementalPensions.Exemptions119To170
