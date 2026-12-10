namespace QuebecLaw.HighwaySafety.LicenceAndBusReciprocity

namespace GreatBritain

/-- Regulation sections 1–2. Apply Québec law in accordance with the exchange understanding. -/
def regulationApplies (holderInQuebec validApplicableRegulatoryVersion issuedByDVLA : Prop) :
    Prop :=
  holderInQuebec ∧ validApplicableRegulatoryVersion ∧ issuedByDVLA

/-- Understanding clauses 3.7–3.8. Confirm commencement and absence of effective termination. -/
def understandingApplies
    (formalitiesCompleted agreedEffectiveDateReached effectiveTermination : Prop) : Prop :=
  formalitiesCompleted ∧ agreedEffectiveDateReached ∧ ¬ effectiveTermination

def terminationEffective
    (governmentAgreementIfRequired writtenNoticeSentToOtherAuthority : Prop)
    (daysAfterSending : Nat) : Prop :=
  governmentAgreementIfRequired ∧ writtenNoticeSentToOtherAuthority ∧ 90 ≤ daysAfterSending

/-- Understanding clause 1.1. Original licence validity at exchange. -/
def originalLicenceValid
    (expired revoked suspended cancelled restrictionPrecludesIntendedUse : Prop) : Prop :=
  ¬ (expired ∨ revoked ∨ suspended ∨ cancelled ∨ restrictionPrecludesIntendedUse)

/-- Understanding clauses 1.2 and 2.2. Associated Québec privileges. -/
def quebecClass5IncludedPrivileges : List String := ["6D", "8"]

/-- Understanding clauses 1.3 and 2.1. Associated Great Britain privileges. -/
def greatBritainCategoryBIncludedPrivileges : List String := ["F", "K", "P"]

/-- Understanding clause 2.1. Exchange to British category B, automatic transmission only unless tested. -/
def exchangeToGreatBritainAllowed
    (understandingInEffect validQuebecClass5OrProbationary residentWithinFiveYears
      requiredIdentification feesPaid originalSurrendered requestsManual manualTestPassed : Prop) :
    Prop :=
  understandingInEffect ∧ validQuebecClass5OrProbationary ∧ residentWithinFiveYears ∧
    requiredIdentification ∧ feesPaid ∧ originalSurrendered ∧ (requestsManual → manualTestPassed)

def quebecLicenceUseInGreatBritainAllowed
    (understandingInEffect validQuebecLicence residentWithinTwelveMonths : Prop) : Prop :=
  understandingInEffect ∧ validQuebecLicence ∧ residentWithinTwelveMonths

/-- Understanding clause 2.2. Exchange to Québec class 5 without a proficiency or vision test. -/
def exchangeToQuebecAllowed
    (understandingInEffect validDVLACategoryB settledWithinTwelveMonths requiredIdentification
      prescribedFeesPaid personalInjuryPremiumPaid originalSurrendered : Prop) : Prop :=
  understandingInEffect ∧ validDVLACategoryB ∧ settledWithinTwelveMonths ∧ requiredIdentification ∧
    prescribedFeesPaid ∧ personalInjuryPremiumPaid ∧ originalSurrendered

def quebecExchangeProbationaryRequired (underAge25 : Prop) (experienceMonths : Nat) : Prop :=
  underAge25 ∧ experienceMonths < 24

/-- Understanding clauses 2.3–2.7. Record matching, experience and custody obligations. -/
structure ExchangeAdministration where
  equivalentRestrictionsCarriedOver : Prop
  issuedLicenceMatchesSpecimen : Prop
  applicantIdentityAndOriginalValidityVerified : Prop
  issuingAuthorityConsultedIfNecessary : Prop
  documentedExperienceRecognized : Prop
  recoveredOriginalReturned : Prop

def exchangeAdministrationComplies (d : ExchangeAdministration) : Prop :=
  d.equivalentRestrictionsCarriedOver ∧ d.issuedLicenceMatchesSpecimen ∧
    d.applicantIdentityAndOriginalValidityVerified ∧ d.issuingAuthorityConsultedIfNecessary ∧
    d.documentedExperienceRecognized ∧ d.recoveredOriginalReturned

/-- Understanding clauses 3.1–3.5. Administration and communication between the authorities. -/
structure Cooperation where
  specimenChangesCommunicated : Prop
  applicableLegislationRespected : Prop
  materialLegislativeChangesAndDatesCommunicatedPromptly : Prop
  consequentialAmendmentsMutualAndWritten : Prop
  implementationAndValidationMechanismsEstablished : Prop
  assistanceAndNecessaryInformationProvided : Prop
  directValidationContactEstablished : Prop

def cooperationComplies (d : Cooperation) : Prop :=
  d.specimenChangesCommunicated ∧ d.applicableLegislationRespected ∧
    d.materialLegislativeChangesAndDatesCommunicatedPromptly ∧
    d.consequentialAmendmentsMutualAndWritten ∧
    d.implementationAndValidationMechanismsEstablished ∧ d.assistanceAndNecessaryInformationProvided ∧
    d.directValidationContactEstablished

inductive CommunicationMethod where
  | hand
  | courier
  | prepaidRegisteredMail
  | fax
  deriving DecidableEq

/-- Understanding clause 3.6. Formal written communication is deemed provided on valid delivery. -/
def formalCommunicationDeemedProvided
    (written correctAddress completedSubmission : Prop) (_method : CommunicationMethod) : Prop :=
  written ∧ correctAddress ∧ completedSubmission

end GreatBritain

namespace NewYork

/-- Regulation section 1. Québec law for a bus inspected by New York is subject to the agreement. -/
def regulationApplies (applicableRegulatoryVersion bus inspectedByNewYork : Prop) : Prop :=
  applicableRegulatoryVersion ∧ bus ∧ inspectedByNewYork

/-- Agreement article 1. Capacity refers to occupants, including the driver. -/
def busDefinitionMet (roadMotorVehicle primarilyTransportsOccupants : Prop)
    (designedOccupancy : Nat) : Prop :=
  roadMotorVehicle ∧ primarilyTransportsOccupants ∧ 9 < designedOccupancy

/-- Agreement article 10. Formal activation depends on actual intergovernmental records. -/
def agreementCommenced (internalProceduresCompleted agreedDateReached formalNoticeVerified : Prop) :
    Prop :=
  internalProceduresCompleted ∧ agreedDateReached ∧ formalNoticeVerified

/-- Agreement article 9. The French archive requires at least six months' advance written notice. -/
def withdrawalEffective
    (writtenNoticeServedOnOtherParty atLeastSixMonthsAdvanceNotice expiryDateReached : Prop) :
    Prop :=
  writtenNoticeServedOnOtherParty ∧ atLeastSixMonthsAdvanceNotice ∧ expiryDateReached

/-- Agreement articles 2–5, 9–10. Eligible earlier inspections retain limited recognition. -/
def inspectionRecognized
    (agreementEffectiveWhenInspected qualifiesAsBus inspectedByPartyAuthorityOrAgent
      standardsAcceptedOrOnlyMinorChange stickerIssued withinSixMonthsOfIssuance
      withdrawalEffectiveNow inspectionBeforeExpiry : Prop) : Prop :=
  agreementEffectiveWhenInspected ∧ qualifiesAsBus ∧ inspectedByPartyAuthorityOrAgent ∧
    standardsAcceptedOrOnlyMinorChange ∧ stickerIssued ∧ withinSixMonthsOfIssuance ∧
    (withdrawalEffectiveNow → inspectionBeforeExpiry)

/-- Agreement articles 6–8. Procedures, cooperation and preservation of other legal rules. -/
def administrationComplies
    (formsAndProceduresDetermined necessaryDocumentsAndInformationShared
      legalChangesCommunicated otherApplicableRulesPreserved : Prop) : Prop :=
  formsAndProceduresDetermined ∧ necessaryDocumentsAndInformationShared ∧ legalChangesCommunicated ∧
    otherApplicableRulesPreserved

end NewYork

end QuebecLaw.HighwaySafety.LicenceAndBusReciprocity
