namespace QuebecLaw.MunicipalRailwayCrossings.Schedules

/-- A-15, Repeal Schedule. Dates are validated YYYYMMDD keys. -/
def RevisedStatutes1964Chapter181Repealed
    (isPredecessorChapterVersionInForceOnDecember31Of1977
      revisedChapterCommencementVerified : Prop)
    (commencementDate evaluationDate : Nat) : Prop :=
  isPredecessorChapterVersionInForceOnDecember31Of1977 ∧
    revisedChapterCommencementVerified ∧ commencementDate ≤ evaluationDate

end QuebecLaw.MunicipalRailwayCrossings.Schedules
