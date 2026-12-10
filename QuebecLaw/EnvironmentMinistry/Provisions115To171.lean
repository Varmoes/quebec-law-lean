namespace QuebecLaw.EnvironmentMinistry.Provisions115To171

/-- M-30.001, s. 77. -/
def referenceRedirectedByTransition
    (coveredFormerOfficeOrEnactment subjectMatterIdentified : Prop) (contextIndicatesOtherwise : Bool) : Prop :=
  coveredFormerOfficeOrEnactment ∧ subjectMatterIdentified ∧ contextIndicatesOtherwise = false

inductive SuccessorPortfolio
  | environmentAndWildlife
  | municipalAffairs
  deriving DecidableEq

inductive FormerReferenceKind
  | minister
  | deputyMinister
  | department
  | enactment
  | enactmentProvision

inductive SuccessorReference
  | minister (portfolio : SuccessorPortfolio)
  | deputyMinister (portfolio : SuccessorPortfolio)
  | department (portfolio : SuccessorPortfolio)
  | enactment (chapter : String)
  | correspondingProvision (chapter : String)

/-- Section 77. Supply the portfolio that the subject matter legally falls under. -/
def redirectedReference (portfolio : SuccessorPortfolio) : FormerReferenceKind → SuccessorReference
  | .minister => .minister portfolio
  | .deputyMinister => .deputyMinister portfolio
  | .department => .department portfolio
  | .enactment => .enactment (if portfolio = .environmentAndWildlife then "M-30.001" else "M-22.1")
  | .enactmentProvision =>
      .correspondingProvision (if portfolio = .environmentAndWildlife then "M-30.001" else "M-22.1")

end QuebecLaw.EnvironmentMinistry.Provisions115To171
