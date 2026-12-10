/-! Partial models for I-13.3 archive positions 1051–1100. -/

namespace QuebecLaw.PublicEducation.Provisions1051To1100

/-- Section 698. Chapeau redirects a reference to both I-13.3 and the Education Act for Cree, Inuit and Naskapi Native Persons (I-14). -/
def dualEducationActReference (applies : Prop) (legislationListedIn698 refersToFormerEducationActI14 : Prop) : Prop :=
  applies ∧ (legislationListedIn698 ∧ refersToFormerEducationActI14)

/-- Section 699. Chapeau redirects a reference to the Education Act for Cree, Inuit and Naskapi Native Persons (I-14). -/
def indigenousEducationActReference (applies : Prop) (legislationListedIn699 refersToFormerEducationActI14 : Prop) : Prop :=
  applies ∧ (legislationListedIn699 ∧ refersToFormerEducationActI14)

/-- Section 700. Chapeau replaces singular and plural forms of school corporation. -/
def schoolCorporationTerminology (plural : Bool) : String :=
  if plural then "school boards" else "school board"

/-- Section 700. Chapeau replaces singular and plural forms of school corporation. -/
def schoolCorporationSubstitutionApplies (applies : Prop) (operativeDestinationListedIn700 usesSchoolCorporationTerminology : Prop) : Prop :=
  applies ∧ (operativeDestinationListedIn700 ∧ usesSchoolCorporationTerminology)

/-- Section 701. Three chapeau substitutions, subject to necessary adaptations and verified destination. -/
def relatedSchoolTerminologyEnglish (former : String) : Option String :=
  if former = "or school corporation" then some "corporation or school board" else if former = "and school corporations" then some "corporations and school boards" else if former = "school" then some "school boards" else none

/-- Section 701. French replacement forms within the listed municipal-corporation
    expressions, subject to the necessary contextual adaptations. -/
def relatedSchoolTerminologyFrench (former : String) : Option String :=
  if former = "scolaire" then some "commission scolaire"
  else if former = "scolaires" then some "commissions scolaires"
  else none

/-- Section 701. Three chapeau substitutions, subject to necessary adaptations and verified destination. -/
def relatedTerminologySubstitutionApplies (applies : Prop) (legislationListedIn701 qualifyingFormerTerminology : Prop) : Prop :=
  applies ∧ (legislationListedIn701 ∧ qualifyingFormerTerminology)

/-- Section 702. Commissioner and trustee references resolve to different historic board types. -/
def historicCommissionerReferenceMeansNonDissentientBoard (applies : Prop) (coveredInstrument qualifyingCommissionerReference : Prop) : Prop :=
  applies ∧ (coveredInstrument ∧ qualifyingCommissionerReference)

/-- Section 702. Commissioner and trustee references resolve to different historic board types. -/
def historicTrusteeReferenceMeansDissentientBoard (applies : Prop) (coveredInstrument qualifyingTrusteeReference : Prop) : Prop :=
  applies ∧ (coveredInstrument ∧ qualifyingTrusteeReference)

/-- Section 703. Ordinary redirect to I-13.3 or corresponding provision versus specified Indigenous education body redirect to I-14. -/
def generalEducationActReferenceRedirects (applies : Prop) (coveredInstrument formerEducationActReference concernsEnumeratedIndigenousBody : Prop) : Prop :=
  applies ∧ (coveredInstrument ∧ formerEducationActReference ∧ ¬ concernsEnumeratedIndigenousBody)

/-- Section 703. Ordinary redirect to I-13.3 or corresponding provision versus specified Indigenous education body redirect to I-14. -/
def indigenousBodyEducationActReferenceRedirects (applies : Prop) (formerEducationActReference concernsEnumeratedIndigenousBody : Prop) : Prop :=
  applies ∧ (formerEducationActReference ∧ concernsEnumeratedIndigenousBody)

/-- Section 704. Inclusive external enactment definition covering boards under either Education Act. -/
def schoolBoardInclusiveDefinitionApplies (applies : Prop) (coveredEnactment notExcludedPrincipalAct contextDoesNotDisplace : Prop) : Prop :=
  applies ∧ (coveredEnactment ∧ notExcludedPrincipalAct ∧ contextDoesNotDisplace)

/-- Section 705. Former municipal and school debts title refers to Act respecting municipal debts and loans (D-7). -/
def municipalDebtsActNameRedirects (applies : Prop) (coveredInstrument referenceFormerTitle : Prop) : Prop :=
  applies ∧ (coveredInstrument ∧ referenceFormerTitle)

/-- Section 705.1. Declaratory equivalence for English-language commissioner, council and board in other Acts. -/
def englishBoardDeemingApplies (applies : Prop) (coveredEnglishBoardCommissionerCouncilOrBoard appliesForActOtherThan2020Chapter1 : Prop) : Prop :=
  applies ∧ (coveredEnglishBoardCommissionerCouncilOrBoard ∧ appliesForActOtherThan2020Chapter1)

/-- Section 706. Separate blanket or religious-ground-specific bars. -/
def accommodationBar (applies : Prop) (generalList religiousList religiousGround : Prop) : Prop :=
  applies ∧ (generalList ∨ (religiousList ∧ religiousGround))

/-- Section 706.1. Continuing original role, predominant original role or unrenewed non-employment contract exceptions. -/
def section25804Grandfathering (applies : Prop) (personnelInFunctionOnMarch19 sameFunctionSameCentre additionalFunction retainsPredominantOriginalFunctionSameCentre nonEmploymentContractInForceOctober30 renewedAfterOctober30 : Prop) : Prop :=
  applies ∧ ((personnelInFunctionOnMarch19 ∧ (sameFunctionSameCentre ∨ (additionalFunction ∧ retainsPredominantOriginalFunctionSameCentre))) ∨ (nonEmploymentContractInForceOctober30 ∧ ¬ renewedAfterOctober30))

/-- Section 706.2. Override scope for specified Education Act provisions and Charter of human rights and freedoms sections 1–38. -/
def quebecCharterOverride (applies : Prop) (listedEducationProvision : Prop) (charterSection : Nat) : Prop :=
  applies ∧ (listedEducationProvision ∧ 1 ≤ charterSection ∧ charterSection ≤ 38)

/-- Section 706.3. Override scope for specified Education Act provisions and Constitution Act, 1982 sections 2 and 7–15. -/
def constitutionActOverride (applies : Prop) (listedEducationProvision : Prop) (constitutionSection : Nat) : Prop :=
  applies ∧ (listedEducationProvision ∧ (constitutionSection = 2 ∨ (7 ≤ constitutionSection ∧ constitutionSection ≤ 15)))

/-- Section 707. Interim council authority before minority-parent appointments. -/
def interimCommissionerAuthority (applies : Prop) (qualifyingSchoolBoard verifiedReferencedMembers minorityParentRepresentativesAppointed : Prop) : Prop :=
  applies ∧ (qualifyingSchoolBoard ∧ verifiedReferencedMembers ∧ ¬ minorityParentRepresentativesAppointed)

end QuebecLaw.PublicEducation.Provisions1051To1100
