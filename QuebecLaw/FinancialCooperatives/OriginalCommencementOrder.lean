import QuebecLaw.FinancialCooperatives.DesjardinsTransitionAndFinalProvisions

namespace QuebecLaw.FinancialCooperatives.OriginalCommencementOrder

open DesjardinsTransitionAndFinalProvisions (ReplacementPurpose formerActReplaced)

/-- Original section and paragraph references under 2000, chapter 29. A paragraph
reference has its own commencement date when the order distinguishes it. -/
structure ProvisionReference where
  sectionNumber : Nat
  paragraphNumber : Option Nat

inductive EarlierCommencement where
  | assent
  | order1177_2000
  deriving DecidableEq

def earlierCommencement (p : ProvisionReference) : Option EarlierCommencement :=
  if [684, 694, 699, 702, 703, 718, 724, 729].contains p.sectionNumber ||
      (p.sectionNumber == 712 && p.paragraphNumber == some 2) then
    some .assent
  else if [641, 642].contains p.sectionNumber then
    some .order1177_2000
  else none

def earlierCommencementDate : EarlierCommencement → Nat
  | .assent => 20000616
  | .order1177_2000 => 20001004

def appointedDate : Nat := 20010701

/-- The order appoints the new date only for provisions of the original Act
that were not yet in force. The caller classifies that residual statutory set. -/
def appointedByOrder (p : ProvisionReference)
    (otherwiseNotInForceOriginalProvision : Prop) : Prop :=
  earlierCommencement p = none ∧ otherwiseNotInForceOriginalProvision

/-- The second operative paragraph designates all provisions of former C-4.1.
Section 729 independently preserves the four purpose-specific exceptions. -/
def priorActReplacementAppliesOn (date : Nat) (purpose : ReplacementPurpose) : Prop :=
  formerActReplaced purpose (appointedDate ≤ date)

end QuebecLaw.FinancialCooperatives.OriginalCommencementOrder
