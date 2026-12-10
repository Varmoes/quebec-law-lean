namespace QuebecLaw.HistoricalForestAct.Provisions141To210

/-- The instrument-level archive identifies replacement effective 1 April 2013. -/
def historicalScope (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) : Prop :=
  verifiedApplicableVersion ∧ dateYYYYMMDD < 20130401

/-- F-4.1, s. 59.8. -/
def planModificationFollowsUnderlyingPlanRules (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (modificationUnderSections595To597 : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (modificationUnderSections595To597)

/-- F-4.1, s. 59.9. -/
def ministerMayRectifyClericalError (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (planContainsClericalError : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (planContainsClericalError)

/-- F-4.1, s. 59.10. -/
def agreementHolderMustSupplyAdditionalMaterial
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (ministerRequestedSupplementaryInformationResearchOrOtherMaterial : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (ministerRequestedSupplementaryInformationResearchOrOtherMaterial)

/-- F-4.1, s. 59.11. -/
def ministerApprovedPlanFormsPartOfAgreement
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (approvedOrFinalizedPlanOrModification isForAgreementManagementUnit : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (approvedOrFinalizedPlanOrModification ∧ isForAgreementManagementUnit)

/-- F-4.1, s. 60. -/
def agreementRequiresAnnualManagementUndertaking (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (coveredManagementUnit : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (coveredManagementUnit)

/-- F-4.1, s. 61. -/
def correctiveProgramMayBeRequired (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (authorizedSubstitutionFailedToAchievePlanResults : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (authorizedSubstitutionFailedToAchievePlanResults)

/-- F-4.1, s. 61.1. -/
def ministerMayPerformDefaultedObligationAtHolderExpense
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (failedContractualObligationUnderSection60 : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (failedContractualObligationUnderSection60)

/-- F-4.1, s. 63. -/
def ministerMustProvideAvailableInventoryData
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (availableInventoryDataForAgreementHolder : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (availableInventoryDataForAgreementHolder)

/-- F-4.1, s. 64. -/
def annualPlantSupplyFreeOfCharge (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (holderQualifyingReforestationForApprovedObjectives : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (holderQualifyingReforestationForApprovedObjectives)

/-- F-4.1, s. 70. -/
def annualActivityReportDueBeforeNovemberFirst (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (monthDay : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (monthDay < 1101)

/-- F-4.1, s. 70.1. -/
def ministerMayAuthorizeInspectorVerification
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (verifiesCoveredAgreementScalingCreditsOrData : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (verifiesCoveredAgreementScalingCreditsOrData)

/-- F-4.1, s. 70.2. -/
def inspectorIdentificationProductionDue
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (ministerAuthorizedInspector requestedToProduceIdentification : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (ministerAuthorizedInspector ∧ requestedToProduceIdentification)

/-- F-4.1, s. 70.3. -/
def annualReportResultsVerificationDue
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (annualReportContainsStatutoryEvaluationResults : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (annualReportContainsStatutoryEvaluationResults)

/-- F-4.1, s. 70.4. -/
def verificationDoesNotDischargeHolderObligations
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (ministerConductedStatutoryVerification : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (ministerConductedStatutoryVerification)

/-- F-4.1, s. 71. -/
def netTimberDues (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (harvestVolume applicableUnitRate eligibleCredits amountDue : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (eligibleCredits ≤ harvestVolume * applicableUnitRate ∧
    amountDue = harvestVolume * applicableUnitRate - eligibleCredits)

/-- F-4.1, s. 72. -/
def stumpageValueSetsApplicableUnitRate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (applicableRate tariffingZoneStumpageValue : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (applicableRate = tariffingZoneStumpageValue)

/-- F-4.1, s. 73.1. -/
def forestDuesPaymentMayUseQualifyingTreatments
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (qualifyingTreatmentOrOtherStatutoryCredit : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (qualifyingTreatmentOrOtherStatutoryCredit)

/-- F-4.1, s. 73.2. -/
def creditRelatedProgressReportDue (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (agreementHolderHasCoveredCreditActivities : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (agreementHolderHasCoveredCreditActivities)

/-- F-4.1, s. 73.3. -/
def ministerValuesDuesCreditUnderPrescribedRules
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (valueFixedByMinister accordingToPrescribedCalculationRules : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (valueFixedByMinister ∧ accordingToPrescribedCalculationRules)

/-- F-4.1, s. 73.4. -/
def agreementHolderContributionObligation
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (agreementHolder regulatedPaymentIntervalReached : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (agreementHolder ∧ regulatedPaymentIntervalReached)

/-- F-4.1, s. 73.5. -/
def contributionsCreditedToForestryFundComponent
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (ministerCollectedAgreementHolderContribution : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (ministerCollectedAgreementHolderContribution)

/-- F-4.1, s. 73.6. -/
def contributionDefaultPermitsPermitRefusal (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (agreementHolderFailedToPayContribution : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (agreementHolderFailedToPayContribution)

/-- F-4.1, s. 74. -/
def agreementTermAndCommencement (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (termYears : Nat) (effectiveOnMinisterRegistration : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (termYears = 25 ∧ effectiveOnMinisterRegistration)

/-- F-4.1, s. 75. -/
def ordinaryAgreementExtensionGate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (generalPlanPeriodExpired holderFulfilledObligations : Prop) (enteredDuringPeriod : Bool) (extensionYears : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (generalPlanPeriodExpired ∧
    holderFulfilledObligations ∧ enteredDuringPeriod = false ∧ extensionYears = 5)

/-- F-4.1, s. 77. -/
def ordinaryPeriodicRevisionProcedure
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (planApprovedOrFinalized fiveYearReviewPoint observationsOpportunity : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (planApprovedOrFinalized ∧ fiveYearReviewPoint ∧ observationsOpportunity)

/-- F-4.1, s. 77.1. -/
def volumeIncreaseBarOnActivitiesFinding
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (ministerMakesDisqualifyingManagementActivityFinding : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (ministerMakesDisqualifyingManagementActivityFinding)

/-- F-4.1, s. 77.2. -/
def ministerMayConsiderRegionalImpact
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (allowableCutReduced unitCoveredBySeveralAgreements : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (allowableCutReduced ∧ unitCoveredBySeveralAgreements)

/-- F-4.1, s. 77.3. -/
def noncomplianceEndsVolumeReductionPostponement
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (holderFailedToApplyApprovedCorrectiveProgram : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (holderFailedToApplyApprovedCorrectiveProgram)

/-- F-4.1, s. 77.4. -/
def ministerMayReduceAgreementVolume
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (annualAllowableCutReduced qualifyingStatutoryGround : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (annualAllowableCutReduced ∧ qualifyingStatutoryGround)

/-- F-4.1, s. 77.5. -/
def replacementVolumeMustBeAllocated
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (holderAffectedBySection774Reduction sufficientForestProduction : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (holderAffectedBySection774Reduction ∧ sufficientForestProduction)

/-- F-4.1, s. 79. -/
def specialPlanPowerOnSubstantialDamage (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (substantialDamageToCoveredForestArea : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (substantialDamageToCoveredForestArea)

/-- F-4.1, s. 79.1. -/
def salvageVolumeOrdinarilyCountsAgainstAuthorization
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (salvageUnderSpecialPlanForCoveredManagementUnit : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (salvageUnderSpecialPlanForCoveredManagementUnit)

/-- F-4.1, s. 79.2. -/
def specialPlanFinancialAssistanceApplicationGate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (writtenApplication fromAgreementHolder forImplementationOfSpecialPlan : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (writtenApplication ∧ fromAgreementHolder ∧ forImplementationOfSpecialPlan)

/-- F-4.1, s. 80. -/
def specialPlanMayLeadToVolumeReduction
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (annualAllowableCutCannotBeSustained opportunityToPresentObservations : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (annualAllowableCutCannotBeSustained ∧ opportunityToPresentObservations)

/-- F-4.1, s. 80.1. -/
def specialPlanRulesExtendToHydroelectricArea
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (forestProductionArea requiredForHydroelectricDevelopment formallyDesignated : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (forestProductionArea ∧ requiredForHydroelectricDevelopment ∧ formallyDesignated)

/-- F-4.1, s. 81. -/
def ministerMayReviseAgreementOnControlChange
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (ministerLearnsOfChangeOfControl coveredLegalPersonOrPartnership : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (ministerLearnsOfChangeOfControl ∧ coveredLegalPersonOrPartnership)

/-- F-4.1, s. 81.1. -/
def ministerMayReviseAgreementOnChangedRequirements
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (qualifyingChangeInAgreementHolderRequirements : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (qualifyingChangeInAgreementHolderRequirements)

/-- F-4.1, s. 81.2. -/
def agreementRevisionByConsentGate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (ministerAndHolderReachedAgreement qualifyingMinisterialFinding : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (ministerAndHolderReachedAgreement ∧ qualifyingMinisterialFinding)

/-- F-4.1, s. 82. -/
def ministerMayTerminateNoncompliantAgreement
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (contractualObligationOrApplicableForestManagementStandardBreached : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (contractualObligationOrApplicableForestManagementStandardBreached)

/-- F-4.1, s. 83. -/
def terminationNoticeMustBeEnteredInRegister (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (noticeUnderSection82Given : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (noticeUnderSection82Given)

/-- F-4.1, s. 84. -/
def agreementTerminationOnPermanentPlantClosure
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (holdersPlantPermanentlyCeasedOperations : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (holdersPlantPermanentlyCeasedOperations)

/-- F-4.1, s. 84.1. -/
def forestManagementAgreementEligibilityGate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (coveredLegalPersonOrBody hasNoWoodProcessingPermit : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (coveredLegalPersonOrBody ∧ hasNoWoodProcessingPermit)

/-- F-4.1, s. 84.2. -/
def forestManagementAgreementTermAndEffect (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (termYears : Nat) (effectiveOnRegistration : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (termYears = 10 ∧ effectiveOnRegistration)

/-- F-4.1, s. 84.3. -/
def forestManagementAgreementAnnualPermitEntitlement
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (eligibleAgreementHolder coveredManagementUnit : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (eligibleAgreementHolder ∧ coveredManagementUnit)

/-- F-4.1, s. 84.4. -/
def forestManagementAgreementTransferProhibited (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (coveredForestAgreementTransfer : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (coveredForestAgreementTransfer)

/-- F-4.1, s. 84.5. -/
def swornStatementBeforeNovemberFirst (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (monthDay : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (monthDay < 1101)

/-- F-4.1, s. 84.6. -/
def forestManagementAgreementReviewProcedure
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (generalPlanApprovedOrFinalized fiveYearPoint observationsOpportunity : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (generalPlanApprovedOrFinalized ∧ fiveYearPoint ∧ observationsOpportunity)

/-- F-4.1, s. 84.7. -/
def terminationForChangedControlProcedure
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (ministerAwareOfControlChange noticeOfIntentionGiven : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (ministerAwareOfControlChange ∧ noticeOfIntentionGiven)

/-- F-4.1, s. 84.8. -/
def incorporatedManagementAgreementRuleApplies
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (ruleListedBySection848 afterRequiredModifications : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (ruleListedBySection848 ∧ afterRequiredModifications)

/-- F-4.1, s. 84.9. -/
def managementAgreementTerminationOnMarketingCessation
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (timberMarketingPermanentlyCeased : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (timberMarketingPermanentlyCeased)

/-- F-4.1, s. 85. -/
def ministerMustIssueManagementPermit
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (coveredAgreementHolder requestedActivitiesApprovedInAnnualPlan : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (coveredAgreementHolder ∧ requestedActivitiesApprovedInAnnualPlan)

/-- F-4.1, s. 86. -/
def forestPermitHarvestAuthorityScope
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (inCoveredUnit withinAnnualPlanPeriod authorizedVolumeAfterReductions : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (inCoveredUnit ∧ withinAnnualPlanPeriod ∧ authorizedVolumeAfterReductions)

/-- F-4.1, s. 86.0.1. -/
def totalAnnualVolumeMayNotBeClaimed (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (approvedAndAuthorizedActivitiesIncomplete : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (approvedAndAuthorizedActivitiesIncomplete)

/-- F-4.1, s. 86.0.2. -/
def holderMayRequestModificationOfPermit (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (modificationRequestedByAgreementHolder : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (modificationRequestedByAgreementHolder)

/-- F-4.1, s. 86.0.3. -/
def activityMayCarryForwardWithoutReapproval
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (previouslyApprovedByMinister notPermittedOrNotCompletedDuringPlanPeriod holderChoosesRenewalInNextAnnualPlan : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (previouslyApprovedByMinister ∧
    notPermittedOrNotCompletedDuringPlanPeriod ∧ holderChoosesRenewalInNextAnnualPlan)

/-- F-4.1, s. 86.1. -/
def futureVolumeReductionForExcessHarvestGate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (ministerFindsAnnualAuthorizedVolumeExceeded opportunityToPresentObservations : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (ministerFindsAnnualAuthorizedVolumeExceeded ∧ opportunityToPresentObservations)

/-- F-4.1, s. 86.2. -/
def futureVolumeReductionForOrderNoncomplianceGate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (holderFailedToComplyWithQualifyingSection251Order opportunityToSubmitObservations : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (holderFailedToComplyWithQualifyingSection251Order ∧ opportunityToSubmitObservations)

end QuebecLaw.HistoricalForestAct.Provisions141To210
