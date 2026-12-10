namespace QuebecLaw.LevisCharter.Provisions001To060

/-- C-11.2, s. 1. -/
def CityName1 : String :=
  "Ville de Lévis"

/-- C-11.2, s. 2. -/
def CityIsLegalPerson2 (isVilleDeLevis : Prop) : Prop :=
  isVilleDeLevis

/-- C-11.2, s. 3. -/
def WithinCityTerritory3 (withinTerritoryDescribedInScheduleA : Prop) : Prop :=
  withinTerritoryDescribedInScheduleA

/-- C-11.2, s. 4. -/
def CitiesAndTownsActApplies4 (otherCharterOrSection9OrderRuleOverrides : Prop) : Prop :=
  ¬ otherCharterOrSection9OrderRuleOverrides

/-- C-11.2, s. 5. -/
def FormerMunicipalitySuccession5
    (rightObligationChargeOrProceeding ofCoveredMunicipalityAsOfDecember312001 : Prop) : Prop :=
  rightObligationChargeOrProceeding ∧ ofCoveredMunicipalityAsOfDecember312001

/-- C-11.2, s. 6. -/
def FormerActContinues6
    (madeByCoveredMunicipality appliesWithinFormerTerritory consistentWithCharterAndOrders objectAttained replacedOrRepealed : Prop) : Prop :=
  madeByCoveredMunicipality ∧
    appliesWithinFormerTerritory ∧ consistentWithCharterAndOrders ∧ ¬ objectAttained ∧ ¬ replacedOrRepealed

/-- C-11.2, s. 7. -/
def AmalgamationLayoffBar7
    (coveredFormerMunicipalOfficerOrEmployee beganEmploymentAfterNovember152000 solelyDueToCityConstitution : Prop) : Prop :=
  coveredFormerMunicipalOfficerOrEmployee ∧
    ¬ beganEmploymentAfterNovember152000 ∧ solelyDueToCityConstitution

/-- C-11.2, s. 8. -/
def LegacyDebtTerritorialFinancing8
    (debtOfCoveredMunicipality subjectToSection8_6Exception derivedExclusivelyFromFormerTerritoryOrApplicablePart : Prop) : Prop :=
  debtOfCoveredMunicipality ∧
    ¬ subjectToSection8_6Exception ∧ derivedExclusivelyFromFormerTerritoryOrApplicablePart

/-- C-11.2, s. 8.1. -/
def ExclusiveBoardTerminates8_1
    (agreementEstablishesManagementBoard composedOnlyOfSection5Municipalities : Prop) : Prop :=
  agreementEstablishesManagementBoard ∧ composedOnlyOfSection5Municipalities

/-- C-11.2, s. 8.2. -/
def ManagementBoardSuccession8_2
    (boardCoveredBy8_1 concernsItsRightObligationOrCharge : Prop) : Prop :=
  boardCoveredBy8_1 ∧ concernsItsRightObligationOrCharge

/-- C-11.2, s. 8.3. -/
def MixedBoardEarlyTermination8_3
    (agreementEstablishesBoardWithSection5AndOtherMunicipalities cityRequests ministerAccepts : Prop) : Prop :=
  agreementEstablishesBoardWithSection5AndOtherMunicipalities ∧ cityRequests ∧ ministerAccepts

/-- C-11.2, s. 8.4. -/
def NonBoardAgreementTermination8_4
    (onlySection5Municipalities otherMunicipalityAlsoParty municipalCourtAgreement : Bool) : Option Nat :=
  if onlySection5Municipalities then some 20011231 else if otherMunicipalityAlsoParty && !municipalCourtAgreement then some 20021231 else none

/-- C-11.2, s. 8.5. -/
def IndustrialPropertyProceeds8_5
    (netOperationOrLeaseProceedsOrAlienationProceeds appliedToCoveredFormerMunicipalEngagements respectsAnyIndustrialExpenseApportionmentAgreement : Prop) : Prop :=
  netOperationOrLeaseProceedsOrAlienationProceeds ∧
    appliedToCoveredFormerMunicipalEngagements ∧ respectsAnyIndustrialExpenseApportionmentAgreement

/-- C-11.2, s. 8.6. -/
def LegacyDebtCostSplit8_6
    (cityAdoptsSplit statutoryExclusion : Prop) (expense eligibleFormerRevenue totalRelevantFormerRevenue formerTerritoryShare : Nat) : Prop :=
  cityAdoptsSplit ∧
    ¬ statutoryExclusion ∧ 0 < totalRelevantFormerRevenue ∧ eligibleFormerRevenue ≤ totalRelevantFormerRevenue ∧ formerTerritoryShare * totalRelevantFormerRevenue = expense * eligibleFormerRevenue

/-- C-11.2, s. 9. -/
def SpecialProvisionOrder9
    (governmentActedByOrder provisionGovernedFormerMunicipalityOnDecember312001 applicableToTerritorySpecified : Prop) : Prop :=
  governmentActedByOrder ∧
    provisionGovernedFormerMunicipalityOnDecember312001 ∧ applicableToTerritorySpecified

/-- C-11.2, s. 10. -/
def BoroughCount10 : Nat :=
  3

/-- C-11.2, s. 11. -/
def Administration11
    (cityCouncilExecutiveCommitteeOrBoroughCouncil powerAllocatedUnderCharter : Prop) : Prop :=
  cityCouncilExecutiveCommitteeOrBoroughCouncil ∧ powerAllocatedUnderCharter

/-- C-11.2, s. 12. -/
def BoroughDeemedCouncil12
    (forBoroughJurisdiction conflictingCharterOrSection9OrderRule : Prop) : Prop :=
  forBoroughJurisdiction ∧ ¬ conflictingCharterOrSection9OrderRule

/-- C-11.2, s. 13. -/
def CityCouncilComposition13 (mayorIncluded : Prop) (councillors : Nat) : Prop :=
  mayorIncluded ∧ councillors = 15

/-- C-11.2, s. 15. -/
def BoroughRepresentation15 (councillorCountMatchesScheduleB : Prop) : Prop :=
  councillorCountMatchesScheduleB

/-- C-11.2, s. 16. -/
def BoroughCouncilMembership16 (councillorRepresentsBoroughInCityCouncil : Prop) : Prop :=
  councillorRepresentsBoroughInCityCouncil

/-- C-11.2, s. 17. -/
def DesignationOfBoroughChair17 (boroughCouncilDesignates selectedFromAmongMembers : Prop) : Prop :=
  boroughCouncilDesignates ∧ selectedFromAmongMembers

/-- C-11.2, s. 18. -/
def CityMayDesignateChair18
    (generalElectionOrChairVacancy boroughUnableToDesignateByFirstRegularMeeting : Prop) : Prop :=
  generalElectionOrChairVacancy ∧ boroughUnableToDesignateByFirstRegularMeeting

/-- C-11.2, s. 18.1. -/
def ChairOrdinaryTermYears18_1 : Nat :=
  2

/-- C-11.2, s. 20. -/
def ExecutiveComposition20
    (mayorIncluded othersDesignatedByMayorFromCouncil allBoroughsRepresented : Prop) (designatedMembers : Nat) : Prop :=
  mayorIncluded ∧
    othersDesignatedByMayorFromCouncil ∧ allBoroughsRepresented ∧ designatedMembers = 5

/-- C-11.2, s. 21. -/
def ExecutiveChairAndDeputy21
    (chairIsMayorOrMayorDesignatedMember viceChairDesignatedByMayorFromMembers : Prop) : Prop :=
  chairIsMayorOrMayorDesignatedMember ∧ viceChairDesignatedByMayorFromMembers

/-- C-11.2, s. 22. -/
def ExecutiveResignation22 (signedWrittenNoticeReceivedByClerk effectiveDateReached : Prop) : Prop :=
  signedWrittenNoticeReceivedByClerk ∧ effectiveDateReached

/-- C-11.2, s. 23. -/
def ExecutiveMeetingLocationAndTime23
    (regularMeeting termsFollowInternalBylaws termsFixedByChair : Prop) : Prop :=
  (regularMeeting ∧ termsFollowInternalBylaws) ∨ (¬ regularMeeting ∧ termsFixedByChair)

/-- C-11.2, s. 24. -/
def ExecutiveChairDuties24 (convenes presides ensuresProperConduct : Prop) : Prop :=
  convenes ∧ presides ∧ ensuresProperConduct

/-- C-11.2, s. 25. -/
def ViceChairPresides25 (chairUnable chairVacancy requestedByChair : Prop) : Prop :=
  chairUnable ∨ chairVacancy ∨ requestedByChair

/-- C-11.2, s. 26. -/
def RemoteMemberDeemedPresent26
    (participatesThroughElectronicMeans everyoneCanHearClearlyAndIntelligibly : Prop) : Prop :=
  participatesThroughElectronicMeans ∧ everyoneCanHearClearlyAndIntelligibly

/-- C-11.2, s. 27. -/
def ExecutiveMeetingPublic27
    (bylawsRequirePublicSitting committeeDecidesPublicSitting : Prop) : Prop :=
  bylawsRequirePublicSitting ∨ committeeDecidesPublicSitting

/-- C-11.2, s. 28. -/
def ExecutiveMeetingQuorum28 (present totalMembers : Nat) : Prop :=
  present ≤ totalMembers ∧ totalMembers < 2 * present

/-- C-11.2, s. 29. -/
def MayorCastingVote29 (votesTied mayorVotedAndVotePartOfTie : Prop) : Prop :=
  votesTied ∧ mayorVotedAndVotePartOfTie

/-- C-11.2, s. 30. -/
def ExecutiveSimpleMajority30 (votesFor votesAgainst : Nat) : Prop :=
  votesAgainst < votesFor

/-- C-11.2, s. 31. -/
def ExecutiveCommitteeContract31 (expenditureCents section29ThresholdCents : Nat) : Prop :=
  expenditureCents < section29ThresholdCents

/-- C-11.2, s. 32. -/
def CouncilDelegatesToExecutive32
    (withinCouncilJurisdiction prescribedByInternalManagementBylaw legallyNondelegablePower : Prop) : Prop :=
  withinCouncilJurisdiction ∧ prescribedByInternalManagementBylaw ∧ ¬ legallyNondelegablePower

/-- C-11.2, s. 33. -/
def ExecutiveDelegationBylaw33
    (allowedByCityInternalBylaws executiveBylawDelegatesToOfficerOrEmployee conditionsAndProceduresSpecified : Prop) : Prop :=
  allowedByCityInternalBylaws ∧
    executiveBylawDelegatesToOfficerOrEmployee ∧ conditionsAndProceduresSpecified

/-- C-11.2, s. 34. -/
def DelegationChangeVote34 (votesFor memberVotes : Nat) : Prop :=
  0 < memberVotes ∧ votesFor ≤ memberVotes ∧ 2 * memberVotes ≤ 3 * votesFor

/-- C-11.2, s. 36. -/
def DistrictCount36 (resultingCouncillorsPerBoroughMatchScheduleB : Prop) : Prop :=
  resultingCouncillorsPerBoroughMatchScheduleB

/-- C-11.2, s. 40. -/
def CityIsEmployer40 (officerOrEmployeeOfCity assignedToCityOrBoroughResponsibilities : Prop) : Prop :=
  officerOrEmployeeOfCity ∧ assignedToCityOrBoroughResponsibilities

/-- C-11.2, s. 41. -/
def BoroughStaffManagement41
    (employeeAssignedToBorough assignmentOrDisciplineMatter involvesDismissal : Prop) : Prop :=
  employeeAssignedToBorough ∧ assignmentOrDisciplineMatter ∧ ¬ involvesDismissal

/-- C-11.2, s. 42. -/
def BoroughStaffingPriority42
    (boroughEmployee meetsApplicableReassignmentOrSelectionCriteria staffingOrRecall : Prop) : Prop :=
  boroughEmployee ∧ meetsApplicableReassignmentOrSelectionCriteria ∧ staffingOrRecall

/-- C-11.2, s. 43. -/
def BoroughCollectiveBargaining43
    (overtimeSchedulingVacationOrHolidayMatter excludedPayDurationOrQuantity : Prop) : Prop :=
  overtimeSchedulingVacationOrHolidayMatter ∧ ¬ excludedPayDurationOrQuantity

/-- C-11.2, s. 44. -/
def BoroughBargainingNotice44
    (identifiesTopicsUnder43 noticeToCityAndCertifiedAssociation : Prop) (daysAfterReceiptOrDeemedReceipt : Nat) : Prop :=
  identifiesTopicsUnder43 ∧
    noticeToCityAndCertifiedAssociation ∧ daysAfterReceiptOrDeemedReceipt ≤ 30

/-- C-11.2, s. 45. -/
def StrikeOrLockoutBar45 (strikeOrLockout concernsMatterUnder43 : Prop) : Prop :=
  strikeOrLockout ∧ concernsMatterUnder43

/-- C-11.2, s. 46. -/
def BoroughClausesBindCity46
    (negotiatedAndAgreedByBoroughCouncilAndCertifiedAssociation : Prop) : Prop :=
  negotiatedAndAgreedByBoroughCouncilAndCertifiedAssociation

/-- C-11.2, s. 47. -/
def BoroughAgreementFiling47
    (agreementConcernsSection43 filedWithMinisterUnderLabourCode72Paragraph1 : Prop) : Prop :=
  agreementConcernsSection43 ∧ filedWithMinisterUnderLabourCode72Paragraph1

/-- C-11.2, s. 48. -/
def MediatorArbitratorRequest48
    (noAgreementOnSection43Matter onePartyRequestsAppointment : Prop) : Prop :=
  noAgreementOnSection43Matter ∧ onePartyRequestsAppointment

/-- C-11.2, s. 49. -/
def MediationProcess49 (attemptsSettlement meetsPartiesOrOffersObservationsIfRefusal : Prop) : Prop :=
  attemptsSettlement ∧ meetsPartiesOrOffersObservationsIfRefusal

/-- C-11.2, s. 50. -/
def ArbitrationRequest50
    (disagreementPersists partyRequestsRuling : Prop) (daysAfterAppointment : Nat) : Prop :=
  disagreementPersists ∧ partyRequestsRuling ∧ 60 ≤ daysAfterAppointment

/-- C-11.2, s. 51. -/
def MediatorReviewBar51
    (againstMediatorArbitratorUnder48 judicialReviewOrProvisionalRemedy jurisdictionQuestion : Prop) : Prop :=
  againstMediatorArbitratorUnder48 ∧ judicialReviewOrProvisionalRemedy ∧ ¬ jurisdictionQuestion

/-- C-11.2, s. 52. -/
def VoluntaryCollectiveClauseRevision52
    (boroughAndCertifiedAssociationAgree concernsSection43Matter negotiationGivesRiseToDispute : Prop) : Prop :=
  boroughAndCertifiedAssociationAgree ∧ concernsSection43Matter ∧ ¬ negotiationGivesRiseToDispute

/-- C-11.2, s. 53. -/
def ArtsCouncilEstablished53 (cityCouncilEstablishesByBylaw : Prop) : Prop :=
  cityCouncilEstablishesByBylaw

end QuebecLaw.LevisCharter.Provisions001To060
