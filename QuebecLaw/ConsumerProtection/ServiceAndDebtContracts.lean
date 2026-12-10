namespace QuebecLaw.ConsumerProtection.ServiceAndDebtContracts


/-- Section 214. Excludes §§208–213 where total obligation is at most $100. -/
def lowValueException
    (obligationCents : Nat) : Prop :=
  obligationCents ≤ 10000

/-- Section 214.1. Division scope and express Division VI carveout regardless of listed provider status. -/
def distanceSequentialDivisionApplies
    (sequentialServiceAtDistance governedByDivisionVI : Prop) : Prop :=
  sequentialServiceAtDistance ∧ ¬ governedByDivisionVI

/-- Section 214.1.1. Disclose fees other than instalments beside written amount or immediately after spoken amount. -/
def instalmentAdvertisementCompliant
    (instalmentAmountAnnounced verbal clearLegibleFeesBesideAmount feesImmediatelyAfterVerbalAmount : Prop) : Prop :=
  instalmentAmountAnnounced → ((verbal → feesImmediatelyAfterVerbalAmount) ∧ (¬ verbal → clearLegibleFeesBesideAmount))

/-- Section 214.2. Writing and core mandatory terms for distance sequential services. -/
def distanceServiceContractFormCompliant
    (written identitiesAndContacts contractPlaceAndDate detailedServices monthlyRates remainingRequiredFields : Prop) : Prop :=
  written ∧ identitiesAndContacts ∧ contractPlaceAndDate ∧ detailedServices ∧ monthlyRates ∧ remainingRequiredFields

/-- Section 214.3. Expiry-renewal clause barred for terms over 60 days except indeterminate renewal. -/
def renewalStipulationProhibited
    (renewsAtExpiry renewsIndeterminately : Prop) (termDays : Nat) : Prop :=
  renewsAtExpiry ∧ 60 < termDays ∧ ¬ renewsIndeterminately

/-- Section 214.4. Written expiry notice between 90 and 60 days before expiry for terms beyond 60 days. -/
def expiryNoticeCompliant
    (noticeWritten : Prop) (termDays daysBeforeExpiry : Nat) : Prop :=
  60 < termDays → noticeWritten ∧ 60 ≤ daysBeforeExpiry ∧ daysBeforeExpiry ≤ 90

/-- Section 214.5. No charge for deprived service during qualifying repairs, with distinct warranty and rental routes. -/
def deprivedServicesChargeBar
    (serviceUnavailableDuringRepair suppliedOrSoldNecessaryGoods warrantyRepair noFreeReplacement leasedFromMerchantForService : Prop) : Prop :=
  serviceUnavailableDuringRepair ∧ ((suppliedOrSoldNecessaryGoods ∧ warrantyRepair ∧ noFreeReplacement) ∨ leasedFromMerchantForService)

/-- Section 214.6. Consumer cancellation by sending notice, effective on sending or the specified day; indemnity separated from supplied-service price below. -/
def cancellationDay
    (noticeSentDay : Nat) (specifiedDay : Option Nat) : Nat :=
  specifiedDay.getD noticeSentDay

/-- Section 214.7. Inducement route uses regressive prescribed cap; other route lesser of $50 and 10% of unsupplied service price. -/
def fixedTermIndemnityWithinCap
    (qualifyingInducement : Bool) (regulationAdjustedCap unsuppliedServicesPrice indemnity : Nat) : Prop :=
  if qualifyingInducement then indemnity ≤ regulationAdjustedCap else indemnity ≤ 5000 ∧ 10 * indemnity ≤ unsuppliedServicesPrice

/-- Section 214.8. No indemnity without qualifying progressive rebate; applies statutory upper bound and regulatory decrease. -/
def indeterminateIndemnityWithinCap
    (qualifyingProgressiveRebate : Bool) (initialUnpaidPrice regulationAdjustedCap indemnity : Nat) : Prop :=
  if qualifyingProgressiveRebate then indemnity ≤ initialUnpaidPrice ∧ indemnity ≤ regulationAdjustedCap else indemnity = 0

/-- Section 214.9. Deposit bars merchant cancellation for nonpayment while it covers the amount due. -/
def depositBarsNonpaymentCancellation
    (depositPaid cancellationForNonpayment : Prop) (amountDue deposit : Nat) : Prop :=
  depositPaid ∧ cancellationForNonpayment ∧ amountDue ≤ deposit

/-- Section 214.10. Written notice on applying any deposit amount to a past-due amount. -/
def depositUseNoticeCompliant
    (usedDepositToCollectPastDueAmounts writtenNotice : Prop) : Prop :=
  usedDepositToCollectPastDueAmounts → writtenNotice

/-- Section 214.11. Return of deposit net of amounts due, with prescribed interest, within 30 days. -/
def depositReturnCompliant
    (contractEndedWithoutRenewalOrCancelled returnedDepositWithPrescribedInterestLessAmountsDue : Prop) (daysAfterEnd : Nat) : Prop :=
  contractEndedWithoutRenewalOrCancelled → returnedDepositWithPrescribedInterestLessAmountsDue ∧ daysAfterEnd ≤ 30

/-- Section 214.12. Merchant definition through four contract objects, subject to separate exclusions. -/
def debtSettlementMerchant
    (offersOrContractsWithConsumer negotiatesDebts distributesReceiptsToCreditors improvesCreditReport educatesOnBudgetOrDebt : Prop) : Prop :=
  offersOrContractsWithConsumer ∧ (negotiatesDebts ∨ distributesReceiptsToCreditors ∨ improvesCreditReport ∨ educatesOnBudgetOrDebt)

/-- Section 214.13. Exclusion depends on matching enumerated profession or institution to the specific contract object. -/
def debtSettlementMerchantExcluded
    (listedForActualObject : Prop) : Prop :=
  listedForActualObject

/-- Section 214.14. No tying of debt settlement entry or performance to another agreement. -/
def debtSettlementTyingProhibited
    (requiresAnotherContractAsConditionOfEntryOrPerformance : Prop) : Prop :=
  requiresAnotherContractAsConditionOfEntryOrPerformance

/-- Section 214.15. Concurrent agreements with same merchant must be evidenced in §214.16 compliant contract. -/
def concurrentContractsFormCompliant
    (otherContractWithSameMerchantOnEntryOrPerformance combinedSection214Point16Contract : Prop) : Prop :=
  otherContractWithSameMerchantOnEntryOrPerformance → combinedSection214Point16Contract

/-- Section 214.16. Prescribed written contract with permit, main disclosures, other required fields and attached prescribed resolution form. -/
def debtSettlementFormCompliant
    (written prescribedModel merchantPermitAndContacts disclosedServiceTerms creditorsPaymentProposalAndAmounts requiredOtherFields attachedPrescribedResolutionForm : Prop) : Prop :=
  written ∧ prescribedModel ∧ merchantPermitAndContacts ∧ disclosedServiceTerms ∧ creditorsPaymentProposalAndAmounts ∧ requiredOtherFields ∧ attachedPrescribedResolutionForm

/-- Section 214.17. Ten-day discretionary right and one-year defect-based routes, with permit/security defects limited to negotiation or distribution contracts. -/
def resolutionAvailable
    (daysAfterBothHaveCopy : Option Nat) (withinCalendarYearLateRemedy generalGround negotiationOrDistributionContract providerPermitOrSecurityDefect : Prop) : Prop :=
  (∃ days, daysAfterBothHaveCopy = some days ∧ days ≤ 10) ∨ (withinCalendarYearLateRemedy ∧ (generalGround ∨ (negotiationOrDistributionContract ∧ providerPermitOrSecurityDefect)))

/-- Section 214.18. Exercise by returning statutory form or sending other written notice. -/
def resolutionMethodCompliant
    (returnedPrescribedForm sentOtherWrittenNotice : Prop) : Prop :=
  returnedPrescribedForm ∨ sentOtherWrittenNotice

/-- Section 214.19. Resolution by operation of law on sending. -/
def resolutionTakesEffect
    (compliantFormOrNoticeSent : Prop) : Prop :=
  compliantFormOrNoticeSent

/-- Section 214.20. Fifteen-day restitution and valuation for goods merchant cannot return modeled below. -/
def restitutionTimely
    (daysAfterResolution : Nat) : Prop :=
  daysAfterResolution ≤ 15

/-- Section 214.21. Merchant bears loss and deterioration risk including superior force; distinct endpoint for payment goods. -/
def merchantBearsRestitutionRisk
    (contractGoodsWithinReturnWindow paymentGoodsNotYetRestored : Prop) : Prop :=
  contractGoodsWithinReturnWindow ∨ paymentGoodsNotYetRestored

/-- Section 214.22. Bar where consumer-responsible conduct prevents return in original condition. -/
def consumerResolutionBar
    (cannotRestoreOriginalCondition causedByActOrFaultForWhichConsumerLiable : Prop) : Prop :=
  cannotRestoreOriginalCondition ∧ causedByActOrFaultForWhichConsumerLiable

/-- Section 214.23. No acceptance by earlier of summary provision or 45 days grounds deemed refusal; actual refusal and agreement handling modeled below. -/
def proposalDeemedRefused
    (acceptanceNotReceived : Prop) (daysElapsed : Nat) (summaryAlreadyProvided : Prop) : Prop :=
  acceptanceNotReceived ∧ (summaryAlreadyProvided ∨ 45 ≤ daysElapsed)

/-- Section 214.24. Merchant needs written consumer consent for acceptance; consumer may refuse. -/
def agreementAcceptedByConsumer
    (writtenConsentObtained : Prop) : Prop :=
  writtenConsentObtained

/-- Section 214.25. Initial summary deadline and recurring 60-day cadence modeled below. -/
def summaryTimely
    (contentsCompliant : Prop) (daysFromContract : Nat) : Prop :=
  contentsCompliant ∧ daysFromContract ≤ 45

/-- Section 214.6. Price of services already supplied is excluded from the indemnity. -/
def cancellationIndemnityCents (totalClaimable suppliedServicesAtContractRate : Nat) : Nat :=
  totalClaimable - suppliedServicesAtContractRate

/-- Section 214.20. Substitute restitution where payment goods cannot be returned. -/
def substituteRestitutionCents (value contractPrice : Nat) : Nat :=
  max value contractPrice

/-- Section 214.23. Immediate oral and written notice to the consumer on refusal. -/
def refusalNoticeCompliant (creditorRefused promptOralNotice promptWrittenNotice : Prop) :
    Prop :=
  creditorRefused → promptOralNotice ∧ promptWrittenNotice

/-- Section 214.23. Written agreement in principle and timely copy with contract information. -/
def agreementCopyCompliant (agreementWritten copySent withRequiredContractInformation : Prop)
    (daysAfterAgreement : Nat) : Prop :=
  agreementWritten ∧ copySent ∧ withRequiredContractInformation ∧ daysAfterAgreement ≤ 15

/-- Section 214.25. The next complete summary is due within 60 days while contract continues. -/
def laterSummaryCompliant (contractContinues compliantSummaryDelivered : Prop)
    (daysFromPriorSummary : Nat) : Prop :=
  contractContinues → compliantSummaryDelivered ∧ daysFromPriorSummary ≤ 60

end QuebecLaw.ConsumerProtection.ServiceAndDebtContracts
