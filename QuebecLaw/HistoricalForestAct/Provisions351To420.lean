namespace QuebecLaw.HistoricalForestAct.Provisions351To420

/-- F-4.1, s. 124.25. -/
def agencyPlanFundingAvailable
    (verifiedHistoricalApplicability : Prop) (withinAgencyPrograms agencyConditionsSatisfied implementsProtectionPlan : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (withinAgencyPrograms ∧ agencyConditionsSatisfied ∧ implementsProtectionPlan)

/-- F-4.1, s. 124.26. -/
def financialProgramContents (verifiedHistoricalApplicability : Prop) (eligibility nature scalesAndLimits terms : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (eligibility ∧ nature ∧ scalesAndLimits ∧ terms)

/-- F-4.1, s. 124.27. -/
def agencyMayAcceptContribution
    (verifiedHistoricalApplicability : Prop) (giftLegacyGrantOrOtherContribution conditionsCompatible : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (giftLegacyGrantOrOtherContribution ∧ conditionsCompatible)

/-- F-4.1, s. 124.28. -/
def agencyMayEntrustPowers (verifiedHistoricalApplicability : Prop) (agreement powersCovered conditionsMet : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (agreement ∧ powersCovered ∧ conditionsMet)

/-- F-4.1, s. 124.29. -/
def timberAgencyContributionDue (verifiedHistoricalApplicability : Prop) (holdsPlantPermit acquiredTimberFromAgencyTerritory : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (holdsPlantPermit ∧ acquiredTimberFromAgencyTerritory)

/-- F-4.1, s. 124.30. -/
def agencyTimberReportCompliant
    (verifiedHistoricalApplicability : Prop) (declaresPurchasedVolume prescribedForm followsFilingSchedule : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (declaresPurchasedVolume ∧ prescribedForm ∧ followsFilingSchedule)

/-- F-4.1, s. 124.31. -/
def plantPermitActionAvailable
    (verifiedHistoricalApplicability : Prop) (missingReport falseOrMisleadingReport contributionUnpaid : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (missingReport ∨ falseOrMisleadingReport ∨ contributionUnpaid)

/-- F-4.1, s. 124.32. -/
def agencyFinancialAuthorizationRequired
    (verifiedHistoricalApplicability : Prop) (loanOrGuarantee profitLinkedInvestment acquiresBusinessAssets otherPrescribedCommitment : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (loanOrGuarantee ∨ profitLinkedInvestment ∨ acquiresBusinessAssets ∨ otherPrescribedCommitment)

/-- F-4.1, s. 124.33. -/
def agencyFiscalYearEnds (verifiedHistoricalApplicability : Prop) (month day : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (month = 3 ∧ day = 31)

/-- F-4.1, s. 124.34. -/
def agencyFiscalYearExpenditureWithinFunds (verifiedHistoricalApplicability : Prop) (paymentsAndObligations availableSums : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (paymentsAndObligations ≤ availableSums)

/-- F-4.1, s. 124.35. -/
def agencyFinancialReportRequirement
    (verifiedHistoricalApplicability : Prop) (ministerRequests financialProgressReport prescribedFormAndDates : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (ministerRequests ∧ financialProgressReport ∧ prescribedFormAndDates)

/-- F-4.1, s. 124.36. -/
def agencyAnnualSubmissionCompliant
    (verifiedHistoricalApplicability : Prop) (statementsSent annualReportSent byMinisterialDeadline requestedInformationIncluded : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (statementsSent ∧ annualReportSent ∧ byMinisterialDeadline ∧ requestedInformationIncluded)

/-- F-4.1, s. 124.37. -/
def forestManagementFundingProgramMandate
    (verifiedHistoricalApplicability : Prop) (governmentRegulation encouragesForestProductionUnits : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (governmentRegulation ∧ encouragesForestProductionUnits)

/-- F-4.1, s. 124.38. -/
def forestProgramAssistanceAvailable
    (verifiedHistoricalApplicability : Prop) (financiereAgricoleGrants loanOrRepaymentSecurity : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (financiereAgricoleGrants ∧ loanOrRepaymentSecurity)

/-- F-4.1, s. 124.39. -/
def financiereAgricoleActAppliesToProgram (verifiedHistoricalApplicability : Prop) (forestFundingProgram section19 : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (forestFundingProgram ∧ ¬ section19)

/-- F-4.1, s. 124.40. -/
def annualFundingProgramReportTimely (verifiedHistoricalApplicability : Prop) (submittedToMinister byJune30 : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (submittedToMinister ∧ byJune30)

/-- F-4.1, s. 124.41. -/
def forestProgramDelegationAvailable
    (verifiedHistoricalApplicability : Prop) (coveredProgram agreement municipalityOrNonprofit : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredProgram ∧ agreement ∧ municipalityOrNonprofit)

/-- F-4.1, s. 124.42. -/
def managementDelegationTermsCompliant
    (verifiedHistoricalApplicability : Prop) (powersDefined responsibilitiesDefined conditionsAndReportingDefined : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (powersDefined ∧ responsibilitiesDefined ∧ conditionsAndReportingDefined)

/-- F-4.1, s. 124.43. -/
def delegatedForestPowerAvailable (verifiedHistoricalApplicability : Prop) (delegateParty necessaryForProgramImplementation : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (delegateParty ∧ necessaryForProgramImplementation)

/-- F-4.1, s. 124.44. -/
def delegationPaymentMayBeSpecified (verifiedHistoricalApplicability : Prop) (managementAgreement specifiesAmount : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (managementAgreement ∧ specifiesAmount)

/-- F-4.1, s. 124.45. -/
def governmentNotLiableForDelegatedExercise
    (verifiedHistoricalApplicability : Prop) (municipalityOrOrganization exercisesDelegatedResponsibilities : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (municipalityOrOrganization ∧ exercisesDelegatedResponsibilities)

/-- F-4.1, s. 125. -/
def fireProtectionOrganizationCertificationAvailable
    (verifiedHistoricalApplicability : Prop) (qualifyingComposition qualifyingPurpose : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (qualifyingComposition ∧ qualifyingPurpose)

/-- F-4.1, s. 126. -/
def fireProtectionCertificationSubmission
    (verifiedHistoricalApplicability : Prop) (assessmentAndFinanceBylaws submittedOrganizationPlan requestedApproval : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (assessmentAndFinanceBylaws ∧ submittedOrganizationPlan ∧ requestedApproval)

/-- F-4.1, s. 126.1. -/
def fireOrganizationAmendmentSubmitted
    (verifiedHistoricalApplicability : Prop) (amendsBylawsOrPlan submittedForMinisterApproval : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (amendsBylawsOrPlan ∧ submittedForMinisterApproval)

/-- F-4.1, s. 127. -/
def privateWoodlotFireMembershipRequired
    (verifiedHistoricalApplicability : Prop) (singleBlock coveredByIntensiveZone : Prop) (hectares : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (singleBlock ∧ coveredByIntensiveZone ∧ 800 ≤ hectares)

/-- F-4.1, s. 127.1. -/
def fireOrganizationPermitRefusalAvailable
    (verifiedHistoricalApplicability : Prop) (agreementOrContractHolder failedMembership unpaidAssessment : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (agreementOrContractHolder ∧ (failedMembership ∨ unpaidAssessment))

/-- F-4.1, s. 127.2. -/
def forestCertificateRefusalAvailable
    (verifiedHistoricalApplicability : Prop) (ownerOfPrivateSingleBlock missingMembershipOrAssessment : Prop) (hectares : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (ownerOfPrivateSingleBlock ∧ missingMembershipOrAssessment ∧ 800 ≤ hectares)

/-- F-4.1, s. 128. -/
def fireExpenseRefundEligible (verifiedHistoricalApplicability : Prop) (extinctionExpenses intensiveZone vouchersProduced : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (extinctionExpenses ∧ intensiveZone ∧ vouchersProduced)

/-- F-4.1, s. 129. -/
def forestProtectionEntryPower
    (verifiedHistoricalApplicability : Prop) (authorizedAgent fireStarted nonMemberForest organizationHasJurisdiction : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (authorizedAgent ∧ fireStarted ∧ nonMemberForest ∧ organizationHasJurisdiction)

/-- F-4.1, s. 130. -/
def forestFireRequisitionAuthority (verifiedHistoricalApplicability : Prop) (protectionAgent apparatusNecessary : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (protectionAgent ∧ apparatusNecessary)

/-- F-4.1, s. 131. -/
def firefighterIndemnitySetByMinister
    (verifiedHistoricalApplicability : Prop) (recruitedByProtectionOrganization ministerSetsAmount : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (recruitedByProtectionOrganization ∧ ministerSetsAmount)

/-- F-4.1, s. 132. -/
def fireRangerAuthority (verifiedHistoricalApplicability : Prop) (organizationDesignates ministerAuthorizes : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (organizationDesignates ∧ ministerAuthorizes)

/-- F-4.1, s. 133. -/
def northernFireProtectionAgreementAvailable
    (verifiedHistoricalApplicability : Prop) (northOf50 compliesWithJamesBayLandSection59 eligibleActor : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (northOf50 ∧ compliesWithJamesBayLandSection59 ∧ eligibleActor)

/-- F-4.1, s. 134. -/
def forestFireAccessRestrictionAvailable (verifiedHistoricalApplicability : Prop) (weatherRequires riskReductionPurpose : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (weatherRequires ∧ riskReductionPurpose)

/-- F-4.1, s. 135. -/
def seasonalFirePermitRequired (verifiedHistoricalApplicability : Prop) (inOrNearForest coveredSeason separateException : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (inOrNearForest ∧ coveredSeason ∧ ¬ separateException)

/-- F-4.1, s. 136. -/
def classifiedFirePermitException
    (verifiedHistoricalApplicability : Prop) (campfireOrResidentialResortClearing statutoryConditionsSatisfied : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (campfireOrResidentialResortClearing ∧ statutoryConditionsSatisfied)

/-- F-4.1, s. 137. -/
def attendanceAtFireRequired (verifiedHistoricalApplicability : Prop) (startedInOrNearForest completelyExtinguished : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (startedInOrNearForest ∧ ¬ completelyExtinguished)

/-- F-4.1, s. 138. -/
def seasonalSmokingProhibition
    (verifiedHistoricalApplicability : Prop) (inOrNearForest coveredSeason workingOrTravelling inBuildingOrClosedVehicle : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (inOrNearForest ∧ coveredSeason ∧ workingOrTravelling ∧ ¬ inBuildingOrClosedVehicle)

/-- F-4.1, s. 139. -/
def disposalSiteCostRecoveryAvailable
    (verifiedHistoricalApplicability : Prop) (coveredWasteSite rangerExtinctionOrder failedToComply responsibleOrganization : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredWasteSite ∧ rangerExtinctionOrder ∧ failedToComply ∧ responsibleOrganization)

/-- F-4.1, s. 140. -/
def wasteSiteSignDutySatisfied
    (verifiedHistoricalApplicability : Prop) (coveredOwnerOrOperator signsPlaced warningAndCautionShown : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredOwnerOrOperator ∧ signsPlaced ∧ warningAndCautionShown)

/-- F-4.1, s. 141. -/
def forestedSiteSafetyStandardsApply (verifiedHistoricalApplicability : Prop) (coveredPossessionOrUse inOrNearForest : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredPossessionOrUse ∧ inOrNearForest)

/-- F-4.1, s. 142. -/
def railwayForestFireStandardsApply (verifiedHistoricalApplicability : Prop) (railwayOperator operatingInForest : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (railwayOperator ∧ operatingInForest)

/-- F-4.1, s. 143. -/
def forestWorkNoticeAndPlanDuty
    (verifiedHistoricalApplicability : Prop) (coveredForestWork approvedManagementPlanException organizationDeemsPlanExpedient : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredForestWork ∧ ¬ approvedManagementPlanException ∧ organizationDeemsPlanExpedient)

/-- F-4.1, s. 144. -/
def approvedProtectionInstructionsBind
    (verifiedHistoricalApplicability : Prop) (managementPermitHolder coveredSilviculturalActivity priorMinisterApproval : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (managementPermitHolder ∧ coveredSilviculturalActivity ∧ priorMinisterApproval)

/-- F-4.1, s. 145. -/
def operatorBearsFireExpense (verifiedHistoricalApplicability : Prop) (fireDuringCoveredOperation statutoryDefenceEstablished : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (fireDuringCoveredOperation ∧ ¬ statutoryDefenceEstablished)

/-- F-4.1, s. 146. -/
def plantHealthOrganizationCertificationAvailable
    (verifiedHistoricalApplicability : Prop) (qualifyingComposition qualifyingProtectionPurpose : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (qualifyingComposition ∧ qualifyingProtectionPurpose)

/-- F-4.1, s. 147. -/
def plantHealthCertificationSubmission
    (verifiedHistoricalApplicability : Prop) (bylawsSubmitted organizationPlanSubmitted forMinisterApproval : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (bylawsSubmitted ∧ organizationPlanSubmitted ∧ forMinisterApproval)

/-- F-4.1, s. 147.0.1. -/
def plantHealthAmendmentSubmitted (verifiedHistoricalApplicability : Prop) (planOrBylawsAmended submittedToMinisterForApproval : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (planOrBylawsAmended ∧ submittedToMinisterForApproval)

/-- F-4.1, s. 147.1. -/
def healthOrganizationMembershipRequired
    (verifiedHistoricalApplicability : Prop) (coveredAgreementOrContract coveredProtectedTerritory : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredAgreementOrContract ∧ coveredProtectedTerritory)

/-- F-4.1, s. 147.2. -/
def healthOrganizationPermitRefusalAvailable
    (verifiedHistoricalApplicability : Prop) (coveredAgreementHolder notMemberOrAssessmentUnpaid : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredAgreementHolder ∧ notMemberOrAssessmentUnpaid)

/-- F-4.1, s. 147.3. -/
def stateForestHealthPlanRequestRequired
    (verifiedHistoricalApplicability : Prop) (inStateForest classifiedOccurrenceOrImminentThreat : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (inStateForest ∧ classifiedOccurrenceOrImminentThreat)

/-- F-4.1, s. 147.4. -/
def forestHealthPlanExpenseRefundEligible
    (verifiedHistoricalApplicability : Prop) (withinProtectedTerritory qualifyingPlanExpenses vouchersProduced : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (withinProtectedTerritory ∧ qualifyingPlanExpenses ∧ vouchersProduced)

/-- F-4.1, s. 147.5. -/
def privateWoodlotProtectionPlanRequired
    (verifiedHistoricalApplicability : Prop) (classifiedPrivateWoodlotConcern spreadThreatToStateForest riskOfMajorLoss : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (classifiedPrivateWoodlotConcern ∧ spreadThreatToStateForest ∧ riskOfMajorLoss)

/-- F-4.1, s. 147.6. -/
def urgentProtectionExpensesFundEligible
    (verifiedHistoricalApplicability : Prop) (unforeseenUrgentMeasure appropriationsInsufficient governmentExtentSatisfied : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (unforeseenUrgentMeasure ∧ appropriationsInsufficient ∧ governmentExtentSatisfied)

/-- F-4.1, s. 148. -/
def plantTestingRequired (verifiedHistoricalApplicability : Prop) (nonOrnamental productionSaleOrTransport : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (nonOrnamental ∧ productionSaleOrTransport)

/-- F-4.1, s. 149. -/
def plantInspectorDesignationRequired (verifiedHistoricalApplicability : Prop) (ministerDesignates testingInspector : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (ministerDesignates ∧ testingInspector)

/-- F-4.1, s. 150. -/
def phytosanitaryCertificateRequired (verifiedHistoricalApplicability : Prop) (inspectorExamined foundNoEpidemicRisk : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (inspectorExamined ∧ foundNoEpidemicRisk)

/-- F-4.1, s. 151. -/
def useSiteEntryWithoutCertificateProhibited
    (verifiedHistoricalApplicability : Prop) (nonOrnamentalPlant carriedOntoUseSite certificateHeld : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (nonOrnamentalPlant ∧ carriedOntoUseSite ∧ ¬ certificateHeld)

/-- F-4.1, s. 152. -/
def plantHealthNotificationRequired (verifiedHistoricalApplicability : Prop) (awareOfPossession qualifyingHealthConcern : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (awareOfPossession ∧ qualifyingHealthConcern)

/-- F-4.1, s. 153. -/
def plantInspectorEntryAvailable
    (verifiedHistoricalApplicability : Prop) (performsInspectorDuties reasonableTime premisesContainsCoveredPlants : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (performsInspectorDuties ∧ reasonableTime ∧ premisesContainsCoveredPlants)

/-- F-4.1, s. 154. -/
def plantInspectorIdentityDuty (verifiedHistoricalApplicability : Prop) (asked producedIdentityCard : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (asked → producedIdentityCard)

/-- F-4.1, s. 155. -/
def plantInventoryDutySatisfied
    (verifiedHistoricalApplicability : Prop) (producerAnnualSubmission contentFormAndTimingCompliant : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (producerAnnualSubmission ∧ contentFormAndTimingCompliant)

/-- F-4.1, s. 156. -/
def inspectorAssistanceDuty (verifiedHistoricalApplicability : Prop) (coveredPerson assistsInspector : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredPerson → assistsInspector)

/-- F-4.1, s. 157. -/
def inspectorProsecutionExcluded (verifiedHistoricalApplicability : Prop) (goodFaith performanceOfDuties : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (goodFaith ∧ performanceOfDuties)

/-- F-4.1, s. 158. -/
def plantTreatmentCostChargedToProducer
    (verifiedHistoricalApplicability : Prop) (necessaryPreventiveTreatment qualifyingProducer : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (necessaryPreventiveTreatment ∧ qualifyingProducer)

/-- F-4.1, s. 159. -/
def quebecProcessingRequired (verifiedHistoricalApplicability : Prop) (stateHarvest statutoryException : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (stateHarvest ∧ ¬ statutoryException)

/-- F-4.1, s. 160. -/
def timberCompletelyProcessed (verifiedHistoricalApplicability : Prop) (allNecessaryPhasesFinished suitableForIntendedFinalUse : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (allNecessaryPhasesFinished ∧ suitableForIntendedFinalUse)

/-- F-4.1, s. 161. -/
def unprocessedTimberShipmentExceptionAvailable
    (verifiedHistoricalApplicability : Prop) (governmentAuthorizes underGovernmentConditions otherwiseContraryToPublicInterest : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (governmentAuthorizes ∧ underGovernmentConditions ∧ otherwiseContraryToPublicInterest)

/-- F-4.1, s. 162. -/
def plantChangeAuthorizationRequired
    (verifiedHistoricalApplicability : Prop) (plantInPrescribedClass coveredConstructionCapacityClassOrLocationChange : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (plantInPrescribedClass ∧ coveredConstructionCapacityClassOrLocationChange)

/-- F-4.1, s. 163. -/
def plantAuthorizationGrantRequired
    (verifiedHistoricalApplicability : Prop) (ministerFindsSufficientSupply respectsForestProduction : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (ministerFindsSufficientSupply ∧ respectsForestProduction)

end QuebecLaw.HistoricalForestAct.Provisions351To420
