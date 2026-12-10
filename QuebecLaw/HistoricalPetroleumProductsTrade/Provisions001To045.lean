namespace QuebecLaw.HistoricalPetroleumProductsTrade.Provisions001To045

/-- Historical applicability of this archived text must be independently verified. -/
structure HistoricalContext where
  applicableVersionVerified : Prop

/-- C-31, s. 1. Defines establishment for covered trade absent contrary context. -/
def establishmentDefinitionApplies (historical : HistoricalContext) (placeUsedForPetroleumProductsBusiness contextIndicatesDifferentMeaning : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (placeUsedForPetroleumProductsBusiness ∧ ¬ contextIndicatesDifferentMeaning)

/-- C-31, s. 2. Trade requires a permit. -/
def petroleumTradePermitRequired (historical : HistoricalContext) (tradesInPetroleumProducts : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (tradesInPetroleumProducts)

/-- C-31, s. 3. Trading in products that fail applicable standards prohibited. -/
def tradingNonconformingProductsProhibited (historical : HistoricalContext) (tradesPetroleumProducts productsMeetRegulatoryStandards : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (tradesPetroleumProducts ∧ ¬ productsMeetRegulatoryStandards)

/-- C-31, s. 4. Covered establishments, equipment and vehicles must conform. -/
def tradeEquipmentComplianceRequired (historical : HistoricalContext) (usesCoveredEstablishmentEquipmentOrVehicleForTrade : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (usesCoveredEstablishmentEquipmentOrVehicleForTrade)

/-- C-31, s. 5. Chief inspector and inspectors appointed and paid under Public Service Act. -/
def inspectorAppointmentFrameworkSatisfied (historical : HistoricalContext) (appointedUnderPublicServiceAct remuneratedUnderPublicServiceAct : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (appointedUnderPublicServiceAct ∧ remuneratedUnderPublicServiceAct)

/-- C-31, s. 6. Statutory inspection scope and reasonable-time gate. -/
def ordinaryInspectionGate (historical : HistoricalContext) (inspectorExercisingDuties reasonableTime coveredEstablishmentOrVehicle : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (inspectorExercisingDuties ∧ reasonableTime ∧ coveredEstablishmentOrVehicle)

/-- C-31, s. 7. Inspector may require relevant information from permit holder. -/
def inspectorInformationDemandAvailable (historical : HistoricalContext) (requestToPermitHolder informationRelatesToAdministration : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (requestToPermitHolder ∧ informationRelatesToAdministration)

/-- C-31, s. 8. Prohibits interference, deception and unauthorized withholding from inspectors. -/
def interferenceWithInspectorProhibited (historical : HistoricalContext) (inspectorActingInStatutoryDuties hindered misledByConcealmentOrFalsehood refusedAuthorizedInformation : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (inspectorActingInStatutoryDuties ∧ (hindered ∨ misledByConcealmentOrFalsehood ∨ refusedAuthorizedInformation))

/-- C-31, s. 9. Only operators eligible to hold a permit. -/
def permitHolderEligibility (historical : HistoricalContext) (isOperator : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (isOperator)

/-- C-31, s. 10. Prescribed filing, documents, conditions and fees for permit. -/
def permitIssuanceRequirementsSatisfied (historical : HistoricalContext) (operatorFiledPrescribedApplication andDocumentsProvided conditionsMet feesPaid : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (operatorFiledPrescribedApplication ∧ andDocumentsProvided ∧ conditionsMet ∧ feesPaid)

/-- C-31, s. 11. Ordinary permit expiry after one year, represented at anniversary-year level. -/
def ordinaryPermitExpiryMatches (historical : HistoricalContext) (issueYear anniversaryYear : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (anniversaryYear = issueYear + 1)

/-- C-31, s. 12. Each establishment requires its own permit. -/
def permitValidForCoveredEstablishment (historical : HistoricalContext) (permitCoversEstablishment : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (permitCoversEstablishment)

/-- C-31, s. 13. Permit valid only for listed covered activities and products. -/
def permitAuthorizesActivityAndProduct (historical : HistoricalContext) (activityCovered productCovered : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (activityCovered ∧ productCovered)

/-- C-31, s. 14. Permit rights nontransferable. -/
def permitTransferToAnotherInvalid (historical : HistoricalContext) (purportedTransferToAnotherPerson : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (purportedTransferToAnotherPerson)

/-- C-31, s. 15. Permit displayed per regulation. -/
def permitDisplayDutySatisfied (historical : HistoricalContext) (displayedInPrescribedManner : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (displayedInPrescribedManner)

/-- C-31, s. 16. Permit suspension or cancellation ground after written demand and continued noncompliance. -/
def writtenDemandNoncomplianceSuspensionGround (historical : HistoricalContext) (writtenDemandFromMinisterOrInspector refusedOrNeglectedCompliance : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (writtenDemandFromMinisterOrInspector ∧ refusedOrNeglectedCompliance)

/-- C-31, s. 17. Written notice required for refusal, suspension or cancellation. -/
def adversePermitDecisionNoticeRequired (historical : HistoricalContext) (refusedIssue suspendedOrCancelledPermit : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (refusedIssue ∨ suspendedOrCancelledPermit)

/-- C-31, s. 18. Appeal to Court of Québec judge for specified adverse permit decisions. -/
def permitDecisionAppealAvailable (historical : HistoricalContext) (permitApplicationRefused permitSuspendedOrCancelled : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (permitApplicationRefused ∨ permitSuspendedOrCancelled)

/-- C-31, s. 19. Thirty-day appeal filing, service and domicile-based venue. -/
def permitAppealFilingSatisfied (historical : HistoricalContext) (daysAfterMinisterialNotice : Nat) (motionServedOnMinister appropriateCourtOfficeFiled : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (daysAfterMinisterialNotice ≤ 30 ∧ motionServedOnMinister ∧ appropriateCourtOfficeFiled)

/-- C-31, s. 20. Appeal judge vested with C-37 commissioner powers and immunities. -/
def appealJudgeInquiryCommissionerPowersApply (historical : HistoricalContext) (judgeHearsAndDecidesCoveredAppeal : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (judgeHearsAndDecidesCoveredAppeal)

/-- C-31, s. 21. Appeal stays suspension or cancellation unless provisional execution ordered for exceptional urgency. -/
def appealStaysPermitDecision (historical : HistoricalContext) (appealBrought decisionSuspendsOrCancels provisionalExecutionOrderedForExceptionalUrgency : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (appealBrought ∧ decisionSuspendsOrCancels ∧ ¬ provisionalExecutionOrderedForExceptionalUrgency)

/-- C-31, s. 22. Hearing opportunity with at least five clear days’ notice. -/
def partyHearingNoticeSatisfied (historical : HistoricalContext) (clearDays : Nat) (noticeGivesDateTimePlace : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (5 ≤ clearDays ∧ noticeGivesDateTimePlace)

/-- C-31, s. 23. Judicial discretion to admit extract or copy unavailable in original. -/
def copyOrExtractEvidenceMayBeAdmitted (historical : HistoricalContext) (originalDocumentUnavailable : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (originalDocumentUnavailable)

/-- C-31, s. 24. Witness examination, argument and assistance rights. -/
def partyHearingRightsSatisfied (historical : HistoricalContext) (canExamineWitnesses canPresentArgument mayHaveAdvocate : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (canExamineWitnesses ∧ canPresentArgument ∧ mayHaveAdvocate)

/-- C-31, s. 25. Superior Court witness protections and adapted procedure. -/
def witnessSuperiorCourtProtectionsApply (historical : HistoricalContext) (testifiesBeforeAppealJudge : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (testifiesBeforeAppealJudge)

/-- C-31, s. 26. Appeal judge’s decision without further appeal under statute. -/
def permitAppealDecisionFinal (historical : HistoricalContext) (decisionOfJudgeOnCoveredAppeal : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (decisionOfJudgeOnCoveredAppeal)

/-- C-31, s. 27. Written and signed judgment with conclusions and reasons. -/
def appealJudgmentRequirementsSatisfied (historical : HistoricalContext) (written signedByRenderingJudge containsConclusionsAndReasons : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (written ∧ signedByRenderingJudge ∧ containsConclusionsAndReasons)

/-- C-31, s. 28. Certified copies to parties by registered or certified mail and original retained. -/
def appealJudgmentDistributionSatisfied (historical : HistoricalContext) (certifiedCopyMailedToEachParty originalRetainedAtCourtOffice : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (certifiedCopyMailedToEachParty ∧ originalRetainedAtCourtOffice)

/-- C-31, s. 28.1. Statutory price excludes federal duty or tax component. -/
def regulatedPriceExcludesFederalTaxComponent (historical : HistoricalContext) (charged federalDutyOrTaxComponent statutoryPrice : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (statutoryPrice + federalDutyOrTaxComponent = charged)

/-- C-31, s. 28.2. Government can fix maximum price by decree in public interest. -/
def publicInterestMaximumPriceDecreeAvailable (historical : HistoricalContext) (governmentConsidersPublicInterestRequiresCeiling : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (governmentConsidersPublicInterestRequiresCeiling)

/-- C-31, s. 28.3. Decree can vary by products, sale levels or components and geography. -/
def decreeScopeWithinPermittedDimensions (historical : HistoricalContext) (productCategory wholesaleRetailOrPriceComponent territoryOfAllOrPartOfQuebec : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (productCategory ∧ wholesaleRetailOrPriceComponent ∧ territoryOfAllOrPartOfQuebec)

/-- C-31, s. 28.4. Gazette publication and default publication date or expressly fixed date, including prior date. -/
def publishedPriceDecreeEffectiveDateMatches (historical : HistoricalContext) (publishedInGazette : Prop) (publicationDate actualEffectiveDate : Nat) (governmentFixedDate : Option Nat) : Prop :=
  historical.applicableVersionVerified ∧ (publishedInGazette ∧ actualEffectiveDate = governmentFixedDate.getD publicationDate)

/-- C-31, s. 28.5. Price for covered Québec sales cannot exceed decree maximum. -/
def chargeWithinDecreedMaximum (historical : HistoricalContext) (regulatedPrice maximumPrice : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (regulatedPrice ≤ maximumPrice)

/-- C-31, s. 28.6. Nonconforming sale price corrected while other contract terms retain effect. -/
def aboveMaximumContractAmendmentRequired (historical : HistoricalContext) (contractPrice decreeMaximum : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (decreeMaximum < contractPrice)

/-- C-31, s. 28.7. Minister may require related trade information from operator. -/
def ministerSalesInformationDemandGate (historical : HistoricalContext) (operator salesPricesTaxesOrDutiesForDivisionPurpose : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (operator ∧ salesPricesTaxesOrDutiesForDivisionPurpose)

/-- C-31, s. 28.8. Maximum fines for offences under price-control division. -/
def priceDivisionFineWithinCap (historical : HistoricalContext) (corporation : Bool) (dollars : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (dollars ≤ (if corporation then 25000 else 2000))

/-- C-31, s. 29. Government may prescribe permit application documents. -/
def governmentMayPrescribeApplicationDocuments (historical : HistoricalContext) (prescribesOperatorPermitApplicationDocuments : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (prescribesOperatorPermitApplicationDocuments)

/-- C-31, s. 30. Unlicensed trade fine varies by corporate status and subsequent offence within two years. -/
def unlicensedTradeFineWithinBounds (historical : HistoricalContext) (corporation subsequentWithinTwoYears : Bool) (dollars : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (if corporation then (if subsequentWithinTwoYears then 575 ≤ dollars ∧ dollars ≤ 5750 else 250 ≤ dollars ∧ dollars ≤ 2300) else (if subsequentWithinTwoYears then 125 ≤ dollars ∧ dollars ≤ 2900 else 60 ≤ dollars ∧ dollars ≤ 1150))

/-- C-31, s. 31. First and later fine bands for other contraventions. -/
def otherContraventionFineWithinBounds (historical : HistoricalContext) (subsequent : Bool) (dollars : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (if subsequent then 125 ≤ dollars ∧ dollars ≤ 2300 else 30 ≤ dollars ∧ dollars ≤ 575)

/-- C-31, s. 33. Actual offender and operator cannot both be convicted of same offence. -/
def dualConvictionBarApplies (historical : HistoricalContext) (operatorAndActualOffender prosecutedForSameOffence : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (operatorAndActualOffender ∧ prosecutedForSameOffence)

/-- C-31, s. 34. Qualifying analyst certificate is prima facie evidence. -/
def departmentAnalystCertificatePrimaFacie (historical : HistoricalContext) (coveredProceeding certificateSignedByDepartmentAnalyst : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (coveredProceeding ∧ certificateSignedByDepartmentAnalyst)

/-- C-31, s. 36. Assigns administration to named Minister. -/
def energyResourcesMinisterChargedWithAdministration (historical : HistoricalContext) (ministerOfEnergyAndResources : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (ministerOfEnergyAndResources)

end QuebecLaw.HistoricalPetroleumProductsTrade.Provisions001To045
