import QuebecLaw.HistoricalEconomicDevelopmentMinistry.ResearchFundSignature

namespace QuebecLaw.HistoricalEconomicDevelopmentMinistry.ResearchFundSignature

example : administrationDirectorPurchaseSignature True True 10000000 :=
  ⟨trivial, trivial, by decide⟩

example : ¬ jointPurchaseSignature True True True .chiefScientist .scientificDirector 10000000 :=
  fun h => (by decide : ¬ 10000000 < 10000000) h.2.2

example : jointPurchaseSignature True True True .chiefScientist .scientificDirector 10000001 :=
  ⟨⟨trivial, trivial, by decide, trivial, trivial⟩, trivial, by decide⟩

example : ¬ jointSignature True True .chiefScientist .chiefScientist :=
  fun h => h.2.2.1 rfl

example : ¬ delegatedExpenditureSignatureEffective True True False True True :=
  fun h => h.2.2.1

end QuebecLaw.HistoricalEconomicDevelopmentMinistry.ResearchFundSignature
