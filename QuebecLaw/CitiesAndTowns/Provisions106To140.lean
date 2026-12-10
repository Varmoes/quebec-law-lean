namespace QuebecLaw.CitiesAndTowns.Provisions106To140

def MayorInformationDuty55 (requestedByLieutenantGovernorOrMinister concernsMunicipalLawExecution
    otherInformationAvailable councilConcurs : Prop) : Prop :=
  requestedByLieutenantGovernorOrMinister ∧
    (concernsMunicipalLawExecution ∨ otherInformationAvailable ∧ councilConcurs)

def ActingMayorAppointment56 (councillor appointedByCouncil periodSetByCouncil : Prop) : Prop :=
  councillor ∧ appointedByCouncil ∧ periodSetByCouncil

def ActingMayorPowers56 (dulyAppointed actingPeriodActive mayorOutsideMunicipality
    mayorUnableToPerformDuties : Prop) : Prop :=
  dulyAppointed ∧ actingPeriodActive ∧ (mayorOutsideMunicipality ∨ mayorUnableToPerformDuties)

def FullPowersDespiteConflict56 (dulyAppointed actingPeriodActive provisionalIncapacityUnder312_1 :
    Prop) : Prop :=
  dulyAppointed ∧ actingPeriodActive ∧ provisionalIncapacityUnder312_1

def ActingMayorFillsVacancy57 (holdsActingOffice mayorOfficeVacant : Prop) : Prop :=
  holdsActingOffice ∧ mayorOfficeVacant

/-- Section 57.1 preserves the section 52 exception for Laval and Hull, subject to section 3. -/
def MayoralProvisionApplies57_1 (sectionNumber : Nat)
    (municipalityGovernedByAct isLavalOrHull section3OverridesException : Prop) : Prop :=
  52 ≤ sectionNumber ∧ sectionNumber ≤ 57 ∧ municipalityGovernedByAct ∧
    (sectionNumber = 52 ∧ isLavalOrHull → section3OverridesException)

def HistoricPensionEligibility66 (population creditedCouncilYears bylawAdoptionDateYYYYMMDD : Nat)
    (applicablePensionBylaw ceasedOfficeAfterJanuary1OfBylawYear contributionConditionMet : Prop) :
    Prop :=
  50000 ≤ population ∧ 12 ≤ creditedCouncilYears ∧ bylawAdoptionDateYYYYMMDD ≤ 19741212 ∧
    applicablePensionBylaw ∧ ceasedOfficeAfterJanuary1OfBylawYear ∧ contributionConditionMet

/-- Whole-dollar annual pension. Each mayoral year or part of a year is a credited year. -/
def AnnualPensionDollars66 (creditedMayoralYears : Nat) : Nat :=
  min 5000 (1500 + 500 * creditedMayoralYears)

def PensionPaymentSuspended66 (currentlyHoldsMunicipalityRemuneratedPosition : Prop) : Prop :=
  currentlyHoldsMunicipalityRemuneratedPosition

def VoteOrActProtected67 (voteOrParticipationByUnlawfulMayorOrCouncillor
    unlawfulOfficeIsSoleGround : Prop) : Prop :=
  voteOrParticipationByUnlawfulMayorOrCouncillor ∧ unlawfulOfficeIsSoleGround

def CommitteeSummons69 (municipalInterestRequiresQualifyingInquiry competentCommittee
    chairSignedSummons : Prop) : Prop :=
  municipalInterestRequiresQualifyingInquiry ∧ competentCommittee ∧ chairSignedSummons

def DocumentProduction69 (specifiedInSummons relevant inPossessionOrControl
    committeeDeemsExpedient : Prop) : Prop :=
  specifiedInSummons ∧ relevant ∧ inPossessionOrControl ∧ committeeDeemsExpedient

def NoncomplianceFine69 (qualifyingNeglectOrRefusal : Prop) (fineDollars : Nat) : Prop :=
  qualifyingNeglectOrRefusal ∧ fineDollars ≤ 40

def CommitteeReportEffective70 (committeeAppointedUnder70 signedByChairOrMemberMajority
    ratifiedOrAdoptedByCouncil : Prop) : Prop :=
  committeeAppointedUnder70 ∧ signedByChairOrMemberMajority ∧ ratifiedOrAdoptedByCouncil

def NonCouncilMemberRemuneration70_0_1 (memberIsNotCouncillor lawPermitsNonCouncilMembers
    authorizedByBylaw amountBasedOnAttendance : Prop) : Prop :=
  memberIsNotCouncillor ∧ lawPermitsNonCouncilMembers ∧ authorizedByBylaw ∧ amountBasedOnAttendance

def ExecutiveCommitteeCreation70_1 (councillorCount votesInFavour totalVotes : Nat)
    (createdByBylaw : Prop) : Prop :=
  12 ≤ councillorCount ∧ 0 < totalVotes ∧ votesInFavour ≤ totalVotes ∧ 2 * totalVotes ≤ 3 * votesInFavour ∧ createdByBylaw

def ExecutiveCommitteeComposition70_2 (designatedCouncillorCount : Nat)
    (includesMayor councillorsDesignatedByMayor : Prop) : Prop :=
  includesMayor ∧ councillorsDesignatedByMayor ∧
    2 ≤ designatedCouncillorCount ∧ designatedCouncillorCount ≤ 4

def ExecutiveCommitteeViceChairActs70_2 (viceChairAppointedByMayorFromCommittee
    chairUnableToAct chairOfficeVacant : Prop) : Prop :=
  viceChairAppointedByMayorFromCommittee ∧ (chairUnableToAct ∨ chairOfficeVacant)

end QuebecLaw.CitiesAndTowns.Provisions106To140
