namespace QuebecLaw.MunicipalCode.Schedules

/-- The version of the Québec Municipal Code (1916) named by the repeal schedule. -/
def formerCodeVersionDate : Nat := 19840101

/-- A verified provision in the predecessor Code, with a separate flag for article 16(b). -/
structure FormerProvision where
  articleNumber : Nat
  isArticle16ParagraphB : Bool := false
  deriving DecidableEq, Repr

/-- Title XXXI comprises articles 831 and 832, both expressly preserved by the schedule. -/
def exemptFromConsolidationRepeal (provision : FormerProvision) : Prop :=
  provision.articleNumber ∈ ([2, 6, 133, 773, 831, 832] : List Nat) ∨
    (provision.articleNumber = 16 ∧ provision.isArticle16ParagraphB = true)

/-- Repeal applies upon C-27.1 coming into force under R-3 s. 17, subject to the exceptions. -/
def formerProvisionRepealed (provision : FormerProvision) (revisedCodeInForce : Prop) : Prop :=
  revisedCodeInForce ∧ ¬ exemptFromConsolidationRepeal provision

end QuebecLaw.MunicipalCode.Schedules
