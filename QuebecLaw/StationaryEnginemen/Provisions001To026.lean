namespace QuebecLaw.StationaryEnginemen.Provisions001To026

/-- The archived edition and any transitional limits must be verified for the case. -/
structure Context where
  applicableEditionVerified : Prop

def convictionMultiplier (convictionNumber : Nat) : Nat := min 3 convictionNumber

/-- Section 1. Mining Act mines excluded. -/
def mineExcluded (c : Context) (mineCoveredByMiningAct : Prop) : Prop :=
  c.applicableEditionVerified ∧ (mineCoveredByMiningAct)

/-- Section 1.1. Application to government and its departments and agencies. -/
def governmentBound (c : Context) (government governmentDepartment governmentAgency : Prop) : Prop :=
  c.applicableEditionVerified ∧ (government ∨ governmentDepartment ∨ governmentAgency)

/-- Section 2. Engine definition links listed apparatus with covered premises. -/
def stationaryEngineClassified (c : Context) (apparatusWithinListedOrRegulatedClass usedAtCoveredPremises : Prop) : Prop :=
  c.applicableEditionVerified ∧ (apparatusWithinListedOrRegulatedClass ∧ usedAtCoveredPremises)

/-- Section 3. Government may appoint up to three examiners with one chief. -/
def examinerAppointmentsWithinLimits (c : Context) (governmentAppoints : Prop) (examinerCount chiefs : Nat) : Prop :=
  c.applicableEditionVerified ∧ (governmentAppoints ∧ examinerCount ≤ 3 ∧ chiefs = 1 ∧ chiefs ≤ examinerCount)

/-- Section 4. Appointed examiners constitute board under Minister control. -/
def examinerBoardConstituted (c : Context) (examinersDulyAppointed underMinisterControl : Prop) : Prop :=
  c.applicableEditionVerified ∧ (examinersDulyAppointed ∧ underMinisterControl)

/-- Section 5. Chief examiner reports annually to Minister. -/
def annualReportComplies (c : Context) (chiefExaminer reportsAnnually toMinister : Prop) : Prop :=
  c.applicableEditionVerified ∧ (chiefExaminer ∧ reportsAnnually ∧ toMinister)

/-- Section 6. Recognition discretion for equivalent foreign, provincial or acknowledged agency certificate. -/
def equivalentCertificateMayBeRecognized (c : Context) (equivalentCertificate qualifyingProvinceForeignCountryOrRecognizedAgency meetsRegulatoryCriteria : Prop) : Prop :=
  c.applicableEditionVerified ∧ (equivalentCertificate ∧ qualifyingProvinceForeignCountryOrRecognizedAgency ∧ meetsRegulatoryCriteria)

/-- Section 7. Registers of candidates, successful examinees and fees, with written answers archived. -/
def examinerRecordsComply (c : Context) (recordsSuccessfulExaminees recordsCandidates recordsFees archivesWrittenAnswers : Prop) : Prop :=
  c.applicableEditionVerified ∧ (recordsSuccessfulExaminees ∧ recordsCandidates ∧ recordsFees ∧ archivesWrittenAnswers)

/-- Section 8. Compliance-related authority to enter property containing stationary engine. -/
def complianceEntryAuthorized (c : Context) (examinerOrAppointedInspector stationaryEngineOnProperty compliancePurpose : Prop) : Prop :=
  c.applicableEditionVerified ∧ (examinerOrAppointedInspector ∧ stationaryEngineOnProperty ∧ compliancePurpose)

/-- Section 9. Work prohibited without certificate of required class. -/
def workProhibitedWithoutCertificate (c : Context) (stationaryEnginemanWork holdsRequiredClass : Prop) : Prop :=
  c.applicableEditionVerified ∧ (stationaryEnginemanWork ∧ ¬ holdsRequiredClass)

/-- Section 9.1. Discretion to suspend or cancel with prescribed written notice and at least ten days to respond. -/
def certificateSanctionMayBeMade (c : Context) (examinersConsiderReasonsSufficient writtenNoticeAsPrescribed : Prop) (observationDays : Nat) : Prop :=
  c.applicableEditionVerified ∧ (examinersConsiderReasonsSufficient ∧ writtenNoticeAsPrescribed ∧ 10 ≤ observationDays)

/-- Section 9.2. Reconsideration grounds, Tribunal exclusion, registered mail and 30 days from registered receipt. -/
def reconsiderationApplicationTimely (c : Context) (suspendedOrCancelled underSection9_1 notContestedAtTribunal newMaterialFacts proceduralNoncompliance clericalError sentRegisteredMail receivedDecisionByRegisteredMail : Prop) (daysAfterReceipt : Nat) : Prop :=
  c.applicableEditionVerified ∧ (suspendedOrCancelled ∧ underSection9_1 ∧ notContestedAtTribunal ∧ (newMaterialFacts ∨ proceduralNoncompliance ∨ clericalError) ∧ sentRegisteredMail ∧ receivedDecisionByRegisteredMail ∧ daysAfterReceipt ≤ 30)

/-- Section 9.3. Tribunal contest with required notice within 30 days from decision date. -/
def tribunalContestTimely (c : Context) (suspendedOrCancelled decisionUnder9_1Or9_2 noticeContainsRequiredItems : Prop) (daysSinceDecisionRendered : Nat) : Prop :=
  c.applicableEditionVerified ∧ (suspendedOrCancelled ∧ decisionUnder9_1Or9_2 ∧ noticeContainsRequiredItems ∧ daysSinceDecisionRendered ≤ 30)

/-- Section 10. Work delegation, conditional supervision and inspection cooperation. -/
def personInChargeComplies (c : Context) (entrustsWorkOnlyToCertifiedPersons supervisionRequired supervisionProvided facilitatesInspection : Prop) : Prop :=
  c.applicableEditionVerified ∧ (entrustsWorkOnlyToCertifiedPersons ∧ (supervisionRequired → supervisionProvided) ∧ facilitatesInspection)

/-- Section 11. Municipal exam, licence or qualification certificate not required for certified person. -/
def municipalQualificationNotRequired (c : Context) (holdsRequiredStationaryEnginemanCertificate : Prop) : Prop :=
  c.applicableEditionVerified ∧ (holdsRequiredStationaryEnginemanCertificate)

/-- Section 12. General government regulation-making power to implement Act. -/
def regulationMayBeMade (c : Context) (governmentDeemsNecessaryForProperImplementation : Prop) : Prop :=
  c.applicableEditionVerified ∧ (governmentDeemsNecessaryForProperImplementation)

/-- Section 12.1. Gazette draft and forty-five-day objection notice. -/
def draftPublicationComplies (c : Context) (draftPublishedInGazette noticeSpecifies45DayObjectionPeriod : Prop) : Prop :=
  c.applicableEditionVerified ∧ (draftPublishedInGazette ∧ noticeSpecifies45DayObjectionPeriod)

/-- Section 12.2. Submission to government following expiry or examination or inquiry as applicable. -/
def adoptionSubmissionAllowed (c : Context) (timeLimitExpired inquiryHeldAsRequired : Prop) : Prop :=
  c.applicableEditionVerified ∧ (timeLimitExpired ∨ inquiryHeldAsRequired)

/-- Section 13. Civil recovery of unpaid renewal fee despite possible prosecution. -/
def renewalFeeRecoverableBySuit (c : Context) (actedAsStationaryEngineman unpaidRenewalFeeDue : Prop) : Prop :=
  c.applicableEditionVerified ∧ (actedAsStationaryEngineman ∧ unpaidRenewalFeeDue)

/-- Section 14. Four statutory offence classes. -/
def statutoryOffence (c : Context) (hindersOrMolestsOfficial falseDeclaration coveredUncertifiedWork statutoryOrRegulatoryBreach : Prop) : Prop :=
  c.applicableEditionVerified ∧ (hindersOrMolestsOfficial ∨ falseDeclaration ∨ coveredUncertifiedWork ∨ statutoryOrRegulatoryBreach)

/-- Section 14.1. Default fine bounds by person and conviction count. -/
def defaultFineWithinBounds (c : Context) (section14Offence otherPenaltyProvided legalPerson : Prop) (convictionNumber fineDollars : Nat) : Prop :=
  c.applicableEditionVerified ∧ (section14Offence ∧ ¬ otherPenaltyProvided ∧ convictionNumber ≥ 1 ∧ ((legalPerson ∧ 700 * convictionMultiplier convictionNumber ≤ fineDollars ∧ fineDollars ≤ 1400 * convictionMultiplier convictionNumber) ∨ (¬ legalPerson ∧ 325 * convictionMultiplier convictionNumber ≤ fineDollars ∧ fineDollars ≤ 700 * convictionMultiplier convictionNumber)))

/-- Section 15. One-year discovery limitation and five-year offence longstop. -/
def prosecutionWithinLimits (c : Context) (withinOneYearOfProsecutorAwareness withinFiveYearsOfOffence : Prop) : Prop :=
  c.applicableEditionVerified ∧ (withinOneYearOfProsecutorAwareness ∧ withinFiveYearsOfOffence)

/-- Section 16. Exclusion of evidence for specified complaint or informer purposes. -/
def evidenceExcluded (c : Context) (wouldEstablishProsecutionFromComplaint wouldIdentifyInformer : Prop) : Prop :=
  c.applicableEditionVerified ∧ (wouldEstablishProsecutionFromComplaint ∨ wouldIdentifyInformer)

end QuebecLaw.StationaryEnginemen.Provisions001To026
