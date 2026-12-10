namespace QuebecLaw.Geologists.Provisions001To025

/-- G-1.01 s. 1. Both statutory names. -/
def quebecGeologistsOrderNameRecognized (name : String) (verifiedArchivedVersionApplies : Prop) : Prop
    :=
  verifiedArchivedVersionApplies ∧ (name = "Ordre professionnel des géologues du Québec" ∨ name = "Ordre des géologues du Québec")

/-- G-1.01 s. 2. Professional Code application subject to the Geologists Act. -/
def professionalCodeGovernsGeologists (isOrderOrMember contrarySpecificProvision : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (isOrderOrMember ∧ ¬ contrarySpecificProvision)

/-- G-1.01 s. 3. Board governance and composition routing. -/
def geologistsOrderBoardComplies (governedByBoard constitutedAsProfessionalCodePrescribes : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (governedByBoard ∧ constitutedAsProfessionalCodePrescribes)

/-- G-1.01 s. 4. Seal rulemaking and Code approval cross-reference. -/
def geologistsOrderSealRegulationCore (madeByBoard fixesSealTermsAndConditions
    subjectToProfessionalCode95Point2 : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (madeByBoard ∧ fixesSealTermsAndConditions ∧
    subjectToProfessionalCode95Point2)

/-- G-1.01 s. 5. Scientific practice classification. -/
def geologistScientificPracticeCategory (qualifyingScientificActivity
    geologicalGeophysicalOrHydrogeologicalPhenomenon : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (qualifyingScientificActivity ∧
    geologicalGeophysicalOrHydrogeologicalPhenomenon)

/-- G-1.01 s. 6. Reserved advice, opinion or report with other professional rights, regulatory
    exceptions and section 11. -/
def geologistReservedProfessionalActUnauthorized (section5Activity adviceOpinionOrReport
    relatesToCoveredResourceActivity geologist memberOfQuebecEngineersOrder otherProfessionalRight
    regulatoryPermission : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (section5Activity ∧ adviceOpinionOrReport ∧
    relatesToCoveredResourceActivity ∧ ¬ (geologist ∨ memberOfQuebecEngineersOrder ∨
    otherProfessionalRight ∨ regulatoryPermission))

/-- G-1.01 s. 7. Authentication duty for own or immediately supervised work; section 11 exception. -/
def geologistOpinionOrReportAuthenticationComplies (withinFirstParagraphOf6 geologist
    preparedOrImmediatelySupervised memberOfQuebecEngineersOrder attestedSealedCertifiedOrSigned : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ ((withinFirstParagraphOf6 ∧ geologist ∧
    preparedOrImmediatelySupervised ∧ ¬ memberOfQuebecEngineersOrder) → attestedSealedCertifiedOrSigned)

/-- G-1.01 s. 8. Former partner name exception, in whole years after cessation. -/
def geologistContinuingFormerPartnerNameAllowed (yearsSinceFormerPartnerCeased : Nat)
    (nameIncludedWhenPartnerCeased : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (yearsSinceFormerPartnerCeased ≤ 3 ∧ nameIncludedWhenPartnerCeased)

/-- G-1.01 s. 9. Designation requirement subject to section 11. -/
def geologistPracticeDesignationComplies (practisesAsGeologist memberOfQuebecEngineersOrder
    usesGeologistDesignation : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ ((practisesAsGeologist ∧ ¬ memberOfQuebecEngineersOrder) →
    usesGeologistDesignation)

/-- G-1.01 s. 10. Distinct offence routes. -/
def geologistsActOffenceGround (contravenes6FirstParagraph authenticationOfCoveredOpinionOrReport
    orderMemberInGoodStanding : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (contravenes6FirstParagraph ∨ (authenticationOfCoveredOpinionOrReport
    ∧ ¬ orderMemberInGoodStanding))

/-- G-1.01 s. 11. Limited statutory exemption. -/
def geologistsActEngineersExemptionApplies (memberOfQuebecEngineersOrder provisionIs6FirstParagraph7Or9
    : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (memberOfQuebecEngineersOrder ∧ provisionIs6FirstParagraph7Or9)

/-- G-1.01 s. 18. Initial composition and presidency. -/
def geologistsFirstBureauCompositionCore (selectedFormerAssociationDirectors additionalDirectors : Nat)
    (officeAppointedBothGroups firstGroupElectedPresidentFromWithinBySecretBallot : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (selectedFormerAssociationDirectors = 6 ∧ additionalDirectors = 2 ∧
    officeAppointedBothGroups ∧ firstGroupElectedPresidentFromWithinBySecretBallot)

/-- G-1.01 s. 19. Temporary single region. -/
def geologistsInitialSingleRegionRuleApplies (forProfessionalCode75 regulationUnderCode65InForce : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (forProfessionalCode75 ∧ ¬ regulationUnderCode65InForce)

/-- G-1.01 s. 20. Founding member qualification and temporary nonmember path. -/
def geologistsFoundingAdmissionCore (regularAssociationMemberOn22August2001
    successorCredentialRegulationInForce satisfiesAssociationRequirementsAsOf8December2000 : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (regularAssociationMemberOn22August2001 ∨ (¬
    regularAssociationMemberOn22August2001 ∧ ¬ successorCredentialRegulationInForce ∧
    satisfiesAssociationRequirementsAsOf8December2000))

/-- G-1.01 s. 21. No majority approval requirement. -/
def geologistsFirstAssessmentApprovalExceptionApplies (firstBureauResolutionFixingFirstAssessment :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (firstBureauResolutionFixingFirstAssessment)

/-- G-1.01 s. 22. Temporary continuation. -/
def geologistsFormerAssociationRulesApply (ruleInForceOn8December2000 compatibleWithCodeAndRegulations
    successorRegulationOnSubjectInForce : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (ruleInForceOn8December2000 ∧ compatibleWithCodeAndRegulations ∧ ¬
    successorRegulationOnSubjectInForce)

/-- G-1.01 s. 23. Temporary Montréal location. -/
def geologistsInterimHeadOfficeInMontreal (regulationUnderCode93FInForce : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (¬ regulationUnderCode93FInForce)

/-- G-1.01 s. 24. Initial twelve-month deemed authorization, date in YYYYMMDD. -/
def geologistsInitialExternalPractitionerAuthorizationApplies (date : Nat)
    (legallyAuthorizedOutsideQuebecInSameProfession : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (20010822 ≤ date ∧ date < 20020822 ∧
    legallyAuthorizedOutsideQuebecInSameProfession)

end QuebecLaw.Geologists.Provisions001To025
