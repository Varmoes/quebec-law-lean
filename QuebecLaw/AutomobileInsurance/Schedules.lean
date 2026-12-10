namespace QuebecLaw.AutomobileInsurance.Schedules

/-- Schedule III's nominal table, before any independently applicable indexation. -/
def dependantLumpSumDollars (completedYears : Nat) : Nat :=
  35000 - 1000 * min completedYears 16

inductive SourcePart
  | wholeSection (number : Nat)
  | letteredParagraph (sectionNumber : Nat) (letter : Char)
  deriving DecidableEq

private def sourceSection : SourcePart → Nat
  | .wholeSection number | .letteredParagraph number _ => number

private def inRanges (number : Nat) (ranges : List (Nat × Nat)) : Bool :=
  ranges.any fun (first, last) => first ≤ number && number ≤ last

def initialConsolidationRepeal (inForceDecember1977 consolidationCommenced : Bool)
    (part : SourcePart) : Bool :=
  inForceDecember1977 && consolidationCommenced &&
    !inRanges (sourceSection part) [(200, 200), (203, 214), (216, 242), (245, 245)]

private def wholeSections1979 : List (Nat × Nat) :=
  [(1, 4), (6, 70), (74, 92), (94, 150), (153, 153), (156, 194), (197, 199),
   (201, 213), (215, 223), (225, 240), (242, 244)]

def selectedForJune1979Repeal (part : SourcePart) : Bool :=
  inRanges (sourceSection part) wholeSections1979 ||
    (match part with
     | .letteredParagraph 195 letter => ('a' ≤ letter && letter ≤ 'm') ||
         ('o' ≤ letter && letter ≤ 't')
     | .letteredParagraph 196 letter => 'c' ≤ letter && letter ≤ 'f'
     | _ => false)

def june1979Repeal (inForceJune1979 updateCommenced : Bool) (part : SourcePart) : Bool :=
  inForceJune1979 && updateCommenced && selectedForJune1979Repeal part

end QuebecLaw.AutomobileInsurance.Schedules
