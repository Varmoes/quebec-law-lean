import Std.Internal.Rat

namespace QuebecLaw.DepositProtection.DepositProtection2020EarlyAmendments

open Std.Internal (Rat mkRat)

/-- Dates use YYYYMMDD. Clause 48 defers the two premium fraction replacements
within this batch to April 30, 2021. -/
def ordinaryCommencement : Nat := 20200430

def amendmentGenerallyInForceOn (date : Nat) : Prop := ordinaryCommencement ≤ date

def premiumFractionCommencement : Nat := 20210430

def premiumFractionAt (date : Nat) : Rat :=
  if premiumFractionCommencement ≤ date then (1 / 20 : Rat) else (1 / 25 : Rat)

/-- Register of direct amendment destinations in the original 2020 order.
Section number strings preserve decimal designations. -/
inductive Destination where
  | title | chapterHeading (chapter : String) | section (number : String)
  | repealedSection (number : String)
  deriving DecidableEq

def amendmentDestinations : Nat → List Destination
  | 1 => [.title]
  | 2 => [.section "1"]
  | 3 => [.section "2"]
  | 4 => [.section "3"]
  | 5 => [.section "4"]
  | 6 => [.chapterHeading "II"]
  | 7 => [.section "6"]
  | 8 => [.repealedSection "7", .repealedSection "8"]
  | 9 => [.chapterHeading "III, Division I"]
  | 10 => [.section "9", .section "9.1", .section "9.2"]
  | 11 => [.section "10"]
  | 12 => [.repealedSection "11"]
  | 13 => [.chapterHeading "III, Division I.1", .section "11.1"]
  | 14 => [.section "12"]
  | 15 => [.section "13"]
  | 16 => [.section "14"]
  | 17 => [.section "15"]
  | 18 => [.section "16"]
  | 19 => [.section "17"]
  | 20 => [.repealedSection "19", .repealedSection "20"]
  | 21 => [.chapterHeading "III, Division II, Subdivision 2"]
  | 22 => [.section "21"]
  | 23 => [.section "22"]
  | 24 => [.section "23"]
  | _ => []

def applicationRegulationTitle : String :=
  "Regulation respecting the application of the Deposit Institutions and Deposit Protection Act"

def applicationChapterHeading : String := "Application for authorization"

def separateDepositsHeading : String := "Separate deposits"

def amalgamationPremiumHeading : String :=
  "Premium payable by an authorized extra-provincial deposit institution resulting from an amalgamation"

/-- Clause 5 adds a specific rule for remittance by technological means. -/
def technologicalDepositDeemedAt (remittedTechnologically receivingDepositaryBranchOrAgent
    atReceiversPlaceOfBusiness : Prop) : Prop :=
  remittedTechnologically ∧ receivingDepositaryBranchOrAgent ∧ atReceiversPlaceOfBusiness

structure AuthorizationMaterials where
  fidelityInsuranceCertificate : Prop
  outsideQuebecDepositStatementIfApplicable : Prop
  boardResolution : Prop
  financialCapacityCurrentAndForecast : Prop
  businessStrategy : Prop
  governanceAndManagement : Prop
  commercialPractices : Prop
  compliancePoliciesAndProcedures : Prop
  latestAnnualReportIfApplicable : Prop
  authorizedSignedComplianceStatement : Prop
  datedWithinTwelveMonthsBeforeFinalCompletion : Prop

def authorizationMaterialsCompliant (materials : AuthorizationMaterials)
    (businessPlanYears : Nat) : Prop :=
  materials.fidelityInsuranceCertificate ∧ materials.outsideQuebecDepositStatementIfApplicable ∧
    materials.boardResolution ∧ 3 ≤ businessPlanYears ∧
    materials.financialCapacityCurrentAndForecast ∧ materials.businessStrategy ∧
    materials.governanceAndManagement ∧ materials.commercialPractices ∧
    materials.compliancePoliciesAndProcedures ∧ materials.latestAnnualReportIfApplicable ∧
    materials.authorizedSignedComplianceStatement ∧
    materials.datedWithinTwelveMonthsBeforeFinalCompletion

inductive DepositCategory where
  | rrsp | rrif | tfsa | sameTrustOrAdministration | sameCoOwners | hypothecaryPropertyTaxes

/-- Clause 10 as adopted in 2020. The same institution or bank comparison and
qualifying statutory plan, account or use are classified inputs. -/
def separateDeposit (category : DepositCategory) (qualifyingDeposit comparedAtSameInstitution
    recordsEvidenceRequiredByCategory : Prop) : Prop :=
  qualifyingDeposit ∧ comparedAtSameInstitution ∧
  match category with
  | .sameTrustOrAdministration | .sameCoOwners => recordsEvidenceRequiredByCategory
  | _ => True

inductive AdministrationForm where
  | trust | liquidationOfSuccessionLegalPersonOrPartnership | otherEnterpriseAdministration

def administrationDepositSeparateFromBeneficiaryDeposit (_ : AdministrationForm)
    (qualifyingAdministrationDeposit beneficiaryDepositIsRegisteredCategory : Prop) : Prop :=
  qualifyingAdministrationDeposit ∧ ¬ beneficiaryDepositIsRegisteredCategory

def beneficiaryRightsDeemedSeparate (qualifyingAdministrationDeposit
    calculatingGuaranteeOrPremium : Prop) : Prop :=
  qualifyingAdministrationDeposit ∧ calculatingGuaranteeOrPremium

def premiumBeneficiaryIdentificationCompliant (determinationBasedOnInstitutionRecords :
    Prop) : Prop := determinationBasedOnInstitutionRecords

/-- Clause 13. The contractual interest amount excludes penalties and the day counts
are measured from the last interest payment. -/
def premiumAccruedInterest (contractualInterest : Rat)
    (daysToApril30 daysToNextPayment : Nat) : Option Rat :=
  if daysToNextPayment = 0 then none else
    some (contractualInterest * mkRat (Int.ofNat daysToApril30) daysToNextPayment)

def extraProvincialDepositInstitution (isDepositInstitution authorizedQuebecInstitution :
    Prop) : Prop := isDepositInstitution ∧ ¬ authorizedQuebecInstitution

def reportFormCompliant (availableOnAuthorityWebsite : Prop) : Prop :=
  availableOnAuthorityWebsite

def reportFormFromAuthority (sentByAuthority : Prop) : Prop := sentByAuthority

end QuebecLaw.DepositProtection.DepositProtection2020EarlyAmendments
