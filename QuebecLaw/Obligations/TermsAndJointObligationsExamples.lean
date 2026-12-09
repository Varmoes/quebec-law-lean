import QuebecLaw.Obligations.TermsAndJointObligations

namespace QuebecLaw.Obligations

example : article1513MayExactPayment false = false := rfl
example : article1513EarlyPerformanceIrrecoverable true true true = true := rfl
example : article1513EarlyPerformanceIrrecoverable true true false = false := rfl

example : (Article1514ForfeitureFacts.mk true false false false false).debtorLosesBenefit =
    true := rfl
example : (Article1514ForfeitureFacts.mk false false true true false).debtorLosesBenefit =
    false := rfl
example : (Article1514ForfeitureFacts.mk false false true false false).debtorLosesBenefit =
    true := rfl
example : (Article1514ForfeitureFacts.mk false false false false true).debtorLosesBenefit =
    true := rfl

example : article1515ImmediatelyExigible true false = true := rfl
example : article1515ImmediatelyExigible false true = true := rfl
example : article1516OtherDebtorsForfeitureOpposable = false := rfl
example : article1517ExtinguishedAtTerm (some .law) true = true := rfl
example : article1517ExtinguishedAtTerm none true = false := rfl

example : article1518DemandWithinIndividualShare 10 10 = true := by decide
example : article1518DemandWithinIndividualShare 11 10 = false := by decide
example : article1519IsDivisible true true true = false := rfl
example : article1519IsDivisible false false true = true := rfl
example : article1519IsDivisible false false false = false := rfl
example : article1520Effects true = ⟨true, true, true⟩ := rfl

end QuebecLaw.Obligations
