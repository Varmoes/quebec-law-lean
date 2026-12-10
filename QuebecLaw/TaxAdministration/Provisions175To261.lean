import Std.Internal.Rat

namespace QuebecLaw.TaxAdministration.Provisions175To261

open Std.Internal

/-- The caller verifies the edition and any governing transitional rules for the facts. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

/-- A-6.002, s. 37.1.4. Separate ordinary five-return allowances in each class. -/
def taxPreparerFilingAllowance (law : Applicability)
    (paperCorporate paperNatural : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (paperCorporate ≤ 5 ∧ paperNatural ≤ 5)

/-- A-6.002, s. 37.1.5. Technological filing requirement for the prescribed registrant class. -/
def registeredPersonElectronicFiling (law : Applicability)
    (requiredRegisteredPerson requiredElectronicTransmission : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (requiredRegisteredPerson → requiredElectronicTransmission)

/-- A-6.002, s. 37.1.6. Special filing duty for operators accountable under the cited provision. -/
def accommodationPlatformFiling (law : Applicability)
    (platformOperator accountableUnder54126 transmittedAsRequired : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((platformOperator ∧ accountableUnder54126) → transmittedAsRequired)

/-- A-6.002, s. 37.1.7. Scope of Minister's electronic filing direction for listed information returns. -/
def electronicInformationReturnDirection (law : Applicability)
    (returnUnder477187Or8 ministerRequiredElectronic : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (returnUnder477187Or8 ∧ ministerRequiredElectronic)

/-- A-6.002, s. 37.3. Acknowledged electronic filings are deemed valid to that extent. -/
def ministerAcknowledgedFiling (law : Applicability)
    (filedByCoveredMethod ministerAcknowledges : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (filedByCoveredMethod ∧ ministerAcknowledges)

/-- A-6.002, s. 37.6. Person and filing method subject to the third-party return rule. -/
def thirdPartyReturnTransmissionGate (law : Applicability)
    (requiredUnderI3Section1000 preparedAndTransmittedByAnother : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (requiredUnderI3Section1000 ∧ preparedAndTransmittedByAnother)

/-- A-6.002, s. 37.7. Classifies documents regardless of medium, including programs. -/
def documentMediumIndependence (law : Applicability)
    (itemIsDocument itemIsProgram : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (itemIsDocument ∨ itemIsProgram)

/-- A-6.002, s. 37.8. Baseline statutory vehicle definition. -/
def vehicleDefinitionGate (law : Applicability)
    (propelledPushedOrDrawn exclusivelyHumanMuscle : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (propelledPushedOrDrawn ∧ ¬ exclusivelyHumanMuscle)

/-- A-6.002, s. 38. Legal gates for inspection under fiscal law. -/
def inspectionAuthorizationGateway (law : Applicability)
    (personAuthorizedByMinister fiscalApplicationOrEnforcement suitableTime : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (personAuthorizedByMinister ∧ fiscalApplicationOrEnforcement ∧ suitableTime)

/-- A-6.002, s. 39. Minister’s formal demand requires fiscal purpose and proper notification. -/
def formalDemandGateway (law : Applicability)
    (fiscalAdministrationOrEnforcement lawfullyNotifiedFormalDemand : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (fiscalAdministrationOrEnforcement ∧ lawfullyNotifiedFormalDemand)

/-- A-6.002, s. 39.1. Bars introduction of information or documents after an unfulfilled formal demand on application. -/
def excludeUnproducedDemandMaterial (law : Applicability)
    (unfulfilledFormalDemand ministerApplies introductionProhibited : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((unfulfilledFormalDemand ∧ ministerApplies) → introductionProhibited)

/-- A-6.002, s. 39.2. Gates judicial application to compel compliance. -/
def judicialComplianceApplication (law : Applicability)
    (requirementUnder38Or39 personFailedToComply : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (requirementUnder38Or39 ∧ personFailedToComply)

/-- A-6.002, s. 40. Identifies judge, application form and sworn information required for authorization. -/
def judicialSearchAuthorizationGate (law : Applicability)
    (courtOfQuebecJudge exParteApplication swornWrittenInformation agencyEmployee : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (courtOfQuebecJudge ∧ exParteApplication ∧ swornWrittenInformation ∧ agencyEmployee)

/-- A-6.002, s. 40.1. Legal conditions for additional seizure during authorized entry. -/
def additionalSeizureAuthorizationGate (law : Applicability)
    (lawfulSection40EntryAndSearch statutoryGroundForAdditionalItem : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (lawfulSection40EntryAndSearch ∧ statutoryGroundForAdditionalItem)

/-- A-6.002, s. 40.1.0.1. Classifies authority and applicable procedure for telewarrant. -/
def telewarrantApplicationAuthority (law : Applicability)
    (agencyEmployee proceedsUnderPenalProcedure fiscalStatutoryPurpose : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (agencyEmployee ∧ proceedsUnderPenalProcedure ∧ fiscalStatutoryPurpose)

/-- A-6.002, s. 40.1.0.2. Identifies the required authorization source for an electronic search. -/
def electronicSearchAuthority (law : Applicability)
    (authorizationUnder40 authorizationUnder40101 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (authorizationUnder40 ∨ authorizationUnder40101)

/-- A-6.002, s. 40.1.1. Identifies threshold judicial authority and sworn application requirements. -/
def judicialAuthorizationGate (law : Applicability)
    (courtOfQuebecJudge exParteApplication writtenSwornInformation agencyEmployeeAuthorizedByRegulation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (courtOfQuebecJudge ∧ exParteApplication ∧ writtenSwornInformation ∧ agencyEmployeeAuthorizedByRegulation)

/-- A-6.002, s. 40.1.2. Judicial assistance power tied to the original authorization and reasonable need. -/
def assistanceOrderThreshold (law : Applicability)
    (judgeIssuedAuthorizationUnder40Or4011 assistanceReasonablyRequired : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (judgeIssuedAuthorizationUnder40Or4011 ∧ assistanceReasonablyRequired)

/-- A-6.002, s. 40.1.3. Judicial process and inquiry gateway. -/
def fiscalOffenceInquiryAuthorizationGate (law : Applicability)
    (fiscalOffenceInquiry quebecCourtJudge exParteApplication swornWrittenInformation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (fiscalOffenceInquiry ∧ quebecCourtJudge ∧ exParteApplication ∧ swornWrittenInformation)

/-- A-6.002, s. 40.2. Identifies persons entitled to request examination of seized things. -/
def seizedItemInspectionRight (law : Applicability)
    (requestSubmitted seizedUnderListedAuthority requesterIsSourceOrEntitled : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (requestSubmitted ∧ seizedUnderListedAuthority ∧ requesterIsSourceOrEntitled)

/-- A-6.002, s. 40.3. Requires designated custody absent release. -/
def designatedCustody (law : Applicability)
    (seizedUnderListedAuthority ministerReleased designatedCustodian : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((seizedUnderListedAuthority ∧ ¬ ministerReleased) → designatedCustodian)

/-- A-6.002, s. 40.4. Written judicial authorization for sale of seized things. -/
def seizedItemSaleAuthority (law : Applicability)
    (itemSeized ministerApplied judgeGaveWrittenAuthorization : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (itemSeized ∧ ministerApplied ∧ judgeGaveWrittenAuthorization)

/-- A-6.002, s. 40.5. Identifies grounds engaging special statutory disposal. -/
def judicialDisposalGateway (law : Applicability)
    (seized returnBarredByUnlawfulPossession prohibitedQuebecRetailSale : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (seized ∧ (returnBarredByUnlawfulPossession ∨ prohibitedQuebecRetailSale))

/-- A-6.002, s. 40.5.1. Identifies property within the exceptional legal disposal rule. -/
def unidentifiedTobaccoDisposalGate (law : Applicability)
    (seizedTobaccoPackage notIdentifiedUnderSection131 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (seizedTobaccoPackage ∧ notIdentifiedUnderSection131)

/-- A-6.002, s. 40.6. Ordinary one-year maximum where no exception applies. -/
def ordinaryMaximumRetention (law : Applicability)
    (exceptionApplies : Prop)
    (elapsedYears : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ exceptionApplies ∧ elapsedYears ≤ 1)

/-- A-6.002, s. 40.7. Timely application, proof and at least three clear days of notice. -/
def retentionExtensionRequirements (law : Applicability)
    (appliedBeforeExpiry extensionProvedWarranted : Prop)
    (clearNoticeDays : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (appliedBeforeExpiry ∧ extensionProvedWarranted ∧ 3 ≤ clearNoticeDays)

/-- A-6.002, s. 40.8. Identifies property and proceedings for exceptional retention. -/
def exceptionalRetentionGate (law : Applicability)
    (coveredItemDepositOrSaleProceeds qualifyingProceedings : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredItemDepositOrSaleProceeds ∧ qualifyingProceedings)

/-- A-6.002, s. 40.9. Classifies timing facts for judicial intervention. -/
def expiredRetentionJudicialGateway (law : Applicability)
    (periodExpired proceedingsNotYetInstituted : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (periodExpired ∧ proceedingsNotYetInstituted)

/-- A-6.002, s. 40.10. Identifies seized-property return applications under the cross-reference. -/
def returnApplicationGateway (law : Applicability)
    (article138ReturnApplication coveredSeizure : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (article138ReturnApplication ∧ coveredSeizure)

/-- A-6.002, s. 40.11. Requires return of property or its substitute where statutory conditions apply. -/
def returnOfSeizedProperty (law : Applicability)
    (qualifyingReturnCondition returnedToEligiblePerson : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingReturnCondition → returnedToEligiblePerson)

/-- A-6.002, s. 40.12. Justice of the peace may act only within applicable limits. -/
def justiceOfPeaceScope (law : Applicability)
    (withinStatutoryLimits withinSpecifiedAuthority : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (withinStatutoryLimits ∧ withinSpecifiedAuthority)

/-- A-6.002, s. 41. Authorizes inquiry for fiscal purposes whether or not investigator is an Agency employee. -/
def ministerialInquiryAuthorization (law : Applicability)
    (ministerAuthorized fiscalLawPurpose necessaryInquiry : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ministerAuthorized ∧ fiscalLawPurpose ∧ necessaryInquiry)

/-- A-6.002, s. 42. Identifies source classes eligible for copying or equivalent records. -/
def lawfullySourcedCopyGateway (law : Applicability)
    (examined employeePossession filedWithMinister : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (examined ∨ employeePossession ∨ filedWithMinister)

/-- A-6.002, s. 43. Bars hindrance of lawful acts under the Act. -/
def hindranceProhibition (law : Applicability)
    (personPerformsActRequiredOrAuthorized hinderedOrAttempted : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (personPerformsActRequiredOrAuthorized → ¬ hinderedOrAttempted)

/-- A-6.002, s. 44. Confers public inquiry commissioner powers and functions. -/
def inquiryCommissionerPowers (law : Applicability)
    (entrustedWithInquiry usesPublicInquiryCommissionPowers : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (entrustedWithInquiry → usesPublicInquiryCommissionPowers)

/-- A-6.002, s. 45. Right to counsel and own testimony copy. -/
def inquiryWitnessRights (law : Applicability)
    (witnessAtSection41Inquiry mayHaveAdvocate mayReceiveTestimonyCopy : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (witnessAtSection41Inquiry → (mayHaveAdvocate ∧ mayReceiveTestimonyCopy))

/-- A-6.002, s. 46. Identifies who may object to examination or seizure on secrecy grounds. -/
def professionalSecrecyObjectionGate (law : Applicability)
    (advocate notary possessesDocument considersBreach : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((advocate ∨ notary) ∧ possessesDocument ∧ considersBreach)

/-- A-6.002, s. 47. Classifies the categories excluded from statutory professional secrecy. -/
def accountingRecordsUnprotectedBySection47 (law : Applicability)
    (accountingRecords statementsOfAccount supportingDocuments paymentEvidence : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (accountingRecords ∨ statementsOfAccount ∨ supportingDocuments ∨ paymentEvidence)

/-- A-6.002, s. 48. Protects the document from review or copying upon objection. -/
def objectionImmediateHandling (law : Applicability)
    (professionalObjected examinedOrCopied protectedParcel : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (professionalObjected → (¬ examinedOrCopied ∧ protectedParcel))

/-- A-6.002, s. 49. Requires the objector to supply the last known client address. -/
def clientAddressAfterObjection (law : Applicability)
    (professionalObjected gaveLastKnownClientAddress : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (professionalObjected → gaveLastKnownClientAddress)

/-- A-6.002, s. 50. Fourteen-day filing period after parcel entrusted to clerk. -/
def privilegeApplicationDeadline (law : Applicability)
    (objectorOrClient : Prop)
    (daysSinceEntrustment : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (objectorOrClient ∧ daysSinceEntrustment ≤ 14)

/-- A-6.002, s. 51. Judicial hearing date no more than 21 days after presentation. -/
def privilegeHearingDate (law : Applicability)
    (daysSinceApplicationPresented : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (daysSinceApplicationPresented ≤ 21)

/-- A-6.002, s. 52. Requires confidential hearing and summary decision. -/
def closedPrivilegeHearing (law : Applicability)
    (privilegeApplication heardInCamera decidedSummarily : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (privilegeApplication → (heardInCamera ∧ decidedSummarily))

/-- A-6.002, s. 53. Models the statutory reasonable-ground defence to refusal. -/
def reasonableProfessionalRefusalDefence (law : Applicability)
    (advocateOrNotary establishesReasonableGrounds : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (advocateOrNotary ∧ establishesReasonableGrounds)

/-- A-6.002, s. 53.1. Identifies cases subject to the statutory bar on refusing examination or seizure. -/
def professionalObjectionExclusion (law : Applicability)
    (professionalOrReligiousSecrecy exceptionUnder46To53 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (professionalOrReligiousSecrecy ∧ ¬ exceptionUnder46To53)

/-- A-6.002, s. 54. Identifies instrument and residency relevant to an ownership certificate. -/
def interestDividendCertificateGate (law : Applicability)
    (coveredInstrument residentNegotiator : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredInstrument ∧ residentNegotiator)

/-- A-6.002, s. 55. Duty to issue in prescribed manner, time and place. -/
def debtorCertificateIssuance (law : Applicability)
    (requiredCertificateFurnished issuedAsPrescribed : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (requiredCertificateFurnished → issuedAsPrescribed)

/-- A-6.002, s. 58. Four named corporate signing officers. -/
def corporateDocumentSigner (law : Applicability)
    (president vicePresident secretary treasurer : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (president ∨ vicePresident ∨ secretary ∨ treasurer)

/-- A-6.002, s. 58.1. Identifies the gate for identification details in a fiscal filing. -/
def requiredIdentificationInformationGateway (law : Applicability)
    (prescribedPerson ministerRequires fiscalDocument : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (prescribedPerson ∧ ministerRequires ∧ fiscalDocument)

/-- A-6.002, s. 58.1.1. Identifies persons whose identification can be required. -/
def coveredIdentificationSubjects (law : Applicability)
    (filingPerson referredPerson : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (filingPerson ∨ referredPerson)

/-- A-6.002, s. 58.1.2. Identifies trusts covered by the identifier provision. -/
def trustIdentifierGateway (law : Applicability)
    (trustRequiredToFile trustNamedInRequiredFiling : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (trustRequiredToFile ∨ trustNamedInRequiredFiling)

/-- A-6.002, s. 58.2. Requires furnishing identification information to the required filer on request. -/
def requestedIdentifierDuty (law : Applicability)
    (requestedByPersonLegallyRequiredToFile providesRequiredInformation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (requestedByPersonLegallyRequiredToFile → providesRequiredInformation)

/-- A-6.002, s. 59. Identifies principal filing or demand failures penalized. -/
def ordinaryPenaltyFilingFailureGateway (law : Applicability)
    (missedPrescribedFiling failedSection39Demand : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (missedPrescribedFiling ∨ failedSection39Demand)

/-- A-6.002, s. 59.0.0.1. Initial $250 statutory date band for filing method failure. -/
def initialCorporateElectronicFilingPenalty (law : Applicability)
    (failureUnder3712 : Prop)
    (endDate penalty : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (failureUnder3712 ∧ 20110531 < endDate ∧ endDate < 20120601 ∧ penalty = 250)

/-- A-6.002, s. 59.0.0.2. Per-return penalty for corporations and natural persons. -/
def preparerElectronicFilingPenalty (law : Applicability)
    (corporation : Bool)
    (failures penalty : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (penalty = failures * (if corporation then 100 else 25))

/-- A-6.002, s. 59.0.0.3. Identifies method-of-filing failures subject to the volume-based penalty. -/
def informationReturnMethodPenaltyGateway (law : Applicability)
    (coveredInformationReturn wrongFilingMethod : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredInformationReturn ∧ wrongFilingMethod)

/-- A-6.002, s. 59.0.0.4. Applies volume brackets, hundred-day cap and $100 minimum to a classified late return. -/
def lateInformationReturnPenalty (law : Applicability)
    (returns days penalty : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (penalty = max 100 ((if returns ≤ 50 then 10 else if returns ≤ 500 then 15 else if returns ≤ 2500 then 25 else if returns ≤ 10000 then 50 else 75) * min days 100))

/-- A-6.002, s. 59.0.0.5. Applies operator counts and 100-day cap to classified form failures. -/
def passengerTransportFormPenalty (law : Applicability)
    (operators days penalty : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (penalty = (if operators ≤ 50 then 10 else if operators ≤ 5000 then 25 else if operators ≤ 10000 then 50 else 75) * min days 100)

/-- A-6.002, s. 59.0.0.6. One hundred dollars per classified failure. -/
def section272FailurePenalty (law : Applicability)
    (failures penalty : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (penalty = 100 * failures)

/-- A-6.002, s. 59.0.2. Ordinary penalty for omitting prescribed form information. -/
def ordinaryMissingFormInformationPenalty (law : Applicability)
    (requiredInformationOmitted : Prop)
    (penalty : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (requiredInformationOmitted ∧ penalty = 100)

/-- A-6.002, s. 59.0.3. Penalty exception for applying and supplying the identifier within the respective 15-day periods. -/
def identifierAssignmentRelief (law : Applicability)
    (coveredIdentifier : Prop)
    (daysToApply daysToProvide : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredIdentifier ∧ daysToApply ≤ 15 ∧ daysToProvide ≤ 15)

/-- A-6.002, s. 59.1. Identifies the nonpayment related to a tip allocation failure. -/
def unallocatedTipRemittancePenaltyGateway (law : Applicability)
    (failureToPayOrRemit relatedToUnallocatedTip : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (failureToPayOrRemit ∧ relatedToUnallocatedTip)

/-- A-6.002, s. 59.2. Fifteen percent penalty on failure to deduct, withhold or collect. -/
def withholdingFailurePenalty (law : Applicability)
    (requiredAmount penalty : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (penalty = requiredAmount * (15/100))

/-- A-6.002, s. 59.2.1. Identifies the refund discrepancy branch. -/
def salesTaxRefundStatementPenaltyGateway (law : Applicability)
    (statementOrOmissionOnSalesTaxReturn alteredRefund : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (statementOrOmissionOnSalesTaxReturn ∧ alteredRefund)

/-- A-6.002, s. 59.2.2. At least $500 of unreported income and a qualifying prior failure. -/
def repeatedUnreportedIncomeGateway (law : Applicability)
    (unreportedIncome : Nat)
    (qualifyingPriorFailure : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (500 ≤ unreportedIncome ∧ qualifyingPriorFailure)

/-- A-6.002, s. 59.2.3. Identifies reporting institution missing the sales-tax deadline. -/
def reportingInstitutionPenaltyGateway (law : Applicability)
    (reportingInstitution missedStatutoryDeadline : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (reportingInstitution ∧ missedStatutoryDeadline)

/-- A-6.002, s. 59.3. Mental-state and document requirements for fiscal misstatement penalty. -/
def intentOrGrossNegligenceStatementGate (law : Applicability)
    (statementOrOmission fiscalDocument wilful grossNegligenceEquivalent : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (statementOrOmission ∧ fiscalDocument ∧ (wilful ∨ grossNegligenceEquivalent))

/-- A-6.002, s. 59.3.1. Models culpable failure to perform a statutory duty. -/
def intentOrGrossNegligenceDutyGate (law : Applicability)
    (failedFiscalDuty wilful grossNegligenceEquivalent : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (failedFiscalDuty ∧ (wilful ∨ grossNegligenceEquivalent))

/-- A-6.002, s. 59.4. Statutory fifty-percent penalty for established wilful evasion or attempt. -/
def wilfulEvasionPenalty (law : Applicability)
    (wilfulEvasionOrAttempt : Prop)
    (amount penalty : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (wilfulEvasionOrAttempt ∧ penalty = amount/2)

/-- A-6.002, s. 59.5.1. Models intent and indifference branches of culpable conduct. -/
def culpableConductSelectedClasses (law : Applicability)
    (tantamountToIntent indifferenceToCompliance : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (tantamountToIntent ∨ indifferenceToCompliance)

/-- A-6.002, s. 59.5.2. Includes causing subordinate to act or omit information. -/
def subordinateParticipation (law : Applicability)
    (causedSubordinateAct causedSubordinateOmission : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (causedSubordinateAct ∨ causedSubordinateOmission)

/-- A-6.002, s. 59.5.3. Identifies participation and awareness gateways for advisor penalty. -/
def falseStatementKnowledgeGate (law : Applicability)
    (madeAssentedOrParticipated falseStatement actualOrConstructiveKnowledge : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (madeAssentedOrParticipated ∧ falseStatement ∧ actualOrConstructiveKnowledge)

/-- A-6.002, s. 59.5.4. Reliance alone does not establish culpable conduct in the protected case. -/
def goodFaithAdvisorReliance (law : Applicability)
    (goodFaithReliance onlyGround : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (goodFaithReliance ∧ onlyGround)

/-- A-6.002, s. 59.5.5. Excludes listed services as sole ground of participation. -/
def clericalServicesException (law : Applicability)
    (clericalNonBookkeeping secretarial soleBasis : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((clericalNonBookkeeping ∨ secretarial) ∧ soleBasis)

/-- A-6.002, s. 59.5.6. Identifies statutory gross compensation context. -/
def grossCompensationGate (law : Applicability)
    (assessedUnder5953 compensationInRespectOfFalseStatement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (assessedUnder5953 ∧ compensationInRespectOfFalseStatement)

/-- A-6.002, s. 59.5.7. Nullity dates back to assessment. -/
def vacatedAssessmentDeemedNull (law : Applicability)
    (vacatedUnder5953 : Prop)
    (assessedAt nullSince : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (vacatedUnder5953 ∧ assessedAt = nullSince)

/-- A-6.002, s. 59.5.8. Identifies covered employees other than specified employees. -/
def nonspecifiedEmployeeRuleGate (law : Applicability)
    (employeeOfOtherPerson specifiedEmployee : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (employeeOfOtherPerson ∧ ¬ specifiedEmployee)

end QuebecLaw.TaxAdministration.Provisions175To261
