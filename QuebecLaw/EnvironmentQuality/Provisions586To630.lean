namespace QuebecLaw.EnvironmentQuality.Provisions586To630

-- Section 115.34
def chapterVPenalRulesApply (inPenalDivision regulationProvidesPenalRule : Prop) : Prop :=
  inPenalDivision ∨ regulationProvidesPenalRule

def additionalPenalPrescriptionScope (section20Offence section21SpecifiedOffence
    otherHazardousMaterialsOffence specifiedCharacterizationTransmissionOffence section66Offence :
    Prop) : Prop :=
  section20Offence ∨ section21SpecifiedOffence ∨ otherHazardousMaterialsOffence ∨
    specifiedCharacterizationTransmissionOffence ∨ section66Offence

-- Section 115.47
def municipalityMayProsecute (offenceInTerritory provisionMadeUnderAct
    municipalityAdministersProvision : Prop) : Prop :=
  offenceInTerritory ∧ provisionMadeUnderAct ∧ municipalityAdministersProvision

def municipalCourtCostPortionBelongsToMunicipality (proceedingBeforeMunicipalCourt
    remittedToOtherProsecutor remittedToDefendant imposedOnMunicipality : Prop) : Prop :=
  proceedingBeforeMunicipalCourt ∧
    ¬ (remittedToOtherProsecutor ∨ remittedToDefendant ∨ imposedOnMunicipality)

-- Section 115.48
def chapterVIRecoveryRulesApply (ministerialRecoveryClaim amountOwedUnderActOrRegulation : Prop) :
    Prop :=
  ministerialRecoveryClaim ∧ amountOwedUnderActOrRegulation

-- Sections 118.3–118.3.5
def territorialExemptionEffective (governmentGranted withinFormalAgreement prescribedConditionsMet
    gazettePublished : Prop) : Prop :=
  governmentGranted ∧ withinFormalAgreement ∧ prescribedConditionsMet ∧ gazettePublished

def municipalComplianceLoanApprovalRule (loanToComplyWithOrder loanToComplyWithSection60Decision
    municipalDebtsActDivisionVIRespected municipalAffairsMinisterApproved : Prop) : Prop :=
  (loanToComplyWithOrder ∨ loanToComplyWithSection60Decision) ∧
    municipalDebtsActDivisionVIRespected ∧ municipalAffairsMinisterApproved

def provincialRegulationPriority (sameObject implementationException
    approvalExtendsToConflict : Prop) : Prop :=
  sameObject ∧ ¬ implementationException ∧ ¬ approvalExtendsToConflict

def municipalApprovalPublicationRequired (regularEnvironmentalMinisterApproval
    equivalentSection7917Approval : Prop) : Prop :=
  regularEnvironmentalMinisterApproval ∧ ¬ equivalentSection7917Approval

def approvedBylawMayBeUsedForSection191 (approvedUnder11833FirstParagraph : Prop) : Prop :=
  approvedUnder11833FirstParagraph

def municipalEnvironmentalExecutionDuty (regulationDirectsMunicipality approvedBylawOnMatter :
    Prop) : Prop :=
  regulationDirectsMunicipality ∧ ¬ approvedBylawOnMatter

def municipalConstructionPermitProhibited (coveredProject fullyCompliesWithRegulations : Prop) :
    Prop :=
  coveredProject ∧ ¬ fullyCompliesWithRegulations

-- Sections 118.4–118.5
inductive EnvironmentalRecordGroup
  | contaminants | soilStudiesAndAssessments | withdrawalImpact
  | dischargeMonitoring | hazardousManagementReportsAndPlans
  deriving DecidableEq

def environmentalAccessParagraph : EnvironmentalRecordGroup → Nat
  | .contaminants => 1
  | .soilStudiesAndAssessments => 2
  | .withdrawalImpact => 3
  | .dischargeMonitoring => 4
  | .hazardousManagementReportsAndPlans => 5

def environmentalRecordAccessRight (coveredRecord available accessActRestrictionApplies
    threatenedOrVulnerableSpeciesLocation : Prop) : Prop :=
  coveredRecord ∧ available ∧ ¬ accessActRestrictionApplies ∧
    ¬ threatenedOrVulnerableSpeciesLocation

def waterUsePublicationComplies (obtainedUnderCoveredRegulation publishedOnDepartmentSite
    includesMonthlyAndAnnualVolumesOrEstimates userNamed withdrawalSiteOrSystemIdentified : Prop) :
    Prop :=
  obtainedUnderCoveredRegulation → publishedOnDepartmentSite ∧
    includesMonthlyAndAnnualVolumesOrEstimates ∧ userNamed ∧ withdrawalSiteOrSystemIdentified

def registerIssuedAuthorizationEntryRequired (issuedUnderEnumeratedProvision : Prop) : Prop :=
  issuedUnderEnumeratedProvision

def registerWaterImpactEntryRequired (statutorilyRequiredStudyEvaluationOrReport
    determinesActualOrProposedWithdrawalImpact : Prop) : Prop :=
  statutorilyRequiredStudyEvaluationOrReport ∧ determinesActualOrProposedWithdrawalImpact

end QuebecLaw.EnvironmentQuality.Provisions586To630
