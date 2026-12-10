namespace QuebecLaw.QuebecPensionPlan.InternationalOther

inductive Instrument where
  | croatia
  | finlandAmendments
  | franceFirstAmendments
  | ireland
  deriving DecidableEq

inductive Chapter where
  | pensionPlan
  | hospitalInsurance
  | healthInsurance
  | prescriptionDrugInsurance
  | healthInsuranceBoard
  | healthAndSocialServices
  | creeHealthAndSocialServices
  deriving DecidableEq

/-- Verify the applicable regulation, agreement version and covered individual independently. -/
structure Context where
  regulationApplies : Instrument → Prop
  personReferredTo : Instrument → Prop

/-- Section 1 of each instrument enumerates these Acts and the regulations under them. -/
def enumeratedChapters : Instrument → List Chapter
  | .croatia | .ireland => [.pensionPlan]
  | .finlandAmendments => [.hospitalInsurance, .healthInsurance, .healthInsuranceBoard,
      .pensionPlan, .healthAndSocialServices, .creeHealthAndSocialServices]
  | .franceFirstAmendments => [.hospitalInsurance, .healthInsurance,
      .prescriptionDrugInsurance, .healthInsuranceBoard, .pensionPlan,
      .healthAndSocialServices, .creeHealthAndSocialServices]

/-- Section 1. Cross-reference the verified personal scope and the enumerated Act
or a regulation made under it. -/
def coveredEnactmentApplies (c : Context) (instrument : Instrument) (chapter : Chapter) : Prop :=
  c.regulationApplies instrument ∧ c.personReferredTo instrument ∧
    chapter ∈ enumeratedChapters instrument

/-- Section 2. Verify the implementing manner under both the applicable agreement
or amendment and its corresponding administrative arrangement or amendment. -/
def applicationMannerComplies (c : Context) (instrument : Instrument) (chapter : Chapter)
    (agreementRequirementsMet arrangementRequirementsMet : Prop) : Prop :=
  coveredEnactmentApplies c instrument chapter ∧
    agreementRequirementsMet ∧ arrangementRequirementsMet

end QuebecLaw.QuebecPensionPlan.InternationalOther
