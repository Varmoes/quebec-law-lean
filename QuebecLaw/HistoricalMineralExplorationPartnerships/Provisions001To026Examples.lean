import QuebecLaw.HistoricalMineralExplorationPartnerships.Provisions001To026

namespace QuebecLaw.HistoricalMineralExplorationPartnerships.Provisions001To026

example : historicalMineralPartnershipDeclarationCore 3 10000 1000
    True True True True True True :=
  ⟨True.intro, by decide, rfl, by decide, True.intro, True.intro, True.intro, True.intro, True.intro⟩

example : ¬ historicalMineralPartnershipSubscriptionCreatesMembership True True False True :=
  fun facts => facts.2.2.2

example : ¬ historicalMineralPartnershipFormationRecognized True False :=
  fun facts => facts.1

example : historicalMineralPartnershipMeetingQuorumCore 2 250 1000 True :=
  ⟨True.intro, by decide, by decide, by decide⟩

example : ¬ historicalMineralPartnershipShareholderDistributionPermitted False True :=
  fun facts => facts.2

end QuebecLaw.HistoricalMineralExplorationPartnerships.Provisions001To026
