namespace QuebecLaw.MunicipalElections.Provisions041To080

/-- E-2.2, s. 37. -/
def CommissionReviewBar37
    (commissionOrMemberOrEmployeeActingInDuties judicialReviewOrInjunction jurisdictionQuestion : Prop) : Prop :=
  commissionOrMemberOrEmployeeActingInDuties ∧ judicialReviewOrInjunction ∧ ¬ jurisdictionQuestion

/-- E-2.2, s. 38. -/
def CommissionDocumentAccess38
    (commissionOrMemberOrEmployee actingInDuties documentHeldByMunicipality : Prop) : Prop :=
  commissionOrMemberOrEmployee ∧ actingInDuties ∧ documentHeldByMunicipality

/-- E-2.2, s. 39. -/
def CommissionMemberDesignation39
    (commissionMember designatedByChair powerOrDutyIndicatedByChair : Prop) : Prop :=
  commissionMember ∧ designatedByChair ∧ powerOrDutyIndicatedByChair

/-- E-2.2, s. 40. -/
def Delegation40
    (personDesignated powerOrDutyIdentified instrumentPublishedInGazette : Prop) (population : Nat) : Prop :=
  personDesignated ∧ powerOrDutyIdentified ∧ instrumentPublishedInGazette ∧ population < 20000

/-- E-2.2, s. 40.1. -/
def MaintainingDistrictsApplication40_1
    (compliantWithCoreDistrictRules appliedForCommissionConfirmation followingGeneralElection : Prop) : Prop :=
  compliantWithCoreDistrictRules ∧ appliedForCommissionConfirmation ∧ followingGeneralElection

/-- E-2.2, s. 40.2. -/
def MaintainingDistrictsApplicationTiming40_2
    (beforeMarch15OfPrecedingYear section12_1DocumentListsElectorsByDistrict : Prop) : Prop :=
  beforeMarch15OfPrecedingYear ∧ section12_1DocumentListsElectorsByDistrict

/-- E-2.2, s. 40.3. -/
def MaintenanceNotice40_3
    (commissionConfirmsEligibility localGeneralCirculationNewspaper requiredNoticeContents : Prop) (daysAfterDecisionTransmission : Nat) : Prop :=
  commissionConfirmsEligibility ∧
    localGeneralCirculationNewspaper ∧ requiredNoticeContents ∧ daysAfterDecisionTransmission ≤ 15

/-- E-2.2, s. 40.4. -/
def DistrictMaintenanceObjection40_4
    (elector sendsWrittenObjectionToClerk : Prop) (daysAfterPublication : Nat) : Prop :=
  elector ∧ sendsWrittenObjectionToClerk ∧ daysAfterPublication ≤ 15

/-- E-2.2, s. 40.5. -/
def MustRedivide40_5 (timelyObjections section18Threshold : Nat) : Prop :=
  section18Threshold ≤ timelyObjections

/-- E-2.2, s. 40.6. -/
def MaintenanceEffective40_6
    (timelyObjections section18Threshold daysAfterObjectionPeriodExpiry : Nat) : Prop :=
  timelyObjections < section18Threshold ∧ 1 ≤ daysAfterObjectionPeriodExpiry

/-- E-2.2, s. 40.7. -/
def MaintainedDistrictApplies40_7
    (firstGeneralElectionAfterMaintenance laterByElectionBeforeSecondGeneralElection : Prop) : Prop :=
  firstGeneralElectionAfterMaintenance ∨ laterByElectionBeforeSecondGeneralElection

/-- E-2.2, s. 40.8. -/
def DistrictProcedureCrossReference40_8
    (appliesToDistrictMaintenanceDivision listedIn36_1Through40 : Prop) : Prop :=
  appliesToDistrictMaintenanceDivision ∧ listedIn36_1Through40

/-- E-2.2, s. 41. -/
def WardMaintenance41 (districtDivisionNotRequired wardsExistingDecember311987 : Prop) : Prop :=
  districtDivisionNotRequired ∧ wardsExistingDecember311987

/-- E-2.2, s. 41.1. -/
def WardBoundaryOrder41_1
    (municipalBoundaryChanged onlyTerritorialAdditionByAnnexation ministerOrders newAffectedWardDescription applicableDurationStated : Prop) : Prop :=
  municipalBoundaryChanged ∧
    ¬ onlyTerritorialAdditionByAnnexation ∧ ministerOrders ∧ newAffectedWardDescription ∧ applicableDurationStated

/-- E-2.2, s. 41.2. -/
def OrderCommencement41_2 (gazettePublication : Nat) (statedLaterDate : Option Nat) : Nat :=
  max gazettePublication (statedLaterDate.getD gazettePublication)

/-- E-2.2, s. 41.3. -/
def MunicipalPublicNotice41_3 (orderPublished clerkGivesPromptLocalPublicNotice : Prop) : Prop :=
  orderPublished ∧ clerkGivesPromptLocalPublicNotice

/-- E-2.2, s. 42. -/
def DistrictCouncil42 (mayorIncluded exactlyOneCouncillorPerDistrict : Prop) : Prop :=
  mayorIncluded ∧ exactlyOneCouncillorPerDistrict

/-- E-2.2, s. 43. -/
def WardCouncil43 (mayorIncluded prescribedCouncillorsForEachWard : Prop) : Prop :=
  mayorIncluded ∧ prescribedCouncillorsForEachWard

/-- E-2.2, s. 44. -/
def UndividedCouncilDefault44 (territoryNotDivided mayorIncluded : Prop) (councillors : Nat) : Prop :=
  territoryNotDivided ∧ mayorIncluded ∧ councillors = 6

/-- E-2.2, s. 44.1. -/
def FourCouncillorBylaw44_1
    (territoryNotDivided councilPassedBylaw adoptedByDecember31OfPrecedingYear : Prop) (population : Nat) : Prop :=
  territoryNotDivided ∧
    councilPassedBylaw ∧ adoptedByDecember31OfPrecedingYear ∧ population < 2000

/-- E-2.2, s. 45. -/
def MinisterSetsCouncillorCount45
    (territoryNotDivided municipalityApplied ministerFixesCount : Prop) : Prop :=
  territoryNotDivided ∧ municipalityApplied ∧ ministerFixesCount

/-- E-2.2, s. 46. -/
def SeatNumberingRequired46 (territoryNotDivided wardWithMultipleCouncillors : Prop) : Prop :=
  territoryNotDivided ∨ wardWithMultipleCouncillors

/-- E-2.2, s. 47. -/
def MunicipalElector47
    (adult canadianCitizen disqualifiedUnder53 disqualifiedByCivilCode288 localDomicile sixMonthsDomiciledInQuebec qualifyingLocalOwnershipOrBusinessOccupancy : Prop) (propertyTenureDays : Nat) : Prop :=
  adult ∧
    canadianCitizen ∧ ¬ disqualifiedUnder53 ∧ ¬ disqualifiedByCivilCode288 ∧ ((localDomicile ∧ sixMonthsDomiciledInQuebec) ∨ (qualifyingLocalOwnershipOrBusinessOccupancy ∧ 45 ≤ propertyTenureDays))

/-- E-2.2, s. 48. -/
def DeemedDomicileChange48
    (leftQuebecPrincipalEstablishmentForMoreThanOneYear worksOutsideQuebecForQuebecOrCanada : Prop) : Prop :=
  leftQuebecPrincipalEstablishmentForMoreThanOneYear ∧ ¬ worksOutsideQuebecForQuebecOrCanada

/-- E-2.2, s. 49. -/
def DomicileRetainedDespiteDetention49 (detainedPerson : Prop) : Prop :=
  detainedPerson

/-- E-2.2, s. 50. -/
def AlternativeDomicileChoice50
    (temporarilyAwayForWorkOrStudyOrQualifyingCareFacility appliedDuringListRevision stillResidesAtChosenPlace revoked : Prop) : Prop :=
  temporarilyAwayForWorkOrStudyOrQualifyingCareFacility ∧
    appliedDuringListRevision ∧ stillResidesAtChosenPlace ∧ ¬ revoked

/-- E-2.2, s. 51. -/
def OwnershipDetermination51
    (determiningImmovableOwnership civilCodeOpposabilityRulesApplied : Prop) : Prop :=
  determiningImmovableOwnership ∧ civilCodeOpposabilityRulesApplied

/-- E-2.2, s. 52. -/
def MayVote52
    (electorAtVoting advanceVoterSoleShortfallAgeAndAdultByPollingDay enteredOnList authorizedAndAdmittedUnder219 : Prop) : Prop :=
  (electorAtVoting ∨ advanceVoterSoleShortfallAgeAndAdultByPollingDay) ∧
    (enteredOnList ∨ authorizedAndAdmittedUnder219)

/-- E-2.2, s. 53. -/
def CorruptPracticeDisqualification53
    (convictedOfListedCorruptPractice withinFiveYearsFromFinalConviction : Prop) : Prop :=
  convictedOfListedCorruptPractice ∧ withinFiveYearsFromFinalConviction

/-- E-2.2, s. 54. -/
def MayEnterElectorList54
    (electorNowOrOnPollingDay registeringAsCoOwnerOrCoOccupant designatedUnder55 : Prop) : Prop :=
  electorNowOrOnPollingDay ∧ (registeringAsCoOwnerOrCoOccupant → designatedUnder55)

/-- E-2.2, s. 55. -/
def CoOwnerOrOccupantDesignation55
    (eligibleGroupMember powerOfAttorneySigned noHigherRankingCapacity : Prop) (signers eligibleGroupSize : Nat) : Prop :=
  eligibleGroupMember ∧
    powerOfAttorneySigned ∧ noHigherRankingCapacity ∧ signers ≤ eligibleGroupSize ∧ eligibleGroupSize < 2 * signers

/-- E-2.2, s. 55.1. -/
def PollListDocumentDeadline55_1
    (municipalityReceivedRequiredSignedWritingOrPowerOfAttorney transmittedToReturningOfficer : Prop) (daysBeforePollingDay : Nat) : Prop :=
  municipalityReceivedRequiredSignedWritingOrPowerOfAttorney ∧
    transmittedToReturningOfficer ∧ 35 ≤ daysBeforePollingDay

/-- E-2.2, s. 55.2. -/
def UnlistedOwnersNotice55_2
    (beforeSeptember1OfGeneralElectionYear sentToUnlistedImmovableOwners includesSection56ParticularsAndBothForms : Prop) : Prop :=
  beforeSeptember1OfGeneralElectionYear ∧
    sentToUnlistedImmovableOwners ∧ includesSection56ParticularsAndBothForms

/-- E-2.2, s. 56. -/
def PublicRegistrationNotice56
    (returningOfficerGivesNotice requiredContentsAndInvitations : Prop) (daysBeforePollingDay : Nat) : Prop :=
  returningOfficerGivesNotice ∧ requiredContentsAndInvitations ∧ 22 ≤ daysBeforePollingDay

/-- E-2.2, s. 57. -/
def UniqueVoterListing57 (entriesForSamePerson : Nat) : Prop :=
  entriesForSamePerson ≤ 1

/-- E-2.2, s. 58. -/
def RegistrationCapacityRank58
    (domiciled soleOwner soleOccupant coOwner coOccupant : Bool) : Option Nat :=
  if domiciled then some 1 else if soleOwner then some 2 else if soleOccupant then some 3 else if coOwner then some 4 else if coOccupant then some 5 else none

/-- E-2.2, s. 59. -/
def DividedAreaVoteEntitlement59 (listedInDistrictOrWard : Prop) : Prop :=
  listedInDistrictOrWard

/-- E-2.2, s. 60. -/
def UndividedAreaVoteEntitlement60 (listedInUndividedMunicipality : Prop) : Prop :=
  listedInUndividedMunicipality

/-- E-2.2, s. 61. -/
def CouncilEligibility61 (entitledToElectorList residesInMunicipality : Prop) : Prop :=
  entitledToElectorList ∧ residesInMunicipality

/-- E-2.2, s. 62. -/
def OfficeBasedIneligibility62 (holdsListedDisqualifyingOffice : Prop) : Prop :=
  holdsListedDisqualifyingOffice

end QuebecLaw.MunicipalElections.Provisions041To080
