import QuebecLaw.JamesBayHarvestRights.Schedules

namespace QuebecLaw.JamesBayHarvestRights.Schedules

example : (schedule2Mammals .french).length = 18 := rfl

example : (schedule2Mammals .english).length = 18 := rfl

example : ReservedMammal.phoqueDEauDouce ∈ schedule2Mammals .french := by decide

example : ReservedMammal.harbourSeal ∈ schedule2Mammals .english := by decide

example : ¬ ReservedMammal.harbourSeal ∈ schedule2Mammals .french := by decide

example : schedule2Fish.length = 6 := rfl

example : schedule7StartingShore .french = .southernShoreOfManereuilleLake := rfl

example : schedule7StartingShore .english = .leftShoreOfManereuilleLake := rfl

example : ListedCommercialWildlife.caribou ∈ schedule8Species := by decide

example : ¬ ListedCommercialWildlife.muskOx ∈ schedule8Species := by decide

example : ListedCommercialWildlife.muskOx ∈ schedule9Species := by decide

example : repealedChapterVersionDate = 19790601 := rfl

example : repealTriggered True := trivial

end QuebecLaw.JamesBayHarvestRights.Schedules
