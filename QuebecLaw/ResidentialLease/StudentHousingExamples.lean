import QuebecLaw.ResidentialLease.StudentHousing

namespace QuebecLaw.ResidentialLease

example : article1979MayMaintainOccupancy .educationalInstitution
    .fullTimeAtLeasingInstitution false = true := rfl
example : article1979MayMaintainOccupancy .educationalInstitution
    .fullTimeAtAnotherInstitution false = false := rfl
example : article1979MayMaintainOccupancy .recognizedOwner
    .fullTimeAtAnotherInstitution false = true := rfl
example : article1979MayMaintainOccupancy .recognizedOwner .notFullTime false = false := rfl
example : article1979MayMaintainOccupancy .recognizedOwner
    .fullTimeAtAnotherInstitution true = false := rfl

example : article1980RenewalNoticePeriod .educationalInstitution = .oneMonthBeforeExpiry := rfl
example : article1980RenewalNoticePeriod .recognizedOwner = .threeToSixMonthsBeforeExpiry := rfl
example : (StudentRelocationFacts.mk true true true true).checkArticle1980 =
    true := rfl
example : (StudentRelocationFacts.mk false true true true).checkArticle1980 =
    false := rfl
example : (StudentRelocationFacts.mk true true true false).checkArticle1980 =
    false := rfl

example : article1981MaySubletOrAssign .educationalInstitution true = false := rfl
example : article1981MaySubletOrAssign .recognizedOwner false = false := rfl
example : article1981MaySubletOrAssign .recognizedOwner true = true := rfl

example : article1982ResiliationNoticeMonths .educationalInstitution
    (.housingProvider true) = some 1 := rfl
example : article1982ResiliationNoticeMonths .recognizedOwner
    (.housingProvider false) = none := rfl
example : article1982ResiliationNoticeMonths .recognizedOwner
    (.housingProvider true) = some 1 := rfl
example : article1982ResiliationNoticeMonths .educationalInstitution .studentPursuingStudies = some 1 := rfl
example : article1982ResiliationNoticeMonths .recognizedOwner .studentPursuingStudies = none := rfl
example : article1982ProviderNoticeContestMonthsFromReceipt = 1 := rfl

example : article1983EndsByOperationOfLaw .educationalInstitution true false = true := rfl
example : article1983EndsByOperationOfLaw .educationalInstitution false true = true := rfl
example : article1983EndsByOperationOfLaw .educationalInstitution false false = false := rfl
example : article1983EndsByOperationOfLaw .recognizedOwner true true = false := rfl

end QuebecLaw.ResidentialLease
