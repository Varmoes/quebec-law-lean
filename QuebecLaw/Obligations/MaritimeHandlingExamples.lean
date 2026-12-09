import QuebecLaw.Obligations.MaritimeHandling

namespace QuebecLaw.Obligations

example : article2080CoreHandlingDuty .necessaryBeforeOrAfter = true := rfl
example : article2080CoreHandlingDuty .other = false := rfl
example : article2080ReceiptAsDeclaredPresumed true = true := rfl
example : article2081HasActionAgainstHandlingContractor false = false := rfl
example : article2082AdditionalServiceDue false true = true := rfl
example : article2083HandlingDefence .superiorForce true = false := rfl
example : article2083HandlingDefence .superiorForce false = true := rfl
example : article2083HandlingLimit 100 false true = none := rfl
example : article2083HandlingLimit 100 false false = some 100 := rfl
example : (HandlingClauseFacts.mk true false false false true).article2084Inopposable =
    true := rfl
example : (HandlingClauseFacts.mk false true false false false).article2084Inopposable =
    false := rfl

end QuebecLaw.Obligations
