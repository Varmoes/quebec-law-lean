namespace QuebecLaw.Securities.RepealSchedule

inductive OriginalProvision where
  | wholeSection (number : Nat)
  | paragraph (sectionNumber paragraphNumber : Nat)
  deriving DecidableEq

def initialConsolidationRepeals (provision : OriginalProvision)
    (inForceOnJuly1_1983 initialChapterCommenced : Prop) : Prop :=
  inForceOnJuly1_1983 ∧ initialChapterCommenced ∧
    match provision with
    | .wholeSection number => number ≠ 336 ∧ number ≠ 354
    | .paragraph sectionNumber paragraphNumber =>
        sectionNumber ≠ 354 ∧ (sectionNumber ≠ 336 ∨ paragraphNumber ≠ 2)

def january1984UpdateRepealsSection339 (sectionNumber : Nat)
    (inForceOnJanuary1_1984 january1984UpdateCommenced : Prop) : Prop :=
  sectionNumber = 339 ∧ inForceOnJanuary1_1984 ∧ january1984UpdateCommenced

end QuebecLaw.Securities.RepealSchedule
