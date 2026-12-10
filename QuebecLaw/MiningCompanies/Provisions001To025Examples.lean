import QuebecLaw.MiningCompanies.Provisions001To025

namespace QuebecLaw.MiningCompanies.Provisions001To025Examples

open QuebecLaw.MiningCompanies.Provisions001To025

example : ¬ coveredMiningCompany False True True :=
  fun company => company.1

example : unpaidShareCallForfeitureGate True True 60 :=
  ⟨True.intro, True.intro, by decide⟩

example : ¬ unpaidShareCallForfeitureGate True True 59 :=
  fun forfeiture => (by decide : ¬ 60 ≤ 59) forfeiture.2.2

example : shareIssueBylawPrerequisites True True True True 30 :=
  ⟨True.intro, True.intro, True.intro, by decide, True.intro⟩

example : ¬ shareIssueBylawPrerequisites True True True True 31 :=
  fun prerequisites => (by decide : ¬ 31 ≤ 30) prerequisites.2.2.2.1

example : ¬ wageActionAgainstDirectorGate True True True True False :=
  fun action => action.2.2.2.2

end QuebecLaw.MiningCompanies.Provisions001To025Examples
