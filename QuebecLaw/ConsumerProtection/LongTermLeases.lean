namespace QuebecLaw.ConsumerProtection.LongTermLeases

/-- Section 150.7. Frequency, equality and advance instalment restrictions. -/
def rentInstalments
    (longestDivisionDays advanceInstalmentsRequired : Nat)
    (equalExceptPossiblyLowerLast dueAtStartOfApproximatelyEqualDivisions advanceInstalmentsCollected : Prop)
    (collectedBeforeLeaseStarts : Prop) : Prop :=
  equalExceptPossiblyLowerLast ∧ dueAtStartOfApproximatelyEqualDivisions ∧ longestDivisionDays ≤ 35 ∧ advanceInstalmentsRequired ≤ 2 ∧ (advanceInstalmentsCollected → collectedBeforeLeaseStarts)

/-- Section 150.8. Exemption from section 150.7. -/
def instalmentRuleExemption
    (coveredConsumerOrGoodsUnder88 conditionsUnder88Met : Prop) : Prop :=
  coveredConsumerOrGoodsUnder88 ∧ conditionsUnder88Met

/-- Section 150.9. Prohibited long-term lease terms. -/
def prohibitedReturnTerm
    (requiresBetterConditionThanNormalWear definesNormalWear coveredTermUnder136AOrB : Prop) : Prop :=
  requiresBetterConditionThanNormalWear ∨ definesNormalWear ∨ coveredTermUnder136AOrB

/-- Section 150.9.1. Prohibition on listed maintenance-related charges, with limited express-term exception. -/
def prohibitedMaintenanceCharge
    (feeForUnsatisfactoryPartQuality expressContractSpecifiesPartNatureOrQuality feeForNonOriginalPartOrNonApprovedMaintenance : Prop) : Prop :=
  (feeForUnsatisfactoryPartQuality ∧ ¬ expressContractSpecifiesPartNatureOrQuality) ∨ feeForNonOriginalPartOrNonApprovedMaintenance

/-- Section 150.10. Merchant’s allocation of force majeure risk. -/
def merchantForceMajeureRisk
    (lossOrDeteriorationDueToSuperiorForce consumerWithholdsWithoutRight ownershipTransferredToConsumer : Prop) : Prop :=
  lossOrDeteriorationDueToSuperiorForce ∧ ¬ consumerWithholdsWithoutRight ∧ ¬ ownershipTransferredToConsumer

/-- Section 150.11. Conventional warranties available to lessees on owner terms. -/
def warrantyParityForLessee
    (grantedWarrantyBenefitsLesseeAsOwner optionalWarrantyOfferedOnSameTerms lesseeBoughtOptionalWarranty : Prop)
    (enjoysItAsOwner : Prop) : Prop :=
  grantedWarrantyBenefitsLesseeAsOwner ∧ optionalWarrantyOfferedOnSameTerms ∧ (lesseeBoughtOptionalWarranty → enjoysItAsOwner)

/-- Section 150.12. Incorporated rules on discharge, assignment and insurance. -/
def adaptedLeaseRules
    (dischargeAndReturnRulesApplied assigneeRulesApplied insuranceRulesApplied : Prop) : Prop :=
  dischargeAndReturnRulesApplied ∧ assigneeRulesApplied ∧ insuranceRulesApplied

/-- Section 150.13. Available default remedies. -/
def leaseDefaultRemedy
    (consumerInDefault seeksOnlyDueAmounts accelerationClause : Prop)
    (regulatedAccelerationProcedure repossessionProcedureCompliant : Prop) : Prop :=
  consumerInDefault ∧ (seeksOnlyDueAmounts ∨ (accelerationClause ∧ regulatedAccelerationProcedure) ∨ repossessionProcedureCompliant)

/-- Section 150.14. Repossession after compliant notice and time to cure. -/
def repossessionAfterNotice
    (compliantWrittenNoticeSent thirtyDayPeriodExpiredAfterReceipt defaultCured : Prop) : Prop :=
  compliantWrittenNoticeSent ∧ thirtyDayPeriodExpiredAfterReceipt ∧ ¬ defaultCured

/-- Section 150.15. Termination by operation of law on return or repossession. -/
def terminationAfterRepossession
    (repossessionNoticeGiven voluntaryReturnOrForcedRepossession : Prop) : Prop :=
  repossessionNoticeGiven ∧ voluntaryReturnOrForcedRepossession

/-- Section 150.16. Switch between default remedies after notice period. -/
def changeOfRemedy
    (thirtyDayPeriodExpired switchesBetweenAccelerationAndRepossession : Prop) : Prop :=
  thirtyDayPeriodExpired ∧ switchesBetweenAccelerationAndRepossession

/-- Section 150.17. Termination at consumer’s discretion upon return. -/
def consumerVoluntaryReturn
    (consumerReturnsGoodsDuringLease : Prop) : Prop :=
  consumerReturnsGoodsDuringLease

/-- Section 150.17.1. Statutory grounds barring abnormal wear charges. -/
def abnormalWearChargeBar
    (inspectionOfferComplied consumerConsentedToInspection inspectionReportGiven : Prop)
    (writtenReturnNoticeGiven resoldOrReLeasedBeforeRepairPeriodExpired : Prop) : Prop :=
  ¬ inspectionOfferComplied ∨ (consumerConsentedToInspection ∧ ¬ inspectionReportGiven) ∨ ¬ writtenReturnNoticeGiven ∨ resoldOrReLeasedBeforeRepairPeriodExpired

/-- Section 150.17.1. The merchant offers a free inspection at least 90 days before lease end.
An inspection to which the consumer consents has a separate 30-to-60-day window. -/
def inspectionOfferAndWindow (offerDaysBeforeEnd inspectionDaysBeforeEnd : Nat)
    (offeredFreeInspection consumerConsented : Prop) : Prop :=
  offeredFreeInspection ∧ 90 ≤ offerDaysBeforeEnd ∧
    (consumerConsented → 30 ≤ inspectionDaysBeforeEnd ∧ inspectionDaysBeforeEnd ≤ 60)

/-- Section 150.18. Definition of guaranteed-residual-value lease. -/
def guaranteedResidualLease
    (longTermLease consumerGuaranteesMinimumDispositionValueAfterLeaseEnds : Prop) : Prop :=
  longTermLease ∧ consumerGuaranteesMinimumDispositionValueAfterLeaseEnds

/-- Section 150.19. Residual value based on reasonable wholesale estimate. -/
def residualValueEstimate
    (reasonableMerchantEstimateOfEndOfLeaseWholesaleValue : Prop) : Prop :=
  reasonableMerchantEstimateOfEndOfLeaseWholesaleValue

/-- Section 150.20. Disclosure of residual value. -/
def residualValueDisclosure
    (statedInContractInDollarsAndCents : Prop) : Prop :=
  statedInContractInDollarsAndCents

/-- Section 150.21. Lesser of shortfall and 20 percent, in exact fifths of a cent. -/
def residualGuaranteeCap
    (liabilityInFifthsOfCent residualCents disposalCents : Nat) : Prop :=
  liabilityInFifthsOfCent ≤ min (5 * (residualCents - disposalCents)) residualCents

/-- Section 150.22. Prescribed form and particular disclosures. -/
def guaranteedLeaseContractContents
    (conformsToPrescribedModel includesRequiredStatutoryAndRegulatoryDisclosure : Prop) : Prop :=
  conformsToPrescribedModel ∧ includesRequiredStatutoryAndRegulatoryDisclosure

/-- Section 150.23. Two-day cancellation without cost or penalty. -/
def guaranteedLeaseCancellation
    (daysAfterBothHaveCopies : Nat)
    (compliesWithSections75To77And79 : Prop) : Prop :=
  1 ≤ daysAfterBothHaveCopies ∧ daysAfterBothHaveCopies ≤ 2 ∧ compliesWithSections75To77And79

/-- Section 150.24. Net obligation measured from retail value, charges, and down payment. -/
def netLeaseObligation
    (netObligationCents retailPriceCents preparationDeliveryInstallationAndOtherFeesCents : Nat)
    (downPaymentCents : Nat) : Prop :=
  netObligationCents = retailPriceCents + preparationDeliveryInstallationAndOtherFeesCents - downPaymentCents

/-- Section 150.25. Implied credit charges and disclosure. -/
def impliedCreditCharges
    (impliedChargesCents instalmentObligationCents netObligationCents : Nat)
    (statedInDollarsAndCentsForEntireTerm : Prop) : Prop :=
  impliedChargesCents = instalmentObligationCents - netObligationCents ∧ statedInDollarsAndCentsForEntireTerm

/-- Section 150.26. Calculation and disclosure of one annual rate. -/
def impliedCreditRate
    (annualPercentage computedAndDisclosedAsPrescribed onlyOneRateDisclosed : Prop) : Prop :=
  annualPercentage ∧ computedAndDisclosedAsPrescribed ∧ onlyOneRateDisclosed

/-- Section 150.27. Incorporated implied credit calculation. -/
def impliedCreditCalculationRules
    (applies83And91WithSubstitutedImpliedCreditTerms : Prop) : Prop :=
  applies83And91WithSubstitutedImpliedCreditTerms

/-- Section 150.28. Incorporated statement of account rules. -/
def guaranteedLeaseStatementRules
    (applies94Through97WithImpliedCreditChargesSubstitution : Prop) : Prop :=
  applies94Through97WithImpliedCreditChargesSubstitution

/-- Section 150.29. Consumer acquisition while leasing at prescribed amount. -/
def acquisitionDuringLease
    (paymentCents outstandingInstalmentObligationCents unearnedImpliedCreditChargesCents : Nat)
    (acquiresDuringLease : Prop) : Prop :=
  acquiresDuringLease ∧ paymentCents = outstandingInstalmentObligationCents - unearnedImpliedCreditChargesCents

/-- Section 150.30. Required offer before disposal below residual value. -/
def belowResidualOpportunity
    (residualStillGuaranteed prospectivePriceBelowResidual regulatoryException : Prop)
    (merchantFirstSendsConformingWrittenOffer : Prop) : Prop :=
  residualStillGuaranteed ∧ prospectivePriceBelowResidual ∧ ¬ regulatoryException → merchantFirstSendsConformingWrittenOffer

/-- Section 150.31. Release from residual-value guarantee on listed grounds. -/
def residualGuaranteeDischarged
    (residualNotDisclosedAsRequired disposedContraryToSection150Point30OrRejectedQualifyingBuyer gratuitousDisposition : Prop)
    (noDispositionWithinReasonableTimeAfterEndReturn useAfterEndReturnOtherThanForPaidDisposition : Prop) : Prop :=
  residualNotDisclosedAsRequired ∨ disposedContraryToSection150Point30OrRejectedQualifyingBuyer ∨ gratuitousDisposition ∨ noDispositionWithinReasonableTimeAfterEndReturn ∨ useAfterEndReturnOtherThanForPaidDisposition

end QuebecLaw.ConsumerProtection.LongTermLeases
