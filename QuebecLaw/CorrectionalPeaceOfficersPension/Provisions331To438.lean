namespace QuebecLaw.CorrectionalPeaceOfficersPension.Provisions331To438

/-- Verify the relevant historical version and the precise part of the amendment
    or regulation at issue. Calendar dates are encoded in YYYYMMDD order. -/
structure Applicability where
  verified : Prop

inductive RegulationSource where
  | correctionalPeaceOfficersPension
  | governmentEmployeesRetirement
  | teachersPension
  | civilServiceSuperannuation
  | other
  deriving DecidableEq, Repr

/-- R-9.2, s. 262. These are earliest specified effective dates, not the
    dates at which every instrument actually came into force. -/
def regulationEffectiveDateFloor : RegulationSource → Option Nat
  | .correctionalPeaceOfficersPension => some 19880101
  | .governmentEmployeesRetirement | .teachersPension | .civilServiceSuperannuation =>
    some 19870101
  | .other => none

/-- R-9.2, s. 262. For the other named plans the permission applies
    despite S.Q. 1987, c. 47, s. 182. -/
def earlyRegulationEffectAllowed (scope : Applicability) (source : RegulationSource)
    (expresslyProvidesDate : Prop) (adoptionDate effectiveDate : Nat) : Prop :=
  scope.verified ∧ expresslyProvidesDate ∧ adoptionDate < 19890101 ∧
    ∃ floor, regulationEffectiveDateFloor source = some floor ∧ floor ≤ effectiveDate

/-- Classify the specific portion of an amendment. An amendment containing
    several subjects may need to be assessed in separate portions. -/
inductive AmendmentSubject where
  | certainTeachersPlanReference
  | referenceToThisActAndItsPlan
  | correctionalPeaceOfficersPlanReference
  | amendsSection20ReferenceToSection2
  | refersToSection2SecondParagraph
  | replacesTeachersPlanSection3Paragraph2
  | enactsCivilServiceSection53Paragraph1
  | other
  deriving DecidableEq, Repr

/-- R-9.2, s. 263. The reference-limited groups concern the Certain Teachers Plan. -/
def section263AmendmentPortion (sectionNumber : Nat) (subject : AmendmentSubject) : Prop :=
  sectionNumber ∈ ([154, 161, 162, 206] : List Nat) ∨
    (sectionNumber ∈ ([166, 173, 178, 202, 203, 205, 213, 219, 235, 243, 250, 253] : List Nat) ∧
      subject = .certainTeachersPlanReference)

def section263Effective (scope : Applicability) (sectionNumber : Nat)
    (subject : AmendmentSubject) (relevantDate : Nat) : Prop :=
  scope.verified ∧ section263AmendmentPortion sectionNumber subject ∧ 19860626 ≤ relevantDate

/-- R-9.2, s. 264. The paragraph input is used when the source limits the
    effective date to an enumerated paragraph. -/
def section264AmendmentPortion (sectionNumber : Nat) (paragraph : Option Nat)
    (subject : AmendmentSubject) : Prop :=
  match sectionNumber with
  | 150 => subject ≠ .referenceToThisActAndItsPlan
  | 151 | 152 | 153 | 155 | 158 | 189 | 240 => True
  | 157 => subject = .amendsSection20ReferenceToSection2
  | 159 | 160 => subject = .refersToSection2SecondParagraph
  | 163 => subject ≠ .correctionalPeaceOfficersPlanReference
  | 164 | 230 => paragraph = some 1
  | 197 | 259 => paragraph = some 1 ∨ paragraph = some 2
  | 210 => subject = .replacesTeachersPlanSection3Paragraph2
  | 239 => subject = .enactsCivilServiceSection53Paragraph1
  | _ => False

def section264Effective (scope : Applicability) (sectionNumber : Nat) (paragraph : Option Nat)
    (subject : AmendmentSubject) (relevantDate : Nat) : Prop :=
  scope.verified ∧ section264AmendmentPortion sectionNumber paragraph subject ∧
    19870101 ≤ relevantDate

/-- R-9.2, s. 265. Whole-section effective-date list. -/
def section265Effective (scope : Applicability) (sectionNumber relevantDate : Nat) : Prop :=
  scope.verified ∧ sectionNumber ∈ ([184, 216, 256, 257] : List Nat) ∧ 19870623 ≤ relevantDate

end QuebecLaw.CorrectionalPeaceOfficersPension.Provisions331To438
