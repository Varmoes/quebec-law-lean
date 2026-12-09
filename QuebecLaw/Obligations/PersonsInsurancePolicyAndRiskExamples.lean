import QuebecLaw.Obligations.PersonsInsurancePolicyAndRisk

namespace QuebecLaw.Obligations

example : Article2415PolicyFacts.checkParticulars
    ⟨true, [.premiumPaymentTimeLimits], [.premiumPaymentTimeLimits, .reinstatementConditions]⟩ =
    true := by decide
example : Article2415PolicyFacts.checkParticulars
    ⟨true, [.surrenderValueMethod, .surrenderValueTable], [.surrenderValueMethod]⟩ =
    false := by decide

example : (Article2416PolicyFacts.mk true true false true true).checkParticulars = false := rfl
example : (Article2416PolicyFacts.mk true true true false false).usualOccupationDisabilityStandardApplies =
    true := rfl
example : (Article2416PolicyFacts.mk true true false true true).usualOccupationDisabilityStandardApplies =
    false := rfl

example : (Article2416PolicyFacts.mk true true true false true).checkParticulars = false := rfl

example : article2417BarsRestriction .ailmentDisclosedInApplication .generalClause false true =
    true := by decide
example : article2417BarsRestriction .ailmentDisclosedInApplication .refersToAilmentByName false false =
    false := by decide
example : article2417BarsRestriction .ailmentNotDisclosedInApplication .generalClause false true =
    false := by decide
example : article2417BarsRestriction .ailmentNotDisclosedInApplication .generalClause false false =
    true := by decide
example : article2417BarsRestriction .ailmentNotDisclosedInApplication .generalClause true false =
    false := by decide

example : article2418ContractOrAssignmentNull .individual false false = true := by decide
example : article2418ContractOrAssignmentNull .individual false true = false := by decide
example : article2418ContractOrAssignmentNull .group false false = false := by decide
example : Article2419InsurableInterestSubject.spousesDescendant.hasInsurableInterest =
    true := by decide
example : Article2419InsurableInterestSubject.outsideListedCategories.hasInsurableInterest =
    false := by decide

example : article2420Adjustment .life true false 100000 80 100 =
    some (.sumInsuredAdjusted 8000000 100) := by decide
example : article2420Adjustment .accidentOrSickness true true 100000 80 100 =
    some (.premiumAdjustedToTrueAgeRates 100) := by decide
example : article2420Adjustment .life true false 100000 80 0 = none := by decide

example : article2421MaySeekLifeInsuranceAnnulment .outOfBounds .belowMinimum true true 60 =
    true := by decide
example : article2421MaySeekLifeInsuranceAnnulment .exceedsUpperLimit .belowMinimum true true 60 =
    false := by decide
example : article2421MaySeekLifeInsuranceAnnulment .outOfBounds .aboveMaximum true true 61 =
    false := by decide
example : article2421MaySeekLifeInsuranceAnnulment .outOfBounds .aboveMaximum true false 10 =
    false := by decide

example : article2422TrueAgeDeterminesBoundary .accidentOrSickness .commencement true false =
    true := rfl
example : article2422TrueAgeDeterminesBoundary .life .termination true true = true := rfl
example : article2422TrueAgeDeterminesBoundary .life .commencement true true = false := rfl
example : article2422TrueAgeDeterminesBoundary .life .termination true false = false := rfl

example : article2423WithinPermittedEffectScope true true .age = true := by decide
example : article2423WithinPermittedEffectScope true false .risk = false := by decide

example : article2424BarsAnnulmentOrReduction true false true false false = true := rfl
example : article2424BarsAnnulmentOrReduction true false true true true = false := rfl
example : article2424BarsAnnulmentOrReduction true true true false false = false := rfl
example : article2424BarsAnnulmentOrReduction true false false false false = false := rfl

end QuebecLaw.Obligations
