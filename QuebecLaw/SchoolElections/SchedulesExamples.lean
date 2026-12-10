import QuebecLaw.SchoolElections.Schedules

namespace QuebecLaw.SchoolElections.Schedules

example : prescribedBallotSpecimen True True True := ⟨trivial, trivial, trivial⟩

example : ¬ prescribedBallotSpecimen True True False := fun ballot => ballot.2.2

example : initialConsolidationRepeals True True True 278 :=
  ⟨trivial, trivial, trivial, by decide, by decide⟩

example : ¬ initialConsolidationRepeals True True True 279 :=
  fun repeal => repeal.2.2.2.1 rfl

example : ¬ initialConsolidationRepeals True True True 285 :=
  fun repeal => repeal.2.2.2.2 rfl

example : ¬ updateRepealsParagraph4 True True False := fun repeal => repeal.2.2

end QuebecLaw.SchoolElections.Schedules
