namespace QuebecLaw.EnvironmentQuality.HistoricalWaterworksTransitions

/-- The regulation has been revoked. A historical conclusion requires verification of the
effective version and any applicable transitional rule. -/
def historicalRule (verifiedApplicableVersion : Prop) (condition : Prop) : Prop :=
  verifiedApplicableVersion ∧ condition

/-- Section 17. Appoint a qualified engineer and obtain certification within ninety days. -/
def ownerEngineerCertificationCompliant (appointedOrderMember monitorsWork
    certifiesConformityWithPlansAndApplicableChapterFour municipalityOrBoroughApplicable
    municipalityOrBoroughReceivesCertificateAndAsBuiltPlan : Prop)
    (daysAfterCompletion : Nat) : Prop :=
  appointedOrderMember ∧ monitorsWork ∧ certifiesConformityWithPlansAndApplicableChapterFour ∧
    daysAfterCompletion ≤ 90 ∧
    (municipalityOrBoroughApplicable → municipalityOrBoroughReceivesCertificateAndAsBuiltPlan)

/-- Section 18. Certificates under sections 16 and 17 use the Minister's form. -/
def certificateFormCompliant (certificateUnder16Or17 preparedOnMinisterialForm : Prop) : Prop :=
  certificateUnder16Or17 → preparedOnMinisterialForm

/-- Section 19. Local authority keeps records for ten years and provides them on request. -/
def municipalRetentionCompliant (yearsAfterWork : Nat) (ministerRequestedRecords
    madeAvailable : Prop) : Prop :=
  10 ≤ yearsAfterWork ∧ (ministerRequestedRecords → madeAvailable)

/-- Section 20. Legal soil and surplus-material requirements, with characterization supplied. -/
def soilCompliance (excavation soilReuseRuleApplies policyCompliantReuse surroundsWaterMain
    cleanSoil specifiedCoverMet surplusExcavatedMaterials handledInComplianceWithAct : Prop) :
    Prop :=
  ((excavation ∧ soilReuseRuleApplies) → policyCompliantReuse) ∧
    (surroundsWaterMain → cleanSoil ∧ specifiedCoverMet) ∧
    (surplusExcavatedMaterials → handledInComplianceWithAct)

/-- Section 21. BNQ baseline applies apart from its Chapter 12. -/
def coveredStandardWorkCompliant (workUnder4FiveOr10CoveredBySpecification
    conformsToApplicableLatestBaseline separateSpecificationUsed lowersBaseline : Prop) : Prop :=
  workUnder4FiveOr10CoveredBySpecification →
    conformsToApplicableLatestBaseline ∧ (separateSpecificationUsed → ¬ lowersBaseline)

/-- Section 22. Sections 4 and 5 work outside section 21 needs ministerial authorization. -/
def authorizationRequiredForDeparture (workUnder4Or5 cannotConformToSection21 : Prop) : Prop :=
  workUnder4Or5 ∧ cannotConformToSection21

/-- Section 23. The April 1, 2013 transition concerns the NQ standard in enumerated work classes.
Dates use valid chronological YYYYMMDD encodings. -/
def productsForDrinkingWaterComply (workDate : Nat) (coveredWork contactsDrinkingWater
    phaseInClass meetsLatestNQ3660_950 meetsLatestNSFANSI61 : Prop) : Prop :=
  (coveredWork ∧ contactsDrinkingWater) →
    meetsLatestNSFANSI61 ∨
      (((phaseInClass → 20130401 ≤ workDate) ∧ meetsLatestNQ3660_950)) ∨
      (phaseInClass ∧ workDate < 20130401)

inductive SubjectKind where
  | naturalPerson | other
  deriving DecidableEq

inductive AdministrativeGround where
  | formFailure | retentionFailure | workProcedureFailure | materialAndWaterStandardsFailure
  | permanentClosureFailure
  deriving DecidableEq

/-- Sections 23.1–23.5. Dollar amounts by legally established failure family. -/
def administrativePenaltyDollars : AdministrativeGround → SubjectKind → Nat
  | .formFailure, .naturalPerson => 250
  | .formFailure, .other => 1000
  | .retentionFailure, .naturalPerson => 350
  | .retentionFailure, .other => 1500
  | .workProcedureFailure, .naturalPerson => 500
  | .workProcedureFailure, .other => 2500
  | .materialAndWaterStandardsFailure, .naturalPerson => 750
  | .materialAndWaterStandardsFailure, .other => 3500
  | .permanentClosureFailure, .naturalPerson => 1000
  | .permanentClosureFailure, .other => 5000

/-- Section 23.1. Failure to submit either prescribed certificate using the Minister's form. -/
def certificateFormPenaltyGround (breachOfMinisterialFormSubmissionRequirement : Prop) : Prop :=
  breachOfMinisterialFormSubmissionRequirement

/-- Section 23.2. Records not retained or not made available as required. -/
def retentionPenaltyGround (reportUnder9Item4 certificateUnder9OneThirdParagraph
    recordsUnder19 notRetainedOrProvidedWhenRequired : Prop) : Prop :=
  (reportUnder9Item4 ∨ certificateUnder9OneThirdParagraph ∨ recordsUnder19) ∧
    notRetainedOrProvidedWhenRequired

/-- Section 23.3. Notice, acceptance, project and engineer certification breaches. -/
def workProcedurePenaltyGround (section5TwoNoticeOrCertificateBreach section8AcceptanceBreach
    section9ItemsOneThroughThreeBreach section9OneEngineerOrCertificateBreach
    sections16Or17MunicipalDocumentBreach section17EngineerOrCertificateBreach
    section21StandardBreach startedSection16WorkWithoutCertificate : Prop) : Prop :=
  section5TwoNoticeOrCertificateBreach ∨ section8AcceptanceBreach ∨
    section9ItemsOneThroughThreeBreach ∨ section9OneEngineerOrCertificateBreach ∨
    sections16Or17MunicipalDocumentBreach ∨ section17EngineerOrCertificateBreach ∨
    section21StandardBreach ∨ startedSection16WorkWithoutCertificate

/-- Section 23.4. Soil, water and material compliance grounds. -/
def materialAndWaterPenaltyGround (soilReuseOrUseBreach surplusExcavatedMaterialBreach
    section9TwoIntakeOrOutfallStandardBreach section9FourWithdrawalStandardBreach
    section23ProductSafetyBreach : Prop) : Prop :=
  soilReuseOrUseBreach ∨ surplusExcavatedMaterialBreach ∨ section9TwoIntakeOrOutfallStandardBreach ∨
    section9FourWithdrawalStandardBreach ∨ section23ProductSafetyBreach

/-- Section 23.5. Failure to take one of the required permanent-closure steps. -/
def permanentClosurePenaltyGround (permanentlyClosingTemporaryIndustrialCamp
    omittedStepRequiredBy9Three : Prop) : Prop :=
  permanentlyClosingTemporaryIndustrialCamp ∧ omittedStepRequiredBy9Three

inductive PenalGround where
  | certificateForm | recordsRetention | workRequirements | waterSoilAndProducts
  | closingOrFalseInformation | residual
  deriving DecidableEq

/-- Sections 24–24.5. Fine ranges in dollars. -/
def fineRange : PenalGround → SubjectKind → Nat × Nat
  | .certificateForm, .naturalPerson | .residual, .naturalPerson => (1000, 100000)
  | .certificateForm, .other | .residual, .other => (3000, 600000)
  | .recordsRetention, .naturalPerson => (2000, 100000)
  | .recordsRetention, .other => (6000, 600000)
  | .workRequirements, .naturalPerson => (2500, 250000)
  | .workRequirements, .other => (7500, 1500000)
  | .waterSoilAndProducts, .naturalPerson => (4000, 250000)
  | .waterSoilAndProducts, .other => (12000, 1500000)
  | .closingOrFalseInformation, .naturalPerson => (5000, 500000)
  | .closingOrFalseInformation, .other => (15000, 3000000)

def fineWithinRange (ground : PenalGround) (kind : SubjectKind) (amount : Nat) : Prop :=
  let range := fineRange ground kind
  range.1 ≤ amount ∧ amount ≤ range.2

/-- Sections 24–24.5. Establish the actual cross-referenced breach for the selected ground. -/
def correspondingPenalGround (ground : PenalGround) (contravened18
    contravened9Item4Or9OneThirdParagraphOr19
    contravened5TwoOr8Or9ItemsOneToThreeOr9OneFirstTwoParagraphsOr16Or17Or21
    contravened9TwoOr9FourOr20Or23 contravened9ThreeOrSuppliedFalseOrMisleadingMaterial
    contravenedOtherRequirement anotherPenaltyProvidedByChapterOrAct : Prop) : Prop :=
  match ground with
  | .certificateForm => contravened18
  | .recordsRetention => contravened9Item4Or9OneThirdParagraphOr19
  | .workRequirements =>
      contravened5TwoOr8Or9ItemsOneToThreeOr9OneFirstTwoParagraphsOr16Or17Or21
  | .waterSoilAndProducts => contravened9TwoOr9FourOr20Or23
  | .closingOrFalseInformation => contravened9ThreeOrSuppliedFalseOrMisleadingMaterial
  | .residual => contravenedOtherRequirement ∧ ¬ anotherPenaltyProvidedByChapterOrAct

/-- Section 24.4. Natural person imprisonment can be imposed with or without a fine. -/
def custodialComponentPermitted (ground : PenalGround) (kind : SubjectKind) (months : Nat) :
    Prop :=
  ground = .closingOrFalseInformation ∧ kind = .naturalPerson ∧ 0 < months ∧ months ≤ 18

/-- Section 27. Historic reporting cycle starts June 15, 2015, with a fifteen-day publication period. -/
def reportDueDate (cycle : Nat) : Nat :=
  (2015 + 7 * cycle) * 10000 + 615

def historicalReportCompliant (verifiedApplicableVersion : Prop)
    (cycle transmissionDate daysToPublication : Nat) : Prop :=
  historicalRule verifiedApplicableVersion
    (transmissionDate ≤ reportDueDate cycle ∧ daysToPublication ≤ 15)

end QuebecLaw.EnvironmentQuality.HistoricalWaterworksTransitions
