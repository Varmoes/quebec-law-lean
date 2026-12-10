namespace QuebecLaw.BuildingAct

/-- Each snapshot is an edition of 1985, c. 34 named in the repeal schedule. -/
inductive ConsolidationSnapshot
  | march1986 | march1987 | march1989 | march1992 | march1997
  | april1998 | april2001 | april2003 | march2005

structure RepealSelection where
  singleSections : List Nat := []
  sectionRanges : List (Nat × Nat) := []
  individualParagraphs : List (Nat × Nat) := []

private def scheduledSelection : ConsolidationSnapshot → RepealSelection
  | .march1986 => {}
  | .march1987 => {singleSections := [224, 226, 227], individualParagraphs := [(228, 2), (228, 3)]}
  | .march1989 => {
      singleSections := [221]
      sectionRanges := [(269, 273)]
      individualParagraphs := [(229, 1)]}
  | .march1992 => {
      singleSections := [1, 2, 4, 11, 41, 42, 112, 115, 117, 118, 129, 155, 166, 167,
        178, 179, 182, 185, 189, 196, 197, 200, 201, 203, 204, 209, 215, 216, 231, 238,
        247, 252, 257, 258, 261, 262]
      sectionRanges := [(7, 9), (44, 73), (75, 86), (150, 153), (161, 164), (169, 176),
        (191, 193), (211, 213), (240, 243), (285, 290), (292, 297)]
      individualParagraphs := [(160, 2), (165, 2), (194, 1), (194, 2), (194, 4), (194, 5),
        (194, 7), (230, 4), (245, 4), (255, 2), (291, 1)]}
  | .march1997 => {individualParagraphs := [(160, 1), (165, 1)]}
  | .april1998 => {individualParagraphs := [(230, 3), (245, 1), (245, 3)]}
  | .april2001 => {
      singleSections := [3, 5, 10, 36, 113, 114, 116, 198, 199, 210]
      sectionRanges := [(12, 18), (20, 23), (122, 128), (132, 139)]
      individualParagraphs := [(194, 3), (194, 6)]}
  | .april2003 => {
      singleSections := [6, 19, 37, 39, 119, 239, 259, 260]
      sectionRanges := [(24, 27), (29, 35)]
      individualParagraphs := [(230, 1), (230, 2), (245, 2), (291, 2)]}
  | .march2005 => {singleSections := [38]}

/-- A missing paragraph indicates that the inquiry concerns the whole section. -/
def repealScheduleLists (snapshot : ConsolidationSnapshot) (sectionNumber : Nat)
    (paragraph : Option Nat) : Bool :=
  match snapshot with
  | .march1986 => sectionNumber != 301
  | _ =>
    let selection := scheduledSelection snapshot
    selection.singleSections.contains sectionNumber ||
      selection.sectionRanges.any (fun (first, last) => first <= sectionNumber && sectionNumber <= last) ||
      match paragraph with
      | none => false
      | some number => selection.individualParagraphs.contains (sectionNumber, number)

def repealScheduleApplies (verifiedScheduleApplies provisionInNamedEdition
    consolidationOrUpdateInForce : Prop) (snapshot : ConsolidationSnapshot)
    (sectionNumber : Nat) (paragraph : Option Nat) : Prop :=
  verifiedScheduleApplies ∧ provisionInNamedEdition ∧ consolidationOrUpdateInForce ∧
    repealScheduleLists snapshot sectionNumber paragraph = true

end QuebecLaw.BuildingAct
