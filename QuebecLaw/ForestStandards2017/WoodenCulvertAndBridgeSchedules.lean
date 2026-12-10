namespace QuebecLaw.ForestStandards2017.WoodenCulvertAndBridgeSchedules

/-- Independently verified applicability of the original O.C. 473-2017 edition. -/
structure OriginalEdition where
  governsWork : Prop

/-- Schedule 11 compliance inputs for the ordinary section 108 route.
    The table and figure must be evaluated under the edition applicable to the work. -/
structure WoodenCulvertCompliance where
  spanSpecificArchRequirementsMet : Prop
  wallAndAnchorageRequirementsMet : Prop
  clearanceAndFillRequirementsMet : Prop
  materialQualityAndProtectiveRequirementsMet : Prop
  roadWidthRetained : Prop

/-- Schedule 11 applies in addition to section 108's ordinary arch-culvert requirements.
    A specific authorization to use different conditions is addressed in section 108. -/
def ordinaryWoodenCulvertScheduleApplies
    (edition : OriginalEdition)
    (coveredWoodenCulvertWork authorizedToUseDifferentConditions : Prop) : Prop :=
  edition.governsWork ∧ coveredWoodenCulvertWork ∧ ¬ authorizedToUseDifferentConditions

def woodenCulvertScheduleSatisfied
    (edition : OriginalEdition) (verified : WoodenCulvertCompliance) : Prop :=
  edition.governsWork ∧ verified.spanSpecificArchRequirementsMet ∧
    verified.wallAndAnchorageRequirementsMet ∧
    verified.clearanceAndFillRequirementsMet ∧
    verified.materialQualityAndProtectiveRequirementsMet ∧ verified.roadWidthRetained

/-- Schedule 12. The specified review classes require an auditor’s signature and seal
    as well as the engineer’s or forest engineer’s signature and seal. -/
def bridgePreWorkDocumentsSatisfied
    (edition : OriginalEdition)
    (requiredDesignPackageSupplied professionalSignatureAndSeal auditorRequired
      auditorSignatureAndSeal shopPlansSignedSealedAndSubmittedBeforeWork : Prop) : Prop :=
  edition.governsWork ∧ requiredDesignPackageSupplied ∧ professionalSignatureAndSeal ∧
    (auditorRequired → auditorSignatureAndSeal) ∧
    shopPlansSignedSealedAndSubmittedBeforeWork

/-- Schedule 12. A geotechnical investigation is part of the required design package
    when called for by either the designer or the department. -/
def bridgeGeotechnicalInvestigationRequired
    (edition : OriginalEdition) (designerDeemsNecessary departmentRequires : Prop) : Prop :=
  edition.governsWork ∧ (designerDeemsNecessary ∨ departmentRequires)

/-- Schedule 12. Provisional documents must be professionally signed and sealed
    and supplied to the Minister on request. -/
def bridgeProvisionalDocumentsSatisfied
    (edition : OriginalEdition)
    (professionallySignedAndSealed ministerRequested suppliedToMinister : Prop) : Prop :=
  edition.governsWork ∧ professionallySignedAndSealed ∧
    (ministerRequested → suppliedToMinister)

/-- Schedule 12. Ordinary final design and posting notice delivery requirements. -/
def ordinaryBridgeFinalSubmissionSatisfied
    (edition : OriginalEdition) (daysAfterCompletion : Nat)
    (documentsDeliveredBeforeSitePosting finalPlanProfessionallySignedSealedAndDated
      loadNoticeProfessionallySignedAndSealed loadNoticeAuditorRequired
      loadNoticeAuditorSignedAndSealed : Prop) : Prop :=
  edition.governsWork ∧ daysAfterCompletion ≤ 30 ∧ documentsDeliveredBeforeSitePosting ∧
    finalPlanProfessionallySignedSealedAndDated ∧ loadNoticeProfessionallySignedAndSealed ∧
    (loadNoticeAuditorRequired → loadNoticeAuditorSignedAndSealed)

/-- Schedule 12. Supply calculation notes when the Minister requests them. -/
def bridgeCalculationNotesDutySatisfied
    (edition : OriginalEdition) (ministerRequested notesSupplied : Prop) : Prop :=
  edition.governsWork ∧ (ministerRequested → notesSupplied)

/-- Schedule 12 technical compliance is an input verified by the appropriate professional. -/
structure BridgeCompliance where
  canadianBridgeDesignCodeApplicableAtWorkMet : Prop
  geometryAndLoadsRequirementsMet : Prop
  materialsAndConstructionRequirementsMet : Prop
  prohibitedMaterialsAndPracticesAvoided : Prop
  motorizedAtvTrailRulesMetIfApplicable : Prop

def bridgeEngineeringComplianceSatisfied
    (edition : OriginalEdition) (verified : BridgeCompliance) : Prop :=
  edition.governsWork ∧ verified.canadianBridgeDesignCodeApplicableAtWorkMet ∧
    verified.geometryAndLoadsRequirementsMet ∧ verified.materialsAndConstructionRequirementsMet ∧
    verified.prohibitedMaterialsAndPracticesAvoided ∧ verified.motorizedAtvTrailRulesMetIfApplicable

/-- Schedule 12 special posting notice route for motorized ATV trail bridges. -/
def motorizedAtvTrailBridgeLoadNoticeSatisfied
    (edition : OriginalEdition)
    (loadPosted classCL3WNoticeDeliveredAtEndOfWork noticeProfessionallySignedAndSealed
      auditorRequired auditorSignedAndSealed : Prop) : Prop :=
  edition.governsWork ∧ loadPosted ∧ classCL3WNoticeDeliveredAtEndOfWork ∧
    noticeProfessionallySignedAndSealed ∧ (auditorRequired → auditorSignedAndSealed)

end QuebecLaw.ForestStandards2017.WoodenCulvertAndBridgeSchedules
