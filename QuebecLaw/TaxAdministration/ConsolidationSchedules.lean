namespace QuebecLaw.TaxAdministration.ConsolidationSchedules

structure Applicability where
  scheduleApplies : Prop
  targetInCitedPredecessor : Prop
  revisionCommenced : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.scheduleApplies ∧ a.targetInCitedPredecessor ∧ a.revisionCommenced

/-- A-6.002 preserves four sections at the commencement of predecessor chapter M-31. -/
def taxAdministrationRepeals (a : Applicability) (number : Nat) : Prop :=
  a.verified ∧ number ∉ [98, 99, 100, 102]

/-- I-3 preserves section 934 at the commencement of the revised chapter. -/
def taxationRepeals (a : Applicability) (number : Nat) : Prop :=
  a.verified ∧ number ≠ 934

inductive ApplicationActUnit where
  | numbered (number : Nat)
  | lettered (number : Nat) (suffix : Char)
  | section141ExceptedPart
  | section141RemainingPart

private def applicationActExcepted : ApplicationActUnit → Prop
  | .numbered n =>
    (6 ≤ n ∧ n ≤ 8) ∨ (11 ≤ n ∧ n ≤ 13) ∨ (85 ≤ n ∧ n ≤ 91) ∨
    (94 ≤ n ∧ n ≤ 99) ∨ (101 ≤ n ∧ n ≤ 103) ∨ (108 ≤ n ∧ n ≤ 140) ∨
    (149 ≤ n ∧ n ≤ 152) ∨ n ∈ [15, 18, 19, 29, 56, 57, 93, 104, 107, 141, 154, 156]
  | .lettered n suffix =>
    (n, suffix) ∈ [(93, 'a'), (103, 'a'), (103, 'c'), (103, 'd'),
      (107, 'a'), (140, 'a'), (154, 'a'), (154, 'b')]
  | .section141ExceptedPart => True
  | .section141RemainingPart => False

/-- A whole-section claim for s. 141 is excluded because its exception is partial. -/
def applicationActRepeals (a : Applicability) (target : ApplicationActUnit) : Prop :=
  a.verified ∧ ¬ applicationActExcepted target

inductive SalesTaxUnit where
  | whole (number : Nat)
  | subsection (number subsectionNumber : Nat)

private def salesTaxHasSubsectionException (n : Nat) : Prop :=
  (542 ≤ n ∧ n ≤ 545) ∨ n ∈ [547, 551, 554, 563, 609]

private def salesTaxInitialException : SalesTaxUnit → Prop
  | .whole n => n = 688 ∨ salesTaxHasSubsectionException n
  | .subsection n sub =>
    n = 688 ∨ (sub = 2 ∧ salesTaxHasSubsectionException n) ∨ (n = 554 ∧ sub = 3)

/-- T-0.1 first clause, using the March 1, 1992 version. -/
def salesTaxInitialRepeals (a : Applicability) (target : SalesTaxUnit) : Prop :=
  a.verified ∧ ¬ salesTaxInitialException target

private def salesTaxUpdateWholeSection (n : Nat) : Prop :=
  (1 ≤ n ∧ n ≤ 541) ∨ (548 ≤ n ∧ n ≤ 550) ∨ (556 ≤ n ∧ n ≤ 560) ∨
  (564 ≤ n ∧ n ≤ 570) ∨ (572 ≤ n ∧ n ≤ 591) ∨ (593 ≤ n ∧ n ≤ 608) ∨
  (610 ≤ n ∧ n ≤ 614) ∨ (616 ≤ n ∧ n ≤ 670) ∨ (675 ≤ n ∧ n ≤ 686) ∨
  n ∈ [546, 552, 553, 562]

/-- T-0.1 second clause, using the March 1, 1993 update and predecessor version. -/
def salesTaxUpdateRepeals (a : Applicability) (target : SalesTaxUnit) : Prop :=
  a.verified ∧
    match target with
    | .whole n => salesTaxUpdateWholeSection n
    | .subsection n sub => salesTaxUpdateWholeSection n ∨ (n = 555 ∧ sub = 1)

end QuebecLaw.TaxAdministration.ConsolidationSchedules
