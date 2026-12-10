namespace QuebecLaw.MunicipalCode.Provisions676To720

/-- C-27.1 art. 569. Authority to agree within municipal jurisdiction. -/
def intermunicipalAgreementSubjectAllowed
    (localMunicipality otherMunicipality allOrPartOfFieldWithinJurisdiction : Prop) : Prop :=
  localMunicipality ∧ otherMunicipality ∧ allOrPartOfFieldWithinJurisdiction

/-- C-27.1 art. 569.0.1. Response deadline and distinct predicates for preparatory steps, automatic binding and council participation. -/
def countyDelegationResponseTimely
    (daysSinceReceipt : Nat) (resolutionExpressingInterestTransmitted : Prop) : Prop :=
  resolutionExpressingInterestTransmitted ∧ daysSinceReceipt ≤ 60

/-- C-27.1 art. 570. Approval and supporting resolutions for establishment agreements and their amendments.. -/
def managementBoardAgreementApproval
    (ministerApproved authorizationResolutionsAccompaniedSubmission : Prop) : Prop :=
  ministerApproved ∧ authorizationResolutionsAccompaniedSubmission

/-- C-27.1 art. 572. Required contents, including conditional renewal and water provisions. -/
def intermunicipalAgreementContents
    (detailedObject operationMode financialContributionAllocation termSpecified renewable
      renewalTerms waterOrWastewater mitigationForOveruse breakupAllocation : Prop) : Prop :=
  detailedObject ∧ operationMode ∧ financialContributionAllocation ∧ termSpecified ∧ (renewable →
    renewalTerms) ∧ (waterOrWastewater → mitigationForOveruse) ∧ breakupAllocation

/-- C-27.1 art. 573. Both required contribution categories. -/
def intermunicipalContributionContents
    (includesIntermunicipalCapitalExpenditure includesOperatingCostRelatedToObject : Prop) : Prop :=
  includesIntermunicipalCapitalExpenditure ∧ includesOperatingCostRelatedToObject

/-- C-27.1 art. 574. Capital allocation under agreement or special capacity rule. -/
def capitalExpenditureApportionmentComplies
    (waterOrWastewater : Bool) (followsAgreement eachCapacityFixedWithPotentialUse
      paidInProportionToCapacity : Prop) : Prop :=
  if waterOrWastewater then eachCapacityFixedWithPotentialUse ∧ paidInProportionToCapacity else
    followsAgreement

/-- C-27.1 art. 575. Actual consumption, capacity, and alternate-method branches. -/
def operatingCostApportionmentComplies
    (actualConsumptionCriterionApplicable capacityRuleApplies : Bool) (basedOnActualConsumption
      withinMaximumCapacity alternateAgreementMethodProvided : Prop) : Prop :=
  if actualConsumptionCriterionApplicable then basedOnActualConsumption ∧ (if capacityRuleApplies
    then withinMaximumCapacity else True) else alternateAgreementMethodProvided

/-- C-27.1 art. 576. Three authorized operating modes. -/
def operationModeAllowed
    (serviceByParty eligibleJurisdictionDelegation intermunicipalManagement : Prop) : Prop :=
  serviceByParty ∨ eligibleJurisdictionDelegation ∨ intermunicipalManagement

/-- C-27.1 art. 577. Committee power applies to service supply or delegation. -/
def implementationCommitteeMayBeProvided (serviceSupply jurisdictionDelegation : Prop) : Prop :=
  serviceSupply ∨ jurisdictionDelegation

/-- C-27.1 art. 578. Limited exception for county implementation by-laws. -/
def countyMayMakeImplementationBylaw
    (countyReceivedDelegation localCouldMakeBylaw necessaryForAgreementPropertyServiceOrWork : Prop)
      : Prop :=
  countyReceivedDelegation ∧ localCouldMakeBylaw ∧ necessaryForAgreementPropertyServiceOrWork

/-- C-27.1 art. 579. Additional board agreement contents beyond article 572. -/
def managementBoardAgreementAdditionalContents
    (intendedName headOfficePlaceInQuebec votesForEachDirector : Prop) : Prop :=
  intendedName ∧ headOfficePlaceInQuebec ∧ votesForEachDirector

/-- C-27.1 art. 580. Establishment order contents and distinct Gazette commencement predicate. -/
def managementBoardOrderContents
    (agreementObject provisionsMinisterConsideredNecessary firstDirectorsMeetingDateAndPlace : Prop)
      : Prop :=
  agreementObject ∧ provisionsMinisterConsideredNecessary ∧ firstDirectorsMeetingDateAndPlace

/-- C-27.1 art. 581. Legal personality and composition.. -/
def managementBoardConstitution (isLegalPerson composedOfBoardOfDirectorsMembers : Prop) : Prop :=
  isLegalPerson ∧ composedOfBoardOfDirectorsMembers

/-- C-27.1 art. 582. Management board function concerns agreement object.. -/
def managementBoardFunctionInScope (activityCarriesOutAgreementObject : Prop) : Prop :=
  activityCarriesOutAgreementObject

/-- C-27.1 art. 583. Permitted uses of revenue. -/
def managementBoardRevenueUseComplies (usedForObligationsOrAgreementObject : Prop) : Prop :=
  usedForObligationsOrAgreementObject

/-- C-27.1 art. 583.1. Repayment by-law requirements and useful-life cap. -/
def subsetCapitalExpenseReimbursementBylaw
    (repaymentTerm usefulLife : Nat) (generalFundCapitalExpenseBenefitsOnlySomeMunicipalities
      boardDecidedReimbursement amountSpecified expenseDescribed termSpecified
      sharesChargedToBenefitingMunicipalities : Prop) : Prop :=
  generalFundCapitalExpenseBenefitsOnlySomeMunicipalities ∧ boardDecidedReimbursement ∧
    amountSpecified ∧ expenseDescribed ∧ termSpecified ∧ repaymentTerm ≤ usefulLife ∧
    sharesChargedToBenefitingMunicipalities

/-- C-27.1 art. 583.2. Allocation, principal repayment and equivalent interest. -/
def capitalExpenseAliquotShareComplies
    (followsAgreementCapitalAllocation repaysAmountsUsed
      includesIdenticalTermMarketInterestCompensation : Prop) : Prop :=
  followsAgreementCapitalAllocation ∧ repaysAmountsUsed ∧ includesIdenticalTermMarketInterestCompensation

/-- C-27.1 art. 569. Sharing a required officer satisfies each party's obligation. -/
def sharedRequiredOfficerObligationSatisfied
    (partyToOfficerSharingAgreement officerRequiredByLaw : Prop) : Prop :=
  partyToOfficerSharingAgreement ∧ officerRequiredByLaw

/-- C-27.1 art. 569.0.1. Steps preceding the agreement. -/
def countyDelegationPreparationComplies
    (draftTabledAtCountyCouncil copiesToEveryLocal clerkTreasurerSentNoticeWithResolutionDeadline :
      Prop) : Prop :=
  draftTabledAtCountyCouncil ∧ copiesToEveryLocal ∧
    clerkTreasurerSentNoticeWithResolutionDeadline

/-- C-27.1 art. 569.0.1. Both timely interest and full local funding are required. -/
def countyBoundWithoutFurtherFormality
    (agreementByLocalsThatExpressedInterestAsRequired localsAssumeAllImplementationCosts :
      Prop) : Prop :=
  agreementByLocalsThatExpressedInterestAsRequired ∧ localsAssumeAllImplementationCosts

/-- C-27.1 art. 569.0.1. Only delegating local municipalities' representatives participate. -/
def mayParticipateInCountyDelegatedFunctionVote (representsDelegatingLocal : Prop) : Prop :=
  representsDelegatingLocal

/-- C-27.1 art. 576. Ordinary intermunicipal delegation excludes these powers. -/
def delegatedJurisdictionScope (jurisdictionDelegated includesBylawPower includesTaxPower :
    Prop) : Prop :=
  jurisdictionDelegated ∧ ¬ includesBylawPower ∧ ¬ includesTaxPower

/-- C-27.1 art. 577. Each municipality's council exclusively authorizes expenditure. -/
def implementationExpenditureAuthorized (authorizedByCouncilOfMunicipality : Prop) : Prop :=
  authorizedByCouncilOfMunicipality

/-- C-27.1 art. 580. Publication of notice activates the order or its amendment. -/
def managementBoardOrderComesIntoForce (noticePublishedInGazette : Prop) : Prop :=
  noticePublishedInGazette

end QuebecLaw.MunicipalCode.Provisions676To720
