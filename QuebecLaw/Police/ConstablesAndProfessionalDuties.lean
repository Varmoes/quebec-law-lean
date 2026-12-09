namespace QuebecLaw.Police

def constableMissionCoversStatutoryOrMunicipalOffence (withinAppointmentJurisdiction : Bool) :
    Bool := withinAppointmentJurisdiction

def constableHasPeaceOfficerStatus (withinDeedLimits : Bool) : Bool := withinDeedLimits

def constableAgencyDisplacedForThirdPartyCivilLiabilityByPeaceOfficerRole : Bool := false

def ministerConstableDeedContentsComply (statesPeaceOfficerPower conditions territory term : Bool) :
    Bool := statesPeaceOfficerPower && conditions && territory && term

def municipalEmergencyConstableAppointmentAvailable (authorizingBylaw emergency : Bool)
    (days : Nat) : Bool := authorizingBylaw && emergency && days ≤ 7

def municipalAnnualConstableAppointmentAvailable (currentCouncilBylaw bothMinisterialApprovals :
    Bool) (months : Nat) : Bool :=
  currentCouncilBylaw && bothMinisterialApprovals && months ≤ 4

def constableAppointmentCopyAndOathAttestationMustBeSentWithoutDelay : Bool := true

def ministerMayDismissSpecialConstable (appointedByMinister appointedByMayor : Bool) : Bool :=
  appointedByMinister || appointedByMayor

def constableCredentialProductionRequired (exercisingFunctions requested : Bool) : Bool :=
  exercisingFunctions && requested

inductive PoliceIdentificationAndEquipmentRegulationTopic where
  | deedOrCredential | uniform | equipmentAndUse | vehicleEquipmentOrIdentification
  deriving DecidableEq

def policeIdentificationAndEquipmentRegulationTopics : List PoliceIdentificationAndEquipmentRegulationTopic :=
  [.deedOrCredential, .uniform, .equipmentAndUse, .vehicleEquipmentOrIdentification]

inductive PoliceAwardRegulationTopic where
  | decorationOrCitation | circumstances | procedure | eligibleClass
  deriving DecidableEq

def policeAwardRegulationTopics : List PoliceAwardRegulationTopic :=
  [.decorationOrCitation, .circumstances, .procedure, .eligibleClass]

inductive PoliceRecordRegulationTopic where
  | recordsToKeep | formsToUse | informationToRecord
  deriving DecidableEq

def policeRecordRegulationTopics : List PoliceRecordRegulationTopic :=
  [.recordsToKeep, .formsToUse, .informationToRecord]

def section115BasicConstableHiringRequirementsMet (canadianCitizen goodMoralCharacter
    disqualifyingFindingOfGuilt : Bool) : Bool :=
  canadianCitizen && goodMoralCharacter && !disqualifyingFindingOfGuilt

def section115PoliceHiringRequirementsMet (policeServicesMergerMember canadianCitizen
    goodMoralCharacter disqualifyingFindingOfGuilt diplomaOrEquivalence
    investigativeRegulationException additionalRequirementsMet : Bool) : Bool :=
  policeServicesMergerMember ||
    (section115BasicConstableHiringRequirementsMet canadianCitizen goodMoralCharacter
      disqualifyingFindingOfGuilt && (diplomaOrEquivalence || investigativeRegulationException) &&
      additionalRequirementsMet)

def section116OccupationalQualificationsMayBePrescribed (withinNonSpecializedForce
    functionDeterminedByRegulation : Bool) : Bool :=
  withinNonSpecializedForce && functionDeterminedByRegulation

def managerialPoliceOutsideActivityViolation (managerial sectionM30Exception outsideActivity
    directorAuthorized teachingOrUnpaidNonprofit : Bool) : Bool :=
  managerial && !sectionM30Exception && outsideActivity &&
    !directorAuthorized && !teachingOrUnpaidNonprofit

def section116_1RegularizationMonths : Nat := 6

def section117ImmediateUnpaidSuspensionRequired (incompatibleFunction : Bool) : Bool :=
  incompatibleFunction

def section117ImmediateDirectorMeasuresRequired (incompatibleBusinessInterest
    impartialityOrIntegrityCouldBeCompromised : Bool) : Bool :=
  incompatibleBusinessInterest && impartialityOrIntegrityCouldBeCompromised

def section117RegularizationMonths : Nat := 6

def policeOutsideActivityDisclosureRequired (otherOfficeEmploymentOrQualifyingIncome
    potentiallyIncompatibleSituation : Bool) : Bool :=
  otherOfficeEmploymentOrQualifyingIncome || potentiallyIncompatibleSituation

def policeAnnualOutsideActivityReportDeadline : Nat × Nat := (4, 1)

inductive PoliceConvictionDismissal where
  | notRequiredBySection119 | automatic | disciplinary
  deriving DecidableEq

inductive Section119ProsecutionMode where
  | indictmentOnly | hybrid | other
  deriving DecidableEq

def policeConvictionDismissal (coveredFinalJudgment : Bool) (mode : Section119ProsecutionMode)
    (specificCircumstancesJustifyOtherSanction : Bool) : PoliceConvictionDismissal :=
  if !coveredFinalJudgment then .notRequiredBySection119
  else match mode with
    | .indictmentOnly => .automatic
    | .hybrid =>
      if specificCircumstancesJustifyOtherSanction then .notRequiredBySection119
      else .disciplinary
    | .other => .notRequiredBySection119

def policeOrConstableMustReportConviction (coveredFindingOfGuilt : Bool) : Bool :=
  coveredFindingOfGuilt

def policeOfficerCommonReputeSufficientProof : Bool := true

def policePoliticalDisciplinaryRestrictionApplies (seniorListedOfficer candidacyOrPartisanActivity
    coveredElectionOrPartyActivity localElectionOrPartyActivity habitualArea : Bool) : Bool :=
  candidacyOrPartisanActivity &&
    (if seniorListedOfficer then coveredElectionOrPartyActivity
     else localElectionOrPartyActivity && habitualArea)

def policePoliticalLeaveAvailable (qualifyingCandidacyOrPartisanActivity applicationToCompetentAuthority :
    Bool) : Bool :=
  qualifyingCandidacyOrPartisanActivity && applicationToCompetentAuthority

def policePoliticalLeaveMustBeFull (federalOrProvincialElection : Bool) : Bool :=
  federalOrProvincialElection

def policePoliticalLeaveEndsDaysAfterReceiptOfEarlyCessationNotice : Nat := 15

def policeOtherPoliticalLeaveUsesAdaptedElectionAct (leaveRequiredForOtherPoliticalActivities :
    Bool) : Bool := leaveRequiredForOtherPoliticalActivities

def policePoliticalChapterPreservesEthicsAndDisciplinaryRules : Bool := true

/-- Assumes the officer is exercising Canadian cross-border police powers in Québec. -/
def policeCrossBorderOfficerSubjectToChapterProvision (inSubdivision4OfDivisionII : Bool) :
    Bool := inSubdivision4OfDivisionII

end QuebecLaw.Police
