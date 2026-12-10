namespace QuebecLaw.MunicipalPowers.Provisions106To140

/-- C-47.1, s. 79: Owner consent required to apply a parking by-law to private parking areas. -/
def MunicipalPrivateParkingAreaInclusionPermitted (parkingBylaw privateParkingArea ownerConsents : Prop) : Prop :=
  parkingBylaw ∧ (privateParkingArea → ownerConsents)

/-- C-47.1, s. 80: Authority to regulate towing or impounding for listed parking violations. -/
def MunicipalTowingBylawAvailable (violationUnderThisActOrHighwaySafetyCode : Prop) : Prop :=
  violationUnderThisActOrHighwaySafetyCode

/-- C-47.1, s. 81: Authorized parking enforcer may move and store vehicle at owner expense in listed cases. -/
def MunicipalParkingEnforcerMayMoveAndStoreVehicle (authorizedToEnforceParkingBylaws maintenancePurpose otherBylawCase : Prop) : Prop :=
  authorizedToEnforceParkingBylaws ∧ (maintenancePurpose ∨ otherBylawCase)

/-- C-47.1, s. 82: Authority to regulate access to municipal port or airport facilities. -/
def MunicipalPortAirportAccessRuleAvailable (municipalityOwnPortOrAirportFacility : Prop) : Prop :=
  municipalityOwnPortOrAirportFacility

/-- C-47.1, s. 83: Outside-territory establishment, acquisition and operation after notice to competent municipality. -/
def OutsideMunicipalPortAirportOperationAvailable (portOrAirportOutsideTerritory municipalityWithJurisdictionNotified : Prop) : Prop :=
  portOrAirportOutsideTerritory ∧ municipalityWithJurisdictionNotified

/-- C-47.1, s. 84: Municipal Works Act exemption for financed work under covered operating contract. -/
def PortAirportOperationWorkExemptFromMunicipalWorksAct (operationEntrustedUnderContract operatorMustFinanceContractWork : Prop) : Prop :=
  operationEntrustedUnderContract ∧ operatorMustFinanceContractWork

/-- C-47.1, s. 84.1: Municipal leasing of an immovable it possesses for housing. -/
def MunicipalHousingPropertyLeaseAvailable (municipalityPossessesImmovable housingPurpose : Prop) : Prop :=
  municipalityPossessesImmovable ∧ housingPurpose

/-- C-47.1, s. 84.2: Eligible purposes for local housing assistance, including tax credits. -/
def MunicipalHousingAssistancePurposeEligible (transitionalLodgingNeed coveredHousingSupply properOperationOfHousingBody : Prop) : Prop :=
  transitionalLodgingNeed ∨ coveredHousingSupply ∨ properOperationOfHousingBody

/-- C-47.1, s. 84.3: Threshold conditions of property and caregiver or other listed occupant relationship. -/
def MunicipalAccessoryDwellingAssistanceEligibility (singleFamilyOwner accessoryDwelling qualifyingOccupantRelationship : Prop) : Prop :=
  singleFamilyOwner ∧ accessoryDwelling ∧ qualifyingOccupantRelationship

/-- C-47.1, s. 84.4: Tourism exclusion and five-year or twenty-year duration caps. -/
def MunicipalRentalHousingAssistanceDurationComplies (tourismDwelling assistanceIsLoan : Prop) (durationYears : Nat) : Prop :=
  ¬ tourismDwelling ∧ durationYears ≤ 20 ∧ (¬ assistanceIsLoan → durationYears ≤ 5)

/-- C-47.1, s. 84.5: Loan program requires by-law and satisfaction of prescribed conditions. -/
def MunicipalHomeOwnershipLoanProgramAvailable (bylaw governmentRegulationConditionsMet programGrantsLoansToFacilitateOwnership : Prop) : Prop :=
  bylaw ∧ governmentRegulationConditionsMet ∧ programGrantsLoansToFacilitateOwnership

/-- C-47.1, s. 84.6: Geographic and demographic criteria, with low variation representing strictly below 0.5 percent. -/
def MunicipalNewResidentProgramDemographicsSatisfied (outsideCensusMetropolitanArea lowVariationForThreeYears atLeastThirtyPercentAge65Plus : Prop) (population : Nat) : Prop :=
  outsideCensusMetropolitanArea ∧ population < 5000 ∧ (lowVariationForThreeYears ∨ atLeastThirtyPercentAge65Plus)

/-- C-47.1, s. 85: General by-law authority for listed public purposes. -/
def MunicipalGeneralWelfareBylawAvailable (directedToStatutoryPeaceOrderGovernmentOrWelfarePurpose : Prop) : Prop :=
  directedToStatutoryPeaceOrderGovernmentOrWelfarePurpose

/-- C-47.1, s. 86: Local by-law power for vehicle and trailer use for housing or commerce. -/
def MunicipalHousingOrBusinessVehicleBylawAvailable (vehicleOrTrailer usedForHousingOrCommerce : Prop) : Prop :=
  vehicleOrTrailer ∧ usedForHousingOrCommerce

/-- C-47.1, s. 87: Listed municipal by-law subjects for burial, disinterment and cemeteries. -/
def MunicipalBurialOrCemeteryBylawAvailable (regulatesBurialOrDisinterment regulatesCemeteryEstablishment : Prop) : Prop :=
  regulatesBurialOrDisinterment ∨ regulatesCemeteryEstablishment

/-- C-47.1, s. 88: Municipality may administer a cemetery by agreement. -/
def MunicipalCemeteryAdministrationAvailable (agreementWithCemeteryAdministrator : Prop) : Prop :=
  agreementWithCemeteryAdministrator

/-- C-47.1, s. 89: Municipal authority to remove bodies unlawfully interred. -/
def MunicipalUnlawfulIntermentRemovalAvailable (burialViolatedLaw : Prop) : Prop :=
  burialViolatedLaw

/-- C-47.1, s. 90: General assistance for the specified non-housing municipal matters. -/
def MunicipalGeneralAssistanceAvailable (considersAssistanceAppropriate matterWithinNonHousingSection4OrSections85Through89 : Prop) : Prop :=
  considersAssistanceAppropriate ∧ matterWithinNonHousingSection4OrSections85Through89

/-- C-47.1, s. 91: Municipal power to assist disadvantaged or needy natural persons. -/
def MunicipalAssistanceToPersonInNeedAvailable (naturalPerson disadvantagedOrInNeed : Prop) : Prop :=
  naturalPerson ∧ disadvantagedOrInNeed

/-- C-47.1, s. 91.0.1: Assistance to eligible social nonprofit, including tax credits. -/
def MunicipalSocialNonprofitAssistanceAvailable (socialNonprofit offersAssistanceOrServicesToNaturalPersons : Prop) : Prop :=
  socialNonprofit ∧ offersAssistanceOrServicesToNaturalPersons

/-- C-47.1, s. 91.1: Assistance for solidarity cooperative whose articles include the required restrictions. -/
def MunicipalSolidarityCooperativeAssistanceAvailable (solidarityCooperative articlesContainRequiredRebateAndInterestRestrictions : Prop) : Prop :=
  solidarityCooperative ∧ articlesContainRequiredRebateAndInterestRestrictions

/-- C-47.1, s. 91.2: Protective work assistance capped at actual cost. -/
def MunicipalProtectiveWorkAssistanceCapSatisfied (workQualifiesUnderSection : Prop) (assistanceValue actualCost : Nat) : Prop :=
  workQualifiesUnderSection ∧ assistanceValue ≤ actualCost

/-- C-47.1, s. 92: Three eligible recipient classes for artist assistance program. -/
def MunicipalArtistProgramRecipientEligible (qualifyingArtist legalPersonControlledByQualifyingArtist nonCorporateGroupOfQualifyingArtists : Prop) : Prop :=
  qualifyingArtist ∨ legalPersonControlledByQualifyingArtist ∨ nonCorporateGroupOfQualifyingArtists

/-- C-47.1, s. 92.1: Tax-credit program by by-law and section 92.2 eligibility. -/
def MunicipalEnterpriseTaxCreditProgramAvailable (establishedByBylaw personAndPropertyQualifyUnder92Point2 : Prop) : Prop :=
  establishedByBylaw ∧ personAndPropertyQualifyUnder92Point2

/-- C-47.1, s. 92.2: Positive eligibility linked to operator, occupancy and prescribed assessment headings. -/
def MunicipalEnterpriseTaxCreditPositiveEligibility (privateProfitEnterpriseOrCooperative ownsOrOccupiesImmovable unitUnderPrescribedRollHeading : Prop) : Prop :=
  privateProfitEnterpriseOrCooperative ∧ ownsOrOccupiesImmovable ∧ unitUnderPrescribedRollHeading

/-- C-47.1, s. 92.3: Ordinary tax credit bounded by increase caused by a listed event. -/
def MunicipalEnterpriseOrdinaryTaxCreditAmountComplies (increaseFromListedEvent : Prop) (credit postEventCharges counterfactualCharges : Nat) : Prop :=
  increaseFromListedEvent ∧ credit ≤ postEventCharges - counterfactualCharges

/-- C-47.1, s. 92.4: Listed statutory restrictions do not apply to assistance under section 92.1. -/
def MunicipalEnterpriseAssistanceStatutoryExceptionsApply (assistanceGrantedUnder92Point1 : Prop) : Prop :=
  assistanceGrantedUnder92Point1

/-- C-47.1, s. 92.5: Municipal reimbursement claim available when eligibility condition ceases to hold. -/
def MunicipalEnterpriseAssistanceReimbursementClaimAvailable (grantedUnder92Point1 eligibilityConditionNoLongerMet : Prop) : Prop :=
  grantedUnder92Point1 ∧ eligibilityConditionNoLongerMet

/-- C-47.1, s. 92.6: Program included in local plan or takes existing regional measure into account where local plan absent. -/
def MunicipalEnterpriseProgramPlanningConditionSatisfied (localPlanExists programIncludedInLocalPlan regionalMeasureExists programTakesAccountOfRegionalMeasure : Prop) : Prop :=
  (localPlanExists → programIncludedInLocalPlan) ∧ (¬ localPlanExists → regionalMeasureExists → programTakesAccountOfRegionalMeasure)

/-- C-47.1, s. 93: Local creation of a body for the designated purposes. -/
def MunicipalPromotionOrProtectionBodyAvailable (economicOrTourismPromotion culturalOrRecreationActivities environmentalProtection : Prop) : Prop :=
  economicOrTourismPromotion ∨ culturalOrRecreationActivities ∨ environmentalProtection

/-- C-47.1, s. 94: Municipal delegation to qualifying nonprofits for promotion or environmental protection. -/
def MunicipalNonprofitDelegationUnderSection94Available (nonprofitPartnershipOrLegalPerson purposesUnder93Paragraph1Subparagraph1Or3 : Prop) : Prop :=
  nonprofitPartnershipOrLegalPerson ∧ purposesUnder93Paragraph1Subparagraph1Or3

/-- C-47.1, s. 95: Forty-eight-hour prior notice before municipal entry or movement, except emergency. -/
def MunicipalEntryNoticeRequirementSatisfied (emergency noticeToOwnerOrPersonInCharge : Prop) (priorNoticeHours : Nat) : Prop :=
  emergency ∨ (noticeToOwnerOrPersonInCharge ∧ 48 ≤ priorNoticeHours)

/-- C-47.1, s. 95.1: Regional authorization gate before covered municipal dam construction or work. -/
def MunicipalDamRegionalApprovalRequired (withinRegionalCountyMunicipality coveredConstructionOrWork : Prop) : Prop :=
  withinRegionalCountyMunicipality ∧ coveredConstructionOrWork

end QuebecLaw.MunicipalPowers.Provisions106To140
