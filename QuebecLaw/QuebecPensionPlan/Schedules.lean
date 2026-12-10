namespace QuebecLaw.QuebecPensionPlan.Schedules

inductive PredecessorUnit where
  | section144SecondParagraph
  | section164
  | exceptedPartOfSection224
  | section234g
  | section235
  | section236
  | other
  deriving DecidableEq

/-- The first repeal clause preserves the six expressly excepted units. -/
def consolidationRepeals
    (scheduleApplies targetInDecember1977Edition revisedChapterCommenced : Prop)
    (target : PredecessorUnit) : Prop :=
  scheduleApplies ∧ targetInDecember1977Edition ∧ revisedChapterCommenced ∧
    target = .other

/-- The second repeal clause concerns paragraph e of section 165a in the June 1979 edition. -/
def updateRepealsParagraph165aE
    (scheduleApplies targetInJune1979Edition june1979UpdateCommenced : Prop) : Prop :=
  scheduleApplies ∧ targetInJune1979Edition ∧ june1979UpdateCommenced

end QuebecLaw.QuebecPensionPlan.Schedules
