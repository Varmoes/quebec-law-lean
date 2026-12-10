namespace QuebecLaw.MunicipalBribery.Schedules

/-- F-6, Repeal Schedule. Dates are validated YYYYMMDD keys. The commencement of
the revised chapter is supplied after verification of the historical source. -/
def RevisedStatutes1964Chapter173Repealed
    (isChapter173VersionInForceOnDecember31Of1977
      revisedChapterF6CommencementVerified : Prop)
    (commencementDate evaluationDate : Nat) : Prop :=
  isChapter173VersionInForceOnDecember31Of1977 ∧
    revisedChapterF6CommencementVerified ∧ commencementDate ≤ evaluationDate

end QuebecLaw.MunicipalBribery.Schedules
