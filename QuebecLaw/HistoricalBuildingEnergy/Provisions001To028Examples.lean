import QuebecLaw.HistoricalBuildingEnergy.Provisions001To028

namespace QuebecLaw.HistoricalBuildingEnergy.Provisions001To028

example : ¬ coveredBuilding True True False False :=
  fun applies => applies.1

example : ¬ projectWithinAct True True True True False True :=
  fun applies => applies.2.2.2.1 ⟨True.intro, True.intro⟩

example : professionalCertificationComplies True True False False True :=
  ⟨True.intro, True.intro, True.intro, False.elim⟩

example : contraventionFine 4250 true True True :=
  ⟨True.intro, True.intro, by decide, by decide⟩

example : ¬ penalProceedingWithinTime True False True :=
  fun applies => applies.2.2

end QuebecLaw.HistoricalBuildingEnergy.Provisions001To028
