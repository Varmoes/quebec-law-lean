namespace QuebecLaw.InuitNaskapiHealthServices

/-- Schedule I, the undertaking respecting the exercise of office. -/
def oathOfOfficeStandard (honesty impartiality justice : Prop) : Prop :=
  honesty ∧ impartiality ∧ justice

/-- Schedules I and II, the undertaking respecting confidential information. -/
def oathBarsDisclosure (confidential learnedInOffice legallyAuthorized : Prop) : Prop :=
  confidential ∧ learnedInOffice ∧ ¬ legallyAuthorized

/-- Schedule II expressly refers to sections 520.3.6 and 520.3.7. -/
def identityVerificationOathReferences : List String := ["520.3.6", "520.3.7"]

/-- Schedule II adds conformity with the law and the instrument of appointment. -/
def identityVerificationOathStandard
    (honesty impartiality justice conformsToLaw conformsToAppointment : Prop) : Prop :=
  oathOfOfficeStandard honesty impartiality justice ∧ conformsToLaw ∧ conformsToAppointment

/-- Schedule II bars sums and consideration linked to performing duties,
except the allowance or salary to which the agent is entitled. -/
def identityVerificationOathBarsPayment
    (linkedToDuties entitledAllowanceOrSalary : Prop) : Prop :=
  linkedToDuties ∧ ¬ entitledAllowanceOrSalary

/-- First repeal notice. The March 1992 text of the 1991 Act is repealed
on commencement of the revised chapter, with s. 622 excepted. -/
def firstConsolidationRepealsSection
    (revisedChapterInForce provisionInMarch1992Text : Prop) (sectionNumber : Nat) : Prop :=
  revisedChapterInForce ∧ provisionInMarch1992Text ∧ sectionNumber ≠ 622

inductive ConsolidationUpdate
  | march1993
  | september1993
  deriving DecidableEq

/-- Inclusive ranges and singleton sections listed in the two update notices.
The notices also name portions of sections, recorded separately below. -/
def wholeSectionsInUpdate (update : ConsolidationUpdate) : List (Nat × Nat) :=
  match update with
  | .march1993 =>
    [(1, 108), (110, 118), (148, 148), (160, 164), (166, 172), (174, 192),
     (194, 213), (215, 258), (260, 338), (340, 340), (343, 359), (367, 368),
     (370, 396), (406, 413), (415, 417), (431, 482), (484, 504), (508, 520),
     (531, 555), (559, 560), (569, 569), (572, 572), (577, 578), (583, 583),
     (588, 588), (590, 590), (592, 592), (594, 594), (620, 620)]
  | .september1993 => [(109, 109), (361, 366), (564, 566), (568, 568), (582, 582), (584, 584)]

/-- Explicitly listed section portions, described relative to the archived 1991 Act. -/
def sectionPortionsInUpdate (update : ConsolidationUpdate) : List (Nat × String) :=
  match update with
  | .march1993 =>
    [(173, "paragraphs 2 to 5"),
     (214, "first paragraph: paragraphs 1 to 6, subparagraphs a to c of paragraph 7, and paragraphs 8 to 11"),
     (214, "second, third and fourth paragraphs"),
     (369, "subparagraphs 1, 2 and 4 of the first paragraph, and the second paragraph"),
     (405, "first paragraph, and subparagraphs 1, 2 and 4 of the second paragraph"),
     (419, "paragraphs 3 and 4"), (571, "paragraph 2"), (574, "paragraph 1"),
     (581, "paragraphs 1 to 3")]
  | .september1993 =>
    [(214, "subparagraph d of paragraph 7 of the first paragraph"),
     (259, "first sentence"), (360, "first paragraph"),
     (369, "paragraph 3 of the first paragraph"), (581, "paragraphs 5 and 6")]

/-- The relevant updating must come into force before its repeal notice applies. -/
def updateRepealsWholeSection
    (update : ConsolidationUpdate) (updatingInForce : Prop) (sectionNumber : Nat) : Prop :=
  updatingInForce ∧
    (wholeSectionsInUpdate update).any
      (fun (first, last) => first ≤ sectionNumber && sectionNumber ≤ last) = true

end QuebecLaw.InuitNaskapiHealthServices
