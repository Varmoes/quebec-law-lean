namespace QuebecLaw.NationalStudentOmbudsman.Commencement2023

inductive Provision where
  | wholeSection (sectionNumber : Nat)
  | paragraph (sectionNumber paragraphNumber : Nat)
  | numberedParagraph (sectionNumber itemNumber : Nat)
  deriving DecidableEq, Repr

inductive CommencementDate where
  | april1_2023
  | august28_2023
  deriving DecidableEq, Repr

def aprilSections : List Nat :=
  [17, 21, 22, 61, 62, 63, 64, 65, 68, 102]

def augustSections : List Nat :=
  [16, 19, 20] ++ List.range' 23 29 ++ [54] ++ List.range' 56 5 ++
    [66, 67, 69, 70] ++ List.range' 72 5 ++ [78] ++ List.range' 80 6 ++
    List.range' 87 5 ++ List.range' 93 7 ++ [101]

/-- Dates set by the operative clauses of O.C. 621-2023. A whole-section
entry represents an undivided commencement assignment. A split section is
queried by its paragraph or numbered paragraph. -/
def commencementSetByOrder : Provision → Option CommencementDate
  | .wholeSection sectionNumber =>
    if aprilSections.contains sectionNumber then some .april1_2023
    else if augustSections.contains sectionNumber then some .august28_2023
    else none
  | .paragraph 53 2 => some .august28_2023
  | .numberedParagraph 71 itemNumber =>
    if [2, 4, 5].contains itemNumber then some .august28_2023 else none
  | .numberedParagraph 79 itemNumber =>
    if [1, 3, 4].contains itemNumber then some .august28_2023 else none
  | _ => none

/-- A date assignment under the order, conditional on its verified applicability. -/
def orderSetsCommencement
    (verifiedOrderApplies : Prop) (provision : Provision) (date : CommencementDate) : Prop :=
  verifiedOrderApplies ∧ commencementSetByOrder provision = some date

end QuebecLaw.NationalStudentOmbudsman.Commencement2023
