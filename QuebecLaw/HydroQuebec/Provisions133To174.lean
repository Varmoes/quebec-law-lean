namespace QuebecLaw.HydroQuebec.Provisions133To174

/-- H-5, s. 39.2. -/
def jamesBayEnergySharesAndRights (verifiedApplicableVersion : Prop)
    (allIssuedSharesHeldByHydroQuebec hydroQuebecExercisesAttachedRights : Prop) : Prop :=
  verifiedApplicableVersion ∧ (allIssuedSharesHeldByHydroQuebec ∧ hydroQuebecExercisesAttachedRights)

/-- H-5, s. 39.3. -/
def partOneCompaniesActDefault (verifiedApplicableVersion : Prop)
    (subsidiarySubjectToPartOne hydroQuebecActDisplacesSpecificRule : Prop) : Prop :=
  verifiedApplicableVersion ∧ (subsidiarySubjectToPartOne ∧ ¬ hydroQuebecActDisplacesSpecificRule)

/-- H-5, s. 39.5. -/
def subsidiaryBoardAppointmentLimits (verifiedApplicableVersion : Prop)
    (membersAppointedByHydroQuebec : Prop) (memberCount longestTermYears : Nat) : Prop :=
  verifiedApplicableVersion ∧ (membersAppointedByHydroQuebec ∧ memberCount ≤ 9 ∧ longestTermYears ≤ 2)

/-- H-5, s. 39.5.1. -/
def subsidiaryDirectorHoldsOver (verifiedApplicableVersion : Prop)
    (termExpired replacedOrReappointed remainsInOffice : Prop) : Prop :=
  verifiedApplicableVersion ∧ (termExpired ∧ ¬ replacedOrReappointed → remainsInOffice)

/-- H-5, s. 39.8. -/
def subsidiaryJamesBayExemption (verifiedApplicableVersion : Prop)
    (coveredSubsidiaryOperations withinScheduledTerritory : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredSubsidiaryOperations ∧ withinScheduledTerritory)

/-- H-5, s. 39.10. -/
def subsidiarySections17To19Applied (verifiedApplicableVersion : Prop)
    (sectionNumber : Nat) : Prop :=
  verifiedApplicableVersion ∧ (17 ≤ sectionNumber ∧ sectionNumber ≤ 19)

/-- H-5, s. 39.11. -/
def laGrandeAssetTransferDuty (verifiedApplicableVersion : Prop)
    (coveredAssetsAcquiredByJamesBayEnergySociety transferredToHydroQuebecOnAgreedDatesAndTerms : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredAssetsAcquiredByJamesBayEnergySociety → transferredToHydroQuebecOnAgreedDatesAndTerms)

/-- H-5, s. 40. -/
def immovableLocalTaxDuty (verifiedApplicableVersion : Prop)
    (immovablePossessed municipalOrSchoolTaxImposed powerHouseOrDam taxPaid : Prop) : Prop :=
  verifiedApplicableVersion ∧ (immovablePossessed ∧ municipalOrSchoolTaxImposed ∧ ¬ powerHouseOrDam → taxPaid)

inductive OlderEnactment where
  | quebec1897To1898Chapter66
  | provincialStatutes12VictoriaChapter183

private def olderProvisionApplies (source : OlderEnactment) (sectionNumber : Nat) : Prop :=
  match source with
  | .quebec1897To1898Chapter66 => (26 ≤ sectionNumber ∧ sectionNumber ≤ 29) ∨ sectionNumber = 32
  | .provincialStatutes12VictoriaChapter183 =>
      sectionNumber = 16 ∨ sectionNumber = 18 ∨ sectionNumber = 19 ∨ sectionNumber = 20

/-- H-5, s. 48. -/
def incorporatedOlderStatuteProvision (verifiedApplicableVersion : Prop)
    (source : OlderEnactment) (sectionNumber : Nat) : Prop :=
  verifiedApplicableVersion ∧ (olderProvisionApplies source sectionNumber)

/-- H-5, s. 48.1. -/
def hydroQuebecJamesBayExemption (verifiedApplicableVersion : Prop)
    (coveredHydroQuebecOperations withinScheduledTerritory : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredHydroQuebecOperations ∧ withinScheduledTerritory)

/-- H-5, s. 48.2. -/
def municipalCertificateFilingException (verifiedApplicableVersion : Prop)
    (coveredAuthorizationApplication eachMunicipalityConcernedNotifiedWithin45Days : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredAuthorizationApplication ∧ eachMunicipalityConcernedNotifiedWithin45Days)

/-- H-5, s. 48.3. -/
def municipalChargingSupplierMandateGate (verifiedApplicableVersion : Prop)
    (municipalChargingAgreement withinHydroQuebecOrWhollyOwnedNetwork retainedSupplierChosenThroughCompliantTender : Prop) : Prop :=
  verifiedApplicableVersion ∧ (municipalChargingAgreement ∧ withinHydroQuebecOrWhollyOwnedNetwork ∧ retainedSupplierChosenThroughCompliantTender)

/-- H-5, s. 49. -/
def retirementPlanBylawPower (verifiedApplicableVersion : Prop)
    (bylawEstablishesPlan forCoveredEmployeesOrAppointees : Prop) : Prop :=
  verifiedApplicableVersion ∧ (bylawEstablishesPlan ∧ forCoveredEmployeesOrAppointees)

/-- H-5, s. 49.1. -/
def formerCommissionMemberPensionOptionsGate (verifiedApplicableVersion : Prop)
    (qualifyingCommissionMember ceasedToParticipate : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingCommissionMember ∧ ceasedToParticipate)

/-- H-5, s. 50. -/
def affiliateEmployeePlanMembershipPower (verifiedApplicableVersion : Prop)
    (bylawForAffiliateEmployees holdsStatutoryNinetyPercentShareholding : Prop) : Prop :=
  verifiedApplicableVersion ∧ (bylawForAffiliateEmployees ∧ holdsStatutoryNinetyPercentShareholding)

/-- H-5, s. 51. -/
def retirementFundDeficitDuty (verifiedApplicableVersion : Prop)
    (fundInsufficient specialEmployerContributionMakesGoodDeficit : Prop) : Prop :=
  verifiedApplicableVersion ∧ (fundInsufficient → specialEmployerContributionMakesGoodDeficit)

/-- H-5, s. 52. -/
def retirementFundDisbursementDuty (verifiedApplicableVersion : Prop)
    (coveredPensionOrBenefit paidFromRetirementFund : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredPensionOrBenefit → paidFromRetirementFund)

/-- H-5, s. 53. -/
def retirementPlanAndFundAllocation (verifiedApplicableVersion : Prop)
    (committeeAdministersPlan hydroQuebecSoleTrusteeManagerOfFund : Prop) : Prop :=
  verifiedApplicableVersion ∧ (committeeAdministersPlan ∧ hydroQuebecSoleTrusteeManagerOfFund)

/-- H-5, s. 54. -/
def retirementAssetInvestmentDuty (verifiedApplicableVersion : Prop)
    (coveredFundAsset investedConsistentlyWithSupplementalPensionPlansAct : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredFundAsset → investedConsistentlyWithSupplementalPensionPlansAct)

/-- H-5, s. 55. -/
def retirementBylawApprovalRequirement (verifiedApplicableVersion : Prop)
    (coveredBylaw cameIntoForce governmentApproved subjectToSupplementalPensionPlansAct : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredBylaw → subjectToSupplementalPensionPlansAct ∧ (cameIntoForce → governmentApproved))

/-- H-5, s. 56. -/
def retirementEntitlementNonAlienation (verifiedApplicableVersion : Prop)
    (coveredPensionBenefitOtherBenefitOrRefundRight assignedOrAlienated : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredPensionBenefitOtherBenefitOrRefundRight → ¬ assignedOrAlienated)

/-- H-5, s. 57. -/
def pre1966PensionCreditReductionGate (verifiedApplicableVersion : Prop)
    (coveredBylawOrAmendment reducesProtectedPre1966Credits : Prop) (consentingMembers totalMembers : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredBylawOrAmendment ∧ reducesProtectedPre1966Credits → 0 < totalMembers ∧ consentingMembers ≤ totalMembers ∧ 2 * totalMembers ≤ 3 * consentingMembers)

/-- H-5, s. 58. -/
def preAcquisitionPensionCreditReductionGate (verifiedApplicableVersion : Prop)
    (coveredPlanAmendment reducesProtectedPreAcquisitionCredits : Prop) (consentingMembers totalMembers : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredPlanAmendment ∧ reducesProtectedPreAcquisitionCredits → 0 < totalMembers ∧ consentingMembers ≤ totalMembers ∧ 2 * totalMembers ≤ 3 * consentingMembers)

/-- H-5, s. 59. -/
def pensionCreditDefinition (verifiedApplicableVersion : Prop)
    (representsValueAtRelevantTime ofEntitledPensionAndOtherBenefits : Prop) : Prop :=
  verifiedApplicableVersion ∧ (representsValueAtRelevantTime ∧ ofEntitledPensionAndOtherBenefits)

/-- H-5, s. 60. -/
def reciprocalPensionTransferAgreementPower (verifiedApplicableVersion : Prop)
    (counterpartyEligibleAndHasRetirementPlan agreementFacilitatesReciprocalEmployeeTransfersForRetirement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (counterpartyEligibleAndHasRetirementPlan ∧ agreementFacilitatesReciprocalEmployeeTransfersForRetirement)

/-- H-5, s. 61. -/
def amendedFormerBylawDeemingRule (verifiedApplicableVersion : Prop)
    (amendedBylaw12UnderFormerEmployeePensionAct deemedBylawUnderThisDivision : Prop) : Prop :=
  verifiedApplicableVersion ∧ (amendedBylaw12UnderFormerEmployeePensionAct → deemedBylawUnderThisDivision)

/-- H-5, s. 61.1. -/
def approvedMinisterialDirectiveEffect (verifiedApplicableVersion : Prop)
    (governmentApproved directiveBindsHydroQuebec companyComplies : Prop) (approvalDate effectiveDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (governmentApproved → effectiveDate = approvalDate ∧ directiveBindsHydroQuebec ∧ companyComplies)

/-- H-5, s. 62. -/
def actAdministrationResponsibility (verifiedApplicableVersion : Prop)
    (responsibleMinisterAdministersThisAct : Prop) : Prop :=
  verifiedApplicableVersion ∧ (responsibleMinisterAdministersThisAct)

end QuebecLaw.HydroQuebec.Provisions133To174
