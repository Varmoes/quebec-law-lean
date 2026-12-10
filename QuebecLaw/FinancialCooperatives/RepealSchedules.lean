namespace QuebecLaw.FinancialCooperatives.RepealSchedules

inductive OriginalProvision where
  | wholeSection (number : Nat)
  | paragraph (sectionNumber paragraphNumber : Nat)
  deriving DecidableEq

def initialConsolidationRepealApplies (sectionNumber : Nat)
    (inForceOnApril1_2001 revisedChapterCommenced : Prop) : Prop :=
  sectionNumber ≠ 731 ∧ inForceOnApril1_2001 ∧ revisedChapterCommenced

def listedWholeSectionForApril2002 (number : Nat) : Prop :=
  (1 ≤ number ∧ number ≤ 640) ∨ (643 ≤ number ∧ number ≤ 683) ∨
  (685 ≤ number ∧ number ≤ 693) ∨ (695 ≤ number ∧ number ≤ 698) ∨
  number = 700 ∨ number = 701 ∨ (704 ≤ number ∧ number ≤ 711) ∨
  (713 ≤ number ∧ number ≤ 717) ∨ (719 ≤ number ∧ number ≤ 723) ∨
  (725 ≤ number ∧ number ≤ 728) ∨ number = 730

def listedProvisionForApril2002 : OriginalProvision → Prop
  | .wholeSection number => listedWholeSectionForApril2002 number
  | .paragraph sectionNumber paragraphNumber =>
      listedWholeSectionForApril2002 sectionNumber ∨
      (sectionNumber = 712 ∧ paragraphNumber = 1)

def april2002UpdateRepealApplies (provision : OriginalProvision)
    (inForceOnApril1_2002 updateCommenced : Prop) : Prop :=
  listedProvisionForApril2002 provision ∧ inForceOnApril1_2002 ∧ updateCommenced

end QuebecLaw.FinancialCooperatives.RepealSchedules
