import QuebecLaw.Obligations.EnterpriseContractBasics

namespace QuebecLaw.Obligations

example : article2098IsEnterpriseOrServiceContract (some .physicalWork) true = true := rfl
example : article2098IsEnterpriseOrServiceContract (some .intellectualWork) true = true := rfl
example : article2098IsEnterpriseOrServiceContract (some .service) false = false := rfl
example : article2098IsEnterpriseOrServiceContract none true = false := rfl

example : article2099IndependentPerformance true false = true := rfl
example : article2099IndependentPerformance true true = false := rfl

example : (Article2100PerformanceDuties.mk true true true true true).complies = true := rfl
example : (Article2100PerformanceDuties.mk true true false true true).complies = false := rfl
example : article2100ObligationOfResultExcused true true = true := rfl
example : article2100ObligationOfResultExcused true false = false := rfl

example : article2101MayUseAssistant false false = true := rfl
example : article2101MayUseAssistant true false = false := rfl
example : article2101MayUseAssistant false true = false := rfl
example : article2101AssistanceTransfersDirectionOrResponsibility = false := rfl

example : (Article2102PrecontractInformation.mk true true true true).complies = true := rfl
example : (Article2102PrecontractInformation.mk false true true true).complies = false := rfl
example : (Article2102PrecontractInformation.mk true true true false).complies = false := rfl

example : article2103ProviderSuppliesNecessaryProperty false = true := rfl
example : article2103ProviderSuppliesNecessaryProperty true = false := rfl
example : article2103SuppliedPropertyDuties true = ⟨true, true⟩ := rfl
example : article2103ClassifiesAsSale true = true := rfl

example : article2104UseOfClientPropertyComplies true false = false := rfl
example : article2104LiableForOmittedWarning .manifestlyUnfit false true = true := rfl
example : article2104LiableForOmittedWarning .apparentDefectKnownOrShouldHaveBeenKnown false true =
    true := rfl
example : article2104LiableForOmittedWarning .latentDefectShouldHaveBeenKnown true true =
    false := rfl
example : article2104LiableForOmittedWarning .latentDefectShouldHaveBeenKnown false false =
    false := rfl
example : article2104LiableForOmittedWarning .other false true = false := rfl

example : article2105SupplierBearsLoss .provider true = some .provider := rfl
example : article2105SupplierBearsLoss .client true = some .client := rfl
example : article2105SupplierBearsLoss .client false = none := rfl

example : (Article2106PriceSource.contract 20).amount = 20 := rfl
example : (Article2106PriceSource.usage 31).amount = 31 := rfl
example : (Article2106PriceSource.law 40).amount = 40 := rfl
example : (Article2106PriceSource.assessedValueOfWorkOrService 50).amount = 50 := rfl

example : article2107MustJustifyIncrease true 1 = true := rfl
example : article2107MustJustifyIncrease false 1 = false := rfl
example : article2107MustJustifyIncrease true 0 = false := rfl
example : article2107EstimatedPriceIncreasePayable true 50 20 = some 20 := rfl
example : article2107EstimatedPriceIncreasePayable true 50 80 = some 50 := rfl
example : article2107EstimatedPriceIncreasePayable false 50 20 = none := rfl

example : article2108AccountingRequired true true = true := rfl
example : article2108AccountingRequired true false = false := rfl
example : (Article2108AccountingContents.mk true true true).complies = true := rfl
example : (Article2108AccountingContents.mk true true false).complies = false := rfl

end QuebecLaw.Obligations
