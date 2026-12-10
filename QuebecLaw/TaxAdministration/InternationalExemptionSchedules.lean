namespace QuebecLaw.TaxAdministration.InternationalExemptionSchedules

/-- Independent verification of the applicable regulation, agreements and facts. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

inductive Organization where
  | icao | multilateralFund | environmentalCooperation
  | biodiversitySecretariat | unesco | ifdd | cospasSarsat | oif
  deriving DecidableEq

/-- Schedule A. The only operative entry requires the 1989 Québec office agreement. -/
def earlierAgreement (law : Applicability) (organization : Organization)
    (underQuebecCityOfficeAgreement1989 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ organization = .unesco ∧
    underQuebecCityOfficeAgreement1989

/-- Schedule B. UNESCO and OIF entries have institution-specific agreement scope. -/
def laterAgreement (law : Applicability) (organization : Organization)
    (underMontrealStatisticsInstituteAgreement2001 underRepamEstablishment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧
    match organization with
    | .unesco => underMontrealStatisticsInstituteAgreement2001
    | .oif => underRepamEstablishment
    | _ => True

/-- Schedules C and D share the archived ICAO officer definition. -/
def icaoOfficer (internationallyRecruitedInAdministratorOrSeniorCategory
    employedByLetterOrContract : Prop) : Prop :=
  internationallyRecruitedInAdministratorOrSeniorCategory ∨ employedByLetterOrContract

/-- Schedule C, paragraph 1. Revoked subparagraphs are absent from the classification. -/
def icaoSeniorFunction (law : Applicability)
    (councilPresident secretaryGeneral isOfficer administratorD1OrHigher seniorP4OrHigher : Prop) :
    Prop :=
  law.verifiedArchivedApplicability ∧
    (councilPresident ∨ secretaryGeneral ∨
      (isOfficer ∧ (administratorD1OrHigher ∨ seniorP4OrHigher)))

/-- Schedule C, paragraph 2. Member State permanent representation functions. -/
def icaoMemberStateRepresentation (law : Applicability)
    (permanentRepresentation chiefOfficer designatedAgent administrativeStaff serviceStaff : Prop) :
    Prop :=
  law.verifiedArchivedApplicability ∧ permanentRepresentation ∧
    (administrativeStaff ∨ ((chiefOfficer ∨ designatedAgent) ∧ ¬ serviceStaff))

/-- Schedule D. A recognized ICAO officer outside Schedule C. -/
def icaoOtherFunction (law : Applicability)
    (internationallyRecruitedInCategory employedByLetterOrContract coveredByScheduleC : Prop) :
    Prop :=
  law.verifiedArchivedApplicability ∧
    icaoOfficer internationallyRecruitedInCategory employedByLetterOrContract ∧
    ¬ coveredByScheduleC

inductive FunctionClass where
  | senior | other | outsideSchedule
  deriving DecidableEq

/-- The two section 8.2 function classes and the residual case. -/
def classifyFunction (senior staff : Bool) : FunctionClass :=
  if senior then .senior else if staff then .other else .outsideSchedule

/-- Schedule E. The UN assignment route shares the local-hourly exclusion. -/
def multilateralFundFunction (law : Applicability)
    (fundOfficer unOfficerAssignedToFund locallyRecruitedHourly seniorP4OrHigher : Bool)
    (classification : FunctionClass) : Prop :=
  let officer := (fundOfficer || unOfficerAssignedToFund) && !locallyRecruitedHourly
  law.verifiedArchivedApplicability ∧ classification =
    classifyFunction (officer && seniorP4OrHigher) officer

/-- Schedule F. Ordinary secretariat officers are appointed and supervised by the executive director. -/
def environmentalCooperationFunction (law : Applicability)
    (executiveDirector director secretariatStaff appointedByExecutiveDirector
      supervisedByExecutiveDirector : Bool) (classification : FunctionClass) : Prop :=
  law.verifiedArchivedApplicability ∧ classification = classifyFunction
    (executiveDirector || director)
    (secretariatStaff && appointedByExecutiveDirector && supervisedByExecutiveDirector)

/-- Schedule G. Recognizes the executive secretary and qualifying senior or other UN officers. -/
def biodiversitySecretariatFunction (law : Applicability)
    (executiveSecretary assignedUNOfficer locallyRecruitedHourly seniorP4OrHigher : Bool)
    (classification : FunctionClass) : Prop :=
  let officer := assignedUNOfficer && !locallyRecruitedHourly
  law.verifiedArchivedApplicability ∧ classification =
    classifyFunction (executiveSecretary || (officer && seniorP4OrHigher)) officer

/-- Schedule H. Distinguishes directors and senior Institute for Statistics staff from other staff. -/
def unescoStatisticsFunction (law : Applicability)
    (director assignedUnescoOfficer employedByLetterOrContract seniorP4OrHigher : Bool)
    (classification : FunctionClass) : Prop :=
  let staff := assignedUnescoOfficer || employedByLetterOrContract
  law.verifiedArchivedApplicability ∧ classification =
    classifyFunction (director || (staff && seniorP4OrHigher)) staff

/-- Schedule I. Other IFDD staff must work for the Institute under its staff by-laws. -/
def ifddFunction (law : Applicability)
    (director employedToWorkAtInstitute subjectToStaffByLaws : Bool)
    (classification : FunctionClass) : Prop :=
  law.verifiedArchivedApplicability ∧ classification =
    classifyFunction director (employedToWorkAtInstitute && subjectToStaffByLaws)

/-- Schedule J. The other official route requires full-time Secretariat employment. -/
def cospasSarsatFunction (law : Applicability) (head fullTimeSecretariatStaff : Bool)
    (classification : FunctionClass) : Prop :=
  law.verifiedArchivedApplicability ∧ classification = classifyFunction head fullTimeSecretariatStaff

/-- Schedule K. The ordinary staff route requires work within REPAM under applicable staff by-laws. -/
def oifFunction (law : Applicability)
    (secretaryGeneral administrator repamRepresentative employedToWorkWithinRepam
      subjectToStaffByLaws : Bool) (classification : FunctionClass) : Prop :=
  law.verifiedArchivedApplicability ∧ classification = classifyFunction
    (secretaryGeneral || administrator || repamRepresentative)
    (employedToWorkWithinRepam && subjectToStaffByLaws)

end QuebecLaw.TaxAdministration.InternationalExemptionSchedules
