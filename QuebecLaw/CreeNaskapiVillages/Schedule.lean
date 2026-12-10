namespace QuebecLaw.CreeNaskapiVillages.Schedule

/-- The groups of provisions of S.Q. 1978, c. 88 named by the repeal schedule. -/
inductive RepealedProvision where
  | chapterAsInForceJune1979
  | section1Paragraph4_1
  | section1Paragraph15_1
  | section9_1
  | section14LastTwoParagraphs
  deriving DecidableEq, Repr

def versionDate : RepealedProvision → Nat
  | .chapterAsInForceJune1979 => 19790601
  | .section1Paragraph4_1 | .section1Paragraph15_1 | .section9_1
  | .section14LastTwoParagraphs => 19811231

/-- The schedule applies the consolidation trigger to one group and the updating trigger to the other. -/
def repealTriggered (provision : RepealedProvision)
    (revisedChapterInForce december1981UpdateInForce : Prop) : Prop :=
  match provision with
  | .chapterAsInForceJune1979 => revisedChapterInForce
  | .section1Paragraph4_1 | .section1Paragraph15_1 | .section9_1
  | .section14LastTwoParagraphs => december1981UpdateInForce

end QuebecLaw.CreeNaskapiVillages.Schedule
