import QuebecLaw.ForestStandards2017.Provisions057To084

namespace QuebecLaw.ForestStandards2017.Provisions057To084

example : ¬ lakeCrossingRoadWorkProhibited True False False :=
  fun h => h.1

example : ¬ lakeCrossingRoadWorkProhibited True True True :=
  fun h => h.2.2 True.intro

example : forestRoadRepairNoticeTimely 7 True True True :=
  ⟨True.intro, True.intro, True.intro, by decide⟩

example : ¬ forestRoadRepairNoticeTimely 6 True True True :=
  fun h => (by decide : ¬ (7 ≤ 6)) h.2.2.2

example : protectedForestRoadRightOfWayLimitComplies 20 True True :=
  ⟨True.intro, fun _ => by decide⟩

example : ¬ forestSugarBushMotorAccessControlAuthorized True True False True True :=
  fun h => h.2.2.2.1

end QuebecLaw.ForestStandards2017.Provisions057To084
