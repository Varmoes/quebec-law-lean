namespace QuebecLaw.HealthInformation.ImplementationOrders

/-- Provisions commenced in full by O.C. 946-2024. Sections with exceptions or
a paragraph-specific commencement are handled separately. -/
def wholeSectionListed (sectionNumber : Nat) : Prop :=
  sectionNumber = 1 ∨ sectionNumber = 2 ∨ (4 ≤ sectionNumber ∧ sectionNumber ≤ 89) ∨
  (91 ≤ sectionNumber ∧ sectionNumber ≤ 102) ∨ (104 ≤ sectionNumber ∧ sectionNumber ≤ 173) ∨
  (177 ≤ sectionNumber ∧ sectionNumber ≤ 180) ∨ (186 ≤ sectionNumber ∧ sectionNumber ≤ 201) ∨
  (203 ≤ sectionNumber ∧ sectionNumber ≤ 208) ∨ sectionNumber = 211 ∨ sectionNumber = 212 ∨
  sectionNumber = 215 ∨ sectionNumber = 216 ∨ sectionNumber = 218 ∨
  (222 ≤ sectionNumber ∧ sectionNumber ≤ 227) ∨ sectionNumber = 229 ∨ sectionNumber = 230 ∨
  sectionNumber = 234 ∨ sectionNumber = 236 ∨ (239 ≤ sectionNumber ∧ sectionNumber ≤ 241) ∨
  (243 ≤ sectionNumber ∧ sectionNumber ≤ 249) ∨ sectionNumber = 251 ∨ sectionNumber = 252 ∨
  (256 ≤ sectionNumber ∧ sectionNumber ≤ 258) ∨ (261 ≤ sectionNumber ∧ sectionNumber ≤ 266) ∨
  sectionNumber = 268 ∨ sectionNumber = 270 ∨ sectionNumber = 271 ∨
  (278 ≤ sectionNumber ∧ sectionNumber ≤ 281)

def section90SecondParagraphItemListed (item : Nat) : Prop :=
  1 ≤ item ∧ item ≤ 5 ∧ item ≠ 3 ∧ item ≠ 5

def orderCommencementDate : Nat := 20240701

def wholeSectionCommencedByOrderOn (sectionNumber date : Nat) : Prop :=
  wholeSectionListed sectionNumber ∧ orderCommencementDate ≤ date

inductive ResearchAccessOrganization where
  | santeQuebec
  | centreHospitalierUniversiteDeMontreal
  | chuDeQuebecUniversiteLaval
  deriving DecidableEq

def designatedResearchAccessCentre : ResearchAccessOrganization := .santeQuebec

def isTemporaryResearchAccessAssistant : ResearchAccessOrganization → Prop
  | .centreHospitalierUniversiteDeMontreal | .chuDeQuebecUniversiteLaval => True
  | .santeQuebec => False

def temporaryDesignationApplies (organization : ResearchAccessOrganization)
    (orderOperative : Prop) (date : Nat) : Prop :=
  isTemporaryResearchAccessAssistant organization ∧ orderOperative ∧ date < 20241201

end QuebecLaw.HealthInformation.ImplementationOrders
