import QuebecLaw.ResidentialLease.MajorDwellingWork

namespace QuebecLaw.ResidentialLease

example : article1922MayStartNonUrgentMajorWork true true false = false := rfl
example : article1922MayStartNonUrgentMajorWork true true true = true := rfl
example : article1922MayStartNonUrgentMajorWork true false false = true := rfl
example : article1922MayStartNonUrgentMajorWork false false false = false := rfl

example : (MajorWorkNoticeFacts.mk true true true true).checkArticle1923Content = true := rfl
example : (MajorWorkNoticeFacts.mk true true false true).checkArticle1923Content = false := rfl
example : article1923NoticePeriod 7 = .tenDaysBeforeWorkStarts := by decide
example : article1923NoticePeriod 8 = .threeMonthsForVacancyOverOneWeek := by decide

example : article1924ExcessExpensesInCents 120000 100000 = 20000 := by decide
example : article1924ExcessExpensesInCents 90000 100000 = 0 := by decide

example : article1925Effect .accepts true = .accepted := rfl
example : article1925Effect .refuses false = .refused := rfl
example : article1925Effect .noTimelyResponse false = .awaitingResponse := rfl
example : article1925Effect .noTimelyResponse true = .deemedRefusal := rfl
example : Article1925VacancyEffect.deemedRefusal.lessorMayApply true = true := rfl
example : Article1925VacancyEffect.deemedRefusal.lessorMayApply false = false := rfl
example : Article1925VacancyEffect.accepted.lessorMayApply true = false := rfl

end QuebecLaw.ResidentialLease
