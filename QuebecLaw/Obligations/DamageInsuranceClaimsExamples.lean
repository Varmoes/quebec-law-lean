import QuebecLaw.Obligations.DamageInsuranceClaims

namespace QuebecLaw.Obligations

example : article2470NoticeRequired true false = false := rfl
example : article2470InterestedPersonMayGiveNotice true = true := rfl
example : article2470MayInvokeForfeiture true false true = false := rfl
example : article2470MayInvokeForfeiture true true true = true := rfl
example : article2471InformationDeadline true true = .reasonableTime := rfl
example : article2471InformationDeadline false true = .dutyNotTriggered := rfl
example : article2471InterestedPersonMayAct true = true := rfl
example : article2472ForfeitureScope true true false = .relatedPropertyClass := rfl
example : article2472ForfeitureScope true false false = .relatedRisk := rfl
example : article2472ForfeitureScope false true true = .none := rfl
example : article2473PaymentWindow false = (.receiptOfLossNotice, 60) := rfl
example : article2473PaymentWindow true = (.receiptOfRelevantRequestedInformationAndVouchers, 60) := rfl
example : article2474SubrogatedAmount false 100 80 = 80 := rfl
example : article2474SubrogatedAmount true 100 80 = 0 := rfl
example : article2474ReleaseMayBeAvailable true = true := rfl

end QuebecLaw.Obligations
