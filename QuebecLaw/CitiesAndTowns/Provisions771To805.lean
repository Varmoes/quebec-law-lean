namespace QuebecLaw.CitiesAndTowns.Provisions771To805

/-- C-19, s. 468. Deemed compliance when municipalities share a required officer under an agreement. -/
def sharedOfficerAppointmentDutyDeemedMet (municipalitiesPartyToAgreement officerShared officerRequiredForEach : Prop) : Prop := municipalitiesPartyToAgreement ∧ officerShared ∧ officerRequiredForEach

/-- C-19, s. 468.1. Approval and supporting resolutions for the specified agreement or its amendment. -/
def section468_10AgreementApprovalGate (section468_10AgreementOrAmendment ministerApproval authorizationResolutionsAccompanySubmission : Prop) : Prop := section468_10AgreementOrAmendment ∧ ministerApproval ∧ authorizationResolutionsAccompanySubmission

/-- C-19, s. 468.3. All mandatory contents including the conditional measure for consumption exceeding capacity. Underlying legal terms and sufficiency remain external. -/
def intermunicipalAgreementContentsCompliant (detailedObject operationMode contributionShares termAndAnyRenewal coveredWaterAgreement palliativeMeasure terminationAssetAndLiabilityShares : Prop) : Prop := detailedObject ∧ operationMode ∧ contributionShares ∧ termAndAnyRenewal ∧ (coveredWaterAgreement → palliativeMeasure) ∧ terminationAssetAndLiabilityShares

/-- C-19, s. 468.4. Required capital and operating components. -/
def municipalContributionIncludesRequiredCosts (coversIntermunicipalCapitalBeforeAndAfter coversObjectRelatedOperatingCosts : Prop) : Prop := coversIntermunicipalCapitalBeforeAndAfter ∧ coversObjectRelatedOperatingCosts

/-- C-19, s. 468.5. Special maximum-consumption method for drinking water supply or wastewater management. -/
def waterCapitalApportionmentCompliant (drinkingWaterOrWastewaterAgreement fixesMaximumCapacityForEach accountTakenOfPotentialUse proportionateToMaximumCapacity : Prop) : Prop := drinkingWaterOrWastewaterAgreement ∧ fixesMaximumCapacityForEach ∧ accountTakenOfPotentialUse ∧ proportionateToMaximumCapacity

end QuebecLaw.CitiesAndTowns.Provisions771To805
