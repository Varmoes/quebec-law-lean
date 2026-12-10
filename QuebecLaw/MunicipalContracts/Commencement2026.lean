namespace QuebecLaw.MunicipalContracts.Commencement2026

/-- Sections enacted on March 25, 2025 under 2025, c. 4, s. 102(1). -/
def march2025Sections : List Nat :=
  [142, 145, 148, 158, 161, 165, 175, 178, 185, 187, 192, 199, 228, 237,
   245, 246, 247, 251, 252, 253, 256, 258, 260]

/-- Sections outside the April 2026 order and the March 2025 enactment list. -/
def otherCommencementSection (sectionNumber : Nat) : Bool :=
  decide (101 ≤ sectionNumber ∧ sectionNumber ≤ 114) || sectionNumber == 137

/-- Dates verified from the commencement order and its recital, encoded as YYYYMMDD.
For section 266, the result applies only outside its two express exceptions. -/
def verifiedCommencement (sectionNumber : Nat) : Option Nat :=
  if 1 ≤ sectionNumber ∧ sectionNumber ≤ 266 then
    if march2025Sections.contains sectionNumber then some 20250325
    else if otherCommencementSection sectionNumber then none
    else some 20260401
  else none

inductive Section266Scope where
  | generalApplication
  | section112FirstParagraph
  | section137
  deriving DecidableEq

def section266Commencement : Section266Scope → Option Nat
  | .generalApplication => verifiedCommencement 266
  | .section112FirstParagraph | .section137 => none

end QuebecLaw.MunicipalContracts.Commencement2026
