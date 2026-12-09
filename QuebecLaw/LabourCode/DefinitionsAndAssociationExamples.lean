import QuebecLaw.LabourCode.DefinitionsAndAssociation

open QuebecLaw.LabourCode

example : section1CollectiveAgreementDefined true true false true = false := rfl
example : section1CollectiveDisagreementKind (.revision true) = some .dispute := rfl
example : section1CollectiveDisagreementKind (.revision false) = none := rfl
example : section1CollectiveDisagreementKind .application = some .grievance := rfl
example : section1StrikeDefined true true = true := rfl
example : section1LockoutDefined true false = false := rfl
example : section1EmployeeDefined true true true = false := rfl
example : EmployeeAssociationRight.membershipOfChoice ∈ section3AssociationRights true := by decide
example : section4MunicipalConstableMembershipBarred true true true = true := rfl
example : section4MunicipalConstableMembershipBarred true true false = false := rfl
example : section5SolicitationBarred true false true = false := rfl
