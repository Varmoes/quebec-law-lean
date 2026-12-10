namespace QuebecLaw.PenalProcedure.SearchAuthorizations

inductive PublicInterestAction where
  | interveneFirstInstance
  | interveneAppeal
  | stay (beforeFirstJudgment : Prop)
  | continueAfterStay (withinSixMonths : Prop)

inductive ServiceContext where
  | ordinaryProceeding
  | statementOfOffence
  | applicationForRevocation
  | noticeOfAppeal
  | applicationForLeaveToAppeal


/-- Section 95. Classifies the three statutory categories of things sought in a search. -/
def searchPurposeCovered
    (potentialEvidence possessionIsOffence obtainedByOffence : Prop) : Prop :=
  potentialEvidence ∨ possessionIsOffence ∨ obtainedByOffence

/-- Section 96. Distinguishes dwelling emergency gate from consent or urgency outside a dwelling. -/
def warrantlessExceptionAvailable
    (dwelling premisesControllerConsents urgentCircumstances reasonableGroundsPersonalDangerEmergency : Prop) : Prop :=
  (dwelling ∧ reasonableGroundsPersonalDangerEmergency) ∨ (¬ dwelling ∧ (premisesControllerConsents ∨ urgentCircumstances))

/-- Section 97. Additional reasonable grounds concerning offence and location. -/
def warrantlessSearchGroundsSatisfied
    (reasonableGroundsAnOffenceWasCommitted reasonableGroundsThingIsAtPlace : Prop) : Prop :=
  reasonableGroundsAnOffenceWasCommitted ∧ reasonableGroundsThingIsAtPlace

/-- Section 98. Limits applicants to peace officers and persons authorized by statute to enforce legislation. -/
def searchApplicationActorEligible
    (peaceOfficer statutoryEnforcementPerson : Prop) : Prop :=
  peaceOfficer ∨ statutoryEnforcementPerson

/-- Section 99. Ordinary warrant uses oral application and affidavit, while telewarrant uses telecommunications and statement. -/
def applicationFormSatisfied
    (warrant oral supportedByAffidavit qualifyingTelecommunication statementMade : Prop) : Prop :=
  (warrant ∧ oral ∧ supportedByAffidavit) ∨ (¬ warrant ∧ qualifyingTelecommunication ∧ statementMade)

/-- Section 100. Verbatim record and post-issuance original and prompt filing duties for non-written telewarrants. -/
def nonWrittenTelewarrantSafeguardsSatisfied
    (verballyRecorded warrantIssued signedOriginal filedPromptly : Prop) : Prop :=
  verballyRecorded ∧ (warrantIssued → (signedOriginal ∧ filedPromptly))

/-- Section 101. Applicant prepares and signs duplicate identifying issuance and oath status. -/
def nonWrittenTelewarrantDuplicateSatisfied
    (nonWrittenTelewarrant duplicatePrepared requiredDetailsIncluded applicantSigned : Prop) : Prop :=
  nonWrittenTelewarrant → (duplicatePrepared ∧ requiredDetailsIncluded ∧ applicantSigned)

/-- Section 101.1. Written telewarrant statement is deemed under oath if truth attested to best knowledge. -/
def writtenTelewarrantStatementDeemedSworn
    (writtenTelecommunication truthToBestKnowledgeAttested : Prop) : Prop :=
  writtenTelecommunication ∧ truthToBestKnowledgeAttested

/-- Section 102. Ordinary warrant judge has jurisdiction in search district or alleged offence district. -/
def ordinaryIssuingJudgeTerritorialGate
    (searchDistrict offenceDistrict : Prop) : Prop :=
  searchDistrict ∨ offenceDistrict

/-- Section 103. Issuance requires judicial satisfaction of reasonable offence and location grounds. -/
def issuingGroundsSatisfied
    (judgeSatisfiedOfReasonableOffenceGrounds judgeSatisfiedOfReasonableLocationGrounds : Prop) : Prop :=
  judgeSatisfiedOfReasonableOffenceGrounds ∧ judgeSatisfiedOfReasonableLocationGrounds

/-- Section 104. Warrant identifies responsible actor, place or object searched, things sought, number and reporting duty. -/
def authorizationContentsSatisfied
    (searchLead identifiedSearchLocation identifiedThings numbered reportingDutyStated : Prop) : Prop :=
  searchLead ∧ identifiedSearchLocation ∧ identifiedThings ∧ numbered ∧ reportingDutyStated

/-- Section 105. Provincial executory territory for warrant or telewarrant. -/
def warrantExecutableInQuebec
    (validSearchWarrantOrTelewarrant locationInQuebec : Prop) : Prop :=
  validSearchWarrantOrTelewarrant ∧ locationInQuebec

/-- Section 106. Fifteen-day commencement cap with written authorization for restricted times or holidays. -/
def executionTimeRuleSatisfied
    (daysSinceIssue : Nat) (outsideOrdinaryHours holiday issuingJudgeWrittenAuthorization : Prop) : Prop :=
  daysSinceIssue ≤ 15 ∧ ((outsideOrdinaryHours ∨ holiday) → issuingJudgeWrittenAuthorization)

/-- Section 107. Search actors include peace officers, statutory enforcement personnel and other judicially authorized persons. -/
def searchActorEligible
    (peaceOfficer statutoryEnforcementPerson authorizedByIssuingJudge : Prop) : Prop :=
  peaceOfficer ∨ statutoryEnforcementPerson ∨ authorizedByIssuingJudge

/-- Section 108. Duties of identification, notice, warrant access and request where people are present. -/
def presenceDisclosureDutiesSatisfied
    (personsPresent identityAndCapacity offenceIdentified warrantExaminationAndCopy requestForSpecifiedThings : Prop) : Prop :=
  personsPresent → (identityAndCapacity ∧ offenceIdentified ∧ warrantExaminationAndCopy ∧ requestForSpecifiedThings)

/-- Section 109. Search of person present is limited by reasonable grounds about the searched-for thing. -/
def personSearchGroundsSatisfied
    (personPresent reasonableGroundsPersonHasSoughtThing : Prop) : Prop :=
  personPresent ∧ reasonableGroundsPersonHasSoughtThing

/-- Section 109.1. Data-search powers depend on valid Division authorization covering the data. -/
def dataSearchSubordinateAuthority
    (validDivisionAuthorization coveredData : Prop) : Prop :=
  validDivisionAuthorization ∧ coveredData

/-- Section 110. Seizure minutes document time, location, authority, item, identities and seizing actor. -/
def seizureMinutesContentsSatisfied
    (place dateAndTime authorizationNumberOrWarrantlessReasons summaryDescription knownIdentities entitlementInformation seizorNameAndCapacity : Prop) : Prop :=
  place ∧ dateAndTime ∧ authorizationNumberOrWarrantlessReasons ∧ summaryDescription ∧ knownIdentities ∧ entitlementInformation ∧ seizorNameAndCapacity

/-- Section 111. Duplicate minutes remitted to eligible recipient or filed promptly if premises unoccupied. -/
def seizureMinutesDistributionSatisfied
    (premisesUnoccupied duplicateRemitted promptCourtFiling : Prop) : Prop :=
  (premisesUnoccupied ∧ promptCourtFiling) ∨ (¬ premisesUnoccupied ∧ duplicateRemitted)

/-- Section 112. Conspicuous notice of search and specified information if anything was seized at unoccupied premises. -/
def unoccupiedPremisesNoticeSatisfied
    (noOnePresent conspicuousSearchNotice seizureMade filingOfficeAndInquiryLocationIndicated : Prop) : Prop :=
  noOnePresent → (conspicuousSearchNotice ∧ (seizureMade → filingOfficeAndInquiryLocationIndicated))

/-- Section 113. Written report filed within fifteen days after execution window unless judicially extended. -/
def warrantReportTimely
    (daysAfterExecutionWindowExpires : Nat) (judgeGrantedExtension withinExtension : Prop) : Prop :=
  daysAfterExecutionWindowExpires ≤ 15 ∨ (judgeGrantedExtension ∧ withinExtension)

/-- Section 114. Prompt report to judge and supporting affidavit for warrantless search. -/
def warrantlessReportSatisfied
    (notAuthorizedByWarrantOrTelewarrant promptlyReported affidavitFiled : Prop) : Prop :=
  notAuthorizedByWarrantOrTelewarrant → (promptlyReported ∧ affidavitFiled)

/-- Section 115. Reasonable opportunity to object before examining potentially confidential material unless entitled person consents. -/
def secrecyObjectionOpportunityRequired
    (coveredConfidentialInformation entitledPersonConsented : Prop) : Prop :=
  coveredConfidentialInformation ∧ ¬ entitledPersonConsented

/-- Section 116. Subject to objection, preserve confidentiality and transfer identified sealed material to competent clerk. -/
def objectedMaterialProtected
    (objectionRaised keptUnexaminedAndUncopied objectorPresent packagedSealedIdentified promptDeliveryToCourtClerk : Prop) : Prop :=
  objectionRaised → (keptUnexaminedAndUncopied ∧ objectorPresent ∧ packagedSealedIdentified ∧ promptDeliveryToCourtClerk)

/-- Section 117. Objector or confidentiality holder may examine with leave and supervision. -/
def confidentialMaterialExaminationPermitted
    (objectorOrConfidentialityHolder judicialLeave judgeOrAuthorizedClerkPresent : Prop) : Prop :=
  objectorOrConfidentialityHolder ∧ judicialLeave ∧ judgeOrAuthorizedClerkPresent

end QuebecLaw.PenalProcedure.SearchAuthorizations
