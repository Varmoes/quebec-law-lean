namespace QuebecLaw.DepositProtection.ImplementationAmendments2020LaterClauses

inductive Edition where
  | french
  | english

/-- Section 48 identifies six subclauses whose commencement was delayed. -/
def delayedUnderSection48 (clause paragraph : Nat) (subparagraph : Option Char) : Bool :=
  [(14, 2, none), (17, 2, some 'a'), (25, 2, none), (26, 3, none),
    (32, 5, none), (37, 3, none)].contains (clause, paragraph, subparagraph)

def clauseCommencement (clause paragraph : Nat) (subparagraph : Option Char := none) : Nat :=
  if delayedUnderSection48 clause paragraph subparagraph then 20210430 else 20200430

/-- Sections 45–47 direct later text changes from April 30, 2021. -/
def deferredDestinationChangeApplies (clause date : Nat) : Prop :=
  (clause = 45 ∨ clause = 46 ∨ clause = 47) ∧ 20210430 ≤ date

/-- Section-level destination numbers are dotted tuples. Headings are recorded in the coverage. -/
def sectionDestinations : Nat → List (List Nat)
  | 25 => [[24]]
  | 26 => [[25]]
  | 27 => [[26]]
  | 28 => [[27]]
  | 29 => [[29]]
  | 30 => [[30]]
  | 31 => [[31]]
  | 32 => [[31, 1]]
  | 33 => [[31, 2]]
  | 34 => [[31, 3]]
  | 36 => [[32, 1]]
  | 37 => [[33]]
  | 38 => [[34]]
  | 39 => [[35]]
  | 40 => [[36]]
  | 41 => [[37]]
  | 42 => [[37, 1], [37, 2]]
  | 43 => [[38]]
  | 44 => [[39], [40], [41]]
  | 45 | 46 => [[9]]
  | 47 => [[9, 1]]
  | _ => []

/-- Sections 25(2) and 26(3). Amendments replace one twenty-fifth by one twentieth. -/
def premiumFractionDenominator (date : Nat) : Nat :=
  if date < clauseCommencement 25 2 then 25 else 20

/-- Section 29. The French amendment also changes the publication-medium word. -/
def standardizedDataMediumSubstitution : Edition → Option (String × String)
  | .french => some ("Internet", "Web")
  | .english => none

/-- Section 31(2). Numerator and denominator for exact pro rata interest, without penalties.
A zero denominator gives no rate. Dates and contract interest are supplied by the caller. -/
def accruedInterestFraction (contractInterestForPeriod daysToCutoff totalPeriodDays : Nat) :
    Option (Nat × Nat) :=
  if totalPeriodDays = 0 then none else some (contractInterestForPeriod * daysToCutoff, totalPeriodDays)

/-- Section 32. Standardized data are delivered on request rather than merely made accessible. -/
def requestedDataDeliveryCompliant (authorityRequestsData dataDelivered : Prop) : Prop :=
  authorityRequestsData → dataDelivered

def affiliatedCreditUnionConsolidationCompliant (belongsToSection63FinancialGroup
    federationCanConsolidateMembersStandardizedDataBeforeDelivery : Prop) : Prop :=
  belongsToSection63FinancialGroup → federationCanConsolidateMembersStandardizedDataBeforeDelivery

/-- Section 33. French clause clarifies subtraction of the higher of two amounts. -/
def netAfterRestrictionOrHold (gross partialRestriction holdAmount : Nat) : Nat :=
  gross - max partialRestriction holdAmount

def restrictionClockUsesReceipt (totalOrPartialRestriction receivedByInstitution : Prop) : Prop :=
  totalOrPartialRestriction ∧ receivedByInstitution

/-- Sections 34 and 42(2). Presumption is represented separately from deeming. -/
inductive EvidentiaryEffect where
  | deemed
  | presumed
  deriving DecidableEq

def section31Point3EffectAfterAmendment : EvidentiaryEffect := .presumed

def section37Point2PresumptionAvailable (institutionCoveredByActSection40Point4 : Prop) : Prop :=
  institutionCoveredByActSection40Point4

/-- Section 36. Documentation and conduct duties for deposit institution activities. -/
def communicationsCompliant (clear legible precise nonMisleading highlightsDecisionElements
    avoidsConfusion noMisrepresentation noUnduePressure noFraudulentTactics : Prop) : Prop :=
  clear ∧ legible ∧ precise ∧ nonMisleading ∧ highlightsDecisionElements ∧ avoidsConfusion ∧
    noMisrepresentation ∧ noUnduePressure ∧ noFraudulentTactics

/-- Section 37(3). During an initiated technological action, display form depends on the channel. -/
def technologyLogoDutyMet (depositorInitiatesTechnologicalAction usesAtm physicalLogo
    digitalLogo : Prop) : Prop :=
  depositorInitiatesTechnologicalAction →
    (usesAtm → physicalLogo) ∧ (¬ usesAtm → digitalLogo)

/-- Section 38. The enacted Gazette image fixes the official logo. -/
def officialLogoCompliant (matchesLogoInEnactedSection34 : Prop) : Prop :=
  matchesLogoInEnactedSection34

/-- Section 39. Brochure or website referral is a deemed way to provide plan description. -/
def planDescriptionDutyMet (opensAccountOrIssuesDepositEvidence descriptionGivenBeforeEvent
    brochureProvidedBeforeEvent referredToRelevantAuthorityWebSectionsBeforeEvent : Prop) :
    Prop :=
  opensAccountOrIssuesDepositEvidence →
    descriptionGivenBeforeEvent ∨ brochureProvidedBeforeEvent ∨
      referredToRelevantAuthorityWebSectionsBeforeEvent

/-- Section 41. The absence of an expressly named payee triggers the prescribed statement. -/
def unnamedPayeeStatementDutyMet (repaymentEvidence expresslyNamesEntitledPersonAtIssue
    prescribedNonDepositStatementIncluded : Prop) : Prop :=
  (repaymentEvidence ∧ ¬ expresslyNamesEntitledPersonAtIssue) →
    prescribedNonDepositStatementIncluded

/-- Section 42(1). A disclosure document bearing equivalent warning satisfies the duty. -/
def lookalikeInstrumentNoticeDutyMet (nonDepositInstrumentCouldBeConfusedWithDeposit
    clientToldNotDeposit similarSection37StatementOnDisclosure : Prop) : Prop :=
  nonDepositInstrumentCouldBeConfusedWithDeposit →
    clientToldNotDeposit ∨ similarSection37StatementOnDisclosure

/-- Section 43. Distinct ways to meet the annual report obligation. -/
def annualReportDutyMet (authorizedDepositInstitution section41DetailedReportDeliveredAnnually
    qualifyingSectorReportOrStatementDeliveredToAuthority : Prop) : Prop :=
  authorizedDepositInstitution →
    section41DetailedReportDeliveredAnnually ∨ qualifyingSectorReportOrStatementDeliveredToAuthority

/-- Section 44. These three destination sections are revoked. -/
def destinationRevokedByClause44 (destination : Nat) : Prop :=
  destination = 39 ∨ destination = 40 ∨ destination = 41

inductive TaxPlan
  | rrsp | rrif | resp | rdsp | tfsa | other
  deriving DecidableEq

/-- Section 45. Five specified tax instruments enter the amended §9(1). -/
def listedInAmendedSectionNineParagraphOne (taxActQualifies : Prop) (plan : TaxPlan) : Prop :=
  taxActQualifies ∧ plan ≠ .other

/-- Section 46. Paragraph 4 of §9 is deleted on the stated date. -/
def sectionNineParagraphFourDeleted (date : Nat) : Prop := 20210430 ≤ date

/-- Section 47. Certain tax plan deposits are excluded from the described separation rule. -/
def trustDepositDeemedSeparate (depositUnderSectionNineParagraphTwo
    comparingOtherDepositOfBeneficiaryOrAdministeredPerson taxActQualifies : Prop)
    (otherPlan : TaxPlan) : Prop :=
  depositUnderSectionNineParagraphTwo ∧ comparingOtherDepositOfBeneficiaryOrAdministeredPerson ∧
    ¬ (taxActQualifies ∧ (otherPlan = .rrsp ∨ otherPlan = .rrif ∨ otherPlan = .rdsp ∨ otherPlan = .tfsa))

end QuebecLaw.DepositProtection.ImplementationAmendments2020LaterClauses
