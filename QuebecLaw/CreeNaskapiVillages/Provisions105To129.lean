namespace QuebecLaw.CreeNaskapiVillages.Provisions105To129

/-- The restricted historical regime in sections 50 through 58 is available only
    when the applicable version and the status of the section 26 notice are verified. -/
def HistoricalMunicipalRegimeApplies
    (verifiedApplicableVersion section26NoticePublished : Prop) : Prop :=
  verifiedApplicableVersion ∧ ¬ section26NoticePublished

/-- V-5.1, s. 50. Deletes paragraphs 2, 3 and 5 of the historical Cities and Towns Act §90 for the municipality. -/
def HistoricalSection90OmissionsApply (historicalRegimeApplies : Prop) : Prop :=
  historicalRegimeApplies

/-- V-5.1, s. 51. Models the historical equal-assessment route in the amendments to §427. -/
def HistoricalMunicipalWorksAssessmentAvailable (historicalRegimeApplies : Prop) (coveredSection427Works equalAssessment : Prop) : Prop :=
  historicalRegimeApplies ∧ coveredSection427Works ∧ equalAssessment

/-- V-5.1, s. 52. Models the historical special-tax route for covered street works. -/
def HistoricalStreetWorksSpecialTaxAvailable (historicalRegimeApplies : Prop) (eligibleStreetWorks councilDeterminedArea equalAssessment : Prop) : Prop :=
  historicalRegimeApplies ∧ eligibleStreetWorks ∧ councilDeterminedArea ∧ equalAssessment

/-- V-5.1, s. 53. Replaces historical §§439, 440 and 458 for the municipality during the transitional regime. -/
def HistoricalWaterAndLightingReplacementsApply (historicalRegimeApplies : Prop) : Prop :=
  historicalRegimeApplies

/-- V-5.1, s. 53, embedded §439. Equal waterworks assessments under municipal by-law. -/
def HistoricalWaterworksAssessmentAvailable (historicalRegimeApplies : Prop) (bylawPassed coveredWaterworksCosts assessedEqually : Prop) : Prop :=
  historicalRegimeApplies ∧ bylawPassed ∧ coveredWaterworksCosts ∧ assessedEqually

/-- V-5.1, s. 53, embedded §440. Nonusers can be assessed if municipality gave prescribed notice. -/
def HistoricalAssessmentForWaterNonusersAvailable (historicalRegimeApplies : Prop) (assessmentUnder439 nonUser municipalityGavePrescribedNotice : Prop) : Prop :=
  historicalRegimeApplies ∧ assessmentUnder439 ∧ nonUser ∧ municipalityGavePrescribedNotice

/-- V-5.1, s. 53, embedded §458. Equal lighting-system cost assessments under municipal by-law. -/
def HistoricalLightingAssessmentAvailable (historicalRegimeApplies : Prop) (bylawPassed coveredLightingCosts assessedEqually : Prop) : Prop :=
  historicalRegimeApplies ∧ bylawPassed ∧ coveredLightingCosts ∧ assessedEqually

/-- V-5.1, s. 54. Equal assessment for covered property damage liability. -/
def HistoricalPropertyDamageSpecialTaxAvailable (historicalRegimeApplies : Prop) (municipalLiabilityForCoveredDamage equalAssessment : Prop) : Prop :=
  historicalRegimeApplies ∧ municipalLiabilityForCoveredDamage ∧ equalAssessment

/-- V-5.1, s. 55. Replaces historical §§516, 518a and 536 during the transitional regime. -/
def HistoricalTaxCollectionReplacementsApply (historicalRegimeApplies : Prop) : Prop :=
  historicalRegimeApplies

/-- V-5.1, s. 55, embedded §516. Resolution and ten-percent cap for losses, costs and bad debts. -/
def HistoricalTaxSurchargeWithinLimit (historicalRegimeApplies : Prop) (councilResolution authorizedPurpose : Prop) (baseTaxes surcharge : Nat) : Prop :=
  historicalRegimeApplies ∧ councilResolution ∧ authorizedPurpose ∧ 10 * surcharge ≤ baseTaxes

/-- V-5.1, s. 55, embedded §518a. Covered work costs recoverable as a special tax. -/
def HistoricalMunicipalWorkCostSpecialTaxApplies (historicalRegimeApplies : Prop) (costOfCoveredMunicipalWork : Prop) : Prop :=
  historicalRegimeApplies ∧ costOfCoveredMunicipalWork

/-- V-5.1, s. 55, embedded §536. Authorizes necessary by-laws to enforce collection. -/
def HistoricalSpecialTaxCollectionBylawAvailable (historicalRegimeApplies : Prop) (bylawNeededToEnforceActSpecialTax : Prop) : Prop :=
  historicalRegimeApplies ∧ bylawNeededToEnforceActSpecialTax

/-- V-5.1, s. 56. Deletes third paragraph of historical §546 for the municipality. -/
def HistoricalSection546OmissionApplies (historicalRegimeApplies : Prop) : Prop :=
  historicalRegimeApplies

/-- V-5.1, s. 57. Models the equal-apportionment duty under the modified historical §632. -/
def HistoricalExecutionAssessmentRequiresEqualApportionment (historicalRegimeApplies : Prop) (coveredLevy : Prop) : Prop :=
  historicalRegimeApplies ∧ coveredLevy

/-- V-5.1, s. 58. Replaces historical §§634–636 during the transitional regime. -/
def HistoricalEnforcementReplacementsApply (historicalRegimeApplies : Prop) : Prop :=
  historicalRegimeApplies

/-- V-5.1, s. 58, embedded §634. Officer access to records and ability to demand municipal officer services. -/
def HistoricalEnforcementOfficerAccessAvailable (historicalRegimeApplies : Prop) (coveredEnforcementOfficer councilOfficeRecordsOrRequiredServices : Prop) : Prop :=
  historicalRegimeApplies ∧ coveredEnforcementOfficer ∧ councilOfficeRecordsOrRequiredServices

/-- V-5.1, s. 58, embedded §635. Possession of documents needed for execution. -/
def HistoricalEnforcementDocumentPossessionAvailable (historicalRegimeApplies : Prop) (coveredEnforcementOfficer documentsNeededForCourtExecution : Prop) : Prop :=
  historicalRegimeApplies ∧ coveredEnforcementOfficer ∧ documentsNeededForCourtExecution

/-- V-5.1, s. 58, embedded §636. Officer prepares contributor list when unavailable. -/
def HistoricalEnforcementMustPrepareList (historicalRegimeApplies : Prop) (noUsableContributorList availableEnforcementOfficer : Prop) : Prop :=
  historicalRegimeApplies ∧ noUsableContributorList ∧ availableEnforcementOfficer

/-- V-5.1, s. 59. Notice under §26 terminates temporary amendments and restores the specified historical text. -/
def TemporaryMunicipalAmendmentsCease (section26NoticePublished : Prop) : Prop :=
  section26NoticePublished

/-- V-5.1, s. 60. Municipal taxation statute applies upon notice under §26. -/
def MunicipalTaxationActAppliesAfterNotice (section26NoticePublished : Prop) : Prop :=
  section26NoticePublished

/-- V-5.1, s. 61. Land exempt from property tax and excluded from the tax base. -/
def MunicipalLandExcludedFromPropertyTaxBase (landPartOfMunicipalTerritory : Prop) : Prop :=
  landPartOfMunicipalTerritory

/-- V-5.1, s. 63. Ministerial responsibility subject to stated exceptions. -/
def MinisterialAdministrationApplies (matterUnderAct fallsWithinSection21Or62 : Prop) : Prop :=
  matterUnderAct ∧ ¬ fallsWithinSection21Or62

end QuebecLaw.CreeNaskapiVillages.Provisions105To129
