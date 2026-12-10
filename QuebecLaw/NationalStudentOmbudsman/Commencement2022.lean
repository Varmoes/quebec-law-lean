import QuebecLaw.NationalStudentOmbudsman.Commencement2023

namespace QuebecLaw.NationalStudentOmbudsman.Commencement2022

open Commencement2023 (Provision)

/-- Dates assigned by the original section 103 and O.C. 1307-2022.
    Dates are represented as YYYYMMDD. The numbered and unnumbered
    paragraph constructors distinguish the units named in the order. -/
def originalActAndFirstOrderDate : Provision → Option Nat
  | .wholeSection number =>
    if number = 92 ∨ number = 100 then some 20220602
    else if (1 ≤ number ∧ number ≤ 15) ∨ number = 18 ∨ number = 52 ∨ number = 55 then
      some 20220629
    else if number = 77 ∨ number = 86 then some 20230915
    else none
  | .paragraph 53 1 => some 20220629
  | .numberedParagraph 71 1 | .numberedParagraph 71 3 |
    .numberedParagraph 79 2 => some 20230915
  | _ => none

/-- A date from the original Act or first order, subject to a verified
    version and applicable legal history. -/
def verifiesOriginalOrFirstOrderDate (verifiedSourcesApply : Prop) (provision : Provision)
    (date : Nat) : Prop :=
  verifiedSourcesApply ∧ originalActAndFirstOrderDate provision = some date

end QuebecLaw.NationalStudentOmbudsman.Commencement2022
