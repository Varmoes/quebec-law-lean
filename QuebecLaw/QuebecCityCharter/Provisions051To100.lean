namespace QuebecLaw.QuebecCityCharter.Provisions051To100

/-- C-11.5, s. 35.6. -/
def wardAuthorizationAvailable (affirmativeMajorityVote councilAuthorizingResolution : Prop) : Prop :=
  affirmativeMajorityVote ∧ councilAuthorizingResolution

/-- C-11.5, s. 35.7. -/
def wardCouncilLegalName (wardName : String) : String :=
  "Le conseil de quartier de " ++ wardName

/-- C-11.5, s. 35.8. -/
def wardCouncilHeadOfficeLocationAllowed
    (withinWard withinCity cityCouncilAuthorization : Prop) : Prop :=
  withinWard ∨ (withinCity ∧ cityCouncilAuthorization)

/-- C-11.5, s. 35.9. -/
def wardFormationRegistrarCopiesSatisfied
    (clerkSendsCertifiedCopies registrarFilesOne registrarReturnsOther : Prop) (copiesSent : Nat) : Prop :=
  clerkSendsCertifiedCopies ∧ copiesSent = 2 ∧ registrarFilesOne ∧ registrarReturnsOther

/-- C-11.5, s. 35.10. -/
def wardCouncilJuridicalPersonalityBegins
    (foundingInstrumentFiled applicableDateReached : Prop) : Prop :=
  foundingInstrumentFiled ∧ applicableDateReached

/-- C-11.5, s. 35.11. -/
def ordinaryCompaniesActRuleGovernsWardCouncil
    (partThreeRuleOtherwiseApplicable contraryCharterOrApprovedBylaw : Prop) : Prop :=
  partThreeRuleOtherwiseApplicable ∧ ¬ contraryCharterOrApprovedBylaw

/-- C-11.5, s. 35.12. -/
def wardFormationNoticeSatisfied
    (qualifyingNewspaper onePublicationInEachOfTwoConsecutiveWeeks dayTimePlaceIncluded : Prop) : Prop :=
  qualifyingNewspaper ∧ onePublicationInEachOfTwoConsecutiveWeeks ∧ dayTimePlaceIncluded

/-- C-11.5, s. 35.13. -/
def wardOrganizationBylawInForce (enterpriseRegistrarApproved approvalDateReached : Prop) : Prop :=
  enterpriseRegistrarApproved ∧ approvalDateReached

/-- C-11.5, s. 35.14. -/
def wardRegistryChangeNotificationTimely
    (daysAfterMeeting : Nat) (applicableAddressOrDirectorNoticeSentToRegistrar : Prop) : Prop :=
  daysAfterMeeting ≤ 60 ∧ applicableAddressOrDirectorNoticeSentToRegistrar

/-- C-11.5, s. 35.15. -/
def wardCouncilMemberMayVote
    (ofFullAge residentInWard representsCoveredWardInstitution : Prop) : Prop :=
  ofFullAge ∧ (residentInWard ∨ representsCoveredWardInstitution)

/-- C-11.5, s. 35.16. -/
def wardFinancialAssistanceAvailable (recipientIsWardCouncil cityConditionsMet : Prop) : Prop :=
  recipientIsWardCouncil ∧ cityConditionsMet

/-- C-11.5, s. 35.17. -/
def wardActivityReportingSatisfied
    (reportedToCityCouncil reportedToBoroughCouncil prescribedTimeAndManner : Prop) : Prop :=
  reportedToCityCouncil ∧ reportedToBoroughCouncil ∧ prescribedTimeAndManner

/-- C-11.5, s. 36. -/
def consultationPolicyPublicNoticeTimely (daysBeforeCouncilMeeting : Nat) : Prop :=
  15 ≤ daysBeforeCouncilMeeting

/-- C-11.5, s. 36.1. -/
def wardConsultationRequired (matterListedInConsultationPolicyBylaw : Prop) : Prop :=
  matterListedInConsultationPolicyBylaw

/-- C-11.5, s. 38. -/
def boroughElectoralDistrictAllocationSatisfied
    (resultingCouncillors scheduleBRequiredCouncillors : Nat) : Prop :=
  resultingCouncillors = scheduleBRequiredCouncillors

/-- C-11.5, s. 42. -/
def cityIsEmployer (isCityOfficerOrEmployee : Prop) : Prop :=
  isCityOfficerOrEmployee

/-- C-11.5, s. 55. -/
def artsCouncilEstablishmentRoute (cityCouncilAdoptedEstablishingBylaw : Prop) : Prop :=
  cityCouncilAdoptedEstablishingBylaw

/-- C-11.5, s. 56. -/
def artsCouncilGrantRecommendationAvailable
    (eligibleActivityOrRecipient withinAvailableFunds : Prop) : Prop :=
  eligibleActivityOrRecipient ∧ withinAvailableFunds

/-- C-11.5, s. 57. -/
def artsCouncilBylawContentSatisfied
    (memberNumberAndQualification termAndAppointmentAndReplacement managementAndOperation meetingProcedure : Prop) : Prop :=
  memberNumberAndQualification ∧
    termAndAppointmentAndReplacement ∧ managementAndOperation ∧ meetingProcedure

/-- C-11.5, s. 58. -/
def artsCouncilOrdinaryAppointmentGate
    (canadianCitizen domiciledInCity domiciledInWendake consultedArtsBodies : Prop) (supportingVotes votesCast : Nat) : Prop :=
  canadianCitizen ∧
    (domiciledInCity ∨ domiciledInWendake) ∧ consultedArtsBodies ∧ 0 < votesCast ∧ supportingVotes ≤ votesCast ∧ 2 * votesCast ≤ 3 * supportingVotes

/-- C-11.5, s. 59. -/
def artsCouncilExpenseReimbursementRequired (expenseAuthorized incurredInFunctions : Prop) : Prop :=
  expenseAuthorized ∧ incurredInFunctions

/-- C-11.5, s. 60. -/
def artsPersonnelEmploymentNotAttributedSolelyByPost
    (soleBasisIsArtsCouncilEmployment : Prop) : Prop :=
  soleBasisIsArtsCouncilEmployment

/-- C-11.5, s. 61. -/
def artsCouncilAuditReportingSatisfied
    (cityAuditorReportedToCity : Prop) (daysSinceYearEnd : Nat) : Prop :=
  cityAuditorReportedToCity ∧ daysSinceYearEnd ≤ 120

/-- C-11.5, s. 62. -/
def artsSpecialFundTreasurerCustodySatisfied (specialFundHeldByItsTreasurer : Prop) : Prop :=
  specialFundHeldByItsTreasurer

/-- C-11.5, s. 63. -/
def artsSpecialFundReceiptCovered
    (giftLegacyOrGrant annualCityBudgetVote unusedAnnualAllocation : Prop) : Prop :=
  giftLegacyOrGrant ∨ annualCityBudgetVote ∨ unusedAnnualAllocation

/-- C-11.5, s. 64. -/
def artsSpecialFundUsePermitted (recommendedGrant administrationCost : Prop) : Prop :=
  recommendedGrant ∨ administrationCost

/-- C-11.5, s. 65. -/
def artsCouncilJurisdictionExtends
    (partWithinFiftyKilometres optedByTransmittedResolution remainsInForce : Prop) : Prop :=
  partWithinFiftyKilometres ∧ optedByTransmittedResolution ∧ remainsInForce

/-- C-11.5, s. 66. -/
def artsParticipatingMunicipalityContributionTermsSatisfied
    (annualContributionFixed conditionsFixed paymentTimeFixed : Prop) : Prop :=
  annualContributionFixed ∧ conditionsFixed ∧ paymentTimeFixed

/-- C-11.5, s. 67. -/
def artsParticipatingContributionPaymentRequired
    (jurisdictionUnderSection65 annualAmountFixedUnder66 : Prop) : Prop :=
  jurisdictionUnderSection65 ∧ annualAmountFixedUnder66

/-- C-11.5, s. 68. -/
def artsDivisionTerritoryIncludesMunicipality
    (qualifiesUnderAgglomerationSection5 qualifiesUnderArtsSection65 : Prop) : Prop :=
  qualifiesUnderAgglomerationSection5 ∨ qualifiesUnderArtsSection65

/-- C-11.5, s. 69. -/
def cityCouncilResidualDecisionAuthority
    (localMunicipalPower charterAssignmentUnclear contraryCharterOrOrder : Prop) : Prop :=
  localMunicipalPower ∧ charterAssignmentUnclear ∧ ¬ contraryCharterOrOrder

/-- C-11.5, s. 69.1. -/
def cityCouncilReferendumQuestionWithinScope
    (submittedByCityCouncil cityOrBoroughJurisdiction qualifiedVotersInChosenArea : Prop) : Prop :=
  submittedByCityCouncil ∧ cityOrBoroughJurisdiction ∧ qualifiedVotersInChosenArea

end QuebecLaw.QuebecCityCharter.Provisions051To100
