import QuebecLaw.ImmovableTransferDuties.RepealSchedule

namespace QuebecLaw.ImmovableTransferDuties.RepealSchedule

example : predecessorVersionDate = 19910901 := rfl
example : publisherReportedPredecessorRepealDate = 19921231 := rfl
example : predecessorRepealTriggered True := trivial
example : ¬ predecessorRepealTriggered False := id

end QuebecLaw.ImmovableTransferDuties.RepealSchedule
