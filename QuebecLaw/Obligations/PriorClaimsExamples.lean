import QuebecLaw.Obligations.PriorClaims

namespace QuebecLaw.Obligations

example : article2650Characteristics true = ⟨true, true⟩ := rfl
example : article2650Characteristics false = ⟨false, false⟩ := rfl
example : Article2651ClaimSource.legalCostsOrCommonInterestExpenses.rank =
    some .legalCostsOrCommonInterestExpenses := rfl
example : (Article2651ClaimSource.unpaidMovableSalePrice true).rank =
    some .unpaidMovableSalePrice := rfl
example : (Article2651ClaimSource.unpaidMovableSalePrice false).rank = none := rfl
example : (Article2651ClaimSource.movableRetention false).rank = none := rfl
example : Article2651ClaimSource.stateFiscalDues.rank = some .stateFiscalDues := rfl
example : (Article2651ClaimSource.propertyTaxOnTaxableImmovable .schoolServiceCentre).rank =
    some .municipalOrSchoolTax := rfl
example : (Article2651ClaimSource.municipalNonPropertyTax true false).rank = none := rfl
example : (Article2651ClaimSource.municipalNonPropertyTax true true).rank =
    some .municipalOrSchoolTax := rfl

example : article2652CommonInterestClaimMayBeEnforced .movable = true := rfl
example : article2652CommonInterestClaimMayBeEnforced .immovable = true := rfl
example : article2653StateFiscalClaimMayBeEnforced .movable = true := rfl
example : article2653StateFiscalClaimMayBeEnforced .immovable = false := rfl

example : Article2654RequestingCreditor.proceedingBySeizureInExecution.mayRequestStateDisclosure =
    true := rfl
example : (Article2654RequestingCreditor.movableHypothecHolder false).mayRequestStateDisclosure =
    false := rfl
example : article2654RequestFormalitiesMet true true = true := rfl
example : article2654RequestFormalitiesMet true false = false := rfl
example : article2654StateDisclosureComplies true true 30 = true := rfl
example : article2654StateDisclosureComplies true true 31 = false := rfl
example : article2654StateDisclosureComplies true false 30 = false := rfl
example : article2654DeclarationLimitsStatePriority = false := rfl

example : Article2651ClaimSource.hasRealRightFollowingTaxablePropertyUnderArticle2654_1
    (.propertyTaxOnTaxableImmovable .schoolBoard) = true := rfl
example : Article2651ClaimSource.hasRealRightFollowingTaxablePropertyUnderArticle2654_1
    (.municipalNonPropertyTax true true) = false := rfl
example : article2655OpposableWithoutPublication .otherCreditor false = true := rfl
example : article2655OpposableWithoutPublication .otherThirdPerson false = false := rfl
example : article2655OpposableWithoutPublication .otherThirdPerson true = true := rfl

example : (Article2656ApplicableRemedies.mk true false true true).forPriorCreditor =
    [.personalAction, .provisionalMeasure, .statutoryEnforcementOrRealization] := rfl
example : article2657CompareClaims (.prior .stateFiscalDues) (.prior .movableRetention) =
    some .gt := rfl
example : article2657CompareClaims (.prior .stateFiscalDues) (.prior .stateFiscalDues) =
    some .eq := rfl
example : article2657CompareClaims (.prior .municipalOrSchoolTax) .hypothecary = some .lt := rfl
example : article2657CompareClaims .hypothecary .hypothecary = none := rfl
example : article2657SameRankProportionalWeight 40 100 = some (40, 100) := rfl
example : article2657SameRankProportionalWeight 10 0 = none := rfl

example : article2658CollocatedRank .unliquidated .movableRetention true true =
    some .movableRetention := rfl
example : article2658CollocatedRank .suspendedByCondition .movableRetention true false = none := rfl
example : article2659PriorityCeases true = true := rfl
example : article2659PriorityCeases false = false := rfl

end QuebecLaw.Obligations
