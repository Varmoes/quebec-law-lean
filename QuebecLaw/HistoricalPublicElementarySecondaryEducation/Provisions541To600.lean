namespace QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions541To600

/-- Independent applicability of the historical section or enacted amendment. -/
def underHistoricalAct (historicalApplicabilityVerified rule : Prop) : Prop :=
  historicalApplicabilityVerified ∧ rule

/-- E-8.1, s. 536. Extends the specified expiry interval to June 30, 1986. -/
def extendedCommissionerTermEnd (originalExpiry : Nat) : Nat :=
  if 19850601 ≤ originalExpiry ∧ originalExpiry ≤ 19860630 then 19860630 else originalExpiry

/-- E-8.1, s. 537. Destination-board membership for full or majority-elector ward transfer. -/
def commissionerTransfersWithWard (qualifyingPreJuly1986Reorganization fullWardTransferred greaterPartOfWardElectorsTransferred : Prop) : Prop :=
  qualifyingPreJuly1986Reorganization ∧ (fullWardTransferred ∨ greaterPartOfWardElectorsTransferred)

/-- E-8.1, s. 538. New council approval gate for covered obligations during the 1985–86 window. -/
def newCouncilApprovalRequired (contractDate : Nat) (effectAfterJune1986 : Prop) : Prop :=
  19850701 ≤ contractDate ∧ contractDate ≤ 19860630 ∧ effectAfterJune1986

/-- E-8.1, s. 539. Tax choice notice requirement for natural-person owners in 1985–86. -/
def taxAccountChoiceNoticeRequired (taxAccountFor1985_86 ownerNaturalPerson : Prop) : Prop :=
  taxAccountFor1985_86 ∧ ownerNaturalPerson

/-- E-8.1, s. 540. Inventory and timely transfer to every relevant successor-board council. -/
def inventoryComplies (inventoryOfRightsAndObligations sentToEveryRelevantNewCouncil meetsMinisterialRules onTime : Prop) : Prop :=
  inventoryOfRightsAndObligations ∧ sentToEveryRelevantNewCouncil ∧ meetsMinisterialRules ∧ onTime

/-- E-8.1, s. 541. Ministerial regulation takes effect at Gazette publication. -/
def ministerialRegulationEffective (ministerialRegulationUnderThisChapter : Prop) (gazettePublicationDay evaluatedDay : Nat) : Prop :=
  ministerialRegulationUnderThisChapter ∧ gazettePublicationDay ≤ evaluatedDay

/-- E-8.1, s. 544. Host replacement invokes E-8.1 §262 when necessary to arrange instruction for eligible children. -/
def historicalEnglishInstructionArrangement (neededToServeEligibleChild : Prop) : Prop :=
  neededToServeEligibleChild

/-- E-8.1, s. 547. Historical C-27 replacement permits specified exclusive mandate. -/
def exclusiveBargainingMandate (grantedBySchoolBoard toSchoolBoardAssociation withinSections52To93 : Prop) : Prop :=
  grantedBySchoolBoard ∧ toSchoolBoardAssociation ∧ withinSections52To93

/-- E-8.1, s. 548. C-29 replacement authorizes net cost recovery under §332 agreement. -/
def collegeTransportCostRecovery (qualifyingAgreement : Prop) (cost subsidy amountCharged : Nat) : Prop :=
  qualifyingAgreement ∧ subsidy ≤ cost ∧ amountCharged = cost - subsidy

/-- E-8.1, s. 552. Historical C-37.1 replacement uses different territorial thresholds by language. -/
def outaouaisTransportTerritorialGate (frenchReading : Bool) (territoriesOverlap boardTerritoryContained : Prop) : Prop :=
  if frenchReading then territoriesOverlap else boardTerritoryContained

/-- E-8.1, s. 554. Historical C-37.3 replacement preserves both territorial readings. -/
def quebecTransportTerritorialGate (frenchReading : Bool) (territoriesOverlap boardTerritoryContained : Prop) : Prop :=
  if frenchReading then territoriesOverlap else boardTerritoryContained

/-- E-8.1, s. 556. Government approval prerequisite for regulations under replacement C-60 §22. -/
def committeeRegulationApprovalGate (governmentApproved : Prop) : Prop :=
  governmentApproved

/-- E-8.1, s. 558. Historical C-70 replacement preserves both territorial readings. -/
def corporationTransportTerritorialGate (frenchReading : Bool) (territoriesOverlap boardTerritoryContained : Prop) : Prop :=
  if frenchReading then territoriesOverlap else boardTerritoryContained

/-- E-8.1, s. 560. Trigger for prior approval by both ministers under historical D-7 replacement. -/
def foreignMarketLoanApproval (outsideCanadianMarket repayableInWholeOrPartInForeignCurrency : Prop) : Prop :=
  outsideCanadianMarket ∨ repayableInWholeOrPartInForeignCurrency

/-- E-8.1, s. 566. Historical D-7 register duty for borrowing debentures. -/
def debentureRegisterRequired (municipalCorporation issuedDebenturesForBorrowing : Prop) : Prop :=
  municipalCorporation ∧ issuedDebenturesForBorrowing

/-- E-8.1, s. 569. Historical D-7 report due within thirty days after loan completion or bond delivery. -/
def municipalBorrowingReportDeadline (daysSinceCompletionOrDelivery : Nat) : Prop :=
  0 < daysSinceCompletionOrDelivery ∧ daysSinceCompletionOrDelivery ≤ 30

/-- E-8.1, s. 570. Former D-7 fine range. -/
def borrowReportingFineRange (fineDollars : Nat) : Prop :=
  50 ≤ fineDollars ∧ fineDollars ≤ 500

/-- E-8.1, s. 575. Per-pupil grant eligibility under historical E-9 replacement for specified special education. -/
def eligibleSpecialEducationGrant (declaredPublicInterest recognizedForGrants providesQualifyingEducation : Prop) : Prop :=
  (declaredPublicInterest ∨ recognizedForGrants) ∧ providesQualifyingEducation

/-- E-8.1, s. 576. Pupil exclusion from historical E-9 grant calculations under §§14.4 and 17.4. -/
def excludePupilFromGrant (boardPaidTuitionUnder262 coveredBySection67ServicesContract selfImprovementCourse : Prop) : Prop :=
  boardPaidTuitionUnder262 ∨ coveredBySection67ServicesContract ∨ selfImprovementCourse

/-- E-8.1, s. 578. Historical E-9 dual submission requirement. -/
def preschoolCurriculumSubmission (submittedForCommissionAdvice submittedForMinisterApproval : Prop) : Prop :=
  submittedForCommissionAdvice ∧ submittedForMinisterApproval

/-- E-8.1, s. 580. Approval route for secondary general education offering part only of official curriculum. -/
def secondaryPartialCurriculumAuthorization (commissionAdvised ministerAuthorizes : Prop) : Prop :=
  commissionAdvised ∧ ministerAuthorizes

/-- E-8.1, s. 583. Prerequisites for discretionary historical equivalency recognition. -/
def equivalentCurriculumRecognition (ministerIssuesPermit commissionAdvised : Prop) : Prop :=
  ministerIssuesPermit ∧ commissionAdvised

/-- E-8.1, s. 586. Former E-9 rule barring registration by permit holder for covered pupils. -/
def selfImprovementRegistrationBar (subjectToSection14FirstParagraph exemptUnderSection15 : Prop) : Prop :=
  subjectToSection14FirstParagraph ∧ ¬ exemptUnderSection15

/-- E-8.1, s. 592. F-2.1 replacement constrains exercise of taxation power to both Acts. -/
def schoolTaxWithinBothActs (withinMunicipalTaxationAct withinFormerEducationAct : Prop) : Prop :=
  withinMunicipalTaxationAct ∧ withinFormerEducationAct

end QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions541To600
