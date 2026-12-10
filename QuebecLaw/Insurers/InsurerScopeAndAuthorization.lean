import QuebecLaw.DepositProtection.DepositScopeAndControl

namespace QuebecLaw.Insurers.InsurerScopeAndAuthorization

/-- Section 1. Oversight and Title III organizational regime, including relevant funds and mutual-company federations. -/
def statutoryScope
    (insuranceBusinessOrAuthorizedInsurerOversight organizationOperationDissolutionOrLiquidationRegime : Prop) : Prop :=
  insuranceBusinessOrAuthorizedInsurerOversight ∨ organizationOperationDissolutionOrLiquidationRegime

/-- Section 2. Insurance risk payment, suretyship and specified annuity debtor activities. -/
def insurerActivity
    (undertakesPaymentOnCoveredRisk actsAsSurety lifeOrFixedTermAnnuityDebtor : Prop) : Prop :=
  undertakesPaymentOnCoveredRisk ∨ actsAsSurety ∨ lifeOrFixedTermAnnuityDebtor

/-- Section 3. Insurer activities, credit and reserved financial activities. -/
def financialInstitutionActivity
    (insurerActivity credit reservedToAuthorizedInstitutionOrBank : Prop) : Prop :=
  insurerActivity ∨ credit ∨ reservedToAuthorizedInstitutionOrBank

/-- Section 4. Five institutional routes, including qualifying registrations. -/
def authorizedFinancialInstitution
    (authorizedInsurer authorizedDepositInstitution financialServicesCooperative authorizedTrustCompany qualifiedRegisteredLegalPerson : Prop) : Prop :=
  authorizedInsurer ∨ authorizedDepositInstitution ∨ financialServicesCooperative ∨ authorizedTrustCompany ∨ qualifiedRegisteredLegalPerson

/-- Section 5. Underwriting by being party in the stated role. -/
def insurerUnderwrites
    (insurancePartyAsInsurer suretyshipPartyAsSurety : Prop) : Prop :=
  insurancePartyAsInsurer ∨ suretyshipPartyAsSurety

/-- Section 6. Three operative Québec-insurer classifications. -/
def quebecInsurer
    (titleThreeCompanyOrAssociationOrDeemedCompany quebecSroWithInsuranceFund privateQuebecActAuthorizesInsurerActivities : Prop) : Prop :=
  titleThreeCompanyOrAssociationOrDeemedCompany ∨ quebecSroWithInsuranceFund ∨ privateQuebecActAuthorizesInsurerActivities

/-- Section 7. Constituting contract and common funds enabling mutual damage insurance. -/
def reciprocalUnion
    (partiesJoinUnderConstitutingContract poolsSumsForReciprocalDamageInsurance : Prop) : Prop :=
  partiesJoinUnderConstitutingContract ∧ poolsSumsForReciprocalDamageInsurance

/-- Section 8. Foreign board deeming extends to reciprocal unions; analogous foreign legal persons and voting instruments separately modeled. -/
def foreignOrganDeemedBoard
    (foreignLegalPersonOrReciprocalUnion organHasUsualBoardPowers : Prop) : Prop :=
  foreignLegalPersonOrReciprocalUnion ∧ organHasUsualBoardPowers

/-- Section 9. Corporate strict-majority votes or ability to choose majority directors, plus distinct group control cases, including Promutuel reinsurer. -/
def businessCorporationControl
    (votingRightsBasisPoints : Nat) (canChooseMajorityOfDirectors : Prop) : Prop :=
  QuebecLaw.DepositProtection.DepositScopeAndControl.businessCorporationControl votingRightsBasisPoints canChooseMajorityOfDirectors

/-- Section 10. At least 10% of voting rights or equity as two avenues for significant interest. -/
def significantInterest
    (decisionVotesBasisPoints equityBasisPoints : Nat) : Prop :=
  QuebecLaw.DepositProtection.DepositScopeAndControl.significantInterest decisionVotesBasisPoints equityBasisPoints

/-- Section 11. Concerted ongoing control and analogous significant decision interest. -/
def concertedControlAttributed
    (groupCanHaveController participatesInConcertedOngoingExercise : Prop) : Prop :=
  groupCanHaveController ∧ participatesInConcertedOngoingExercise

/-- Section 12. Deeming for common control, common trustees, mutual companies in same federation and family ties. -/
def concertedExercisePresumed
    (commonControllerParticipantGroup trusteesOfSameTrust memberMutualCompaniesOfSameFederation familyTies : Prop) : Prop :=
  commonControllerParticipantGroup ∨ trusteesOfSameTrust ∨ memberMutualCompaniesOfSameFederation ∨ familyTies

/-- Section 13. Deems controller of controller also downstream controller. -/
def indirectControlAttributed
    (personControlsFirstGroup firstGroupControlsSecond : Prop) : Prop :=
  personControlsFirstGroup ∧ firstGroupControlsSecond

/-- Section 14. Attributes significant interests, acquisition rights and exercisable votes to controller. -/
def controllerInterestOrRightAttributed
    (controlsGroup groupHoldsSignificantInterestOrAcquisitionRightOrVotes : Prop) : Prop :=
  controlsGroup ∧ groupHoldsSignificantInterestOrAcquisitionRightOrVotes

/-- Section 15. Entitlements treated as underlying securities except when held by intermediary in that capacity. -/
def securityEntitlementTreatedAsSecurity
    (securityEntitlement securitiesIntermediaryActingInCapacity : Prop) : Prop :=
  securityEntitlement ∧ ¬ securitiesIntermediaryActingInCapacity

/-- Section 16. Common-control groups and non-natural-person controller are affiliates; aggregate including authorized insurer is financial group. -/
def affiliateGroups
    (commonHolderOfControl : Prop) : Prop :=
  commonHolderOfControl

/-- Section 17. Enumerated economic ties and any prescribed additions. -/
def economicTies
    (familyTies holderAndCorporation partnerAndPartnership samePartnershipPartners legalPersonAndOfficerOrDirector successionOrTrustInterestOrRole prescribedTies : Prop) : Prop :=
  familyTies ∨ holderAndCorporation ∨ partnerAndPartnership ∨ samePartnershipPartners ∨ legalPersonAndOfficerOrDirector ∨ successionOrTrustInterestOrRole ∨ prescribedTies

/-- Section 18. Enumerates spouse, children and parents, including spouse's children and parents. -/
def statutoryFamilyTies
    (spouse ownOrSpousesChild ownOrSpousesParent : Prop) : Prop :=
  spouse ∨ ownOrSpousesChild ∨ ownOrSpousesParent

/-- Section 19. Qualifying paid consideration for shares, and special partnership capital sources. -/
def legalPersonContributedCapitalSource
    (shareCapitalConsideration capitalStockConsideration listedCooperativeOrMutualShareConsideration : Prop) : Prop :=
  shareCapitalConsideration ∨ capitalStockConsideration ∨ listedCooperativeOrMutualShareConsideration

/-- Section 20. AMF supervises and controls insurance business in Québec. -/
def authoritySupervisionRequired
    (insuranceBusinessInQuebec : Prop) : Prop :=
  insuranceBusinessInQuebec

/-- Section 21. Authorization for enterprise insurer activities regardless of other activities, subject to statute. -/
def insurerAuthorizationRequired
    (insurerActivitiesInQuebec constitutesOperationOfEnterprise statuteProvidesException : Prop) : Prop :=
  insurerActivitiesInQuebec ∧ constitutesOperationOfEnterprise ∧ ¬ statuteProvidesException

/-- Section 22. Distinct non-marine governing-law nexus and marine/surety signing, delivery or Québec acceptance nexus. -/
def nonMarineActivitiesInQuebec
    (underwritesOrOffersToUnderwriteContractGovernedByQuebecAct governedOnlyByPartiesConsent : Prop) : Prop :=
  underwritesOrOffersToUnderwriteContractGovernedByQuebecAct ∧ ¬ governedOnlyByPartiesConsent

/-- Section 23. Eligible persons and $5 million capital baseline, except SRO and reciprocal union. -/
def authorizationCapitalEligibility
    (quebecInsurerOrForeignLegalPersonOrReciprocalUnion capacityForInsurerActivities sroOrReciprocalUnion : Prop) (capitalDollars : Nat) : Prop :=
  quebecInsurerOrForeignLegalPersonOrReciprocalUnion ∧ capacityForInsurerActivities ∧ (sroOrReciprocalUnion ∨ 5000000 ≤ capitalDollars)

/-- Section 24. Authorization scoped to specified regulatory activity classes. -/
def activityWithinAuthorization
    (activityInRegulatoryClass authoritySpecifiedThatClass : Prop) : Prop :=
  activityInRegulatoryClass ∧ authoritySpecifiedThatClass

/-- Section 25. Lloyd’s eligible as deemed foreign legal person; designated attorney can sue or defend in own name on members' rights. -/
def lloydsAttorneyStanding
    (attorneyDesignatedUnderEnterprisePublicityAct actingInThatCapacityInOwnName lloydsMemberUnderwroteContract : Prop) : Prop :=
  attorneyDesignatedUnderEnterprisePublicityAct ∧ actingInThatCapacityInOwnName ∧ lloydsMemberUnderwroteContract

/-- Section 27. Four operative exemption routes; qualifying uninsured employee plan defined separately. -/
def ordinaryAuthorizationExemption
    (qualifyingSyndicateSpecialFund onlyQualifyingAdditionalWarranties onlyDamageContractsViaSpecialBroker noQuebecEstablishment noQuebecPublicity employerUninsuredEmployeePlan : Prop) : Prop :=
  qualifyingSyndicateSpecialFund ∨ onlyQualifyingAdditionalWarranties ∨ (onlyDamageContractsViaSpecialBroker ∧ noQuebecEstablishment ∧ noQuebecPublicity) ∨ employerUninsuredEmployeePlan

/-- Section 28. Exempt despite possible voluntary authorization for an applying legal person. -/
def foreignReinsuranceOrSuretyAnnuityExemption
    (constitutedOutsideQuebec onlyQuebecReinsurance notQuebecInsurer onlyQuebecSuretyOrAnnuityDebtor : Prop) : Prop :=
  (constitutedOutsideQuebec ∧ onlyQuebecReinsurance) ∨ (notQuebecInsurer ∧ onlyQuebecSuretyOrAnnuityDebtor)

/-- Section 29. Beyond Chapters I and II, specified SRO and reciprocal union Title II scope depends on cross-referenced chapters. -/
def additionalTitleTwoProvisionsApply
    (sroOrAuthorizedReciprocalUnion appliesUnderTitleTwoChapterThirteenOrTitleThreeChapterSixteen : Prop) : Prop :=
  ¬ sroOrAuthorizedReciprocalUnion ∨ appliesUnderTitleTwoChapterThirteenOrTitleThreeChapterSixteen

/-- Section 30. Authorized activity applicant responsibility, overall statutory demonstration and the eight information groupings. -/
def authorizationApplicationContentsCompliant
    (showsAbilityToComply identityAndOffices activityClassesAndConditions actuaryAndAuditor requiredFinancialStructureAndInterestData requiredHomeRegulatorAttorneyAndGroupDetails prescribedOtherInformation : Prop) : Prop :=
  showsAbilityToComply ∧ identityAndOffices ∧ activityClassesAndConditions ∧ actuaryAndAuditor ∧ requiredFinancialStructureAndInterestData ∧ requiredHomeRegulatorAttorneyAndGroupDetails ∧ prescribedOtherInformation

/-- Section 8. Corporate-style foreign voting can trigger corporation and share deeming. -/
def foreignLegalPersonDeemedCorporation (constitutedOutsideQuebec corporationLikeVoting
    notOneMemberOneVote : Prop) : Prop :=
  constitutedOutsideQuebec ∧ corporationLikeVoting ∧ notOneMemberOneVote

def foreignVotingSecuritiesDeemedShares (deemedCorporation votesConferredThroughIssuedSecurities :
    Prop) : Prop :=
  deemedCorporation ∧ votesConferredThroughIssuedSecurities

/-- Section 9. Other control sources include the federation appointing Promutuel's board. -/
def otherGroupControl (memberMutualCompanyInFederation generalPartnerOfLimitedPartnership
    determinativePartnerOfOtherPartnership trustee indivisionManager noIndivisionManager
    determinativeIndivisionCoowner federationAppointsPromutuelBoard groupCannotHaveController :
    Prop) : Prop :=
  ¬ groupCannotHaveController ∧
    (memberMutualCompanyInFederation ∨ generalPartnerOfLimitedPartnership ∨
      determinativePartnerOfOtherPartnership ∨ trustee ∨ indivisionManager ∨
      (noIndivisionManager ∧ determinativeIndivisionCoowner) ∨ federationAppointsPromutuelBoard)

def concertedSignificantDecisionInterest (participatesInConcertedOngoingShareVotes : Prop) :
    Prop :=
  participatesInConcertedOngoingShareVotes

/-- Section 16. The controller joins the affiliate set only if not a natural person. -/
def controllerIsAffiliate (commonController naturalPerson : Prop) : Prop :=
  commonController ∧ ¬ naturalPerson

def affiliatedGroupsFormFinancialGroup (affiliateAggregate includesAuthorizedInsurer : Prop) :
    Prop :=
  affiliateAggregate ∧ includesAuthorizedInsurer

/-- Section 19. Only the specified contributions qualify as partnership contributed capital. -/
def partnershipContributedCapitalSource (generalPartnership limitedPartnership
    partnerContributionForShare specialPartnerContributionToCommonStock : Prop) : Prop :=
  (generalPartnership ∧ partnerContributionForShare) ∨
    (limitedPartnership ∧ specialPartnerContributionToCommonStock)

/-- Section 22. Alternative territorial tests for marine insurance or suretyship. -/
def marineOrSuretyActivitiesInQuebec (offerAcceptedInQuebecByResident signedOrDeliveredInQuebec :
    Prop) : Prop :=
  offerAcceptedInQuebecByResident ∨ signedOrDeliveredInQuebec

/-- Section 27. An uninsured benefit plan is ancillary to employment and benefits the employee. -/
def uninsuredBenefitPlan (accessoryToEmployment employerUndertakesPaymentToEmployeeOrBeneficiary
    riskOfNatureCoveredByInsuranceOfPersons : Prop) : Prop :=
  accessoryToEmployment ∧ employerUndertakesPaymentToEmployeeOrBeneficiary ∧
    riskOfNatureCoveredByInsuranceOfPersons

end QuebecLaw.Insurers.InsurerScopeAndAuthorization
