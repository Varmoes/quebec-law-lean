import QuebecLaw.ResidentialLease.DwellingAssignment

namespace QuebecLaw.ResidentialLease

private def statedDate : Std.Time.PlainDate := .ofYearMonthDayClip 2026 11 30

example : article1978_2Effect .otherReason (some statedDate) =
    .resiliatedOn statedDate := rfl
example : article1978_2Effect .otherReason none = .missingAssignmentDate := rfl
example : article1978_2Effect .seriousReason (some statedDate) =
    .noResiliationUnderArticle1978_2 := rfl
example : article1978_2Effect .noEffectiveRefusal (some statedDate) =
    .noResiliationUnderArticle1978_2 := rfl

example : article1978_3MeetsConsiderationRule false = true := rfl
example : article1978_3MeetsConsiderationRule true = false := rfl

private def charges : Article1978_4SubleaseCharges := ⟨100000, 15000, 5000⟩

example : charges.maximumDemandInCents = 120000 := by decide
example : charges.checkDemand 119999 = true := by decide
example : charges.checkDemand 120000 = true := by decide
example : charges.checkDemand 120001 = false := by decide
example : (Article1978_4SubleaseCharges.mk 100000 0 0).checkDemand 100001 =
    false := by decide

end QuebecLaw.ResidentialLease
