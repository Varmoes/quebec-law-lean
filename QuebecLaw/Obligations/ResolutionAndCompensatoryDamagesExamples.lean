import QuebecLaw.Obligations.ResolutionAndCompensatoryDamages

namespace QuebecLaw.Obligations

example : article1605MayProceedWithoutAction false true = true := rfl
example : article1605MayProceedWithoutAction true false = true := rfl
example : article1605MayProceedWithoutAction false false = false := rfl

example : ContractEndRemedy.resolution.effectUnderArticle1606 =
    .deemedNeverExistedAndReciprocalRestitution := rfl
example : ContractEndRemedy.resiliation.effectUnderArticle1606 = .endsForFutureOnly := rfl

example : article1607DamagesGround (some .bodily) true = true := rfl
example : article1607DamagesGround (some .moral) false = false := rfl
example : article1607DamagesGround none true = false := rfl
example : article1608ThirdPartyBenefitDoesNotAlter false = true := rfl
example : article1608ThirdPartyBenefitDoesNotAlter true = false := rfl

example : article1609InstrumentWithoutEffect .transaction .insurer .bodily true 30 =
    true := by decide
example : article1609InstrumentWithoutEffect .acquittance .debtor .moral true 31 =
    false := by decide
example : article1609InstrumentWithoutEffect .statement .representativeOfDebtorOrInsurer
    .material true 10 = false := by decide
example : article1609InstrumentWithoutEffect .statement .debtor .bodily false 0 =
    false := by decide

example : article1610DamagesRightAssignable true = false := rfl
example : article1610DamagesRightAssignable false = true := rfl
example : article1610DamagesRightTransmissible true true = true := rfl
example : article1610DamagesRightTransmissible true false = false := rfl

example : article1611CompensatoryAmount 100 50 ⟨25, true, true⟩ = 175 := by decide
example : article1611CompensatoryAmount 100 50 ⟨25, true, false⟩ = 150 := by decide
example : article1612TradeSecretInvestmentLoss 100 50 25 = 175 := by decide
example : article1612RoyaltiesMayCompensate true = true := rfl

example : article1613ContractualDamagesWithinLimit true true false = true := rfl
example : article1613ContractualDamagesWithinLimit true false true = true := rfl
example : article1613ContractualDamagesWithinLimit false true true = false := rfl
example : article1613ContractualDamagesWithinLimit true false false = false := rfl

example : article1614RegulatoryDiscountRatesApply true true = true := rfl
example : article1614RegulatoryDiscountRatesApply true false = false := rfl

example : article1615CourtMayReserveAdditionalDamages true true 36 = true := by decide
example : article1615CourtMayReserveAdditionalDamages true true 37 = false := by decide
example : article1615CourtMayReserveAdditionalDamages true false 12 = false := by decide

example : article1616DefaultLumpSumApplies false = true := rfl
example : article1616DefaultLumpSumApplies true = false := rfl
example : article1616CourtMayOrderPeriodicPayments true true = true := rfl
example : article1616CourtMayOrderPeriodicPayments false true = false := rfl
example : article1616MayDemandDiscountedBalance true true true = true := rfl
example : article1616MayDemandDiscountedBalance true true false = false := rfl

end QuebecLaw.Obligations
