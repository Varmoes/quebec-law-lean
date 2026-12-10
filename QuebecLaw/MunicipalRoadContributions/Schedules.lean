namespace QuebecLaw.MunicipalRoadContributions.Schedules

/-- C-66, Repeal Schedule. Dates are validated YYYYMMDD keys. -/
def RevisedStatutes1964Chapter180Repealed
    (isPredecessorChapterVersionInForceOnDecember31Of1977
      revisedChapterCommencementVerified : Prop)
    (commencementDate evaluationDate : Nat) : Prop :=
  isPredecessorChapterVersionInForceOnDecember31Of1977 ∧
    revisedChapterCommencementVerified ∧ commencementDate ≤ evaluationDate

end QuebecLaw.MunicipalRoadContributions.Schedules
