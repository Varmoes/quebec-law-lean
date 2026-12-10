namespace QuebecLaw.HighwaySafety.RepealSchedules

inductive SourcePart
  | wholeSection (number : Nat)
  | paragraph (sectionNumber ordinal : Nat)
  deriving DecidableEq

inductive Consolidation
  | initial | september1987 | march1988 | march1989 | september1990
  deriving DecidableEq

private def sections1987 : List (Nat × Nat) :=
  [(1, 10), (12, 75), (81, 83), (85, 104), (107, 116), (127, 142), (146, 150),
    (167, 179), (187, 188), (190, 191), (195, 206), (210, 331), (333, 387), (390, 412),
    (415, 495), (497, 520), (522, 617), (620, 623), (625, 638), (640, 649),
    (651, 653), (655, 655), (657, 659), (661, 661), (664, 665), (668, 669)]

private def sections1988 : List (Nat × Nat) :=
  [(11, 11), (76, 80), (105, 106), (117, 126), (143, 145), (151, 166), (180, 180),
    (182, 186), (192, 193), (207, 209), (388, 388), (639, 639), (654, 654),
    (656, 656), (666, 667)]

private def inRanges (number : Nat) (ranges : List (Nat × Nat)) : Bool :=
  ranges.any fun (first, last) => first ≤ number && number ≤ last

private def sourceSection : SourcePart → Nat
  | .wholeSection number | .paragraph number _ => number

/-- Whole-section selections also apply to their constituent paragraphs. -/
def selectedForRepeal (consolidation : Consolidation) (part : SourcePart) : Bool :=
  let number := sourceSection part
  match consolidation with
  | .initial => !([670, 671, 676].contains number)
  | .september1987 =>
    inRanges number sections1987 ||
      ([.paragraph 189 1, .paragraph 189 3, .paragraph 521 4, .paragraph 521 7,
        .paragraph 521 8, .paragraph 521 9, .paragraph 521 10, .paragraph 521 11] :
          List SourcePart).contains part
  | .march1988 =>
    inRanges number sections1988 ||
      ([.paragraph 181 1, .paragraph 521 1, .paragraph 521 2, .paragraph 521 3,
        .paragraph 521 6] : List SourcePart).contains part
  | .march1989 =>
    [84, 194, 413, 414].contains number || part == .paragraph 181 2 || part == .paragraph 189 2
  | .september1990 => part == .paragraph 521 5

/-- Each notice depends on force at its own reference snapshot and commencement of its update. -/
def repealedByNotice (consolidation : Consolidation) (part : SourcePart)
    (inForceAtSnapshot updateCommenced : Bool) : Bool :=
  selectedForRepeal consolidation part && inForceAtSnapshot && updateCommenced

end QuebecLaw.HighwaySafety.RepealSchedules
