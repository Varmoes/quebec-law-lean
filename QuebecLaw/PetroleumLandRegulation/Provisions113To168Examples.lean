import QuebecLaw.PetroleumLandRegulation.Provisions113To168

namespace QuebecLaw.PetroleumLandRegulation.Provisions113To168

example : ¬ stratigraphicSealingMayBegin True False True :=
  fun facts => facts.2.2

example : stratigraphicExtendedRestorationStartNoticeComplies 7 True True True :=
  ⟨True.intro, fun _ => ⟨True.intro, by decide⟩⟩

example : ¬ landDrillingAuthorizationApplicationDocumentsComply 5491
    True True True True True True :=
  fun facts => (by decide : (5491 : Nat) ≠ 5492) facts.2.1

example : landDrillingLicenceBoundarySitingCore True True :=
  ⟨True.intro, True.intro⟩

example : ¬ landDrillingDailySafetyCheckDutyComplies True True False True :=
  fun facts => facts.2.2 True.intro

example : ¬ landDrillingObservationWellAnnualReportComplies True True True False True :=
  fun facts => facts.2.2.2.2

end QuebecLaw.PetroleumLandRegulation.Provisions113To168
