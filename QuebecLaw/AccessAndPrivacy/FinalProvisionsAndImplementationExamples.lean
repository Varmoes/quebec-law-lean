import QuebecLaw.AccessAndPrivacy.FinalProvisionsAndImplementation

namespace QuebecLaw.AccessAndPrivacy.FinalProvisionsAndImplementation

example : ¬ existingRightNotLimited True True False False False := by
  simp [existingRightNotLimited]

example : ¬ historicalDocumentRefusalAvailable False True True := by
  simp [historicalDocumentRefusalAvailable]

example : ¬ implementationReportComplies True True True False 0 16 := by
  simp [implementationReportComplies]

example : implementationReportDeadlineYear 2 = 2036 := rfl

end QuebecLaw.AccessAndPrivacy.FinalProvisionsAndImplementation
