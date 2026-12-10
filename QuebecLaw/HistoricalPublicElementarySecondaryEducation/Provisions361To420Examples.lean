import QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions361To420

namespace QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions361To420

example : ¬ historicalApplicability True 19890701 False :=
  fun h => h.2.elim (by decide) False.elim

example : schoolTaxDemandTimely True True True 20 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : ¬ schoolTaxDue True True 30 :=
  fun h => (by decide : ¬ 31 ≤ 30) h.2.2

example : oppositionTriggersStayAndReturn True True True True 8 :=
  ⟨trivial, trivial, trivial, trivial, by decide⟩

example : ¬ schoolBoardBidWithinCap True True True 1010 900 100 :=
  fun h => (by decide : ¬ 1010 ≤ 900 + 100) h.2.2.2

example : referendumListDepositedTimely True True 60 :=
  ⟨trivial, trivial, by decide⟩

example : ¬ increasedLevyLimitApplies True True True 3 :=
  fun h => (by decide : ¬ 3 ≤ 2) h.2.2.2

example : councilRemunerationWithinAggregateCap True 15000 3 :=
  ⟨trivial, by decide⟩

end QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions361To420
