namespace QuebecLaw.ProfessionalCode.RespiratoryTherapistCompanyPractice

def firmPracticePermitted (eligibleEntity conditionsMet enablesProfessionalCompliance : Prop) :
    Prop :=
  eligibleEntity ∧ conditionsMet ∧ enablesProfessionalCompliance

def continuationAfterNoticePermitted (noticedNoncompliance timelyMeasures : Prop)
    (elapsedDays : Nat) : Prop :=
  ¬noticedNoncompliance ∨ elapsedDays ≤ 15 ∨ timelyMeasures

def holdingOrLeadershipProhibited (duringLongStrikingOffOrPermitRevocation
    directOrIndirectShareholdingOrListedRole : Prop) : Prop :=
  duringLongStrikingOffOrPermitRevocation ∧ directOrIndirectShareholdingOrListedRole

inductive QualifyingProfessionalClass where
  | respiratoryTherapists
  | professionalsGovernedByCode
  deriving DecidableEq

/-- The class is used for the ownership, management, quorum and chair tests. -/
def requiredProfessionalClass (holdsOutExclusivelyAsRespiratoryTherapistFirm : Bool) :
    QualifyingProfessionalClass :=
  if holdsOutExclusivelyAsRespiratoryTherapistFirm then .respiratoryTherapists
  else .professionalsGovernedByCode

def strictMajority (qualified total : Nat) : Prop :=
  qualified ≤ total ∧ total < 2 * qualified

def firmGovernanceCompliant (qualifyingVotes allVotes qualifyingManagers allManagers
    qualifyingInQuorum quorumSize : Nat) (prohibitedProductInterest
    chairQualifiedAndVotingShareholderOrPartner conditionsAndPurposeInConstitutingInstrument :
    Prop) : Prop :=
  strictMajority qualifyingVotes allVotes ∧ strictMajority qualifyingManagers allManagers ∧
    strictMajority qualifyingInQuorum quorumSize ∧ ¬prohibitedProductInterest ∧
    chairQualifiedAndVotingShareholderOrPartner ∧ conditionsAndPurposeInConstitutingInstrument

def firmNamePermitted (numberedName : Prop) : Prop := ¬numberedName

def entryFilingCompliant (filedBeforePractice swornDeclarationAndFee securityAttestation
    applicableConstitutionAndConversionDocuments registrationAndQuebecEstablishment
    irrevocableDisclosureAuthorization ethicsFamiliarityAttestation : Prop) : Prop :=
  filedBeforePractice ∧ swornDeclarationAndFee ∧ securityAttestation ∧
    applicableConstitutionAndConversionDocuments ∧ registrationAndQuebecEstablishment ∧
    irrevocableDisclosureAuthorization ∧ ethicsFamiliarityAttestation

def declarationComplies (sworn officialOrderForm completeRequiredInformation : Prop) : Prop :=
  sworn ∧ officialOrderForm ∧ completeRequiredInformation

def jointDeclarationAllowed (therapists : Nat) (representativeTherapistHasListedRole : Prop) :
    Prop :=
  2 ≤ therapists ∧ representativeTherapistHasListedRole

def annualUpdateAndChangeReportingCompliant (updatedBeforeMarch31 reportableChange
    secretaryNotifiedWithoutDelay : Prop) : Prop :=
  updatedBeforeMarch31 ∧ (reportableChange → secretaryNotifiedWithoutDelay)

inductive SecurityMethod where
  | insurance
  | suretyship
  | orderGroupInsurance

def securityMaintained (_method : SecurityMethod)
    (securityFurnished maintained coversProfessionalFault : Prop) : Prop :=
  securityFurnished ∧ maintained ∧ coversProfessionalFault

/-- §12(3). Amounts are dollars in a twelve-month coverage period. -/
def monetarySecurityMinimumsMet (perClaim aggregate : Nat) : Prop :=
  1000000 ≤ perClaim ∧ 1000000 ≤ aggregate

def securityTermsCompliant (excessInsuranceUndertaking defenceAndCostsUndertaking
    requiresThirtyDaysNoticeOfCancellationOrRelevantAmendment
    requiresImmediateNoticeOfNonrenewal : Prop) : Prop :=
  excessInsuranceUndertaking ∧ defenceAndCostsUndertaking ∧
    requiresThirtyDaysNoticeOfCancellationOrRelevantAmendment ∧
    requiresImmediateNoticeOfNonrenewal

def suretyshipCompliant (listedInstitution domiciledInCanada sufficientPropertyInQuebec
    coverageUndertaking waivedDivisionAndDiscussion : Prop) : Prop :=
  listedInstitution ∧ domiciledInCanada ∧ sufficientPropertyInQuebec ∧ coverageUndertaking ∧
    waivedDivisionAndDiscussion

def clientsProperlyNotified (constitutionOrContinuance
    sameDateNoticeOfNatureEffectsAndLiabilities : Prop) : Prop :=
  constitutionOrContinuance → sameDateNoticeOfNatureEffectsAndLiabilities

inductive FirmForm where
  | partnership
  | company

inductive RequiredDocument where
  | partnershipAgreement
  | registration
  | officerList
  | partnerRegister
  | directorRegister
  | articlesAndBylaws
  | shares
  | shareholders
  | shareholderAndVotingAgreements
  | optionOrRightsAgreements
  deriving DecidableEq

def disclosureDocuments : FirmForm → List RequiredDocument
  | .partnership => [.partnershipAgreement, .registration, .officerList, .partnerRegister,
      .directorRegister]
  | .company => [.articlesAndBylaws, .shares, .shareholders, .directorRegister,
      .shareholderAndVotingAgreements, .optionOrRightsAgreements, .registration, .officerList]

/-- §16. Dates are YYYYMMDD. The existing firm deadline was one year from commencement. -/
def transitionComplianceMet (established complianceDate : Nat) : Prop :=
  established < 20121227 → complianceDate ≤ 20131227

end QuebecLaw.ProfessionalCode.RespiratoryTherapistCompanyPractice
