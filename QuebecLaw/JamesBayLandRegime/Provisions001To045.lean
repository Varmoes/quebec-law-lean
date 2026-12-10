namespace QuebecLaw.JamesBayLandRegime.Provisions001To045

/-- Section 1. Cree local government for Category IB and Naskapi local government for Category IB-N. -/
def creeLocalGovernmentForIb
    (corporationUnderSection2 : Prop) : Prop :=
  corporationUnderSection2

/-- Section 2. Statutory incorporation of named Cree landholding corporations. -/
def creeCorporationIncorporated
    (namedBySection2 : Prop) : Prop :=
  namedBySection2

/-- Section 3. Automatic and exclusive corresponding Cree beneficiary membership. -/
def creeCorporationMember
    (creeBeneficiary matchingCreeCommunity : Prop) : Prop :=
  creeBeneficiary ∧ matchingCreeCommunity

/-- Section 4. Cree Category IB ownership is subject to government-only sale or cession. -/
def creeIbAlienationAllowed
    (saleOrCession toGovernment : Prop) : Prop :=
  saleOrCession → toGovernment

/-- Section 5. Statutory incorporation of named Inuit landholding corporations. -/
def inuitCorporationIncorporated
    (namedBySection5 : Prop) : Prop :=
  namedBySection5

/-- Section 6. Automatic and exclusive corresponding Inuit beneficiary membership. -/
def inuitCorporationMember
    (inuitBeneficiary matchingInuitCommunity : Prop) : Prop :=
  inuitBeneficiary ∧ matchingInuitCommunity

/-- Section 7. Inuit Category I land under section 109 is subject to government-only sale or cession. -/
def inuitCategoryIAlienationAllowed
    (saleOrCession toGovernment : Prop) : Prop :=
  saleOrCession → toGovernment

/-- Section 7.1. Incorporates the Corporation foncière naskapie de Schefferville. -/
def naskapiCorporationIncorporated
    (statutoryScheffervilleLandholdingCorporation : Prop) : Prop :=
  statutoryScheffervilleLandholdingCorporation

/-- Section 7.2. Automatic and exclusive Naskapi beneficiary membership. -/
def naskapiCorporationMember
    (naskapiBeneficiary : Prop) : Prop :=
  naskapiBeneficiary

/-- Section 7.3. Naskapi Category IB-N land subject to government-only sale or cession. -/
def naskapiIbNAlienationAllowed
    (saleOrCession toGovernment : Prop) : Prop :=
  saleOrCession → toGovernment

/-- Section 8. Board fixes office in Category I, or Category I-N for the Naskapi corporation. -/
def headOfficeLocationAllowed
    (setByBoard isNaskapi withinCategoryI withinCategoryIN : Prop) : Prop :=
  setByBoard ∧ (isNaskapi → withinCategoryIN) ∧ (¬ isNaskapi → withinCategoryI)

/-- Section 9. Non-profit association without share capital or gain to members. -/
def corporationFormCompliant
    (nonProfit noShareCapital noPecuniaryGainToMembers : Prop) : Prop :=
  nonProfit ∧ noShareCapital ∧ noPecuniaryGainToMembers

/-- Section 10. Historical first meetings, six-month windows, extensions and ordinary five-adult-member requirement. -/
def firstGeneralMeetingCompliant
    (oujeBougoumou scheduledWithinApplicableSixMonths validMinisterialExtension compliedWithExtension convenedByFiveAdultMembers : Prop) : Prop :=
  (scheduledWithinApplicableSixMonths ∨ (validMinisterialExtension ∧ compliedWithExtension)) ∧ (¬ oujeBougoumou → convenedByFiveAdultMembers)

/-- Section 11. Elected adult board members, three through twelve, with extra Naskapi agreement condition. -/
def boardCompositionCompliant
    (memberCount : Nat) (electedAdultMembers naskapi relevantAgreementConditionsMet : Prop) : Prop :=
  3 ≤ memberCount ∧ memberCount ≤ 12 ∧ electedAdultMembers ∧ (naskapi → relevantAgreementConditionsMet)

/-- Section 12. Interim administration until first board election, with distinct statutory bodies. -/
def interimAdministrationApplies
    (firstBoardElected actingBodyIsStatutoryInterimAdministrator : Prop) : Prop :=
  ¬ firstBoardElected ∧ actingBodyIsStatutoryInterimAdministrator

/-- Section 13. Member approval and five-year exception for specified grants, plus 65% by-law ratification rule. -/
def memberDecisionApprovalRequired
    (listedBoardSubject grantUnder25Or116Or191Nine : Prop) (termMonths : Nat) : Prop :=
  listedBoardSubject ∧ ¬ (grantUnder25Or116Or191Nine ∧ termMonths ≤ 60)

/-- Section 14. Corporate assets exclusively serve community purposes. -/
def corporationAssetUseCompliant
    (communityPurpose privateDistributionOrIndividualBenefit : Prop) : Prop :=
  communityPurpose ∧ ¬ privateDistributionOrIndividualBenefit

/-- Section 15. Prior ministerial approval and separate asset recipients for Cree, Inuit and Naskapi corporations. -/
def dissolutionAllowed
    (ministerApprovedBeforehand : Prop) : Prop :=
  ministerApprovedBeforehand

/-- Section 16. Southern title coverage, qualifying northern Great Whale River lands and the statutory exclusions. -/
def southernTitleApplies
    (southOf55thCoveredCategoryIToIII qualifyingGreatWhaleRiverNorth fortGeorgeTransferredCategoryI categoryIAN : Prop) : Prop :=
  (southOf55thCoveredCategoryIToIII ∨ qualifyingGreatWhaleRiverNorth) ∧ ¬ fortGeorgeTransferredCategoryI ∧ ¬ categoryIAN

/-- Section 17. Statutory Cree Category I area of 5,544.1 square kilometres. -/
def categoryIAreaEntitlement
    (tenthsSquareKilometres : Nat) : Prop :=
  tenthsSquareKilometres = 55441

/-- Section 18. Order in council and 3,299.6 square kilometre administrative transfer to Canada. -/
def categoryIATransferCompliant
    (orderInCouncil administrationManagementAndControlToCanada exclusiveLocalGovernmentUseAndBenefit : Prop) (tenthsSquareKilometres : Nat) : Prop :=
  orderInCouncil ∧ administrationManagementAndControlToCanada ∧ exclusiveLocalGovernmentUseAndBenefit ∧ tenthsSquareKilometres = 32996

/-- Section 19. Title transfer by letters patent of 2,244.5 square kilometres to Cree corporations. -/
def categoryIBTransferCompliant
    (lettersPatent titleToSectionTwoCorporations : Prop) (tenthsSquareKilometres : Nat) : Prop :=
  lettersPatent ∧ titleToSectionTwoCorporations ∧ tenthsSquareKilometres = 22445

/-- Section 20. Category I exclusion from Eeyou Istchee James Bay Regional Government territory. -/
def excludedFromRegionalGovernmentTerritory
    (categoryILand : Prop) : Prop :=
  categoryILand

/-- Section 21. Preliminary description and substantial correspondence, continuing until final deeds. -/
def temporaryTransferDeedInForce
    (coverageUnder18Or19 basedOnPreliminaryDescription substantiallyMatchesAgreement finalDeedIssued : Prop) : Prop :=
  coverageUnder18Or19 ∧ basedOnPreliminaryDescription ∧ substantiallyMatchesAgreement ∧ ¬ finalDeedIssued

/-- Section 22. Final deed trigger after delimitation and documentation. -/
def finalDeedTransferDue
    (transferUnder18Or19 delimitationAndDocumentationComplete : Prop) : Prop :=
  transferUnder18Or19 ∧ delimitationAndDocumentationComplete

/-- Section 23. Government amendment of descriptions to reflect operation of regime. -/
def territorialDescriptionAmendmentDue
    (descriptionUnder21Or22 requiredByApplicationOfLandRegime : Prop) : Prop :=
  descriptionUnder21Or22 ∧ requiredByApplicationOfLandRegime

/-- Section 24. Three nonexclusive historical inclusion routes tied to 11 November 1975. -/
def historicalParcelIncludedInCategoryI
    (withinPerimeter qualifyingPreNovember11GovernmentGrant qualifyingNovember11ExplorationPermit qualifyingHistoricRoad : Prop) : Prop :=
  (withinPerimeter ∧ (qualifyingPreNovember11GovernmentGrant ∨ qualifyingNovember11ExplorationPermit)) ∨ qualifyingHistoricRoad

/-- Section 25. Provincial law treatment beyond five years, including renewals, and separate Cree residence protection. -/
def nonBeneficiaryRightsTreatedAsIb
    (grantedOnCategoryIA grantedToNonBeneficiary : Prop) (termIncludingRenewalMonths : Nat) : Prop :=
  grantedOnCategoryIA ∧ grantedToNonBeneficiary ∧ 60 < termIncludingRenewalMonths

/-- Section 26. Category IB immunity from seizure. -/
def categoryIBLandUnseizable
    (categoryIB : Prop) : Prop :=
  categoryIB

/-- Section 27. Cree community-purpose condition accommodates different use types. -/
def categoryIPurposeCompatible
    (categoryILand creeCommunityPurpose : Prop) : Prop :=
  categoryILand ∧ creeCommunityPurpose

/-- Section 28. Government consent for a grant of Category IB waters or related rights to nonmembers. -/
def waterRightsGrantAllowed
    (categoryIBWatercourseLakeOrRight grantedByLandholdingCorporation toNonMember governmentConsented : Prop) : Prop :=
  categoryIBWatercourseLakeOrRight ∧ grantedByLandholdingCorporation ∧ toNonMember → governmentConsented

/-- Section 29. Different consent gates for reductions and increases, with reduction exceptions. -/
def categoryIAreaCompliant
    (tenthsSquareKilometres : Nat) (localConsent canadaExpropriation noReplacementFollowingSection33 governmentConsent : Prop) : Prop :=
  (tenthsSquareKilometres < 55441 → localConsent ∨ canadaExpropriation ∨ noReplacementFollowingSection33) ∧ (55441 < tenthsSquareKilometres → governmentConsent)

/-- Section 30. Consultation before outsider occupation for regional or provincial projects. -/
def priorGovernmentConsultationDue
    (categoryILand regionalOrProvincialProject allowedOccupantOutsideProtectedClasses : Prop) : Prop :=
  categoryILand ∧ regionalOrProvincialProject ∧ allowedOccupantOutsideProtectedClasses

/-- Section 31. Allocation for qualifying community services for one dollar through an authorized contract type. -/
def communityServiceAllocationCompliant
    (requiredEligibleCommunityService eligibleProvider leaseServitudeOrSimilarContract : Prop) (considerationCents : Nat) : Prop :=
  requiredEligibleCommunityService ∧ eligibleProvider → leaseServitudeOrSimilarContract ∧ considerationCents = 100

/-- Section 32. Expropriated servitude must be required for a listed service and taken by a qualifying entity. -/
def servitudeExpropriationAllowed
    (governmentOrAuthorizedApprovedEntity necessaryForSection35Or46Service : Prop) : Prop :=
  governmentOrAuthorizedApprovedEntity ∧ necessaryForSection35Or46Service

/-- Section 33. Full-ownership power requires necessity, with separate duty where use and enjoyment effectively cease. -/
def fullOwnershipExpropriationAllowed
    (governmentOrAuthorizedApprovedEntity categoryILand listedService necessaryFullTaking : Prop) : Prop :=
  governmentOrAuthorizedApprovedEntity ∧ categoryILand ∧ listedService ∧ necessaryFullTaking

/-- Section 34. General expropriation law subject to this chapter's priority in conflicts. -/
def expropriationActApplies
    (takingUnder32Or33 incompatibleWithChapter : Prop) : Prop :=
  takingUnder32Or33 ∧ ¬ incompatibleWithChapter

/-- Section 35. Five statutory service classes. -/
def serviceListedInSection35
    (infrastructure localService publicUtility listedPipelineOrTransmission similarServiceEstablishedByLaw : Prop) : Prop :=
  infrastructure ∨ localService ∨ publicUtility ∨ listedPipelineOrTransmission ∨ similarServiceEstablishedByLaw

/-- Section 36. Legal siting minimum, land replacement and reasonable equal-cost location efforts under section 35(d). -/
def specialInfrastructureConditionsMet
    (farAsPossibleFromCentre landsReplaced reasonableEqualCostEffortsOnCategoryIIOrIII : Prop) (distanceMetres : Nat) : Prop :=
  farAsPossibleFromCentre ∧ 8000 ≤ distanceMetres ∧ landsReplaced ∧ reasonableEqualCostEffortsOnCategoryIIOrIII

/-- Section 37. Monetary compensation subject to section 39 exception. -/
def servitudeMoneyCompensationDue
    (servitudeUnder32 coveredService directBenefitUnder39 : Prop) : Prop :=
  servitudeUnder32 ∧ coveredService ∧ ¬ directBenefitUnder39

/-- Section 38. Entitlement subject to section 39, with compensatory medium chosen by local government. -/
def fullTakingCompensationDue
    (fullTakingUnder33 coveredService directBenefitUnder39 : Prop) : Prop :=
  fullTakingUnder33 ∧ coveredService ∧ ¬ directBenefitUnder39

/-- Section 39. Compensation bar for direct benefit to covered land, community or its agglomeration. -/
def directBenefitCompensationBar
    (servitudeUnder32OrFullTakingUnder33 coveredService directlyBenefitsCategoryILand communityOrAgglomerationDirectlyBenefits : Prop) : Prop :=
  servitudeUnder32OrFullTakingUnder33 ∧ coveredService ∧ (directlyBenefitsCategoryILand ∨ communityOrAgglomerationDirectlyBenefits)

/-- Section 40. Statutory considerations for assessing direct benefit. -/
def directBenefitAssessmentCompliant
    (consideredPotentialUseByCommunity futureAdvantageToCommunityOrFutureBenefitToLand : Prop) : Prop :=
  consideredPotentialUseByCommunity ∨ futureAdvantageToCommunityOrFutureBenefitToLand

/-- Section 41. Two direct-benefit classes, with burden on expropriator for other services. -/
def statutorilyDirectBenefit
    (expresslyRequestedPublicService essentialCommunityService beneficiariesUseService : Prop) : Prop :=
  expresslyRequestedPublicService ∨ (essentialCommunityService ∧ beneficiariesUseService)

/-- Section 42. Expropriation notice must state whether service has direct benefit. -/
def noticeDirectBenefitStatementCompliant
    (expropriationNotice statesWhetherServiceDirectlyBenefits : Prop) : Prop :=
  expropriationNotice → statesWhetherServiceDirectlyBenefits

/-- Section 1(a.1). Local government for Category IB-N lands. -/
def naskapiLocalGovernmentForIbN (corporationUnderSectionSevenOne : Prop) : Prop :=
  corporationUnderSectionSevenOne

/-- Section 13. Ratification by at least 65% of adults present and voting. -/
def memberApprovalBylawRatified (specialMeetingCalledForBylaw : Prop)
    (adultVotesFor adultVotesCast : Nat) : Prop :=
  specialMeetingCalledForBylaw ∧ 0 < adultVotesCast ∧
    adultVotesFor ≤ adultVotesCast ∧ 65 * adultVotesCast ≤ 100 * adultVotesFor

inductive CorporationOrigin where
  | cree | inuit | naskapi

inductive DissolutionRecipient where
  | creeNationGovernment | makivikCorporation | naskapiDevelopmentCorporation
  deriving DecidableEq

/-- Section 15. Statutory recipients on winding-up or dissolution. -/
def dissolutionRecipient : CorporationOrigin → DissolutionRecipient
  | .cree => .creeNationGovernment
  | .inuit => .makivikCorporation
  | .naskapi => .naskapiDevelopmentCorporation

/-- Section 25. Residence in the beneficiary's corresponding community, subject to its by-laws. -/
def creeResidenceProtected (creeBeneficiary categoryIOfOwnCommunity conformsToApplicableBylaws :
    Prop) : Prop :=
  creeBeneficiary ∧ categoryIOfOwnCommunity ∧ conformsToApplicableBylaws

/-- Section 33. Distinct obligation to take full ownership when a qualifying service would
effectively remove the beneficiaries' use and enjoyment. -/
def fullOwnershipExpropriationRequired (governmentOrSection32Entity categoryILand
    listedService effectivelyWithdrawsCreeUseAndEnjoyment : Prop) : Prop :=
  governmentOrSection32Entity ∧ categoryILand ∧ listedService ∧
    effectivelyWithdrawsCreeUseAndEnjoyment

inductive CompensationMedium where
  | land | money | landAndMoney

/-- Section 38. Equal-area land, money, or mixed compensation at local government's option. -/
def selectedCompensationCompliant (medium : CompensationMedium)
    (chosenByLocalGovernment landEquivalentToApplicableArea paymentProvided : Prop) : Prop :=
  chosenByLocalGovernment ∧
    match medium with
    | .land => landEquivalentToApplicableArea
    | .money => paymentProvided
    | .landAndMoney => landEquivalentToApplicableArea ∧ paymentProvided

/-- Section 41. The expropriator bears the burden for services outside the specified classes. -/
def directBenefitProofBurdenOnExpropriator (qualifyingAssessment statutorilyDirectBenefit :
    Prop) : Prop :=
  qualifyingAssessment ∧ ¬ statutorilyDirectBenefit

/-- Section 42. The interested local government can contest under section 45. -/
def directBenefitStatementContestAvailable (interestedLocalGovernment
    directBenefitStatement : Prop) : Prop :=
  interestedLocalGovernment ∧ directBenefitStatement

end QuebecLaw.JamesBayLandRegime.Provisions001To045
