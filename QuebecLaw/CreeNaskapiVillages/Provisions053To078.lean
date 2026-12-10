namespace QuebecLaw.CreeNaskapiVillages.Provisions053To078

-- V-5.1 s. 31, selected municipal adaptations
def municipalWrittenNoticeComplies (publicNotice : Bool)
    (written published notified : Prop) : Prop :=
  written ∧ (if publicNotice then published else notified)

def absenteeNoticeAgentAppointmentComplies (entitledRecipient absentFromDefinedLand
    representativeResidesInDefinedLand specialNoticeFiledAtCouncilOffice : Prop) : Prop :=
  entitledRecipient ∧ absentFromDefinedLand ∧ representativeResidesInDefinedLand ∧
    specialNoticeFiledAtCouncilOffice

def absenteeNoticeMustBeServedOnAgent (addressedToAbsentee validResidentAgentAppointed : Prop) :
    Prop :=
  addressedToAbsentee ∧ validResidentAgentAppointed

def specialNoticeMayBeOmitted (absent noAgent noFiledWrittenAddress : Prop) : Prop :=
  absent ∧ noAgent ∧ noFiledWrittenAddress

def municipalPublicNoticePublicationComplies (postedAtCouncilOffice : Prop) : Prop :=
  postedAtCouncilOffice

def publicNoticeDefaultTimingComplies (clearDays : Nat) (otherStatutoryRule : Prop) : Prop :=
  ¬ otherStatutoryRule → 7 ≤ clearDays

def publicNoticeBindsAffectedPerson (affectedByPublicNotice : Prop) : Prop :=
  affectedByPublicNotice

def councilQuestionSubmissionComplies (eligibleRequesters : Nat)
    (questionWithinCouncilDecisionPower councilOwnMotion resolutionDefinesQuestion
      adaptedSection399Ballot : Prop) : Prop :=
  questionWithinCouncilDecisionPower ∧ (councilOwnMotion ∨ 20 ≤ eligibleRequesters) ∧
    resolutionDefinesQuestion ∧ adaptedSection399Ballot

def councilInstrumentQuashingGate (coveredCouncilInstrument illegality
    superiorCourtProperDistrict adaptedProcedureAndDeadline : Prop) : Prop :=
  coveredCouncilInstrument ∧ illegality ∧ superiorCourtProperDistrict ∧ adaptedProcedureAndDeadline

-- V-5.1 s. 32, adapted municipal sections 398–400
def municipalFineCap (legalPerson repeatOffence : Bool) : Nat :=
  if repeatOffence then (if legalPerson then 4000 else 2000)
  else (if legalPerson then 2000 else 1000)

def municipalFineBylawAmountComplies (amount : Nat) (legalPerson repeatOffence : Bool)
    (actAlreadyPrescribesPenalty offenceWithinMunicipalCompetence : Prop) : Prop :=
  ¬ actAlreadyPrescribesPenalty ∧ offenceWithinMunicipalCompetence ∧
    amount ≤ municipalFineCap legalPerson repeatOffence

def pollScheduleComplies (pollDays daysInPollWindow daysFromBylawPassage openingHour
    consecutiveOpenHours : Nat) (accessibleSiteWithinDefinedTerritory : Prop) : Prop :=
  1 ≤ pollDays ∧ pollDays ≤ 2 ∧ daysInPollWindow ≤ 7 ∧ daysFromBylawPassage ≤ 90 ∧
    7 ≤ openingHour ∧ 10 ≤ consecutiveOpenHours ∧ consecutiveOpenHours ≤ 12 ∧
    accessibleSiteWithinDefinedTerritory

def pollNoticesComply (daysBeforeGeneralNotice daysBeforeEntityNotice : Nat)
    (generalNoticeComplete entityApprovalRequired entityNoticeComplete : Prop) : Prop :=
  15 ≤ daysBeforeGeneralNotice ∧ generalNoticeComplete ∧
    (entityApprovalRequired → 7 ≤ daysBeforeEntityNotice ∧ entityNoticeComplete)

def entityPollRepresentativeQualified (filingDaysBefore : Nat)
    (boardResolution qualifiedNaturalPerson employeeDirectorOrMember : Prop) : Prop :=
  3 ≤ filingDaysBefore ∧ boardResolution ∧ qualifiedNaturalPerson ∧ employeeDirectorOrMember

def pollDefaultMajorityApproval (yesVotes noVotes : Nat) (mayorBreaksTieInFavour : Prop) : Prop :=
  noVotes < yesVotes ∨ (yesVotes = noVotes ∧ mayorBreaksTieInFavour)

def memberOnlyPollComplies (memberOnlyApproval followsCouncilBylawProcedure : Prop) : Prop :=
  memberOnlyApproval → followsCouncilBylawProcedure

-- V-5.1 s. 33, adapted municipal sections 411 and 422
def bylawQuashingApplicationGate (monthsAfterCommencement : Nat)
    (memberOrResident adultIfNaturalPerson petitionInOwnName illegality
      superiorCourtProperDistrict : Prop) : Prop :=
  monthsAfterCommencement ≤ 3 ∧ memberOrResident ∧ adultIfNaturalPerson ∧ petitionInOwnName ∧
    illegality ∧ superiorCourtProperDistrict

def interlocutoryBylawQuashingAppealBarred (coveredRulingDuringProceeding : Prop) : Prop :=
  coveredRulingDuringProceeding

def interlocutoryRulingMayBeRevisedWithFinalAppeal (coveredRuling objectionTaken finalAppeal :
    Prop) : Prop :=
  coveredRuling ∧ objectionTaken ∧ finalAppeal

def finalMunicipalJudgmentAppealAvailable (finalSuperiorCourtJudgment coveredSubject : Prop) :
    Prop :=
  finalSuperiorCourtJudgment ∧ coveredSubject

-- V-5.1 ss. 34–36, adapted municipal sections 426, 427 and 429
def zoningApprovalThreshold (adultMembers adultVoters votesFor : Nat) : Prop :=
  votesFor ≤ adultVoters ∧ adultVoters ≤ adultMembers ∧ adultMembers ≤ 2 * adultVoters ∧
    adultVoters < 2 * votesFor

def remedialLotWorkAvailable (requiredWork inaccessibleUnrepresentedOwnerOrOccupant
    directedPartyRefusedOrNeglected inabilityForWantOfMeans : Prop) : Prop :=
  requiredWork ∧ (inaccessibleUnrepresentedOwnerOrOccupant ∨ directedPartyRefusedOrNeglected ∨
    inabilityForWantOfMeans)

def roadWidthComplies (metres : Nat) (exceptionalMinisterPermission : Prop) : Prop :=
  12 ≤ metres ∨ (9 ≤ metres ∧ exceptionalMinisterPermission)

def streetClosingBylawCommencementGate (commissionApproved indemnityApplicable indemnityProvided :
    Prop) : Prop :=
  commissionApproved ∧ (indemnityApplicable → indemnityProvided)

-- V-5.1 ss. 37–38, adapted municipal sections 429a, 433–436 and 442
def transportInstrumentCommencementGate (coveredTransportInstrument transportMinisterApproved :
    Prop) : Prop :=
  coveredTransportInstrument → transportMinisterApproved

def waterSupplyBylawPower (territorialSupply coveredWorksOrEquipment : Prop) : Prop :=
  territorialSupply ∧ coveredWorksOrEquipment

def waterworksTerritorialGate (distanceOutsideKm : Nat)
    (inMunicipality governmentApproval : Prop) : Prop :=
  inMunicipality ∨ (distanceOutsideKm ≤ 50 ∧ governmentApproval)

def waterworksOutsidePropertyAcquisitionGate (distanceOutsideKm : Nat)
    (authorizedWaterworksPurpose coveredImmovableServitudeOrUsufruct : Prop) : Prop :=
  distanceOutsideKm ≤ 50 ∧ authorizedWaterworksPurpose ∧ coveredImmovableServitudeOrUsufruct

def waterworksExpropriationGate (coveredAcquisition rightOfWayOrServitudeNeeded
    amicableArrangementFailed authorizedBySection605AndFollowing : Prop) : Prop :=
  (coveredAcquisition ∨ rightOfWayOrServitudeNeeded) ∧ amicableArrangementFailed ∧
    authorizedBySection605AndFollowing

def waterChargesPower (concernsSupplementaryWaterRate waterUsageMeterCharges : Prop) : Prop :=
  concernsSupplementaryWaterRate ∨ waterUsageMeterCharges

end QuebecLaw.CreeNaskapiVillages.Provisions053To078
