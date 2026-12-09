import QuebecLaw.GeneralLease.GeneralLeaseTermination

namespace QuebecLaw.GeneralLease

example : (LeaseEndingFacts.fixedTerm true).endsUnderArticle1877 = true := rfl
example : (LeaseEndingFacts.fixedTerm false).endsUnderArticle1877 = false := rfl
example : (LeaseEndingFacts.indeterminateTerm true).endsUnderArticle1877 = true := rfl
example : (LeaseEndingFacts.indeterminateTerm false).endsUnderArticle1877 = false := rfl

example : article1878PermitsRenewalMethod .movable .express = true := rfl
example : article1878PermitsRenewalMethod .movable .tacit = false := rfl
example : article1878PermitsRenewalMethod .immovable .tacit = true := rfl

example : article1879TacitRenewal .immovable 10 false true = none := rfl
example : article1879TacitRenewal .immovable 11 true true = none := rfl
example : article1879TacitRenewal .movable 11 false true = none := rfl
example : article1879TacitRenewal .immovable 11 false true =
    some ⟨.initialTerm, true, true⟩ := rfl
example : article1879TacitRenewal .immovable 11 false false =
    some ⟨.oneYear, true, true⟩ := rfl

example : article1880CapTermInYears 99 = 99 := rfl
example : article1880CapTermInYears 100 = 100 := rfl
example : article1880CapTermInYears 125 = 100 := rfl
example : article1881OriginalThirdPartySecurityExtendsToRenewal = false := rfl

example : article1882NoticePeriod .movable false = .tenDays := rfl
example : article1882NoticePeriod .movable true = .tenDays := rfl
example : article1882NoticePeriod .immovable false = .rentPaymentPeriod := rfl
example : article1882NoticePeriod .immovable true = .threeMonths := rfl

example : (Article1883CureFacts.mk true true true true true).avoidsResiliationForNonpayment =
    true := rfl
example : (Article1883CureFacts.mk false true true true true).avoidsResiliationForNonpayment =
    false := rfl
example : (Article1883CureFacts.mk true false true true true).avoidsResiliationForNonpayment =
    false := rfl
example : (Article1883CureFacts.mk true true false true true).avoidsResiliationForNonpayment =
    false := rfl
example : (Article1883CureFacts.mk true true true false true).avoidsResiliationForNonpayment =
    false := rfl
example : (Article1883CureFacts.mk true true true true false).avoidsResiliationForNonpayment =
    false := rfl

example : article1884DeathAloneResiliatesLease .lessor = false := rfl
example : article1884DeathAloneResiliatesLease .lessee = false := rfl

end QuebecLaw.GeneralLease
