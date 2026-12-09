import QuebecLaw.AdministrativeJustice.ProceduralFairnessAndTribunalJurisdiction

namespace QuebecLaw.AdministrativeJustice

inductive AdministrativeTribunalProceedingSource where
  | scheduleISection2_1 | scheduleISection3 | scheduleISection4 | scheduleISection5 | scheduleISection6
  | scheduleII | scheduleIII | scheduleIV
  deriving DecidableEq, Repr

/-- J-3, ss. 23–24, 26, 28, 30, 32, 34 and 36. The proceeding must first
be covered by the indicated schedule and section. -/
def divisionForScheduledAdministrativeProceeding :
    AdministrativeTribunalProceedingSource → AdministrativeTribunalDivision
  | .scheduleISection2_1 | .scheduleISection3 | .scheduleISection4 | .scheduleISection5 |
      .scheduleISection6 => .socialAffairs
  | .scheduleII => .immovableProperty
  | .scheduleIII => .territoryAndEnvironment
  | .scheduleIV => .economicAffairs

inductive AdministrativeTribunalPanel where
  | singleAdvocateOrNotary
  | advocateOrNotaryAndPhysician
  | advocateOrNotaryAndEducationSpecialist
  | advocateOrNotaryAndCharteredAppraiser
  | singleAdvocateNotaryOrCharteredAppraiser
  | twoMembersExactlyOneAdvocateOrNotary
  deriving DecidableEq, Repr

/-- J-3, s. 25. Labels refer to paragraphs of Schedule I, s. 3.
The exception for paragraph 8.1 is limited to a decision on a listed S-6.2 ground. -/
def healthEducationAndRoadSafetyPanel (scheduleISection3Paragraph : String)
    (decisionBasedOnSection67Paragraph1OfEmergencyServicesAct : Bool) :
    Option AdministrativeTribunalPanel :=
  if ["0.1", "2", "2.2", "7", "10", "12"].contains scheduleISection3Paragraph then
    some .advocateOrNotaryAndPhysician
  else if ["0.2", "1", "2.1.1", "2.1.2", "2.3", "3", "5", "6", "8", "9", "11",
      "12.0.1", "12.1", "13", "14", "15"].contains scheduleISection3Paragraph then
    some .singleAdvocateOrNotary
  else if ["2.1", "5.1"].contains scheduleISection3Paragraph then
    some .advocateOrNotaryAndEducationSpecialist
  else if scheduleISection3Paragraph == "8.1" then
    if decisionBasedOnSection67Paragraph1OfEmergencyServicesAct then some .advocateOrNotaryAndPhysician
    else some .singleAdvocateOrNotary
  else none

/-- J-3, s. 27. Both statutory source and disability basis are required. -/
def pensionPlanProceedingPanel (underQuebecPensionPlanActSection188 decisionBasedOnDisability : Bool) :
    AdministrativeTribunalPanel :=
  if underQuebecPensionPlanActSection188 && decisionBasedOnDisability then
    .advocateOrNotaryAndPhysician
  else .singleAdvocateOrNotary

/-- J-3, ss. 29 and 31. -/
def compensationProceedingPanel : AdministrativeTribunalPanel := .advocateOrNotaryAndPhysician

def immigrationProceedingPanel : AdministrativeTribunalPanel := .singleAdvocateOrNotary

/-- J-3, s. 33. The reduced panel requires a listed value strictly below the regulatory threshold. -/
def immovablePropertyProceedingPanel (proceedingUnderMunicipalTaxationAct : Bool)
    (propertyRollValue : Option Nat) (regulatoryThreshold : Nat) :
    AdministrativeTribunalPanel :=
  if proceedingUnderMunicipalTaxationAct && propertyRollValue.any (· < regulatoryThreshold) then
    .singleAdvocateNotaryOrCharteredAppraiser
  else .advocateOrNotaryAndCharteredAppraiser

/-- J-3, ss. 35 and 37. The other member is neither an advocate nor a notary. -/
def territorialEnvironmentalAndEconomicProceedingPanel : AdministrativeTribunalPanel :=
  .twoMembersExactlyOneAdvocateOrNotary

/-- J-3, s. 38. -/
def administrativeTribunalAppointmentRequirementsMet
    (appointedByGovernment independent impartial holdsOfficeDuringGoodBehaviour : Bool) : Bool :=
  appointedByGovernment && independent && impartial && holdsOfficeDuringGoodBehaviour

def administrativeTribunalMemberCountCompliant
    (governmentDeterminedCountAccordingToTribunalNeeds : Bool) : Bool :=
  governmentDeterminedCountAccordingToTribunalNeeds

/-- J-3, ss. 39–39.1. -/
def administrativeTribunalMemberAssignedDivision
    (divisionNamedInInstrument : Option AdministrativeTribunalDivision) :
    Option AdministrativeTribunalDivision :=
  divisionNamedInInstrument

def governmentMayDetermineAdministrativeTribunalMembersResidence : Bool := true

/-- J-3, s. 40. Psychiatrists are counted within physicians. The two psychologists
must be other members. -/
def socialAffairsDivisionStaffingMinimumsMet
    (physicians psychiatrists socialWorkers otherPsychologists : Nat) : Bool :=
  (10 ≤ physicians) && (4 ≤ psychiatrists) && (psychiatrists ≤ physicians) &&
    (2 ≤ socialWorkers) && (2 ≤ otherPsychologists)

/-- J-3, s. 41. -/
def administrativeTribunalMemberEligible (qualificationsRequiredByLaw : Bool)
    (yearsOfExperienceRelevantToTribunalFunctions : Nat) : Bool :=
  qualificationsRequiredByLaw && (10 ≤ yearsOfExperienceRelevantToTribunalFunctions)

/-- J-3, s. 42. Recruitment and selection under governmental regulation is mandatory;
the regulation's enumerated subjects are illustrative. -/
def administrativeTribunalSelectionCompliant
    (candidateDeclaredFitUnderGovernmentRegulatedRecruitmentAndSelectionProcedure : Bool) :
    Bool :=
  candidateDeclaredFitUnderGovernmentRegulatedRecruitmentAndSelectionProcedure

inductive AdministrativeTribunalSelectionRegulationSubject where
  | recruitmentPublicityAndContent | candidateApplicationProcedure
  | selectionCommitteeFormationAndRole | committeeCompositionAppointmentAndRepresentation
  | candidateSelectionCriteria | informationRequestsAndConsultation
  deriving DecidableEq, Repr

end QuebecLaw.AdministrativeJustice
