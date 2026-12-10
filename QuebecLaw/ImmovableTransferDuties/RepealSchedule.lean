namespace QuebecLaw.ImmovableTransferDuties.RepealSchedule

/-- The schedule identifies the September 1, 1991 version of predecessor M-39. -/
def predecessorVersionDate : Nat := 19910901

/-- The official chapter status list supplies a separate calendar date for actual repeal. -/
def publisherReportedPredecessorRepealDate : Nat := 19921231

/-- Under R-3 s. 9, commencement of revised chapter D-15.1 triggers the repeal. -/
def predecessorRepealTriggered (revisedChapterD15_1InForce : Prop) : Prop :=
  revisedChapterD15_1InForce

end QuebecLaw.ImmovableTransferDuties.RepealSchedule
