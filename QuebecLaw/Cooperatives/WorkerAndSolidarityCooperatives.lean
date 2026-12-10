namespace QuebecLaw.Cooperatives.WorkerAndSolidarityCooperatives

/-- Section 224.5. Non-member casual hiring for short-term work. -/
def shortTermNonMemberHiringAllowed
    (nonMemberAndNonAuxiliary shortTermCasualWork : Prop) : Prop :=
  nonMemberAndNonAuxiliary ∧ shortTermCasualWork

/-- Section 224.6. Bars section 69 representation of member. -/
def statutoryRepresentationBar
    (member representationUnderSection69 : Prop) : Prop :=
  member ∧ representationUnderSection69

/-- Section 224.7. Rebate based on amount of qualifying work, with permitted measures and rate variation by type of transaction. -/
def workerRebateBasisComplies
    (qualifyingMemberOrAuxiliary workForCooperativeOrQualifyingCompanyOrPartnership measuredByIncomeOrHoursOrBylawScale periodAuthorized : Prop) : Prop :=
  qualifyingMemberOrAuxiliary ∧ workForCooperativeOrQualifyingCompanyOrPartnership ∧ measuredByIncomeOrHoursOrBylawScale ∧ periodAuthorized

/-- Section 225. Natural-person cooperative holds shares in employment corporation and aims to provide work through it. -/
def shareholdingWorkersCooperative
    (allNaturalPersons acquiresAndHoldsSharesInEmployerBusinessCorporation aimsToProvideWorkThroughCorporationToMembersAndAuxiliaries : Prop) : Prop :=
  allNaturalPersons ∧ acquiresAndHoldsSharesInEmployerBusinessCorporation ∧ aimsToProvideWorkThroughCorporationToMembersAndAuxiliaries

/-- Section 225.1. Written shareholders’ agreement guarantees at least one cooperative member director. -/
def shareholdersAgreementCompliant
    (cooperativeIsParty writtenAgreement providesForCooperativeMemberDirector : Prop) : Prop :=
  cooperativeIsParty ∧ writtenAgreement ∧ providesForCooperativeMemberDirector

/-- Section 225.2. Cost of voting and participating shares strictly exceeds 30% of total acquisition cost. -/
def votingParticipatingCostThreshold
    (costOfVotingParticipatingShares totalShareCost : Nat) : Prop :=
  0 < totalShareCost ∧ costOfVotingParticipatingShares ≤ totalShareCost ∧ 3 * totalShareCost < 10 * costOfVotingParticipatingShares

/-- Section 225.3. Shareholder bar for constitution and organization meeting founder role. -/
def corporateShareholderCannotBeFounder
    (isCorporateShareholder constitutionOrOrganizationMeetingFounderRole : Prop) : Prop :=
  isCorporateShareholder ∧ constitutionOrOrganizationMeetingFounderRole

/-- Section 225.4. Qualified corporation worker has right to membership. -/
def workerHasMembershipRight
    (worksForEnterpriseOfCorporationInWhichCooperativeHoldsShares meetsLaw meetsBylaws : Prop) : Prop :=
  worksForEnterpriseOfCorporationInWhichCooperativeHoldsShares ∧ meetsLaw ∧ meetsBylaws

/-- Section 225.5. By-law can disqualify member holding shares in same corporation from directorship. -/
def directorIneligibilityByBylaw
    (bylawDisqualifies memberHoldsSharesInSameCorporation : Prop) : Prop :=
  bylawDisqualifies ∧ memberHoldsSharesInSameCorporation

/-- Section 225.6. Supplement to section 132 report covering representation, shareholdings, liaison and training. -/
def shareholdingAnnualReportAdditionsCompliant
    (postCutoff statesBoardRepresentative statesVotingAndParticipatingSharePercentageAndCosts liaisonCommitteeActivitiesReported trainingParticipationReported : Prop) : Prop :=
   (postCutoff → statesBoardRepresentative ∧ statesVotingAndParticipatingSharePercentageAndCosts) ∧ liaisonCommitteeActivitiesReported ∧ trainingParticipationReported

/-- Section 225.7. Applies listed worker cooperative rules with necessary modifications. -/
def adaptedWorkerRulesApply
    (shareholdingWorkersCooperative citedSectionWithin225Seven : Prop) : Prop :=
  shareholdingWorkersCooperative ∧ citedSectionWithin225Seven

/-- Section 225.8. Strict November 17, 2005 cutoff for sections 225.1–225.3 and 225.6(1)–(2). -/
def post2005Constitution
    (constitutionDate : Nat) : Prop :=
  20051117 < constitutionDate

/-- Section 226.1. At least two statutory member categories. -/
def solidarityComposition
    (hasUserMembers hasWorkerMembers hasSupportingMembers : Prop) : Prop :=
   (hasUserMembers ∧ hasWorkerMembers) ∨ (hasUserMembers ∧ hasSupportingMembers) ∨ (hasWorkerMembers ∧ hasSupportingMembers)

/-- Section 226.1.1. A member may belong to one category only. -/
def singleMemberCategory
    (categories : Nat) : Prop :=
  categories = 1

/-- Section 226.1.2. Interested non-user founders permitted as minority notwithstanding section 7(2). -/
def supportingFoundersAllowed
    (founders interestedFounders : Nat) (qualifyingEconomicSocialOrCulturalInterest : Prop) : Prop :=
  qualifyingEconomicSocialOrCulturalInterest ∧ 2 * interestedFounders < founders

/-- Section 226.2. Solidarity name requirement. -/
def solidarityNameRequired
    (isSolidarityCooperative nameIncludesStatutoryExpression : Prop) : Prop :=
  isSolidarityCooperative → nameIncludesStatutoryExpression

/-- Section 226.3. Timely support-category declaration triggers meeting invitation. -/
def supportApplicantMustBeCalled
    (eligibleSupporter submittedInterestDeclarationToSecretaryBeforeNotice : Prop) : Prop :=
  eligibleSupporter ∧ submittedInterestDeclarationToSecretaryBeforeNotice

/-- Section 226.4. Required qualifying share counts may depend on category. -/
def qualifyingSharesMayVaryByCategory
    (variationBasedOnUserWorkerOrSupportCategory : Prop) : Prop :=
  variationBasedOnUserWorkerOrSupportCategory

/-- Section 226.6. Each existing group elects at least one; enumerated categories together capped at one-third. -/
def solidarityBoardCompositionCompliant
    (directors cappedCategoryDirectors : Nat) (eachExistingStatutoryGroupCanElectAtLeastOne additionalMeetingElectionUsesBylaw : Prop) : Prop :=
  eachExistingStatutoryGroupCanElectAtLeastOne ∧ additionalMeetingElectionUsesBylaw ∧ 3 * cappedCategoryDirectors ≤ directors

/-- Section 226.7. Annual report counts all four named groups. -/
def solidarityMemberCountReportingCompliant
    (countsUserProducers countsUserConsumers countsWorkers countsSupportingMembers : Prop) : Prop :=
  countsUserProducers ∧ countsUserConsumers ∧ countsWorkers ∧ countsSupportingMembers

/-- Section 226.8. User business or worker volume proportional rebate, excluding supporting members. -/
def solidarityRebateAllowed
    (qualifyingMemberOrAuxiliary isSupportingMember isUser proportionateToUserBusiness isWorker proportionateToWork periodAuthorized : Prop) : Prop :=
  qualifyingMemberOrAuxiliary ∧ ¬ isSupportingMember ∧ periodAuthorized ∧ ((isUser ∧ proportionateToUserBusiness) ∨ (isWorker ∧ proportionateToWork))

/-- Section 226.9. Power to order articles amendment withdrawing from the Title where only users or only workers remain. -/
def ministerMayRequireSolidarityWithdrawal
    (membershipConsistsOnlyOfUsersOrOnlyOfWorkers : Prop) : Prop :=
  membershipConsistsOnlyOfUsersOrOnlyOfWorkers

/-- Section 226.10. Triplicate articles-amendment certificate delivered to enumerated recipients. -/
def exOfficioArticlesCertificateCompliant
    (copies : Nat) (ministerRegistersOne sendsOneToCooperative registrarDepositsThird : Prop) : Prop :=
  copies = 3 ∧ ministerRegistersOne ∧ sendsOneToCooperative ∧ registrarDepositsThird

/-- Section 226.12. Winding-up and dissolution order where no user or worker members remain. -/
def ministerMayOrderWindingUp
    (noRemainingUserMembers noRemainingWorkerMembers : Prop) : Prop :=
  noRemainingUserMembers ∧ noRemainingWorkerMembers

/-- Section 226.13. Required dissolution after sixty days’ noncompliance. -/
def ministerMustDissolve
    (disobeyedWindingUpOrder sixtyDayPeriodAfterNotificationExpired : Prop) : Prop :=
  disobeyedWindingUpOrder ∧ sixtyDayPeriodAfterNotificationExpired

/-- Section 226.14. Applies section 183.10(2), 183.11 and 221–221.2.9 with adaptations. -/
def adaptedHousingRulesApply
    (userServiceIsHouseOrDwellingAcquisitionOrUse citedHousingProvision : Prop) : Prop :=
  userServiceIsHouseOrDwellingAcquisitionOrUse ∧ citedHousingProvision

/-- Section 226.15. Applies specified work cooperative provisions to worker members and workers on trial. -/
def adaptedWorkRulesApply
    (objectIncludesWorkForMembersAndAuxiliaries workerMemberOrWorkerOnTrial citedWorkProvision : Prop) : Prop :=
  objectIncludesWorkForMembersAndAuxiliaries ∧ workerMemberOrWorkerOnTrial ∧ citedWorkProvision

/-- Section 226.16. Applies sections 221.3–221.8 with adaptations. -/
def adaptedEducationRulesApply
    (objectIncludesOfferingInstitutionServicesToItsStudentsOrStaff citedSections221ThreeThroughEight : Prop) : Prop :=
  objectIncludesOfferingInstitutionServicesToItsStudentsOrStaff ∧ citedSections221ThreeThroughEight

/-- Section 227. Title I extends to federations with adaptations subject to conflict. -/
def titleOneAppliesToFederation
    (titleOneRule consistentWithFederationTitle : Prop) : Prop :=
  titleOneRule ∧ consistentWithFederationTitle

/-- Section 228. Council notice and archived fifteen-day or response language, similar objects and Minister discretion. -/
def federationConstitutionTiming
    (daysSinceNotice : Nat) (councilNotifiedWithApplicationAndArticles councilResponded similarOrRelatedCooperativeObjects ministerDeemsAdvisable : Prop) : Prop :=
  councilNotifiedWithApplicationAndArticles ∧ (daysSinceNotice ≤ 15 ∨ councilResponded) ∧ similarOrRelatedCooperativeObjects ∧ ministerDeemsAdvisable

/-- Section 229. Prior board or general meeting resolution before founding or joining federation. -/
def cooperativeMayJoinFederation
    (priorBoardResolution priorGeneralMeetingResolution : Prop) : Prop :=
  priorBoardResolution ∨ priorGeneralMeetingResolution

/-- Section 230. Territory in articles and Council notification on change. -/
def federationTerritoryRequirements
    (articlesStateRecruitmentTerritory territoryChanged ministerNotifiedCouncilOfChange : Prop) : Prop :=
  articlesStateRecruitmentTerritory ∧ (territoryChanged → ministerNotifiedCouncilOfChange)

/-- Sections 224.7 and 226.8. One prior fiscal year is ordinary, up to four under a by-law. -/
def rebateFiscalPeriodAllowed (years : Nat) (bylawAuthorizesLongerPeriod : Prop) : Prop :=
  years = 1 ∨ (2 ≤ years ∧ years ≤ 4 ∧ bylawAuthorizesLongerPeriod)

def workVolumeMeasureAllowed (income hours otherBylawMeasure : Prop) : Prop :=
  income ∨ hours ∨ otherBylawMeasure

/-- Section 224.7. Rebate rates may vary with the nature of transactions. -/
def rateVariationAllowed (basedOnNatureOfTransactionsParticipatedIn : Prop) : Prop :=
  basedOnNatureOfTransactionsParticipatedIn

/-- Section 225.3. More than 20% of voting shares bars membership, subject to §225.8. -/
def corporateShareholderMembershipBar (votingShareBasisPoints : Nat) : Prop :=
  2000 < votingShareBasisPoints

/-- Section 226.2. General prohibition stated separately from the naming duty. -/
def solidarityExpressionRestrictionEngaged (personOrPartnership usesReservedExpressionInName : Prop) :
    Prop :=
  personOrPartnership ∧ usesReservedExpressionInName

/-- Section 226.9. Ex officio amendment after expired compliance period. -/
def exOfficioWithdrawalAmendmentAllowed (amendmentOrderNotObeyed sixtyDayPeriodExpired : Prop) :
    Prop :=
  amendmentOrderNotObeyed ∧ sixtyDayPeriodExpired

/-- Section 226.12. Directors and pairs of members can call the special meeting. -/
def windingUpMeetingCallAllowed (directorCalls : Prop) (membersCalling : Nat) : Prop :=
  directorCalls ∨ 2 ≤ membersCalling

def windingUpOrderRegistered (ministerSentOrder registrarDepositedOrder : Prop) : Prop :=
  ministerSentOrder ∧ registrarDepositedOrder

/-- Section 226.13. Dissolution takes effect on registration deposit. -/
def dissolutionEffective (decisionDepositedByRegistrar : Prop) : Prop :=
  decisionDepositedByRegistrar

end QuebecLaw.Cooperatives.WorkerAndSolidarityCooperatives
