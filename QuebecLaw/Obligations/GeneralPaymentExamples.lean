import QuebecLaw.Obligations.GeneralPayment

namespace QuebecLaw.Obligations

example : article1557AmountEffective .creditor 100 = 100 := rfl
example : article1557AmountEffective .authorizedForCreditor 100 = 100 := rfl
example : article1557AmountEffective (.thirdPerson true 40) 100 = 100 := rfl
example : article1557AmountEffective (.thirdPerson false 40) 100 = 40 := rfl
example : article1557AmountEffective (.thirdPerson false 140) 100 = 100 := rfl

example : article1558AmountEffective 100 0 = 0 := rfl
example : article1558AmountEffective 100 40 = 40 := rfl
example : article1558AmountEffective 100 140 = 100 := rfl

example : article1559PaymentToApparentCreditorValid true true = true := rfl
example : article1559PaymentToApparentCreditorValid true false = false := rfl
example : article1559PaymentToApparentCreditorValid false true = false := rfl

example : article1560Effects true true = ⟨true, true, true⟩ := rfl
example : article1560Effects true false = ⟨true, false, false⟩ := rfl
example : article1560Effects false true = ⟨false, false, false⟩ := rfl

example : article1561CreditorMustAccept .differentPerformance true = false := rfl
example : article1561CreditorMustAccept .fullPerformanceDue false = true := rfl
example : article1561CreditorMustAccept .partialPerformanceOfUndisputedPart false = false := rfl
example : article1561CreditorMustAccept .partialPerformanceOfUndisputedPart true = true := rfl
example : article1561CreditorMustAccept .otherPartialPerformance true = false := rfl
example : article1561RetainsDisputedClaim .partialPerformanceOfUndisputedPart true = true := rfl

example : (Article1562DeliveryFacts.mk true false false).releasesDebtor = true := rfl
example : (Article1562DeliveryFacts.mk true true false).releasesDebtor = false := rfl
example : (Article1562DeliveryFacts.mk true false true).releasesDebtor = false := rfl
example : (Article1562DeliveryFacts.mk false false false).releasesDebtor = false := rfl

example : article1563SatisfiesQualityRule false = true := rfl
example : article1563SatisfiesQualityRule true = false := rfl

example : article1564MonetaryDebtDischarged true (.money true) = true := rfl
example : article1564MonetaryDebtDischarged true (.money false) = false := rfl
example : article1564MonetaryDebtDischarged true .postalMoneyOrder = true := rfl
example : article1564MonetaryDebtDischarged false .postalMoneyOrder = false := rfl
example : article1564MonetaryDebtDischarged true (.chequeToOrderOfCreditor true) = true := rfl
example : article1564MonetaryDebtDischarged true (.chequeToOrderOfCreditor false) = false := rfl
example : article1564MonetaryDebtDischarged true (.otherInstrument true) = true := rfl
example : article1564MonetaryDebtDischarged true (.creditCard false) = false := rfl
example : article1564MonetaryDebtDischarged true (.transferToCreditorsFinancialInstitutionAccount true) =
    true := rfl

example : article1565InterestRate (some 5) 7 = 5 := rfl
example : article1565InterestRate none 7 = 7 := rfl
example : article1566PaymentPlace (some "agreed") "domicile" (some "property") = "agreed" := rfl
example : article1566PaymentPlace none "domicile" (some "property") = "property" := rfl
example : article1566PaymentPlace none "domicile" none = "domicile" := rfl
example : article1567PaymentExpensesBorneByDebtor = true := rfl
example : article1568DebtorEntitlements true = ⟨true, true⟩ := rfl

end QuebecLaw.Obligations
