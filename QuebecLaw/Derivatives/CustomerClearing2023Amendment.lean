namespace QuebecLaw.Derivatives.CustomerClearing2023Amendment

/-- Calendar dates are represented as YYYYMMDD. This is the commencement of the
2023 amending regulation, rather than the original regulation. -/
def commencementDate : Nat := 20230913

def amendmentInForceOn (date : Nat) : Prop := commencementDate ≤ date

inductive SectionOneDefinition where
  | canadianFinancialInstitution
  | other (name : String)

/-- Applies the single deletion to the local definitions in Regulation 94-102,
section 1(1). The baseline is the legally applicable pre-amendment text. -/
def localDefinitionAt (date : Nat) (preAmendmentDefinition : SectionOneDefinition → Prop)
    (entry : SectionOneDefinition) : Prop :=
  preAmendmentDefinition entry ∧
    match entry with
    | .canadianFinancialInstitution => ¬ amendmentInForceOn date
    | .other _ => True

end QuebecLaw.Derivatives.CustomerClearing2023Amendment
