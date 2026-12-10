import QuebecLaw.DepositProtection.DepositScopeAndControl

namespace QuebecLaw.FinancialCooperatives.CooperativeScopeAndFormation

inductive Edition where
  | french
  | english

/-- Section 1. Credit union or federation classification. -/
def financialServicesCooperative
    (creditUnion federationOfCreditUnions : Prop) : Prop :=
  creditUnion ∨ federationOfCreditUnions

/-- Section 4. Membership, vote, reserve and surplus constraints. -/
def cooperativeActionCompliant
    (votes : Nat) (unlimitedMembership proxyVoting generalReserve lawfulSurplusAllocation : Prop) : Prop :=
  unlimitedMembership ∧ votes ≤ 1 ∧ ¬ proxyVoting ∧ generalReserve ∧ lawfulSurplusAllocation

/-- Section 5. Deposit and lawful credit and other service functions, independent of user membership. -/
def depositOrCreditServiceWithinMission
    (receiveAndInvestDeposits lawfullyProvideCreditOrOtherServices : Prop) : Prop :=
  receiveAndInvestDeposits ∨ lawfullyProvideCreditOrOtherServices

/-- Section 6. Non-member credit union exception to federation by-laws and standards. Paragraph 3 is repealed. -/
def federationStandardsApply
    (isCreditUnion memberOfFederation otherwiseApplicable : Prop) : Prop :=
  otherwiseApplicable ∧ (isCreditUnion → memberOfFederation)

/-- Section 6.1. Federation and its member credit unions compose its network. -/
def networkMembership
    (isFederation memberCreditUnion : Prop) : Prop :=
  isFederation ∨ memberCreditUnion

/-- Section 6.2. Network and qualifying security funds compose cooperative group. -/
def cooperativeGroupMembership
    (networkMember securityFund boardAppointedByNetworkFederation : Prop) : Prop :=
  networkMember ∨ (securityFund ∧ boardAppointedByNetworkFederation)

/-- Section 6.3. Network and controlled groups, and non-federated credit-union groups. -/
def financialGroupMembership
    (networkMember groupControlledByNetworkCooperative standaloneCreditUnion groupControlledByStandaloneCreditUnion : Prop) : Prop :=
  networkMember ∨ groupControlledByNetworkCooperative ∨ standaloneCreditUnion ∨ groupControlledByStandaloneCreditUnion

/-- Section 6.4. Chapters II–XIII in Desjardins group subject to Chapter XIII.1 departure. -/
def ordinaryChaptersApplyToDesjardins
    (inDesjardinsCooperativeGroup chapterThirteenOneDeparts : Prop) : Prop :=
  inDesjardinsCooperativeGroup ∧ ¬ chapterThirteenOneDeparts

/-- Section 6.5. Statutory control routes and exclusions for cooperatives, mutual companies and one-member-one-vote groups. -/
def holderOfControl
    (uncontrollable businessCorporation limitedPartnerGeneralPartner otherPartnershipDecider trustee indivisionManager noManager indivisionMajorityDecider sameGroupFederationOfSecurityFund : Prop) (votes : Nat) (choosesMajorityBoard : Prop) : Prop :=
  ¬ uncontrollable ∧ ((businessCorporation ∧ QuebecLaw.DepositProtection.DepositScopeAndControl.businessCorporationControl votes choosesMajorityBoard) ∨ limitedPartnerGeneralPartner ∨ otherPartnershipDecider ∨ trustee ∨ indivisionManager ∨ (noManager ∧ indivisionMajorityDecider) ∨ sameGroupFederationOfSecurityFund)

/-- Section 6.6. Foreign corporate deeming based on voting structure. -/
def foreignCorporationDeeming
    (foreign corporateStyle departureFromOneMemberOneVote : Prop) : Prop :=
  QuebecLaw.DepositProtection.DepositScopeAndControl.foreignLegalPersonDeemedCorporation foreign corporateStyle departureFromOneMemberOneVote

/-- Section 6.7. Control by concerted and ongoing exercise even absent individual control. -/
def concertedControl
    (canHaveController concertedOngoingExercise : Prop) : Prop :=
  QuebecLaw.DepositProtection.DepositScopeAndControl.concertedControlAttributed canHaveController concertedOngoingExercise

/-- Section 6.8. Deemed concerted exercise routes, including same-federation credit unions. -/
def concertedExerciseDeemed
    (participantUnderCommonControl commonControllerParticipates sameTrustTrustees sameFederationCreditUnions familyTies : Prop) : Prop :=
  participantUnderCommonControl ∨ commonControllerParticipates ∨ sameTrustTrustees ∨ sameFederationCreditUnions ∨ familyTies

/-- Section 6.9. Control through a controlled intermediate group. -/
def indirectControl
    (controlsA aControlsB : Prop) : Prop :=
  QuebecLaw.DepositProtection.DepositScopeAndControl.indirectControlAttributed controlsA aControlsB

/-- Section 6.10. Acquisition rights and voting powers attributed to the controller. -/
def attributedRights
    (controlsGroup groupHoldsAcquisitionRights groupMayExerciseVotes : Prop) : Prop :=
  controlsGroup ∧ (groupHoldsAcquisitionRights ∨ groupMayExerciseVotes)

/-- Section 6.11. Security entitlement with intermediary exception. -/
def underlyingSecurityDeemed
    (securityEntitlement intermediaryInCapacity : Prop) : Prop :=
  QuebecLaw.DepositProtection.DepositScopeAndControl.securityEntitlementTreatedAsSecurity securityEntitlement intermediaryInCapacity

/-- Section 6.12. Corporation economic ties and separate FR/EN equity threshold readings. -/
def corporationEconomicTies
    (edition : Edition) (votingBasisPoints equityBasisPoints : Nat) : Prop :=
  1000 ≤ votingBasisPoints ∨ (match edition with | .french => 1000 ≤ equityBasisPoints | .english => 1000 < equityBasisPoints)

/-- Section 6.13. Spouse, own or spouse’s children and parents. -/
def familyTies
    (spouse ownOrSpousesChild ownOrSpousesParent : Prop) : Prop :=
  QuebecLaw.DepositProtection.DepositScopeAndControl.statutoryFamilyTies spouse ownOrSpousesChild ownOrSpousesParent

/-- Section 6.14. Third-party performance alone preserves the obligation. -/
def outsourcedObligationPersists
    (existingObligation entrustedToThirdPerson : Prop) : Prop :=
  existingObligation ∧ entrustedToThirdPerson

/-- Section 6.15. Controlled-group compliance, aggregation and supervised financial-institution exception. -/
def controlledGroupProhibitionApplies
    (controlledGroupOrFinancialGroupScope prohibitedAloneOrInAggregate governedByOwnAct supervisedFinancialInstitution activityAllowedByOwnAct : Prop) : Prop :=
  controlledGroupOrFinancialGroupScope ∧ prohibitedAloneOrInAggregate ∧ ¬ (governedByOwnAct ∧ supervisedFinancialInstitution ∧ activityAllowedByOwnAct)

/-- Section 6.16. Controlled-group breach attributed to its cooperative or security fund controller. -/
def attributedNoncompliance
    (controlsGroup groupBreachedAct : Prop) : Prop :=
  controlsGroup ∧ groupBreachedAct

/-- Section 6.17. Inspection power extends to financial group where necessary in authorized inspector’s view. -/
def inspectionExtension
    (sameFinancialGroup inspectorConsidersNecessaryToCompleteComplianceVerification : Prop) : Prop :=
  sameFinancialGroup ∧ inspectorConsidersNecessaryToCompleteComplianceVerification

/-- Section 6.18. Third-party performance prohibition power and written notice with at least 15 days to respond. -/
def thirdPartyPerformanceMayBeProhibited
    (authorityConsidersApplicationDifficultOrIneffective writtenStatutoryPriorNotice : Prop) (observationDays : Nat) : Prop :=
  authorityConsidersApplicationDifficultOrIneffective ∧ writtenStatutoryPriorNotice ∧ 15 ≤ observationDays

/-- Section 7. At least 12 founders. -/
def founderMinimum
    (founders : Nat) : Prop :=
  12 ≤ founders

/-- Section 8. Eligibility excluding minors and persons under listed protective regimes, with five-year conviction and common-characteristic gates. -/
def creditUnionFounderEligible
    (naturalPerson minor adultUnderTutorshipOrProtectionMandate recentFraudOrDishonestyConviction pardoned characteristicConditionApplies hasCharacteristic : Prop) : Prop :=
  naturalPerson ∧ ¬ minor ∧ ¬ adultUnderTutorshipOrProtectionMandate ∧ (recentFraudOrDishonestyConviction → pardoned) ∧ (characteristicConditionApplies → hasCharacteristic)

/-- Section 9. Named board authorization and two-thirds ratification at special or properly noticed annual meeting. -/
def creditUnionAuthorizedAsFederationFounder
    (boardResolution namesRepresentative specialMeeting annualMeeting noticeStatesPurpose : Prop) (membersPresent votesInFavour : Nat) : Prop :=
  boardResolution ∧ namesRepresentative ∧ (specialMeeting ∨ (annualMeeting ∧ noticeStatesPurpose)) ∧ votesInFavour ≤ membersPresent ∧ 0 < membersPresent ∧ 2 * membersPresent ≤ 3 * votesInFavour

/-- Section 10. Basic articles contents and applicable conditions or restrictions. -/
def articlesContents
    (name headOfficeJudicialDistrict foundersNamesAndAddresses isCreditUnion memberFederationName hasConditionsOrRestrictions conditionsOrRestrictionsStated : Prop) : Prop :=
  name ∧ headOfficeJudicialDistrict ∧ foundersNamesAndAddresses ∧ (isCreditUnion → memberFederationName) ∧ (hasConditionsOrRestrictions → conditionsOrRestrictionsStated)

/-- Section 11. Founder signatures and duplicate transmission to AMF. -/
def articlesTransmission
    (signedByEveryFounder transmittedToAuthority : Prop) (copies : Nat) : Prop :=
  signedByEveryFounder ∧ transmittedToAuthority ∧ copies = 2

/-- Section 12. Application, notices, applicable federation resolutions, guarantees, forecasts, report and fees. -/
def articlesAccompanyingDocuments
    (ministerialApplication signedByTwoFounders federation certifiedFoundingResolutions provisionalSecretaryNotice meetingNotice headOfficeNotice creditUnion membershipResolution nameConsentResolution guaranteeDocuments firstYearForecast needsReport prescribedFees : Prop) : Prop :=
  ministerialApplication ∧ signedByTwoFounders ∧ (federation → certifiedFoundingResolutions) ∧ provisionalSecretaryNotice ∧ meetingNotice ∧ headOfficeNotice ∧ (creditUnion → membershipResolution ∧ nameConsentResolution) ∧ guaranteeDocuments ∧ firstYearForecast ∧ needsReport ∧ prescribedFees

/-- Section 6.6. Equivalent foreign board and director capacities. -/
def foreignBoardDeeming (foreignConstitution boardPowersVestedInOrgan : Prop) : Prop :=
  foreignConstitution ∧ boardPowersVestedInOrgan

def foreignDirectorDeeming (foreignBoard memberOfOrgan : Prop) : Prop :=
  foreignBoard ∧ memberOfOrgan

def foreignShareDeeming (foreignCorporationDeemingApplies votesConferredThroughIssuedSecurities :
    Prop) : Prop :=
  foreignCorporationDeemingApplies ∧ votesConferredThroughIssuedSecurities

/-- Section 6.12. Remaining relationships, including any additional prescribed ties. -/
def otherEconomicTies (naturalPersonsWithFamilyTies partnerAndPartnership samePartnershipPartners
    ordinaryLegalPersonAndDirectorOrOfficer cooperativeAndOfficerOrManager
    successionOrTrustAndBeneficiaryLikeInterestOrListedRole authorityPrescribedTie : Prop) : Prop :=
  naturalPersonsWithFamilyTies ∨ partnerAndPartnership ∨ samePartnershipPartners ∨
    ordinaryLegalPersonAndDirectorOrOfficer ∨ cooperativeAndOfficerOrManager ∨
    successionOrTrustAndBeneficiaryLikeInterestOrListedRole ∨ authorityPrescribedTie

/-- Section 10. Permitted characteristic bases for federated group credit unions. -/
def groupCreditUnion (federationMember characteristicInArticles occupation sameEmployer
    relatedEmployers employersInSameEconomicSector otherCriteriaRecognizedByFederation : Prop) :
    Prop :=
  federationMember ∧ characteristicInArticles ∧
    (occupation ∨ sameEmployer ∨ relatedEmployers ∨ employersInSameEconomicSector ∨
      otherCriteriaRecognizedByFederation)

/-- Section 10. Territorial characteristic for other federation members. -/
def territoryCreditUnionMemberCharacteristic (federationMember characteristicInArticles
    residesInQuebec domiciledInQuebec worksInQuebec : Prop) : Prop :=
  federationMember ∧ ¬ characteristicInArticles ∧
    (residesInQuebec ∨ domiciledInQuebec ∨ worksInQuebec)

/-- Section 10. Non-federated credit unions may use their articles for by-law matters. -/
def standaloneUnionMayIncludeProvision (federationMember statutePermitsBylawProvision : Prop) :
    Prop :=
  ¬ federationMember ∧ statutePermitsBylawProvision

end QuebecLaw.FinancialCooperatives.CooperativeScopeAndFormation
