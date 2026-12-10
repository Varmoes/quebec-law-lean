namespace QuebecLaw.MunicipalAgglomerations.Provisions221To275

/-- E-20.001, s. 118.74: Partial Lean model. Inserts section 47.7 into the identified order after section 47.6. -/
def AgglomerationHistoricalOrderSection47Point7InsertionApplies (orderWithinChapter : Prop) : Prop :=
  orderWithinChapter

/-- E-20.001, s. 118.74 [embedded s. 47.7]: Embedded partial Lean model. Delegated arrears and property conditions for use of tax-sale procedure. -/
def AgglomerationOrderDelegatedArrearsTaxSaleAvailable (delegatedCollectionByAgreement arrearsFromBeforeSpecifiedFiscalYear immovableInRelatedMunicipality : Prop) : Prop :=
  delegatedCollectionByAgreement ∧ arrearsFromBeforeSpecifiedFiscalYear ∧ immovableInRelatedMunicipality

/-- E-20.001, s. 118.75: Partial Lean model. By-law to vary debt-financing rules requires prior consent. -/
def AgglomerationDebtFinancingOverrideConsentGate (financeRulesDifferFromSection135Order bylaw priorConsentOfReconstitutedMunicipalities : Prop) : Prop :=
  financeRulesDifferFromSection135Order ∧ bylaw ∧ priorConsentOfReconstitutedMunicipalities

/-- E-20.001, s. 118.76: Partial Lean model. Chapter modifies Act for named agglomerations. -/
def AgglomerationChapterRegionalModificationApplies (agglomerationAmongListedPlaces : Prop) : Prop :=
  agglomerationAmongListedPlaces

/-- E-20.001, s. 118.77: Partial Lean model. Excludes tourist information booths from modified section 19 branch. -/
def AgglomerationRegionalTouristBoothExceptionApplies (coveredRegionalAgglomeration touristInformationBoothService : Prop) : Prop :=
  coveredRegionalAgglomeration ∧ touristInformationBoothService

/-- E-20.001, s. 118.78: Partial Lean model. Regional chapter substitutes section 22 text. -/
def AgglomerationRegionalRoadSystemReplacementApplies (coveredRegionalAgglomeration : Prop) : Prop :=
  coveredRegionalAgglomeration

/-- E-20.001, s. 118.78 [embedded s. 22]: Embedded partial Lean model. Designation by objection-subject by-law through specified forms. -/
def AgglomerationArterialRoadDesignationBylawGate (bylaw subjectToSection115Objection identifiesRoadsByNamesNumbersOrIllustration : Prop) : Prop :=
  bylaw ∧ subjectToSection115Objection ∧ identifiesRoadsByNamesNumbersOrIllustration

/-- E-20.001, s. 118.79: Partial Lean model. Aliquot share funding ordinarily applies for expenses incurred exercising agglomeration power. -/
def AgglomerationCentralPowerExpenseShareFinancingApplies (centralExpenseFromExercisingAgglomerationPower : Prop) : Prop :=
  centralExpenseFromExercisingAgglomerationPower

/-- E-20.001, s. 118.80: Partial Lean model. Ordinary proportional apportionment by fiscal potential. -/
def AgglomerationFiscalPotentialApportionmentOrdinaryRuleApplies (agglomerationExpenditure alternativeBylawApplies : Prop) : Prop :=
  agglomerationExpenditure ∧ ¬ alternativeBylawApplies

/-- E-20.001, s. 118.81: Partial Lean model. Council may prescribe share mechanics by objection-subject by-law. -/
def AgglomerationShareDeterminationBylawGate (prescribesShareManner subjectToSection115Objection : Prop) : Prop :=
  prescribesShareManner ∧ subjectToSection115Objection

/-- E-20.001, s. 118.82: Partial Lean model. Treats qualifying share as a direct amount payable to transit body for C-19 section 488. -/
def AgglomerationStmShareSection488DeemingApplies (qualifyingStmFinancingShareOfRelatedMunicipality : Prop) : Prop :=
  qualifyingStmFinancingShareOfRelatedMunicipality

/-- E-20.001, s. 118.82.1: Partial Lean model. Pay despite pending contestation. -/
def AgglomerationContestationDoesNotSuspendSharePayment (centralMunicipalityClaimedAmount reconstitutedMunicipalityContests : Prop) : Prop :=
  centralMunicipalityClaimedAmount ∧ reconstitutedMunicipalityContests

/-- E-20.001, s. 118.82.3: Partial Lean model. Central municipality must maintain service point for each listed territory. -/
def AgglomerationServicePointMustBeMaintained (territoryIsOneOfEnumeratedServiceAreas : Prop) : Prop :=
  territoryIsOneOfEnumeratedServiceAreas

/-- E-20.001, s. 118.83: Partial Lean model. Scope of Montréal-specific modifications and exclusions. -/
def MontrealAgglomerationSpecialChapterApplies (isMontrealAgglomeration : Prop) : Prop :=
  isMontrealAgglomeration

/-- E-20.001, s. 118.83.1: Partial Lean model. Adds road service, towing and impounding to Montréal-related matters. -/
def MontrealAgglomerationSection19RoadServicesIncluded (roadServiceOrVehicleTowingAndImpounding : Prop) : Prop :=
  roadServiceOrVehicleTowingAndImpounding

/-- E-20.001, s. 118.84: Partial Lean model. Ministerial approval replaces section 115 objection criterion. -/
def MontrealArterialRoadBylawApprovalGate (isAffectedSection22Bylaw ministerApproved : Prop) : Prop :=
  isAffectedSection22Bylaw ∧ ministerApproved

/-- E-20.001, s. 118.85: Partial Lean model. Montréal replacement of sections 23–24.1 with section 23. -/
def MontrealArterialRoadExclusiveJurisdictionReplacementApplies (isMontrealAgglomeration : Prop) : Prop :=
  isMontrealAgglomeration

/-- E-20.001, s. 118.85 [embedded s. 23]: Embedded partial Lean model. Minimum management standards within exclusive central jurisdiction. -/
def MontrealCentralArterialSystemManagementStandardsAuthority (identifiedArterialThoroughfare minimumSystemManagementStandard : Prop) : Prop :=
  identifiedArterialThoroughfare ∧ minimumSystemManagementStandard

/-- E-20.001, s. 118.85.1: Partial Lean model. Inserts Division III.1 and section 24.2 for Montréal. -/
def MontrealRoadServicesDivisionInsertionApplies (isMontrealAgglomeration : Prop) : Prop :=
  isMontrealAgglomeration

/-- E-20.001, s. 118.85.1 [embedded s. 24.2]: Embedded partial Lean model. Central road service, towing and impounding powers grounded in cited authority and accessory powers. -/
def MontrealRoadServicesCentralMunicipalPowerScope (withinCitedCharterOrMunicipalPowersActAuthority inherentOrAccessoryToAgglomerationPower : Prop) : Prop :=
  withinCitedCharterOrMunicipalPowersActAuthority ∨ inherentOrAccessoryToAgglomerationPower

/-- E-20.001, s. 118.85.2: Partial Lean model. Inserts section 28.2 following section 28.1 for Montréal. -/
def MontrealDisasterRiskSectionInsertionApplies (isMontrealAgglomeration : Prop) : Prop :=
  isMontrealAgglomeration

/-- E-20.001, s. 118.85.2 [embedded s. 28.2]: Embedded partial Lean model. Exclusive central jurisdiction leaves regional cooperation duty intact. -/
def MontrealDisasterRiskCooperationDutyPreserved (isOtherRelatedMunicipality regionalDisasterRiskManagementProcess : Prop) : Prop :=
  isOtherRelatedMunicipality ∧ regionalDisasterRiskManagementProcess

/-- E-20.001, s. 118.86: Partial Lean model. Applies Montréal-specific deletion of tax wording. -/
def MontrealSection35TaxWordingModificationApplies (isMontrealAgglomeration appliesSection35Paragraph2 : Prop) : Prop :=
  isMontrealAgglomeration ∧ appliesSection35Paragraph2

/-- E-20.001, s. 118.87: Partial Lean model. Replaces section 37 for Montréal. -/
def MontrealBusinessAssistanceJurisdictionReplacementApplies (isMontrealAgglomeration : Prop) : Prop :=
  isMontrealAgglomeration

/-- E-20.001, s. 118.87 [embedded s. 37]: Embedded partial Lean model. Central standards by objection-subject by-law bind related municipalities establishing credits. -/
def MontrealBusinessTaxCreditProgramStandardsBylawGate (centralMunicipalityPrescribesProgramRules subjectToSection115Objection : Prop) : Prop :=
  centralMunicipalityPrescribesProgramRules ∧ subjectToSection115Objection

/-- E-20.001, s. 118.88: Partial Lean model. Ministerial approval replaces right of objection for affected section 39 by-law. -/
def MontrealSection39BylawApprovalGate (affectedSection39Bylaw ministerApproved : Prop) : Prop :=
  affectedSection39Bylaw ∧ ministerApproved

/-- E-20.001, s. 118.89: Partial Lean model. Deletes levy taxes wording in Montréal application. -/
def MontrealSection46TaxLevyDeletionApplies (isMontrealAgglomeration appliesSection46Paragraph2 : Prop) : Prop :=
  isMontrealAgglomeration ∧ appliesSection46Paragraph2

/-- E-20.001, s. 118.90: Partial Lean model. French text changes “tout” to “le” in Montréal application. -/
def MontrealSection70FrenchTextModificationApplies (isMontrealAgglomeration appliesFrenchSection70 : Prop) : Prop :=
  isMontrealAgglomeration ∧ appliesFrenchSection70

/-- E-20.001, s. 118.91: Partial Lean model. Strikes second paragraph for Montréal. -/
def MontrealSection76SecondParagraphOmittedInApplication (isMontrealAgglomeration appliesSection76 : Prop) : Prop :=
  isMontrealAgglomeration ∧ appliesSection76

/-- E-20.001, s. 118.92: Partial Lean model. Specified ordinary financing sections disapplied for Montréal. -/
def MontrealListedOrdinaryFinancingSectionsExcluded (provisionNumber : Nat) : Prop :=
  (85 ≤ provisionNumber ∧ provisionNumber ≤ 89) ∨ (91 ≤ provisionNumber ∧ provisionNumber ≤ 108)

/-- E-20.001, s. 118.93: Partial Lean model. Uses ordered financing wording in Montréal application. -/
def MontrealSection110OrderedFinancingWordingApplies (isMontrealAgglomeration appliesSection110Paragraph1 : Prop) : Prop :=
  isMontrealAgglomeration ∧ appliesSection110Paragraph1

/-- E-20.001, s. 118.94: Partial Lean model. Section 114 disapplied for Montréal. -/
def MontrealSection114Excluded (isMontrealAgglomeration : Prop) : Prop :=
  isMontrealAgglomeration

/-- E-20.001, s. 118.95: Partial Lean model. Send authenticated copy to Commission promptly after qualifying adoption. -/
def MontrealSection115AuthenticatedCopyDutyTriggered (adoptedBylawOrResolutionListedInModifiedProvision : Prop) : Prop :=
  adoptedBylawOrResolutionListedInModifiedProvision

/-- E-20.001, s. 118.96: Partial Lean model. Offset toward next year is one avenue for managing refusal effects. -/
def MontrealAliquotOverpaymentFollowingYearOffsetRecognized (qualifyingOverpaidShare reduceFollowingFiscalYearShare : Prop) : Prop :=
  qualifyingOverpaidShare ∧ reduceFollowingFiscalYearShare

/-- E-20.001, s. 118.97: Partial Lean model. Deletes tax wording in applicable paragraph for Montréal. -/
def MontrealSection118Point1TaxWordingDeletionApplies (isMontrealAgglomeration appliesSection118Point1Paragraph3 : Prop) : Prop :=
  isMontrealAgglomeration ∧ appliesSection118Point1Paragraph3

/-- E-20.001, s. 119: Partial Lean model. Orders may create municipal rule or derogation for transition. -/
def AgglomerationOrderTransitionRulesAvailable (orderUnderTitle transitionalRuleOrDerogation : Prop) : Prop :=
  orderUnderTitle ∧ transitionalRuleOrDerogation

/-- E-20.001, s. 120: Partial Lean model. Gazette publication or stated later date controls commencement. -/
def agglomerationOrderCommencementDate (gazettePublicationDate : Nat) (statedLaterDate : Option Nat) : Nat :=
  statedLaterDate.getD gazettePublicationDate

/-- E-20.001, s. 121: Partial Lean model. Post-anniversary amendment bar with correction exception. -/
def AgglomerationOrderLateAmendmentBarApplies (amendmentAfterFirstPollingAnniversary correctsClericalErrorOrObviousOmission : Prop) : Prop :=
  amendmentAfterFirstPollingAnniversary ∧ ¬ correctsClericalErrorOrObviousOmission

/-- E-20.001, s. 122: Partial Lean model. Government clarification order within Act's objects. -/
def AgglomerationClarifyingGovernmentOrderPowerAvailable (consistentWithObjects clarifiesScope : Prop) : Prop :=
  consistentWithObjects ∧ clarifiesScope

/-- E-20.001, s. 123: Partial Lean model. Government may reconstitute covered sector following deemed affirmative referendum. -/
def AgglomerationMunicipalityReconstitutionOrderAvailable (coveredSector deemedAffirmativeReferendum : Prop) : Prop :=
  coveredSector ∧ deemedAffirmativeReferendum

/-- E-20.001, s. 124: Partial Lean model. Municipal name and required territory description among contents. -/
def AgglomerationReconstitutionOrderCoreDescriptionSatisfied (containsMunicipalName containsRequiredTerritoryDescription : Prop) : Prop :=
  containsMunicipalName ∧ containsRequiredTerritoryDescription

/-- E-20.001, s. 126: Partial Lean model. O-9 section 108 paragraph 3 applies with modifications. -/
def AgglomerationReconstitutionIncorporatedRuleApplies (qualifyingReconstitutionOrder : Prop) : Prop :=
  qualifyingReconstitutionOrder

/-- E-20.001, s. 127: Partial Lean model. Reconstitution order may prescribe succession rules. -/
def AgglomerationReconstitutionSuccessionRuleAvailable (reconstitutionOrder concernsSuccessionOfRightsAndObligations : Prop) : Prop :=
  reconstitutionOrder ∧ concernsSuccessionOfRightsAndObligations

/-- E-20.001, s. 128: Partial Lean model. Order may replace listed pay equity and territorial deadlines. -/
def AgglomerationReconstitutionPayEquityDeadlineReplacementAvailable (reconstitutionOrder replacesCoveredDeadline : Prop) : Prop :=
  reconstitutionOrder ∧ replacesCoveredDeadline

/-- E-20.001, s. 129: Partial Lean model. Government may amend central charter by order. -/
def AgglomerationCentralCharterAmendingOrderAvailable (governmentActsByOrder amendsCentralMunicipalityCharter : Prop) : Prop :=
  governmentActsByOrder ∧ amendsCentralMunicipalityCharter

/-- E-20.001, s. 130: Partial Lean model. Amending order describes revised central territory. -/
def AgglomerationCentralOrderTerritoryDescriptionSatisfied (describesCentralMunicipalityTerritory excludesReconstitutedTerritories : Prop) : Prop :=
  describesCentralMunicipalityTerritory ∧ excludesReconstitutedTerritories

/-- E-20.001, s. 131: Partial Lean model. Name change power for identified municipality. -/
def AgglomerationNameChangeForSainteMargueriteEsterelAvailable (amendingOrder centralMunicipalityIsSainteMargueriteEsterel : Prop) : Prop :=
  amendingOrder ∧ centralMunicipalityIsSainteMargueriteEsterel

/-- E-20.001, s. 132: Partial Lean model. Remove exclusively territorial charter provision in amending order. -/
def AgglomerationCentralCharterTerritoryProvisionMustBeRemoved (specificallyAndExclusivelyConcernsReconstitutedTerritory : Prop) : Prop :=
  specificallyAndExclusivelyConcernsReconstitutedTerritory

/-- E-20.001, s. 133: Partial Lean model. Permits replacement of specified central deadline. -/
def AgglomerationCentralCharterPayEquityDeadlineReplacementAvailable (amendingOrder replacesCoveredDeadlineForCentralMunicipality : Prop) : Prop :=
  amendingOrder ∧ replacesCoveredDeadlineForCentralMunicipality

/-- E-20.001, s. 134: Partial Lean model. Order may formalize implicit charter amendment. -/
def AgglomerationOrderCanFormalizeImplicitCharterAmendment (amendingOrder implicitCharterAmendmentMadeByAct : Prop) : Prop :=
  amendingOrder ∧ implicitCharterAmendmentMadeByAct

/-- E-20.001, s. 135: Partial Lean model. Government can make an urban agglomeration order. -/
def AgglomerationGovernmentMayMakeAgglomerationOrder (urbanAgglomeration : Prop) : Prop :=
  urbanAgglomeration

/-- E-20.001, s. 136: Partial Lean model. Order must prescribe nature of agglomeration council. -/
def AgglomerationOrderMustSpecifyCouncilNature (isAgglomerationOrder : Prop) : Prop :=
  isAgglomerationOrder

/-- E-20.001, s. 137: Partial Lean model. Order can provide for specified agglomeration function to move from executive committee. -/
def AgglomerationOrderMayReassignSpecifiedExecutiveFunctions (centralMunicipalityHasExecutiveCommittee functionSpecifiedAndAssignedToCommittee includedInAgglomerationPower : Prop) : Prop :=
  centralMunicipalityHasExecutiveCommittee ∧ functionSpecifiedAndAssignedToCommittee ∧ includedInAgglomerationPower

end QuebecLaw.MunicipalAgglomerations.Provisions221To275
