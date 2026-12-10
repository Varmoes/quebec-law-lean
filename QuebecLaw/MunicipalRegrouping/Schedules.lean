namespace QuebecLaw.MunicipalRegrouping.Schedules

/-- R-19, Repeal Schedule. The partial section 25 exception is a historical
classification supplied by the caller. Dates are validated YYYYMMDD keys. -/
def Statutes1971Chapter53ProvisionRepealed
    (fromVersionInForceOnDecember31Of1977
      withinExceptedPartOfSection25 : Prop)
    (predecessorSection : Nat) (revisedChapterCommencementVerified : Prop)
    (commencementDate evaluationDate : Nat) : Prop :=
  fromVersionInForceOnDecember31Of1977 ∧
    ¬ withinExceptedPartOfSection25 ∧ predecessorSection ≠ 28 ∧ predecessorSection ≠ 29 ∧
    revisedChapterCommencementVerified ∧ commencementDate ≤ evaluationDate

end QuebecLaw.MunicipalRegrouping.Schedules
