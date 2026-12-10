namespace QuebecLaw.HistoricalPublicInfrastructure.Provisions001To009

/-- The instrument-level archive identifies replacement effective 13 November 2013. -/
def historicalScope (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) : Prop :=
  verifiedApplicableVersion ∧ dateYYYYMMDD < 20131113

/-- M-1.2, s. 1. -/
def publicInfrastructureInvestmentPurposes
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (transparent bestManagementPractices apportionedMaintenanceAndDevelopment : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (transparent ∧ bestManagementPractices ∧ apportionedMaintenanceAndDevelopment)

/-- M-1.2, s. 2. -/
def draftCapitalBudgetSubmissionTimely (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (monthDay : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (monthDay ≤ 1201)

/-- M-1.2, s. 3. -/
def publicInfrastructureClassification
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (immovableCivilEngineeringWorkOrGovernmentDesignatedEquipment stateFinancialContributionToBuildingAcquisitionMaintenanceOrImprovement : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (immovableCivilEngineeringWorkOrGovernmentDesignatedEquipment ∧
    stateFinancialContributionToBuildingAcquisitionMaintenanceOrImprovement)

/-- M-1.2, s. 4. -/
def maintenanceDeficitRedistributionRequired
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (yearlyAllocation maintenanceDeficitAsOfAprilFirst2008 : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (100 * yearlyAllocation < 6 * maintenanceDeficitAsOfAprilFirst2008)

/-- M-1.2, s. 5. -/
def contributionRecipientMustProvideBudgetInformation
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (receivesGovernmentContributionForPublicInfrastructure requestedByTreasuryChairOrResponsibleMinister : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (receivesGovernmentContributionForPublicInfrastructure ∧
    requestedByTreasuryChairOrResponsibleMinister)

/-- M-1.2, s. 6. -/
def budgetAndAnnualReportTabling
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (budgetTabledByTreasuryChair annualUseReportTabledByTreasuryChair : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (budgetTabledByTreasuryChair ∧ annualUseReportTabledByTreasuryChair)

/-- M-1.2, s. 7. -/
def unusedAllocationRulesPower (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (unusedCapitalBudgetAmount allocationToLaterBudgets : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (unusedCapitalBudgetAmount ∧ allocationToLaterBudgets)

/-- M-1.2, s. 8. -/
def treasuryChairHasAdministration (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (ministerChairsConseilDuTresor : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (ministerChairsConseilDuTresor)

end QuebecLaw.HistoricalPublicInfrastructure.Provisions001To009
