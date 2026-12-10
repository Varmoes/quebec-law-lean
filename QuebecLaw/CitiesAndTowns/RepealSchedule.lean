namespace QuebecLaw.CitiesAndTowns.RepealSchedule

inductive PredecessorSection where
  | section4a
  | section576
  | section577
  | section658
  | other
  deriving DecidableEq

/-- The two partial exceptions require evidence about the portion at issue. -/
def excepted : PredecessorSection → Prop → Prop
  | .section4a, _ | .section577, _ => True
  | .section576, partSpecificallyExcepted | .section658, partSpecificallyExcepted =>
      partSpecificallyExcepted
  | .other, _ => False

def predecessorProvisionRepealed (predecessor : PredecessorSection)
    (fromDecember1977Version revisedChapterCommenced partSpecificallyExcepted : Prop) : Prop :=
  fromDecember1977Version ∧ revisedChapterCommenced ∧
    ¬ excepted predecessor partSpecificallyExcepted

end QuebecLaw.CitiesAndTowns.RepealSchedule
