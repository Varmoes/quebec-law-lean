import QuebecLaw.EnvironmentQuality.HistoricalWaterworksSchedules

namespace QuebecLaw.EnvironmentQuality.HistoricalWaterworksSchedules

example : suspensionForm true true = some 1 := rfl
example : suspensionForm true false = some 2 := rfl
example : suspensionForm false true = none := rfl
example : rateNoticeForm true .public = some 4 := rfl
example : rateNoticeForm true .individualRegistered = some 5 := rfl
example : rateNoticeObjectionTimely True True 10 := ⟨trivial, trivial, by decide⟩
example : permitApplicationForm true .waterworks = some 6 := rfl
example : permitApplicationForm true .sewer = some 7 := rfl
example : issuedPermitForm true .waterworks = some 8 := rfl
example : issuedPermitForm true .sewer = some 9 := rfl
example : ¬ transferApplicationContainsRequiredCategories True True True True True False :=
  fun h => h.2.2.2.2 trivial
example : annualReportForm true false = some 11 := rfl
example : annualReportForm true true = some 12 := rfl

end QuebecLaw.EnvironmentQuality.HistoricalWaterworksSchedules
