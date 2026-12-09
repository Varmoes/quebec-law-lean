import QuebecLaw.ResidentialLease.DwellingCondition

namespace QuebecLaw.ResidentialLease

example : (Article1910HabitabilityFacts.mk true true).complies = true := rfl
example : article1910AcknowledgementHasEffect = false := rfl
example : (Article1910HabitabilityFacts.mk true false).complies = false := rfl
example : (Article1910HabitabilityFacts.mk false true).complies = false := rfl

example : (Article1911CleanlinessFacts.mk true false false false).lessorComplies = true := rfl
example : (Article1911CleanlinessFacts.mk true true true false).lessorComplies = false := rfl
example : (Article1911CleanlinessFacts.mk true true true true).lessorComplies = true := rfl
example : (Article1911CleanlinessFacts.mk true false true true).lesseeComplies = false := rfl

example : article1912GivesLeaseBreachRemedies .lessor true false = true := rfl
example : article1912GivesLeaseBreachRemedies .lessee true false = true := rfl
example : article1912GivesLeaseBreachRemedies .lessor false true = true := rfl
example : article1912GivesLeaseBreachRemedies .lessee false true = false := rfl
example : article1912GivesLeaseBreachRemedies .lessor false false = false := rfl

example : (Article1913UnfitnessFacts.mk true false).barsOfferingOrDelivery = true := rfl
example : (Article1913UnfitnessFacts.mk false true).barsOfferingOrDelivery = true := rfl
example : (Article1913UnfitnessFacts.mk false false).barsOfferingOrDelivery = false := rfl

example : article1914LeaseResiliated ⟨true, false⟩ true = true := rfl
example : article1914LeaseResiliated ⟨false, false⟩ true = false := rfl
example : article1914LeaseResiliated ⟨false, true⟩ false = false := rfl

example : article1915MayAbandon true = true := rfl
example : article1915MayAbandon false = false := rfl
example : article1915RentExemptForPeriod .beforeAbandonment true false = true := rfl
example : article1915RentExemptForPeriod (.afterAbandonment 10) true false = true := rfl
example : article1915RentExemptForPeriod (.afterAbandonment 11) true false = false := rfl
example : article1915RentExemptForPeriod .notGiven true false = false := rfl
example : article1915RentExemptForPeriod .beforeAbandonment true true = false := rfl
example : article1915RentExemptForPeriod .beforeAbandonment false false = false := rfl

end QuebecLaw.ResidentialLease
