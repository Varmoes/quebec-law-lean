import QuebecLaw.ResidentialLease.AdditionalResiliation

namespace QuebecLaw.ResidentialLease

example : (Article1975Facts.mk true true true false true).effect =
    .resiliatedByOperationOfLaw := rfl
example : (Article1975Facts.mk true true false false false).effect =
    .noGroundEstablished := rfl
example : (Article1975Facts.mk true false false true false).effect =
    .mayResiliateWithoutFurtherGround := rfl
example : (Article1975Facts.mk true false false true true).effect =
    .noGroundEstablished := rfl
example : (Article1975Facts.mk false true true true false).effect =
    .noGroundEstablished := rfl

example : (Article1976Facts.mk true true false).noticeRule = .oneMonthPriorNotice := rfl
example : (Article1976Facts.mk true true true).noticeRule = .contraryContractTerm := rfl
example : (Article1976Facts.mk false true false).noticeRule = .statutoryGroundNotEstablished := rfl
example : (Article1976Facts.mk true false false).noticeRule = .statutoryGroundNotEstablished := rfl

example : article1977RenewsLease true true = true := rfl
example : article1977RenewsLease true false = false := rfl
example : article1977RentApplicationMonthsFromFinalDecision true true = some 1 := rfl
example : article1977RentApplicationMonthsFromFinalDecision false true = none := rfl
example : article1977RentApplicationMonthsFromFinalDecision true false = none := rfl

end QuebecLaw.ResidentialLease
