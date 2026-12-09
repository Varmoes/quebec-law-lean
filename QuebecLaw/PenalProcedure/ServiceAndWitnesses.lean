/-! Partial Code of Penal Procedure sections 22.1 through 48. -/
namespace QuebecLaw.PenalProcedure.ServiceAndWitnesses

inductive PublicNoticeMedium where
  | printedNewspaper | website | courtOffice
  deriving DecidableEq

def publicNoticePublicationCompliant (medium : PublicNoticeMedium)
    (publishedDays publicationCount : Nat) (likelyToReachAddressee
      statesRetrievalPlaceAndThirtyDayDeadline mentionsJudgeOrBailiffAuthority
      repeatedPublicationRequired : Prop) : Prop :=
  likelyToReachAddressee ∧ statesRetrievalPlaceAndThirtyDayDeadline ∧
    mentionsJudgeOrBailiffAuthority ∧ 1 ≤ publicationCount ∧
    (1 < publicationCount → repeatedPublicationRequired) ∧
    (medium ≠ .printedNewspaper → 30 ≤ publishedDays)

def publicNoticeServiceDeemedEffective (retrievalDeadlineExpired : Prop) : Prop :=
  retrievalDeadlineExpired

inductive RecipientLocation where
  | naturalPersonWithoutQuebecResidence | legalPersonWithoutPrescribedQuebecLinks
  | quebecConnection
  deriving DecidableEq

inductive ForeignServiceMethod where
  | mail | agreementMethod
  deriving DecidableEq

def alternativeServiceAuthorizationDistrictAllowed (requestedByProsecutorOrServer
    serviceDistrictDifferentFromIssuingDistrict statutoryAlternativeDistrict : Prop) : Prop :=
  requestedByProsecutorOrServer ∧
    (serviceDistrictDifferentFromIssuingDistrict ∨ statutoryAlternativeDistrict)

def shallAttemptLeavingCopyAfterRefusal (refusedDelivery : Prop) : Prop := refusedDelivery

inductive InterprovincialWitnessDirection where
  | witnessResidesElsewhereInCanada | quebecResidentSummonedInOtherCanadianJurisdiction
  deriving DecidableEq

def InterprovincialWitnessDirection.civilProcedureRule :
    InterprovincialWitnessDirection → Nat
  | .witnessResidesElsewhereInCanada => 497
  | .quebecResidentSummonedInOtherCanadianJurisdiction => 498

inductive Signatory where
  | judge | clerk | summoningPartysAttorney | other
  deriving DecidableEq

inductive WitnessCategory where
  | judge | minister | deputyMinister | detained | other
  deriving DecidableEq

def WitnessCategory.requiresSpecialAuthorization : WitnessCategory → Prop
  | .judge | .minister | .deputyMinister | .detained => True
  | .other => False

def WitnessCategory.ordinaryNoticeDays : WitnessCategory → Nat
  | .judge | .minister | .deputyMinister => 10
  | .detained | .other => 5

inductive NewSummonsServiceFrench where
  | bailiff | peaceOfficer | registeredMail
  deriving DecidableEq

/-- Section 42(1). The French text lists peace officer and registered mail separately.
The English text joins them in the phrase “by a peace officer by registered mail.” -/
def newSummonsMayBeOrderedFrench (failedToAppearOrLeftBeforeRelease : Prop)
    (_ : NewSummonsServiceFrench) : Prop :=
  failedToAppearOrLeftBeforeRelease

def newSummonsMayBeOrderedExpressEnglish (failedToAppearOrLeftBeforeRelease
    serviceByBailiff serviceByPeaceOfficerByRegisteredMail : Prop) : Prop :=
  failedToAppearOrLeftBeforeRelease ∧
    (serviceByBailiff ∨ serviceByPeaceOfficerByRegisteredMail)


/-- Section 22.1. Judge authorization or bailiff after recorded unsuccessful attempt if imprisonment not requested. Defines publication and deemed-service rules separately. -/
def publicNoticeAuthority
    (authorizedByJudge failedBailiffAttemptRecorded imprisonmentRequested : Prop) : Prop :=
  authorizedByJudge ∨ (failedBailiffAttemptRecorded ∧ ¬ imprisonmentRequested)

/-- Section 23. Qualified natural or legal addressee served outside Québec by mail or applicable agreed method. -/
def extraProvincialServiceAllowed
    (recipient : RecipientLocation) (method : ForeignServiceMethod) (proceedingServedOutsideQuebec applicableGovernmentAgreement : Prop) : Prop :=
  proceedingServedOutsideQuebec ∧ recipient ≠ .quebecConnection ∧ (method = .mail ∨ applicableGovernmentAgreement)

/-- Section 24. Judge may authorize alternate service when necessary. Specifies qualifying district separately. -/
def differentServiceMethodAuthorized
    (judgeAuthorizes circumstancesRequire : Prop) : Prop :=
  judgeAuthorizes ∧ circumstancesRequire

/-- Section 25. Refusal deemed served at refusal when recorded, with a separate duty to attempt leaving a copy. -/
def refusedDeliveryDeemedServed
    (refused recordedPlaceDateAndTime : Prop) : Prop :=
  refused ∧ recordedPlaceDateAndTime

/-- Section 26. Attestation of service identifies server, recipient, place and time and is deemed sworn. -/
def ordinaryServiceAttestationCompliant
    (serverName recipientName placeDateAndTime : Prop) : Prop :=
  serverName ∧ recipientName ∧ placeDateAndTime

/-- Section 27. Carrier service evidence uses receipt or delivery notice, or sender declaration referring to status. -/
def carrierServiceAttestationCompliant
    (receiptOrDeliveryNotice senderDeclaration statusReferenced : Prop) : Prop :=
  receiptOrDeliveryNotice ∨ (senderDeclaration ∧ statusReferenced)

/-- Section 27.1. Retention of technological transmission provenance, destination, date and exact time. -/
def technologyServiceAttestationCompliant
    (dateHourMinute source destination informationRetained : Prop) : Prop :=
  dateHourMinute ∧ source ∧ destination ∧ informationRetained

/-- Section 27.2. Copy with date and publication method or place serves as attestation. -/
def publicNoticeAttestationCompliant
    (copyOfNotice dateShown methodOrPlaceShown : Prop) : Prop :=
  copyOfNotice ∧ dateShown ∧ methodOrPlaceShown

/-- Section 28. Where required, serve or notify proper parental authority for a minor. -/
def parentalServiceOrNoticeCompliant
    (age : Nat) (codeRequiresParentServiceOrNotice bothParentsOrOtherAuthorityServedOrNotified : Prop) : Prop :=
  (age < 18 ∧ codeRequiresParentServiceOrNotice) → bothParentsOrOtherAuthorityServedOrNotified

/-- Section 29. Irregular service remains valid on judicial satisfaction of actual examination, with discretionary orders. -/
def irregularServiceRemainsValid
    (judgeSatisfiedRecipientExaminedProceeding : Prop) : Prop :=
  judgeSatisfiedRecipientExaminedProceeding

/-- Section 30. Ordinary oral application without notice and prescribed contents for required notice. -/
def oralApplicationCompliant
    (otherwiseProvided oralApplication priorNoticeRequired priorNoticeHasNatureGroundsDateAndPlace : Prop) : Prop :=
  (¬ otherwiseProvided → oralApplication) ∧ (priorNoticeRequired → priorNoticeHasNatureGroundsDateAndPlace)

/-- Section 31. Facts, reasons, relief, affidavit and required notice, with limited authorization exception. -/
def writtenApplicationCompliant
    (conciseFactsGroundsAndRelief swornAffidavit article9Paragraph3Authorization presentationNoticeGiven : Prop) : Prop :=
  conciseFactsGroundsAndRelief ∧ swornAffidavit ∧ (¬ article9Paragraph3Authorization → presentationNoticeGiven)

/-- Section 32. Default five clear days for adverse service and filing, with court-rule filing deadline caveat. -/
def applicationServiceAndFilingTimely
    (clearDaysBeforeService clearDaysBeforeFiling prescribedFilingClearDays : Nat) (otherwiseProvided : Prop) (applicableCourtRuleChangesFilingPeriod : Bool) : Prop :=
  ¬ otherwiseProvided ∧ 5 ≤ clearDaysBeforeService ∧ (if applicableCourtRuleChangesFilingPeriod then prescribedFilingClearDays ≤ clearDaysBeforeFiling else 5 ≤ clearDaysBeforeFiling)

/-- Section 33. Contest orally unless judge allows writing. -/
def applicationOppositionFormAllowed
    (oral judgePermittedWriting : Prop) : Prop :=
  oral ∨ judgePermittedWriting

/-- Section 34. Notice periods in specified Civil Procedure provisions cannot delay release. -/
def releaseMustNotBeDelayedByCivilNoticePeriods
    (questionUnderCivilProcedure76To78 : Prop) : Prop :=
  questionUnderCivilProcedure76To78

/-- Section 35. Witness summons and conditions for requiring production. -/
def witnessSummonsCompliant
    (issuedByPartyOrThroughCompetentJudgeOrClerk named requestedAttendanceDetails thingsRequested relevantAndInPossessionOrControl : Prop) : Prop :=
  issuedByPartyOrThroughCompetentJudgeOrClerk ∧ named ∧ requestedAttendanceDetails ∧ (thingsRequested → relevantAndInPossessionOrControl)

/-- Section 35.1. Outbound attendance and immunity under art. 497 or inbound homologation under art. 498. Judge exercises court powers. -/
def interprovincialWitnessRuleApplies
    (direction : InterprovincialWitnessDirection) (statutoryRule : Nat) (judgeExercisesCourtPowers : Prop) : Prop :=
  judgeExercisesCourtPowers ∧ statutoryRule = direction.civilProcedureRule

/-- Section 36. Attendance as specified until released by presiding judge. -/
def summonedWitnessAttendanceCompliant
    (properAttendance stayedUntilReleasedByJudge : Prop) : Prop :=
  properAttendance ∧ stayedUntilReleasedByJudge

/-- Section 37. Judge, clerk or summoning party’s lawyer signs. -/
def summonsSignatureCompliant
    (signedBy : Signatory) : Prop :=
  signedBy ≠ .other

/-- Section 38. Minister, deputy minister, judge or detained person requires noted judicial authorization and useful testimony for statutory purpose. -/
def speciallyProtectedWitnessSummonsCompliant
    (witness : WitnessCategory) (judgeAuthorizationNoted usefulForStatutoryPurpose : Prop) : Prop :=
  witness.requiresSpecialAuthorization → judgeAuthorizationNoted ∧ usefulForStatutoryPurpose

/-- Section 39. Senior institutional officer ensures attendance at time and place specified. -/
def detainedWitnessAttendanceDutyApplies
    (summonedWitnessInCoveredDetention : Prop) : Prop :=
  summonedWitnessInCoveredDetention

/-- Section 40. Default five clear days, ten for a judge, minister or deputy minister. -/
def ordinaryWitnessServiceTimely
    (witness : WitnessCategory) (clearDaysBeforeHearing : Nat) : Prop :=
  witness.ordinaryNoticeDays ≤ clearDaysBeforeHearing

/-- Section 41. Urgent reduction with absolute twelve-hour minimum and judge-only exception for specified officeholders. -/
def urgentWitnessServiceReductionAllowed
    (witness : WitnessCategory) (hoursBeforeHearing : Nat) (urgency applicationMade authorizedByJudge authorizedByEligibleClerk authorizationNoted : Prop) : Prop :=
  urgency ∧ applicationMade ∧ authorizationNoted ∧ 12 ≤ hoursBeforeHearing ∧ (authorizedByJudge ∨ (authorizedByEligibleClerk ∧ witness.ordinaryNoticeDays = 5))

/-- Section 42. Judicial decision gate after nonappearance or leaving. Separately models new summons and service wording variants. -/
def nonAttendanceWarrantMayIssue
    (failedToAppearOrLeftBeforeRelease judicialFindingUseful dulySummonedProofOfReceipt judicialFindingEvadingJustice : Prop) : Prop :=
  failedToAppearOrLeftBeforeRelease ∧ ((judicialFindingUseful ∧ dulySummonedProofOfReceipt) ∨ judicialFindingEvadingJustice)

/-- Section 43. Judicial district, usefulness and one of three listed findings for warrant issuance. -/
def warrantRequiredOnJudicialFinding
    (judgeOfHearingDistrict usefulTestimony wouldFailToAttendEvenIfDulySummoned evadesService breachOfSection51Conditions : Prop) : Prop :=
  judgeOfHearingDistrict ∧ usefulTestimony ∧ (wouldFailToAttendEvenIfDulySummoned ∨ evadesService ∨ breachOfSection51Conditions)

/-- Section 44. Witness identified, reasons stated, court production ordered and issuing judge signs. -/
def witnessWarrantFormCompliant
    (named reasonStated ordersProductionBeforeJudge signedByIssuingJudge : Prop) : Prop :=
  named ∧ reasonStated ∧ ordersProductionBeforeJudge ∧ signedByIssuingJudge

/-- Section 45. Unexecuted warrant void after one year unless timely renewed by issuing judge. -/
def witnessWarrantUnexpired
    (withinYearOfIssue validlyRenewedBeforeExpiry : Prop) : Prop :=
  withinYearOfIssue ∨ validlyRenewedBeforeExpiry

/-- Section 46. Identification, reasons, timely warrant access and necessity limits, including dwelling-entry order access if applicable. -/
def witnessWarrantRightsCompliant
    (identityAndCapacityStated reasonsExplained warrantAccessProvidedPromptly dwellingEntryOrderUsed dwellingEntryOrderMadeAvailable forceWithinNecessity : Prop) : Prop :=
  identityAndCapacityStated ∧ reasonsExplained ∧ warrantAccessProvidedPromptly ∧ (dwellingEntryOrderUsed → dwellingEntryOrderMadeAvailable) ∧ forceWithinNecessity

/-- Section 47. Statutory entry constraints and advance notice safeguards subject to s. 94.1. -/
def witnessWarrantEntrySafeguardsMet
    (section941RequirementsMet reasonableGroundsWitnessPresent presenceAndPurposeNotified statutoryNoticeExceptionEstablished : Prop) : Prop :=
  section941RequirementsMet ∧ reasonableGroundsWitnessPresent ∧ (presenceAndPurposeNotified ∨ statutoryNoticeExceptionEstablished)

/-- Section 48. Youth protection custody, authorized facility and prompt reasonable efforts to notify parents. -/
def minorWitnessCustodyCompliant
    (age : Nat) (placedWithLocalYouthProtectionDirector heldAtSection7FacilityUntilJudge reasonableStepsForPromptParentalNotice : Prop) : Prop :=
  (age < 18) → placedWithLocalYouthProtectionDirector ∧ heldAtSection7FacilityUntilJudge ∧ reasonableStepsForPromptParentalNotice

end QuebecLaw.PenalProcedure.ServiceAndWitnesses
