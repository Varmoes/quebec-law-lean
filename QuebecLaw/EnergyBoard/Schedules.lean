namespace QuebecLaw.EnergyBoard

/-- Schedule II reporting categories, including item 10.1 and excluding repealed item 14. -/
def distributorReportItems : List String :=
  ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "10.1", "11", "12", "13",
    "15", "16", "17", "18", "19", "20"]

/-- Schedule II, item 10. Each reported project has six prescribed components. -/
def investmentProjectReportItems : List String := ["a", "b", "c", "d", "e", "f"]

def distributorScheduleReportComplete
    (verifiedVersionApplies transmissionRequiredUnderSection75_1 : Prop)
    (verifiedItemCovered : String → Prop) : Prop :=
  verifiedVersionApplies ∧ transmissionRequiredUnderSection75_1 ∧
    ∀ item ∈ distributorReportItems, verifiedItemCovered item

def investmentProjectReportComplete (verifiedProjectItemCovered : String → Prop) : Prop :=
  ∀ item ∈ investmentProjectReportItems, verifiedProjectItemCovered item

inductive RepealSnapshot
  | march1997 | april1998 | april1999

inductive FormerProvision
  | wholeSection (number : Nat)
  | paragraph (sectionNumber paragraphNumber : Nat)
  | subparagraph (sectionNumber paragraphNumber subparagraphNumber : Nat)

private def april1998Sections (sectionNumber : Nat) : Prop :=
  sectionNumber ∈ [122, 134, 135, 137, 138, 166] ∨
    ∃ bounds ∈ [(1, 7), (9, 30), (32, 71), (73, 75), (77, 113), (115, 118),
      (127, 132), (140, 142), (147, 156), (158, 162), (168, 171)],
      bounds.1 ≤ sectionNumber ∧ sectionNumber ≤ bounds.2

private def april1999Sections (sectionNumber : Nat) : Prop :=
  sectionNumber ∈ [72, 76, 119, 120, 121, 123, 124, 125, 133, 136, 164]

/-- The three repeal clauses use different snapshots of 1996, c. 61.
    Whole-section entries distinguish independent paragraph-level repeals. -/
def formerProvisionListed (snapshot : RepealSnapshot) (provision : FormerProvision) : Prop :=
  match snapshot, provision with
  | .march1997, .wholeSection n => n ∉ [143, 144, 145, 146, 157, 173]
  | .march1997, .paragraph n _ | .march1997, .subparagraph n _ _ =>
    n ∉ [143, 144, 145, 146, 157, 173]
  | .april1998, .wholeSection n => april1998Sections n
  | .april1998, .paragraph n p =>
    april1998Sections n ∨ (n = 31 ∧ p = 2) ∨ (n = 114 ∧ p ∈ [1, 2, 3, 4, 5, 6]) ∨
      (n = 167 ∧ p = 1)
  | .april1998, .subparagraph n p i =>
    april1998Sections n ∨ (n = 31 ∧ (p = 2 ∨ (p = 1 ∧ i ∈ [1, 2, 4, 5]))) ∨
      (n = 114 ∧ p ∈ [1, 2, 3, 4, 5, 6]) ∨ (n = 167 ∧ p = 1)
  | .april1999, .wholeSection n => april1999Sections n
  | .april1999, .paragraph n p => april1999Sections n ∨ (n = 114 ∧ p = 7)
  | .april1999, .subparagraph n p i =>
    april1999Sections n ∨ (n = 31 ∧ p = 1 ∧ i = 3) ∨ (n = 114 ∧ p = 7)

def repealScheduleRepeals (verifiedScheduleApplies provisionInNamedVersion
    consolidationOrUpdateInForce : Prop) (snapshot : RepealSnapshot)
    (provision : FormerProvision) : Prop :=
  verifiedScheduleApplies ∧ provisionInNamedVersion ∧ consolidationOrUpdateInForce ∧
    formerProvisionListed snapshot provision

end QuebecLaw.EnergyBoard
