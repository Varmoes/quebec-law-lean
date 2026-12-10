import QuebecLaw.CitiesAndTowns.Provisions561To595

namespace QuebecLaw.CitiesAndTowns.Provisions561To595

example : maySeekBylawQuashing True True True True := ⟨trivial, trivial, trivial, trivial⟩
example : ¬ quashingApplicationContentsSufficient True True False := fun h => h.2 trivial
example : quashingApplicationContentsSufficient True False False := ⟨trivial, id⟩
example : quashingApplicationServiceTimely True 4 := ⟨trivial, by decide⟩
example : ¬ quashingApplicationServiceTimely True 3 := fun h => (by decide : ¬ 4 ≤ 3) h.2
example : ¬ quashingApplicationSecurityGate False True := fun h => h.1
example : bylawCeasesFromQuashingJudgment true 20260401 = some 20260401 := rfl
example : bylawCeasesFromQuashingJudgment false 20260401 = none := rfl
example : ¬ costJudgmentExecutableAgainstSurety True 14 := fun h => (by decide : ¬ 15 ≤ 14) h.2
example : finalQuashingAppealTimely True 30 := ⟨trivial, by decide⟩
example : ¬ finalQuashingAppealTimely True 31 := fun h => (by decide : ¬ 31 ≤ 30) h.2

end QuebecLaw.CitiesAndTowns.Provisions561To595
