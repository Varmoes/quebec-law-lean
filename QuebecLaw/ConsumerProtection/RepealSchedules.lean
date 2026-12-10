namespace QuebecLaw.ConsumerProtection.RepealSchedules

inductive SourcePart
  | wholeSection (number : Nat)
  | paragraph (sectionNumber ordinal : Nat)
  | letteredParagraph (sectionNumber paragraph : Nat) (letter : Char)
  | schedule (number : Nat)
  deriving DecidableEq

inductive ConsolidationNotice
  | initial | november1980 | december1981 | january1983
  deriving DecidableEq

private def sectionOf : SourcePart → Option Nat
  | .wholeSection n | .paragraph n _ | .letteredParagraph n _ _ => some n
  | .schedule _ => none

private def wholeSections1980 : List (Nat × Nat) :=
  [(2, 5), (7, 155), (157, 222), (224, 245), (247, 255), (257, 290), (300, 300),
   (305, 307), (309, 349), (353, 354), (356, 361)]

private def sectionSelected (part : SourcePart) (ranges : List (Nat × Nat)) : Bool :=
  (sectionOf part).any fun n => ranges.any fun (first, last) => first ≤ n && n ≤ last

private def particularParts1980 : SourcePart → Bool
  | .letteredParagraph 1 _ letter =>
    ('a' ≤ letter && letter ≤ 'h') || letter == 'k' || ('m' ≤ letter && letter ≤ 'o')
  | .letteredParagraph 6 _ letter => letter == 'a' || letter == 'b'
  | .letteredParagraph 156 1 letter => ('a' ≤ letter && letter ≤ 'g') || letter == 'i'
  | .paragraph 156 2 | .letteredParagraph 156 2 _ |
    .paragraph 362 1 | .letteredParagraph 362 1 _ => true
  | .schedule n => 1 ≤ n && n ≤ 10
  | _ => false

/-- Identifies the parts of the source enactment, 1978, c. 9, selected by each notice. -/
def selectedForRepeal (notice : ConsolidationNotice) (part : SourcePart) : Bool :=
  match notice with
  | .initial => sectionOf part != some 355
  | .november1980 => sectionSelected part wholeSections1980 || particularParts1980 part
  | .december1981 => sectionSelected part [(256, 256), (308, 308)]
  | .january1983 => sectionSelected part [(223, 223)]

def repealTakesEffect (notice : ConsolidationNotice) (part : SourcePart)
    (inForceAtNoticeSnapshot updateCommenced : Bool) : Bool :=
  selectedForRepeal notice part && inForceAtNoticeSnapshot && updateCommenced

end QuebecLaw.ConsumerProtection.RepealSchedules
