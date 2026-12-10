import Std

namespace QuebecLaw.QuebecPensionPlan.InternationalEurope

inductive Partner where
  | germany
  | austria
  | switzerland
  deriving DecidableEq

/-- Section 1 of each regulation applies Québec pension legislation to persons
covered by the identified agreement. Treaty coverage is verified separately. -/
def appliesQuebecPensionLegislation (partner : Partner)
    (applicableVersion : Partner → Prop) (coveredByAgreement : Partner → Prop) : Prop :=
  applicableVersion partner ∧ coveredByAgreement partner

/-- Section 2 of each regulation identifies the instruments that govern implementation. -/
def appliesInPrescribedManner (partner : Partner)
    (applicableVersion : Partner → Prop)
    (followsAgreement followsArrangement followsFinalProtocol : Prop) : Prop :=
  applicableVersion partner ∧ followsAgreement ∧ followsArrangement ∧
    (partner = .germany ∨ partner = .switzerland → followsFinalProtocol)

inductive PredecessorRegulation where
  | germanyR7
  | austriaR8
  | austriaAmendmentR9
  deriving DecidableEq

/-- R-9, r. 7.1, s. 3 and R-9, r. 8.1, s. 3. This relation identifies
the instruments directly replaced by the provision in the applicable edition. -/
def replacesUnderSection3 (partner : Partner) (applicableVersion : Partner → Prop)
    (predecessor : PredecessorRegulation) : Prop :=
  applicableVersion partner ∧
    match partner with
    | .germany => predecessor = .germanyR7
    | .austria => predecessor = .austriaR8 ∨ predecessor = .austriaAmendmentR9
    | .switzerland => False

end QuebecLaw.QuebecPensionPlan.InternationalEurope
