namespace QuebecLaw.QuebecPensionPlan.InternationalAmericasAsia

inductive Partner where
  | barbados
  | jamaica
  | philippines
  deriving DecidableEq

/-- Signing dates identified by section 1 of each implementing regulation, in YYYYMMDD. -/
def understandingSignatureDate : Partner → Nat
  | .barbados => 19851127
  | .jamaica => 19880621
  | .philippines => 19961022

/-- The applicable benefit or legislative scope must be verified for the selected partner. -/
structure CaseFacts (partner : Partner) where
  applicableInstrumentsVerified : Prop
  personCoveredForSectionOne : Prop
  understandingRequirementsMet : Prop
  administrativeArrangementRequirementsMet : Prop

/-- R-9, r. 10, s. 1, r. 25, s. 1, and r. 32, s. 1.
    The extension in the Barbados regulation is stated in terms of benefits.
    The Jamaica and Philippines regulations apply the Act and its regulations. -/
def sectionOneApplies {partner : Partner} (facts : CaseFacts partner) : Prop :=
  facts.applicableInstrumentsVerified ∧ facts.personCoveredForSectionOne

/-- R-9, r. 10, s. 2, r. 25, s. 2, and r. 32, s. 2.
    Application follows the substantive understanding and its administrative arrangement. -/
def sectionTwoImplementationConditions {partner : Partner} (facts : CaseFacts partner) : Prop :=
  sectionOneApplies facts ∧ facts.understandingRequirementsMet ∧
    facts.administrativeArrangementRequirementsMet

end QuebecLaw.QuebecPensionPlan.InternationalAmericasAsia
