import QuebecLaw.PetroleumLandRegulation.Provisions169To224

namespace QuebecLaw.PetroleumLandRegulation.Provisions169To224Examples

open QuebecLaw.PetroleumLandRegulation.Provisions169To224

example : ¬ completionCommencement False True True :=
  fun commencement => commencement.1

example : completionAdvanceNotice True True 7 :=
  ⟨True.intro, True.intro, by decide⟩

example : ¬ completionAdvanceNotice True True 6 :=
  fun notice => (by decide : ¬ 7 ≤ 6) notice.2.2

example : completionWeeklyReports True True True False True :=
  ⟨True.intro, fun _ => ⟨fun _ => True.intro, fun notHoliday => notHoliday True.intro⟩⟩

example : reconditioningApplicationAccompaniments True True True 5492 :=
  ⟨True.intro, True.intro, True.intro, rfl⟩

example : ¬ postSeismicResumptionGate True True True False :=
  fun gate => (gate.2 True.intro).2

end QuebecLaw.PetroleumLandRegulation.Provisions169To224Examples
