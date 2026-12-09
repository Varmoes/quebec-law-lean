namespace QuebecLaw.ProfessionalCode.ProfessionalPenalOffences

/-- Section 188. General offence for breach of listed instruments. -/
def generalPenalOffence (contravenedCode constitutingActOrLettersPatentViolated amalgamationOrIntegrationOrderViolated : Prop) : Prop :=
  contravenedCode ∨ constitutingActOrLettersPatentViolated ∨ amalgamationOrIntegrationOrderViolated

/-- Section 188.1. Reserved designations, inducement and professional-order expressions. -/
def reservedDesignationOffence (knowingly nonmemberAllowedSelfDesignation designatedNonmember qualifyingInducement notMerelySeekingOrObtainingServices unauthorizedUseOfProfessionalOrderExpression : Prop) : Prop :=
  unauthorizedUseOfProfessionalOrderExpression ∨
    (knowingly ∧ (nonmemberAllowedSelfDesignation ∨ designatedNonmember ∨
      (qualifyingInducement ∧ notMerelySeekingOrObtainingServices)))

/-- Section 188.1.1. Use of listed titles or associated expressions. -/
def listedDesignationUseOffence (notMemberOfListedOrder usedListedDesignation : Prop) : Prop :=
  notMemberOfListedOrder ∧ usedListedDesignation

/-- Section 188.1.2. Knowing designation and inducement involving section 183.1 list. -/
def listedDesignationInducementOffence (knowingly allowedOwnListedDesignationAsNonmember designatedNonmemberWithListedDesignation inducedNonmemberToUseListedDesignation outsideServicesException : Prop) : Prop :=
  knowingly ∧ (allowedOwnListedDesignationAsNonmember ∨ designatedNonmemberWithListedDesignation ∨
    (inducedNonmemberToUseListedDesignation ∧ outsideServicesException))

/-- Section 188.2. Knowing specialist designation or inducement. -/
def specialistDesignationOffence (knowingly uncertifiedSelfDesignationAllowed designatedUncertifiedPerson inducedUncertifiedPersonToAppearAsSpecialist outsideServicesException : Prop) : Prop :=
  knowingly ∧ (uncertifiedSelfDesignationAllowed ∨ designatedUncertifiedPerson ∨
    (inducedUncertifiedPersonToAppearAsSpecialist ∧ outsideServicesException))

/-- Section 188.2.1. Assistance or inducement and daily fine. -/
def aidingMemberContraventionOffence (outsideServiceSeekingOrReceipt memberCommittedListedBreach assistedOrInduced : Prop) : Prop :=
  outsideServiceSeekingOrReceipt ∧ memberCommittedListedBreach ∧ assistedOrInduced

/-- Section 188.2.2. Actual or threatened reprisals. -/
def reprisalOffence (tookOrThreatenedReprisal motivatedByQualifyingSyndicDisclosureOrCooperation : Prop) : Prop :=
  tookOrThreatenedReprisal ∧ motivatedByQualifyingSyndicDisclosureOrCooperation


/-- Section 188. Inclusive statutory bounds for a fine, in whole dollars. -/
def fineBounds (naturalPerson subsequentOffence : Bool) : Nat × Nat :=
  let base := if naturalPerson then (2500, 62500) else (5000, 125000)
  if subsequentOffence then (base.1 * 2, base.2 * 2) else base

/-- Section 188.2.2. Employment measures triggering the reprisal presumption. -/
def reprisalPresumed
    (demoted suspended dismissed transferred otherDiscipline otherAdverseEmploymentMeasure : Prop) :
    Prop :=
  demoted ∨ suspended ∨ dismissed ∨ transferred ∨ otherDiscipline ∨ otherAdverseEmploymentMeasure

end QuebecLaw.ProfessionalCode.ProfessionalPenalOffences
