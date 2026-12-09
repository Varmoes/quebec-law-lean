namespace QuebecLaw.Police.PoliceEthicsHearings

/-- Section 210: statements and the prior fiscal year's activity report go to the Minister. -/
def financialAndActivitySubmissionCompliant (withinFourMonthsOfFiscalYearEnd
    financialStatementsSent priorFiscalYearActivityReportSent : Prop) : Prop :=
  withinFourMonthsOfFiscalYearEnd ∧ financialStatementsSent ∧ priorFiscalYearActivityReportSent

inductive TablingTrigger where
  | receipt | nextOpeningOrResumption
  deriving DecidableEq

def tablingTrigger (assemblySittingAtReceipt : Bool) : TablingTrigger :=
  if assemblySittingAtReceipt then .receipt else .nextOpeningOrResumption

def timelyTabling (assemblySittingAtReceipt : Bool) (daysFromReceipt daysFromOpeningOrResumption : Nat) :
    Prop :=
  (if assemblySittingAtReceipt then daysFromReceipt else daysFromOpeningOrResumption) ≤ 30

/-- Section 211: the Auditor General audits the Tribunal's books and accounts. -/
def tribunalAuditCompliant (booksAndAccountsAuditedByAuditorGeneral : Prop) : Prop :=
  booksAndAccountsAuditedByAuditorGeneral

inductive TribunalCertifier where
  | chair | viceChair | clerk

/-- Section 212: certification confers authenticity for documents of the Tribunal or its record. -/
def tribunalDocumentAuthentic (_certifier : TribunalCertifier)
    (emanatesFromTribunal partOfTribunalRecords certified : Prop) : Prop :=
  (emanatesFromTribunal ∨ partOfTribunalRecords) ∧ certified

/-- Section 213: these cross-references are applied with necessary modifications. -/
def adaptedProvisionsApply (sectionNumber : Nat) (tribunalOrMember : Prop) : Prop :=
  tribunalOrMember ∧ (sectionNumber = 135 ∨ sectionNumber = 139 ∨
    sectionNumber = 151 ∨ sectionNumber = 193)

/-- Sections 214–215: filing institutes the matter and the Commissioner acts as complainant when filing. -/
def tribunalSeized (citationFiledInTribunalOffice : Prop) : Prop :=
  citationFiledInTribunalOffice

def commissionerMayFileCitation : Prop := True

def commissionerActsAsComplainant (filedByCommissioner : Prop) : Prop :=
  filedByCommissioner

structure CitationCount where
  conductDescribed : Prop
  allegedlyBreachedCodeProvisionIndicated : Prop
  timeCircumstancesIndicated : Prop
  placeCircumstancesIndicated : Prop

/-- Section 216: count and content compliance. -/
def citationCountCompliant (count : CitationCount) : Prop :=
  count.conductDescribed ∧ count.allegedlyBreachedCodeProvisionIndicated ∧
    count.timeCircumstancesIndicated ∧ count.placeCircumstancesIndicated

def citationCompliant (allegedTransgressions : Nat) (counts : List CitationCount) : Prop :=
  counts.length = allegedTransgressions ∧ ∀ count ∈ counts, citationCountCompliant count

/-- Section 217: prove the officer's date of notification and send a copy to the complainant. -/
def compliantCitationNotice (clerkNotifiesOfficer meansProvesNotificationDate
    clerkSendsCopyToComplainant : Prop) : Prop :=
  clerkNotifiesOfficer ∧ meansProvesNotificationDate ∧ clerkSendsCopyToComplainant

inductive Declaration where
  | admits | denies
  deriving DecidableEq

/-- Section 218: a cited officer has seven days from notification to file at the clerk's office. -/
def compliantDeclarationFiling (_declaration : Declaration) (filedWithClerk : Prop)
    (daysFromNotification : Nat) : Prop :=
  filedWithClerk ∧ daysFromNotification ≤ 7

/-- A late or absent declaration triggers the statutory presumption of denial. -/
def recordedOrPresumedPlea (filing : Option (Nat × Declaration)) : Declaration :=
  match filing with
  | none => .denies
  | some (daysFromNotification, declaration) =>
    if daysFromNotification ≤ 7 then declaration else .denies

inductive EthicsCaseParty where
  | commissioner | citedPoliceOfficer
  deriving DecidableEq

/-- Section 219: both persons are parties to the proceeding. -/
def ethicsCaseParties : List EthicsCaseParty := [.commissioner, .citedPoliceOfficer]

inductive HearingVenue where
  | inPerson (location : String) | atDistance (means : String)

structure HearingAppointment where
  date : Nat
  venue : HearingVenue

/-- Section 220: the chair fixes the hearing on receipt or expiry; notice has a separate clock. -/
def chairMustFixHearing (declarationReceived declarationFilingTimeExpired : Prop) : Prop :=
  declarationReceived ∨ declarationFilingTimeExpired

def compliantHearingNotice (_appointment : HearingAppointment)
    (clerkNotifiedParties receiptDateProvable : Prop) (daysBeforeHearing : Nat) : Prop :=
  clerkNotifiedParties ∧ receiptDateProvable ∧ 30 ≤ daysBeforeHearing

/-- Section 221: provide full defence opportunity, with the specified exceptions for proceeding. -/
def defenceOpportunityCompliant (officerAllowedToBeHeard fullDefenceAllowed : Prop) : Prop :=
  officerAllowedToBeHeard ∧ fullDefenceAllowed

def mayProceedWithoutOfficer (dulyNotified absentAtAppointedTime validExcuse refusesToBeHeard : Prop) :
    Prop :=
  (dulyNotified ∧ absentAtAppointedTime ∧ ¬validExcuse) ∨ refusesToBeHeard

/-- Section 222: the Tribunal must be satisfied the adjournment avoids either prohibited outcome. -/
def mayAdjourn (tribunalSatisfiedNoUnreasonableDelay tribunalSatisfiedNoMiscarriage : Prop) :
    Prop := tribunalSatisfiedNoUnreasonableDelay ∧ tribunalSatisfiedNoMiscarriage

/-- Section 223: use lawful means for cited facts; external hearing evidence requires consent. -/
def mayAscertainFacts (meansLawful relatesToFactsAllegedInCitation : Prop) : Prop :=
  meansLawful ∧ relatesToFactsAllegedInCitation

def mayAdmitOutsideHearingEvidence (partiesConsent tribunalExercisesDiscretion : Prop) : Prop :=
  partiesConsent ∧ tribunalExercisesDiscretion

/-- Section 224: summon useful witnesses, seek relevant documents and treat the officer as a witness. -/
def usefulWitnessMustBeSummoned (_party : EthicsCaseParty) (partyConsidersWitnessUseful : Prop) :
    Prop := partyConsidersWitnessUseful

def mayRequireDocument (_party : EthicsCaseParty) (documentRelevant : Prop) : Prop :=
  documentRelevant

def treatedAsWitnessUnder224 (personIsCitedOfficer : Prop) : Prop := personIsCitedOfficer

inductive InquiryCommissionEntitlement where
  | recognizedPowerOtherThanImprisonment | immunity | imposeImprisonment

/-- Section 225: inquiry commissioner powers and immunity, excluding imprisonment. -/
def tribunalMemberHasInquiryEntitlement (entitlement : InquiryCommissionEntitlement)
    (performingMemberDuties : Prop) : Prop :=
  match entitlement with
  | .imposeImprisonment => False
  | _ => performingMemberDuties

/-- Section 226: depositions must be recorded. -/
def depositionRecordingCompliant (depositionsRecorded : Prop) : Prop := depositionsRecorded

/-- Section 227: discretionary witness expense indemnities follow the Government tariff. -/
def mayAwardWitnessIndemnity (expensesIncurredToTestify tariffAllows : Prop) : Prop :=
  expensesIncurredToTestify ∧ tariffAllows

inductive Representative where
  | advocate | designatedPerson

/-- Section 228: a person appearing may use either permitted representative. -/
def assistanceOrRepresentationAvailable (_representative : Representative)
    (personAppearsBeforeTribunal : Prop) : Prop :=
  personAppearsBeforeTribunal

inductive HearingRestriction where
  | inCamera | publicationBan | releaseBan

/-- Section 229: public hearing as default and qualified restriction orders. -/
def restrictionOrderAllowed (_restriction : HearingRestriction)
    (tribunalInitiative partyOrOtherRequest moralityOrPublicOrderInterest : Prop) : Prop :=
  (tribunalInitiative ∨ partyOrOtherRequest) ∧ moralityOrPublicOrderInterest

def hearingMustBePublic (inCameraOrdered : Prop) : Prop := ¬inCameraOrdered

def restrictionBreachIsContempt (_restriction : HearingRestriction)
    (orderInEffect actOrOmissionBreachesOrder : Prop) : Prop :=
  orderInEffect ∧ actOrOmissionBreachesOrder

inductive ConvictionSource where
  | finalCanadianDecision | foreignDecision

/-- Section 230: the dismissal exception applies to the domestic and foreign pathways. -/
def mustReferConviction (_source : ConvictionSource) (courtConvictsPoliceOfficerOfCrime
    offenceQualifiesAsEthicsTransgressionInCanada dismissedUnder119FirstParagraph : Prop) : Prop :=
  courtConvictsPoliceOfficerOfCrime ∧ offenceQualifiesAsEthicsTransgressionInCanada ∧
    ¬dismissedUnder119FirstParagraph

def mustAcceptJudicialDecisionAsProofOfGuilt (qualifyingConviction dulyCertifiedCopy : Prop) : Prop :=
  qualifyingConviction ∧ dulyCertifiedCopy

end QuebecLaw.Police.PoliceEthicsHearings
