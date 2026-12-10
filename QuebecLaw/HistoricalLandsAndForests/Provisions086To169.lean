namespace QuebecLaw.HistoricalLandsAndForests.Provisions086To169

/-- The archive preserves a replacement marker for every section in this range.
    The date and the historical context must be independently established. -/
def replacedByForestAct
    (verifiedReplacementContext : Prop) (sectionNumber dateYYYYMMDD : Nat) : Prop :=
  verifiedReplacementContext ∧ 85 ≤ sectionNumber ∧ sectionNumber ≤ 168 ∧
    19870401 ≤ dateYYYYMMDD

end QuebecLaw.HistoricalLandsAndForests.Provisions086To169
