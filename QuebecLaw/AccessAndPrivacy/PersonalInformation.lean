/-! Partial model of personal information under A-2.1, sections 53–58. -/
namespace QuebecLaw.AccessAndPrivacy.PersonalInformation

inductive ConsentingPerson where
  | personConcerned | holderOfParentalAuthority | tutor | other

/-- Section 53.1. The optional age is supplied for a person who is legally a minor. -/
def consentingPersonAuthorized (minorAge : Option Nat) : ConsentingPerson → Prop
  | .personConcerned => match minorAge with
    | none => True
    | some age => 14 ≤ age
  | .holderOfParentalAuthority | .tutor => minorAge.isSome = true
  | .other => False

structure ConsentRequest where
  clearFreeAndInformed : Prop
  specificPurposes : Prop
  requestedSeparatelyForEachPurposeInClearSimpleLanguage : Prop
  inWriting : Prop
  separateFromOtherInformation : Prop
  assistanceRequested : Prop
  assistanceProvided : Prop
  withinTimeNecessaryForPurposes : Prop

def consentEffective (request : ConsentRequest) (minorAge : Option Nat)
    (givenBy : ConsentingPerson) : Prop :=
  request.clearFreeAndInformed ∧ request.specificPurposes ∧
    request.requestedSeparatelyForEachPurposeInClearSimpleLanguage ∧
    (request.inWriting → request.separateFromOtherInformation) ∧
    (request.assistanceRequested → request.assistanceProvided) ∧
    request.withinTimeNecessaryForPurposes ∧ consentingPersonAuthorized minorAge givenBy

/-- Section 53. The in-camera and non-disclosure exceptions qualify the adjudicative
route. Consent means consent effective under the Act. -/
def section53ConfidentialityException
    (effectiveConsentToDisclosure obtainedInAdjudication obtainedInCamera
      coveredByNonDisclosurePublicationOrDistributionOrder : Prop) : Prop :=
  effectiveConsentToDisclosure ∨
    (obtainedInAdjudication ∧ ¬ obtainedInCamera ∧
      ¬ coveredByNonDisclosurePublicationOrDistributionOrder)

/-- Section 54. -/
def qualifiesAsPersonalInformation
    (concernsNaturalPerson directlyIdentifies indirectlyIdentifies : Prop) : Prop :=
  concernsNaturalPerson ∧ (directlyIdentifies ∨ indirectlyIdentifies)

/-- Section 55. -/
def chapterProtectionExcluded (publicByLaw relatesToEnterpriseDuties : Prop) : Prop :=
  publicByLaw ∨ relatesToEnterpriseDuties

def fileAccessMayBeRefusedOrLimitedToPremises
    (publicBodyHoldsFileWithExcludedInformation reasonableGroundsOfUnlawfulUse : Prop) :
    Prop :=
  publicBodyHoldsFileWithExcludedInformation ∧ reasonableGroundsOfUnlawfulUse

/-- Section 56. This concerns the name of a natural person. -/
def nameQualifiesAsPersonalInformation
    (accompaniedByOtherInformationAboutPerson itselfRevealsPersonalInformation : Prop) :
    Prop :=
  accompaniedByOtherInformationAboutPerson ∨ itselfRevealsPersonalInformation

inductive PublicInformationCategory where
  | publicBodyLeadershipOrDepartmentManagement
  | publicBodyStaff
  | serviceContractPartyOrTerms
  | discretionaryEconomicBenefit
  | qualifyingPermitHolderEstablishment
  | other

/-- Section 57. The listed category assumes that the particular information is
among the statutory fields. The salary restriction concerns individual staff
salary and does not exclude the classification's salary scale. -/
def section57InformationPublic (category : PublicInformationCategory)
    (likelyToImpedeStatutoryCrimeWork revealsRestrictedChapterIIDivisionIIInformation
      revealsStaffMembersActualSalary : Prop) : Prop :=
  ¬ likelyToImpedeStatutoryCrimeWork ∧
    match category with
    | .publicBodyLeadershipOrDepartmentManagement | .qualifyingPermitHolderEstablishment => True
    | .publicBodyStaff => ¬ revealsStaffMembersActualSalary
    | .serviceContractPartyOrTerms | .discretionaryEconomicBenefit =>
      ¬ revealsRestrictedChapterIIDivisionIIInformation
    | .other => False

/-- Section 58. A signature supplies no additional basis for classifying the
information in the document as personal. -/
def informationPersonalDespiteSignature
    (informationIndependentlyPersonal _signatureAtBottom : Prop) : Prop :=
  informationIndependentlyPersonal

end QuebecLaw.AccessAndPrivacy.PersonalInformation
