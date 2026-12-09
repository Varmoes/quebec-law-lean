namespace QuebecLaw.LabourCode

def section1EmployeeAssociationsDefined
    (employeesOrganizedForMemberInterestsForCollectiveBargaining : Bool) : Bool :=
  employeesOrganizedForMemberInterestsForCollectiveBargaining

def section1CertifiedAssociation (tribunalRecognizesRepresentationOfAllOrSomeEmployees :
    Bool) : Bool :=
  tribunalRecognizesRepresentationOfAllOrSomeEmployees

def section1CollectiveAgreementDefined
    (written employmentConditions certifiedAssociationParty employerOrEmployerAssociationParty :
      Bool) : Bool :=
  written && employmentConditions && certifiedAssociationParty && employerOrEmployerAssociationParty

inductive CollectiveDisagreementSubject where
  | negotiation
  | renewal
  | revision (expresslyAllowedByClause : Bool)
  | interpretation
  | application
  | other
  deriving DecidableEq, Repr

inductive CollectiveDisagreementKind where
  | dispute
  | grievance
  deriving DecidableEq, Repr

def section1CollectiveDisagreementKind : CollectiveDisagreementSubject →
    Option CollectiveDisagreementKind
  | .negotiation | .renewal | .revision true => some .dispute
  | .interpretation | .application => some .grievance
  | _ => none

def section1StrikeDefined (concertedWorkCessation byGroupOfEmployees : Bool) : Bool :=
  concertedWorkCessation && byGroupOfEmployees

def section1LockoutDefined
    (employerRefusesWorkToGroupOfItsEmployees toCompelAcceptanceOfEmploymentConditions : Bool) :
    Bool :=
  employerRefusesWorkToGroupOfItsEmployees && toCompelAcceptanceOfEmploymentConditions

def section1EmployeeDefined
    (worksForEmployer remunerated withinStatutoryExclusion : Bool) : Bool :=
  worksForEmployer && remunerated && !withinStatutoryExclusion

inductive EmployeeAssociationRight where
  | membershipOfChoice
  | participationInFormation
  | participationInActivities
  | participationInManagement
  deriving DecidableEq, Repr

def section3AssociationRights (employee : Bool) : List EmployeeAssociationRight :=
  if employee then [.membershipOfChoice, .participationInFormation,
    .participationInActivities, .participationInManagement]
  else []

def section4MunicipalConstableMembershipBarred
    (municipalConstable consistsSolelyOfMunicipalConstables affiliatedWithOtherOrganization :
      Bool) : Bool :=
  municipalConstable && (!consistsSolelyOfMunicipalConstables || affiliatedWithOtherOrganization)

def section5SolicitationBarred
    (onBehalfOfEmployeeAssociation duringWorkingHours solicitsEmployeeToJoin : Bool) : Bool :=
  onBehalfOfEmployeeAssociation && duringWorkingHours && solicitsEmployeeToJoin

end QuebecLaw.LabourCode
