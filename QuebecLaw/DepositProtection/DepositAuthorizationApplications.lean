/-! Partial I-13.2.2 model of required authorization and application contents. -/
namespace QuebecLaw.DepositProtection.DepositAuthorizationApplications

/-- Section 23. -/
def authorizationRequired
    (depositInstitutionActivitiesInQuebec bankInScheduleOneOrTwo : Prop) : Prop :=
  depositInstitutionActivitiesInQuebec ∧ ¬ bankInScheduleOneOrTwo

inductive LegalPersonClass where
  | eligibleAuthorizedInsurer
  | financialServicesCooperative
  | authorizedTrustCompany
  | titleThreeCorporationNotAuthorizedAsTrustCompany
  | outsideQuebecCooperativeUnderAgreement
  | otherOutsideQuebecLegalPersonWithDepositCapacity
  | specifiedQuebecLegalPersonNotCooperative
  | other
  deriving DecidableEq

def LegalPersonClass.eligibleClass : LegalPersonClass → Prop
  | .other => False
  | _ => True

def LegalPersonClass.capitalFloorApplies : LegalPersonClass → Prop
  | .titleThreeCorporationNotAuthorizedAsTrustCompany
  | .outsideQuebecCooperativeUnderAgreement
  | .otherOutsideQuebecLegalPersonWithDepositCapacity
  | .specifiedQuebecLegalPersonNotCooperative => True
  | _ => False

/-- Section 24. The capital floor is necessary for classes 4–7. -/
def satisfiesClassAndCapitalConditions (category : LegalPersonClass) (capitalDollars : Nat) :
    Prop :=
  category.eligibleClass ∧ (category.capitalFloorApplies → 5000000 ≤ capitalDollars)

/-- Section 24.1. Each definition requires the statutory authorization. -/
def authorizedDepositInstitution (category : LegalPersonClass) (authorizedUnder23 : Prop) :
    Prop :=
  category.eligibleClass ∧ authorizedUnder23

def authorizedQuebecDepositInstitution (category : LegalPersonClass)
    (authorizedUnder23 constitutedUnderQuebecAct : Prop) : Prop :=
  authorizedDepositInstitution category authorizedUnder23 ∧ constitutedUnderQuebecAct

def quebecSavingsCompany (category : LegalPersonClass) (authorizedUnder23 : Prop) : Prop :=
  category = .titleThreeCorporationNotAuthorizedAsTrustCompany ∧ authorizedUnder23

structure FullApplicationInformation where
  nameAndApplicableAddresses : Prop
  applicableRequestedConditionsAndRestrictions : Prop
  financialStructure : Prop
  applicableSignificantInterestHoldersAndInterests : Prop
  homeRegulatorIfOutsideQuebecConstitution : Prop
  applicableAttorney : Prop
  applicableFinancialGroupAndInstitutions : Prop
  prescribedAdditionalInformation : Prop

def FullApplicationInformation.complete (facts : FullApplicationInformation) : Prop :=
  facts.nameAndApplicableAddresses ∧ facts.applicableRequestedConditionsAndRestrictions ∧
    facts.financialStructure ∧ facts.applicableSignificantInterestHoldersAndInterests ∧
    facts.homeRegulatorIfOutsideQuebecConstitution ∧ facts.applicableAttorney ∧
    facts.applicableFinancialGroupAndInstitutions ∧ facts.prescribedAdditionalInformation

/-- Section 27. The shorter information route in section 27.2 is separate. -/
def fullApplicationCompliant (filedWithAuthority abilityToComplyShown : Prop)
    (facts : FullApplicationInformation) : Prop :=
  filedWithAuthority ∧ abilityToComplyShown ∧ facts.complete

/-- Section 27.1. -/
def isHomeRegulator (competentForApplicantsDepositInstitutionActivities
    authorityUnderLawsGoverningConstitutingAct : Prop) : Prop :=
  competentForApplicantsDepositInstitutionActivities ∧ authorityUnderLawsGoverningConstitutingAct

def LegalPersonClass.withinShortFormCategories : LegalPersonClass → Prop
  | .eligibleAuthorizedInsurer | .financialServicesCooperative | .authorizedTrustCompany => True
  | _ => False

/-- Section 27.2 substitutes the listed information fields. Other applicable
requirements, including filing and ability to comply, are separate. -/
def shortFormInformationCompliant (category : LegalPersonClass)
    (authorizedFinancialInstitution requestedConditionsAndRestrictionsIfApplicable
      attorneyDetailsIfApplicable informationToUpdateRegister : Prop) : Prop :=
  category.withinShortFormCategories ∧ authorizedFinancialInstitution ∧
    requestedConditionsAndRestrictionsIfApplicable ∧ attorneyDetailsIfApplicable ∧
    informationToUpdateRegister

structure ApplicationAttachments where
  directorAndOfficerNamesAndDomiciliaryAddresses : Prop
  resumesForDirectorsAndOfficers : Prop
  constitutingActAndByLawsOrEquivalent : Prop
  applicableAuditedAndHomeRegulatorStatements : Prop
  authorityPrescribedDocuments : Prop
  feesAndChargesPrescribedByGovernment : Prop

/-- Section 27.3. -/
def applicationAttachmentsCompliant (facts : ApplicationAttachments) : Prop :=
  facts.directorAndOfficerNamesAndDomiciliaryAddresses ∧ facts.resumesForDirectorsAndOfficers ∧
    facts.constitutingActAndByLawsOrEquivalent ∧ facts.applicableAuditedAndHomeRegulatorStatements ∧
    facts.authorityPrescribedDocuments ∧ facts.feesAndChargesPrescribedByGovernment

end QuebecLaw.DepositProtection.DepositAuthorizationApplications
