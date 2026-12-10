namespace QuebecLaw.HistoricalQuebecFlag.Provisions001To003

/-- The archive records replacement on November 5, 1999. Verify the applicable
    former statute for the event independently. Dates use YYYYMMDD. -/
structure HistoricalContext where
  formerEditionApplies : Prop
  date : Nat

def withinFormerScope (c : HistoricalContext) : Prop :=
  c.formerEditionApplies ∧ c.date < 19991105

/-- D-13, s. 1 recognizes the described fleurdelisé as official from January 21, 1948. -/
def formerlyOfficialQuebecFlag (c : HistoricalContext)
    (whiteCross skyBlueField verticalFleursDeLis : Prop) : Prop :=
  withinFormerScope c ∧ 19480121 ≤ c.date ∧ whiteCross ∧ skyBlueField ∧ verticalFleursDeLis

/-- D-13, s. 2. The former display obligation applies in both listed settings. -/
def formerFlagDisplayRequired (c : HistoricalContext)
    (centralTowerOfParliamentBuildings officialProvincialEvent : Prop) : Prop :=
  withinFormerScope c ∧ (centralTowerOfParliamentBuildings ∨ officialProvincialEvent)

end QuebecLaw.HistoricalQuebecFlag.Provisions001To003
