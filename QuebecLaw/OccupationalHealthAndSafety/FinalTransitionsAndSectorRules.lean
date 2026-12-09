namespace QuebecLaw.OccupationalHealthAndSafety

inductive FormerCommissionSuccessionItem where
  | power
  | obligation
  | right

def section328CommissionSucceeds (_item : FormerCommissionSuccessionItem) : Bool := true

def section328CommissionBecomesPartyWithoutContinuance
    (suitByOrAgainstFormerCommission : Bool) : Bool :=
  suitByOrAgainstFormerCommission

def section328PendingBoardMatterContinuesBeforeSection171Board
    (pendingUnderFormerWorkersCompensationActSection63Paragraph5 : Bool) : Bool :=
  pendingUnderFormerWorkersCompensationActSection63Paragraph5

def section330OfficerTransfers (formerCommissionOfficerInOfficeOnMarch13_1980 : Bool) : Bool :=
  formerCommissionOfficerInOfficeOnMarch13_1980

def section331GovernmentMayAppointAndClassify
    (formerCommissionerInOfficeOnMarch13_1980 : Bool) : Bool :=
  formerCommissionerInOfficeOnMarch13_1980

def section331AppointeePublicServiceAndPensionConsequences
    (qualifyingGovernmentAppointmentEffective : Bool) : Bool :=
  qualifyingGovernmentAppointmentEffective

def section332FilesAndRecordsTransfer (fileOrRecordOfFormerCommission : Bool) : Bool :=
  fileOrRecordOfFormerCommission

inductive FormerEstablishmentsActReferenceSource where
  | act
  | regulation
  | proclamation
  | orderInCouncil
  | contract
  | document

def section333ReferenceReadsAsCorrespondingCurrentProvisions
    (_source : FormerEstablishmentsActReferenceSource)
    (refersToIndustrialAndCommercialEstablishmentsAct : Bool) : Bool :=
  refersToIndustrialAndCommercialEstablishmentsAct

/-- Date is encoded as YYYYMMDD. -/
def section335ImplementationCostsFromConsolidatedRevenueFund
    (requiredForApplyingAct : Bool) (date : Nat) : Bool :=
  requiredForApplyingAct && decide (date ≤ 19801231)

inductive SpecialSectorCoveredEmployer where
  | santeQuebec
  | privateInstitutionUnderAgreementUnderHealthSystemGovernanceAct
  | groupedInstitutionInHealthSystemGovernanceActScheduleII
  | nunavikRegionalBoard
  | privateEducationalInstitutionUnderPrivateEducationAct
  | schoolServiceCentreUnderEducationAct
  | schoolBoardUnderCreeInuitAndNaskapiEducationAct
  | educationalInstitutionUnderEducationMinistryActSection5FirstParagraph
  | publicOrPrivateUnderAgreementInstitutionUnderInuitAndNaskapiHealthServicesAct
  | creeBoardOfJamesBay
  | urgencesSante
  | healthCommunicationCentreOrAmbulancePermitHolderUnderPrehospitalEmergencyServicesAct
  | littoralSchoolServiceCentre

def section335_1SpecialChapterApplies (_employer : SpecialSectorCoveredEmployer)
    (establishmentWithinMeaningOfAct : Bool) : Bool :=
  establishmentWithinMeaningOfAct

def section335_1SpecialChapterPrevails
    (specialChapterApplies otherProvisionOfActInconsistent : Bool) : Bool :=
  specialChapterApplies && otherProvisionOfActInconsistent

def section335_2Section58FourthParagraphExcluded (specialChapterApplies : Bool) : Bool :=
  specialChapterApplies

def section335_2EmployerProtectiveEquipmentDutyComplies
    (employerDeterminedSection59Elements allDeterminedIndividualProtectionProvidedFree : Bool) :
    Bool :=
  employerDeterminedSection59Elements && allDeterminedIndividualProtectionProvidedFree

def section335_3Section68ThirdParagraphExcluded (specialChapterApplies : Bool) : Bool :=
  specialChapterApplies

def section335_3DefaultWorkerRepresentativeCount (section70AgreementExists : Bool)
    (workersAtEstablishment : Nat) : Option Nat :=
  if section70AgreementExists || decide (workersAtEstablishment < 20) then none
  else if workersAtEstablishment ≤ 50 then some 2
  else if workersAtEstablishment ≤ 100 then some 3
  else if workersAtEstablishment ≤ 500 then some 4
  else if workersAtEstablishment ≤ 1000 then some 5
  else some 6

def section335_3DefaultCommitteeMeetingFrequencyComplies
    (section74MeetingFrequencyAgreementExists atLeastEveryThreeMonths : Bool) : Bool :=
  section74MeetingFrequencyAgreementExists || atLeastEveryThreeMonths

def section335_3Section78CommitteeFunctionIncluded (wholeParagraph : Nat)
    (decimalComponent : Option Nat) : Bool :=
  match wholeParagraph, decimalComponent with
  | 10, some 1 => true
  | number, none => decide ((5 ≤ number ∧ number ≤ 7) ∨ number = 11 ∨ number = 13)
  | _, some _ => false

inductive SpecialSectorAdditionalCommitteeFunction where
  | receiveAccidentNoticeCopies
  | submitAppropriateRecommendationsToEmployerAndCommission

def section335_3AdditionalCommitteeFunctionIncluded
    (_function : SpecialSectorAdditionalCommitteeFunction) : Bool :=
  true

def section335_3CommitteeMemberTrainingComplies (memberIsHealthAndSafetyRepresentative
    completedCommissionPrescribedOneDayTraining : Bool) (daysAfterDesignation : Nat) : Bool :=
  memberIsHealthAndSafetyRepresentative ||
    (completedCommissionPrescribedOneDayTraining && decide (daysAfterDesignation ≤ 120))

def section335_4Sections88And88_1Excluded (specialChapterApplies : Bool) : Bool :=
  specialChapterApplies

def section335_4Section90RepresentativeFunctionIncluded (paragraph : Nat) : Bool :=
  [1, 3, 4, 7, 8].contains paragraph

def section335_4RepresentativeTrainingComplies
    (completedCommissionPrescribedOneDayTraining : Bool) (daysAfterDesignation : Nat) : Bool :=
  completedCommissionPrescribedOneDayTraining && decide (daysAfterDesignation ≤ 120)

def section335_4DefaultMinimumTimeAppliesTo (paragraph : Nat) : Bool :=
  [1, 3, 4, 8].contains paragraph

/-- Time in minutes per three-month period. The additional amount assumes
completed groups of 100 workers above 500. -/
def section335_4DefaultRepresentativeMinutes (section92AgreementExists : Bool)
    (workersAtEstablishment : Nat) : Option Nat :=
  if section92AgreementExists || decide (workersAtEstablishment < 20) then none
  else if workersAtEstablishment ≤ 50 then some 585
  else if workersAtEstablishment ≤ 100 then some 1170
  else if workersAtEstablishment ≤ 200 then some 1950
  else if workersAtEstablishment ≤ 300 then some 2925
  else if workersAtEstablishment ≤ 400 then some 3510
  else if workersAtEstablishment ≤ 500 then some 4095
  else some (4095 + 780 * ((workersAtEstablishment - 500) / 100))

inductive SpecialSectorAdditionalFunctionAssignee where
  | committee
  | representative

def section335_5AdditionalFunctionMayBeAssigned (assignee : SpecialSectorAdditionalFunctionAssignee)
    (committeeMembersAgree functionFromCorrespondingFirstParagraph : Bool) : Bool :=
  committeeMembersAgree &&
    match assignee with
    | .committee | .representative => functionFromCorrespondingFirstParagraph

def section336MinisterResponsibleWhenDesignated (designatedByGovernment : Bool) : Bool :=
  designatedByGovernment

inductive OccupationalHealthConsolidationStage where
  | originalRevision1980
  | updateDecember1981
  | updateJuly1982
  | updateJanuary1983
  | updateJanuary1984
  | updateMarch1985

private def sectionInRange (number lower upper : Nat) : Bool :=
  decide (lower ≤ number ∧ number ≤ upper)

/-- The section and optional paragraph identify historical 1979 chapter 63.
The caller establishes that the relevant revision or update took effect and
that the provision was in force at the relevant historical snapshot. -/
def repealScheduleCoversFormerProvision (stage : OccupationalHealthConsolidationStage)
    (revisionOrUpdateInForce provisionInFormerChapterAtRelevantSnapshot : Bool)
    (sectionNumber : Nat) (paragraph : Option Nat) : Bool :=
  revisionOrUpdateInForce && provisionInFormerChapterAtRelevantSnapshot &&
    match stage with
    | .originalRevision1980 => decide (sectionNumber ≠ 329 ∧ sectionNumber ≠ 337)
    | .updateDecember1981 =>
      sectionInRange sectionNumber 9 51 || sectionInRange sectionNumber 53 57 ||
      sectionInRange sectionNumber 62 67 || sectionInRange sectionNumber 98 103 ||
      [110, 111].contains sectionNumber || sectionInRange sectionNumber 127 136 ||
      sectionInRange sectionNumber 178 192 || sectionInRange sectionNumber 194 197 ||
      sectionInRange sectionNumber 216 222 || sectionInRange sectionNumber 227 246 ||
      (sectionNumber == 247 && paragraph == some 2) ||
      [252, 265, 267, 271, 273, 275].contains sectionNumber ||
      sectionInRange sectionNumber 278 282 || sectionInRange sectionNumber 284 286 ||
      sectionInRange sectionNumber 289 301 || sectionInRange sectionNumber 303 310 ||
      sectionInRange sectionNumber 313 324 || sectionNumber == 326
    | .updateJuly1982 => sectionInRange sectionNumber 58 61 || sectionInRange sectionNumber 198 203
    | .updateJanuary1983 => sectionNumber == 52 || sectionInRange sectionNumber 112 126
    | .updateJanuary1984 => sectionInRange sectionNumber 68 86 || [268, 327].contains sectionNumber
    | .updateMarch1985 => sectionInRange sectionNumber 87 97

end QuebecLaw.OccupationalHealthAndSafety
