import QuebecLaw.ResidentialLease.LeaseApplication

namespace QuebecLaw.ResidentialLease

example : article1892Scope (.dwelling false 1 3) = .dwellingLeaseSectionApplies := by decide
example : article1892Scope (.dwelling false 2 3) = .excluded := by decide
example : article1892Scope (.dwelling true 0 3) = .excluded := by decide
example : article1892Scope .mobileHomeOnChassis = .dwellingLeaseSectionApplies := rfl
example : article1892Scope .landForMobileHome = .dwellingLeaseSectionApplies := rfl
example : article1892Scope (.room .hotel) = .excluded := rfl
example : article1892Scope (.room .healthOrSocialServicesInstitution) = .article1974Only := rfl
example : article1892Scope (.room (.lessorPrincipalResidence 2 false false)) =
    .excluded := by decide
example : article1892Scope (.room (.lessorPrincipalResidence 3 false false)) =
    .dwellingLeaseSectionApplies := by decide
example : article1892Scope (.room (.lessorPrincipalResidence 2 false true)) =
    .dwellingLeaseSectionApplies := by decide
example : article1892Scope (.room (.lessorPrincipalResidence 2 true false)) =
    .dwellingLeaseSectionApplies := by decide
example : article1892_1ListedServiceIsPersonal true = true := rfl

example : article1893ClauseWithoutEffect .inDwellingLeaseSection true = true := rfl
example : article1893ClauseWithoutEffect (.outsideSection 1854 (some 1)) true = false := by decide
example : article1893ClauseWithoutEffect (.outsideSection 1854 (some 2)) true = true := by decide
example : article1893ClauseWithoutEffect (.outsideSection 1871) true = true := by decide
example : article1893ClauseWithoutEffect (.outsideSection 1873) true = false := by decide
example : article1893ClauseWithoutEffect (.outsideSection 1871) false = false := by decide

example : article1894CopyDutySatisfied false false = true := rfl
example : article1894CopyDutySatisfied true false = false := rfl
example : article1894CopyDutySatisfied true true = true := rfl
example : article1894ByLawsFormPartOfLease true = true := rfl

example : article1895DeliverySatisfied none = false := rfl
example : article1895DeliverySatisfied (some (.writtenLeaseCopy true, 10)) = true := by decide
example : article1895DeliverySatisfied (some (.writtenLeaseCopy true, 11)) = false := by decide
example : article1895DeliverySatisfied (some (.writtenLeaseCopy false, 2)) = false := by decide
example : article1895DeliverySatisfied
    (some (.oralLeaseWriting true ⟨true, true, true, true, true⟩, 5)) = true := by decide
example : article1895DeliverySatisfied
    (some (.oralLeaseWriting true ⟨true, true, true, true, false⟩, 5)) = false := by decide
example : article1895RenewalWritingSatisfied true false = false := rfl
example : article1895RenewalWritingSatisfied false false = true := rfl
example : article1895MayResiliateSolelyForNoncompliance = false := rfl

example : article1895_1ServiceBreakdownSatisfied false [] = true := rfl
example : article1895_1ServiceBreakdownSatisfied false [some 100] = false := rfl
example : article1895_1ServiceBreakdownSatisfied true [some 100, none] = false := rfl
example : article1895_1ServiceBreakdownSatisfied true [some 100, some 25] = true := rfl

private def oldPaymentDate : Std.Time.PlainDate := .ofYearMonthDayClip 2023 2 1
private def differentDate : Std.Time.PlainDate := .ofYearMonthDayClip 2023 2 2

example : article1896NoticeSatisfied true (.lowestPaidWithinTwelveMonths 100) none = true := rfl
example : article1896NoticeSatisfied false (.lowestPaidWithinTwelveMonths 100) none = false := rfl
example : article1896NoticeSatisfied false (.courtFixedWithinTwelveMonths 100)
    (some ⟨true, .lowestPaidWithinTwelveMonths 100, true⟩) = false := by decide
example : article1896NoticeSatisfied false (.courtFixedWithinTwelveMonths 100)
    (some ⟨true, .courtFixedWithinTwelveMonths 100, true⟩) = true := by decide
example : article1896NoticeSatisfied false (.lastPaidBeforeLookback 100 oldPaymentDate)
    (some ⟨true, .lastPaidBeforeLookback 100 differentDate, true⟩) = false := by decide
example : article1896MayDemandPunitiveDamages true false = true := rfl
example : article1896MayDemandPunitiveDamages false true = true := rfl

example : article1897LanguageSatisfied true false = true := rfl
example : article1897LanguageSatisfied false true = true := rfl
example : article1897LanguageSatisfied false false = false := rfl

end QuebecLaw.ResidentialLease
