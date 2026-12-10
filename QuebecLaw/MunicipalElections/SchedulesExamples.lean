import QuebecLaw.MunicipalElections.Schedules

namespace QuebecLaw.MunicipalElections.Schedules

example : 13 ∈ scheduleISelectedSections "Acton-Vale" "1908" 102 := by decide
example : ¬ 19 ∈ scheduleISelectedSections "Arthabaska" "1903" 70 := by decide
example : scheduleISelectedSections "Asbestos" "1953-1954" 91 = [1] := rfl
example : oathWithinThirtyDays 30 := by unfold oathWithinThirtyDays; decide
example : ¬ oathWithinThirtyDays 31 := by unfold oathWithinThirtyDays; decide
example : electedPersonOathHasRequiredContent
    ⟨"Camille", .mayor, "Example municipality", True, True, True, True⟩ :=
  ⟨by decide, by decide, trivial, trivial, trivial, trivial⟩
example : ¬ initialPredecessorSectionRepealed 825 True := fun h => h.2.1 ⟨by decide, by decide⟩
example : ¬ initialPredecessorSectionRepealed 889 True := fun h => h.2.2 rfl
example : updateProvisionListed (.wholeSection 858) = true := rfl
example : updateProvisionListed (.wholeSection 798) = false := rfl
example : updateProvisionListed (.wholeSection 697) = false := rfl
example : updateProvisionListed (.paragraph 697 1) = true := rfl
example : updateProvisionListed (.paragraph 833 3) = true := rfl
example : updateProvisionListed (.paragraph 833 1) = false := rfl
example : updatePredecessorProvisionRepealed .schedule True := ⟨trivial, rfl⟩

end QuebecLaw.MunicipalElections.Schedules
