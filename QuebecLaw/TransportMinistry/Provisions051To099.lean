namespace QuebecLaw.TransportMinistry.Provisions051To099

/-- M-28, s. 12.21.1. -/
def transportInspectionEntryGate
    (ministerDesignated governedActivityAtPremises reasonableTime : Prop) : Prop :=
  ministerDesignated ∧ governedActivityAtPremises ∧ reasonableTime

/-- M-28, s. 12.21.2. -/
def transportInspectorCertificateProductionDue
    (authorizedInspector certificateRequested : Prop) : Prop :=
  authorizedInspector ∧ certificateRequested

/-- M-28, s. 12.21.3. -/
def transportInspectorInformationRequestGate
    (registeredMailOrPersonalService reasonableSpecifiedTime relatedToAdministeredAct : Prop) : Prop :=
  registeredMailOrPersonalService ∧ reasonableSpecifiedTime ∧ relatedToAdministeredAct

/-- M-28, s. 12.21.4. -/
def inspectionReportCopyDueToComplianceMonitor
    (possibleContractRuleFailure contractorCoveredByC65Point1 : Prop) : Prop :=
  possibleContractRuleFailure ∧ contractorCoveredByC65Point1

/-- M-28, s. 12.21.5. -/
def inspectorProceedingsBar (inspector officialFunctions goodFaith : Prop) : Prop :=
  inspector ∧ officialFunctions ∧ goodFaith

/-- M-28, s. 12.21.6. -/
def inquiryDesigneeProceedingsBar (ministerDesignated officialFunctions goodFaith : Prop) : Prop :=
  ministerDesignated ∧ officialFunctions ∧ goodFaith

/-- M-28, s. 12.21.7. -/
def ministerialInquiryAuthority (ministerOrDesignated governedMatter : Prop) : Prop :=
  ministerOrDesignated ∧ governedMatter

/-- M-28, s. 12.21.8. -/
def ministerResponsibleForInfrastructureCompliance
    (sharedTransitInfrastructureOfCoveredBody treasuryCriteriaMet : Prop) : Prop :=
  sharedTransitInfrastructureOfCoveredBody ∧ treasuryCriteriaMet

/-- M-28, s. 12.21.9. -/
def infrastructureBodyMustCoordinateWithMinister
    (projectCoveredBySectionTwelveTwentyOneEight : Prop) : Prop :=
  projectCoveredBySectionTwelveTwentyOneEight

/-- M-28, s. 12.21.10. -/
def sharedInfrastructureChapterExclusion
    (t12AgreementUnderSectionEightyEightTen subjectToPublicInfrastructureAct entrustedToMobiliteInfraQuebec : Prop) : Prop :=
  t12AgreementUnderSectionEightyEightTen ∨ subjectToPublicInfrastructureAct ∨ entrustedToMobiliteInfraQuebec

/-- M-28, s. 12.21.11. -/
def financialContributionAgreementDue
    (mobiliteInfraComplexTransitResponsibilityAssigned concernedCoveredBody : Prop) : Prop :=
  mobiliteInfraComplexTransitResponsibilityAssigned ∧ concernedCoveredBody

/-- M-28, s. 12.21.12. -/
def governmentMayChooseOperator
    (coveredMobiliteInfraComplexProject : Prop) (operatingAgreementReached : Bool) : Prop :=
  coveredMobiliteInfraComplexProject ∧ operatingAgreementReached = false

/-- M-28, s. 12.30. -/
def landTransportationFundFinancesRegionalAuthorityService
    (regionalAuthoritySharedTransportationService : Prop) : Prop :=
  regionalAuthoritySharedTransportationService

/-- M-28, s. 12.31.1. -/
def fundManagementParticularsProcedure
    (drawnUpByFinanceMinister submittedToTreasuryForApproval : Prop) : Prop :=
  drawnUpByFinanceMinister ∧ submittedToTreasuryForApproval

/-- M-28, s. 12.32. -/
def landTransportationFundCreditsIncludeSaaqPayments
    (transportActSectionEightyEightFour offHighwayVehiclesActSectionThirteen : Prop) : Prop :=
  transportActSectionEightyEightFour ∨ offHighwayVehiclesActSectionThirteen

/-- M-28, s. 12.32.1. -/
def designatedMotoristSumsAllocatedToTransitAuthorities
    (sumsUnderParagraphZeroOne transitAuthorityListedUnderTransportAct qualifyingTerms : Prop) : Prop :=
  sumsUnderParagraphZeroOne ∧ transitAuthorityListedUnderTransportAct ∧ qualifyingTerms

/-- M-28, s. 12.32.1.1. -/
def fuelTaxPublicTransitAuthorityDefinition
    (publicTransitBody governmentDetermined inAreaOfTaxIncrease : Prop) : Prop :=
  publicTransitBody ∧ governmentDetermined ∧ inAreaOfTaxIncrease

/-- M-28, s. 12.32.1.2. -/
def fuelTaxProceedsConditionsConsultationGate
    (quebecExceptionOperative consultedConcernedRegionalCounties consultedConcernedLocalMunicipalities accountedForCommunityApportionmentRules : Prop) : Prop :=
  (quebecExceptionOperative → accountedForCommunityApportionmentRules) ∧
    (¬ quebecExceptionOperative → consultedConcernedRegionalCounties ∧ consultedConcernedLocalMunicipalities)

/-- M-28, s. 12.32.2. -/
def qualifyingRoadInfrastructure
    (listedInfrastructure inRoadRightOfWay : Prop) (saaqResponsibleInspectionInfrastructure : Bool) : Prop :=
  listedInfrastructure ∧ inRoadRightOfWay ∧ saaqResponsibleInspectionInfrastructure = false

/-- M-28, s. 12.32.3. -/
def fineTransferFromGeneralFundGate
    (finesUnderHighwayCodeSectionFiveHundredNinePointTwo governmentDeterminedPart ministerRecommended : Prop) : Prop :=
  finesUnderHighwayCodeSectionFiveHundredNinePointTwo ∧
    governmentDeterminedPart ∧ ministerRecommended

/-- M-28, s. 12.39.1. -/
def roadSafetyFundIncludesSelectedCollectedFines
    (highwayCodeSectionThreeHundredFifteenPointFourFine qualifyingDetectionSystemFine : Prop) : Prop :=
  highwayCodeSectionThreeHundredFifteenPointFourFine ∨ qualifyingDetectionSystemFine

/-- M-28, s. 12.39.2. -/
def roadSafetyAdvisoryCommitteeMembershipGate
    (allFromRoadSafetyTable atLeastOnePassengerVehicleDriverRepresentative : Prop) (memberCount : Nat) : Prop :=
  allFromRoadSafetyTable ∧ atLeastOnePassengerVehicleDriverRepresentative ∧ memberCount = 7

/-- M-28, s. 12.39.3. -/
def roadSafetyFundReimbursementDebit
    (administrativePenaltyRegimeReimbursement qualifyingMunicipalAgreementPayment : Prop) : Prop :=
  administrativePenaltyRegimeReimbursement ∨ qualifyingMunicipalAgreementPayment

/-- M-28, s. 12.40. -/
def rollingStockFundIncludesServiceReceipts
    (receiptsFromGoodsOrServicesFinancedByFund : Prop) : Prop :=
  receiptsFromGoodsOrServicesFinancedByFund

/-- M-28, s. 12.41. -/
def rollingStockFundActivityIncludesSelectedOperations
    (rollingStockLease repairOrMaintenance fuelSupply : Prop) : Prop :=
  rollingStockLease ∨ repairOrMaintenance ∨ fuelSupply

/-- M-28, s. 12.42. -/
def rollingStockFundSurplusTransferGate (governmentSetDate governmentSetExtent : Prop) : Prop :=
  governmentSetDate ∧ governmentSetExtent

/-- M-28, s. 12.42.1. -/
def airFundIncludesSelectedReceipts
    (financedGoodsOrServicesReceipts qualifyingTransportEquipmentOrInfrastructureDamageReceipts : Prop) : Prop :=
  financedGoodsOrServicesReceipts ∨ qualifyingTransportEquipmentOrInfrastructureDamageReceipts

/-- M-28, s. 12.42.2. -/
def airFundSurplusTransferGate (governmentSetDate governmentSetExtent : Prop) : Prop :=
  governmentSetDate ∧ governmentSetExtent

end QuebecLaw.TransportMinistry.Provisions051To099
