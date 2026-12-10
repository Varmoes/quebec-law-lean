namespace QuebecLaw.HistoricalFloralEmblem.Provisions001To002

/-- E-5 s. 1. Statutory botanical name of the historical floral emblem. -/
def designatedFloralEmblem (botanicalName : String)
    (verifiedHistoricalProvisionApplies : Prop) : Prop :=
  verifiedHistoricalProvisionApplies ∧ botanicalName = "lilium candidum"

end QuebecLaw.HistoricalFloralEmblem.Provisions001To002
