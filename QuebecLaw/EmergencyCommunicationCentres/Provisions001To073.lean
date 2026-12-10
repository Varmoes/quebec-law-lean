namespace QuebecLaw.EmergencyCommunicationCentres.Provisions001To073

/-- C-8.2.1, s. 1. -/
def emergencyCentreActScope (verifiedApplicableVersion : Prop)
    (qualifying911Centre fireOrPoliceDispatchCentre : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifying911Centre ∨ fireOrPoliceDispatchCentre)

/-- C-8.2.1, s. 2. -/
def certifiedMunicipal911CoverageDuty (verifiedApplicableVersion : Prop)
    (localMunicipality direct911TelecommunicationsAvailable servedByCertified911Centre : Prop) : Prop :=
  verifiedApplicableVersion ∧ (localMunicipality ∧ direct911TelecommunicationsAvailable → servedByCertified911Centre)

/-- C-8.2.1, s. 3. -/
def municipal911CentreProvisionOptions (verifiedApplicableVersion : Prop)
    (ownCentre intermunicipalServiceAgreement contractWithPrivateOrNonprofit911Operator : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ownCentre ∨ intermunicipalServiceAgreement ∨ contractWithPrivateOrNonprofit911Operator)

/-- C-8.2.1, s. 4. -/
def municipalEmergencyDirectoryDuty (verifiedApplicableVersion : Prop)
    (directoriesKeptCurrent sentToMinisterOrDesignatedService : Prop) : Prop :=
  verifiedApplicableVersion ∧ (directoriesKeptCurrent ∧ sentToMinisterOrDesignatedService)

/-- C-8.2.1, s. 5. -/
def emergencyCentreRegulatoryStandards (verifiedApplicableVersion : Prop)
    (governmentPrescribesCertificationStandardsFor911Centres : Prop) : Prop :=
  verifiedApplicableVersion ∧ (governmentPrescribesCertificationStandardsFor911Centres)

/-- C-8.2.1, s. 6. -/
def bindingEmergencyCentreGuideline (verifiedApplicableVersion : Prop)
    (issuedToCoveredEntity concerningAct bindsEntity : Prop) : Prop :=
  verifiedApplicableVersion ∧ (issuedToCoveredEntity ∧ concerningAct → bindsEntity)

/-- C-8.2.1, s. 7. -/
def emergencyCentreCertificateApplication (verifiedApplicableVersion : Prop)
    (writtenApplicationToMinister requiredInformationAndDocumentsIncluded : Prop) : Prop :=
  verifiedApplicableVersion ∧ (writtenApplicationToMinister ∧ requiredInformationAndDocumentsIncluded)

inductive ArchiveLanguage where
  | french
  | english

private def certificateEligibility (edition : ArchiveLanguage)
    (generalStandardsMet privateOrNonprofitOperator solvent quebecEstablishment
      coveredPeopleMeetCharacterAndRecordRequirements : Prop) : Prop :=
  let privateOperatorCriteria :=
    solvent ∧ quebecEstablishment ∧ coveredPeopleMeetCharacterAndRecordRequirements
  match edition with
  | .french => generalStandardsMet ∧ (privateOrNonprofitOperator → privateOperatorCriteria)
  | .english => generalStandardsMet ∨ (privateOrNonprofitOperator ∧ privateOperatorCriteria)

/-- C-8.2.1, s. 8. -/
def emergencyCentreEligibilityByArchiveLanguage (verifiedApplicableVersion : Prop)
    (edition : ArchiveLanguage) (generalStandardsMet privateOrNonprofitOperator solvent quebecEstablishment coveredPeopleMeetCharacterAndRecordRequirements : Prop) : Prop :=
  verifiedApplicableVersion ∧ (certificateEligibility edition generalStandardsMet privateOrNonprofitOperator solvent quebecEstablishment coveredPeopleMeetCharacterAndRecordRequirements)

/-- C-8.2.1, s. 9. -/
def ministerialComplianceVerificationMandate (verifiedApplicableVersion : Prop)
    (ministerDesignatesAndMandatesBody verifiesApplicable911StandardsAndGuidelines : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerDesignatesAndMandatesBody ∧ verifiesApplicable911StandardsAndGuidelines)

/-- C-8.2.1, s. 10. -/
def emergencyCentreCertificateIssuanceDuty (verifiedApplicableVersion : Prop)
    (divisionConditionsMet ministerIssuesCertificate : Prop) (termYears : Nat) : Prop :=
  verifiedApplicableVersion ∧ (divisionConditionsMet → ministerIssuesCertificate ∧ termYears = 5)

/-- C-8.2.1, s. 11. -/
def emergencyCentreRenewalDuty (verifiedApplicableVersion : Prop)
    (operatorApplies divisionConditionsMet renewedForSamePeriod : Prop) : Prop :=
  verifiedApplicableVersion ∧ (operatorApplies ∧ divisionConditionsMet → renewedForSamePeriod)

/-- C-8.2.1, s. 12. -/
def emergencyCentreCorrectiveOrderEscalation (verifiedApplicableVersion : Prop)
    (ministerMadePriorCorrectiveOrder operatorFailedToComply : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerMadePriorCorrectiveOrder ∧ operatorFailedToComply)

/-- C-8.2.1, s. 13. -/
def emergencyCentreAdverseDecisionPriorNotice (verifiedApplicableVersion : Prop)
    (specifiedAdverseDecision writtenNoticeUnderAdministrativeJusticeAct copySentToServedMunicipalities : Prop) (daysAllowedForObservations : Nat) : Prop :=
  verifiedApplicableVersion ∧ (specifiedAdverseDecision → writtenNoticeUnderAdministrativeJusticeAct ∧ copySentToServedMunicipalities ∧ 10 ≤ daysAllowedForObservations)

/-- C-8.2.1, s. 14. -/
def emergencyCentreClosureNoticeDuty (verifiedApplicableVersion : Prop)
    (certifiedCentrePlansToCease sentWrittenNoticeToMinisterAndServedMunicipalities : Prop) (daysBeforePlannedClosure : Nat) : Prop :=
  verifiedApplicableVersion ∧ (certifiedCentrePlansToCease → sentWrittenNoticeToMinisterAndServedMunicipalities ∧ 90 ≤ daysBeforePlannedClosure)

/-- C-8.2.1, s. 15. -/
def emergencyCentreInspectorCredentialDuty (verifiedApplicableVersion : Prop)
    (inspectorAsked identifiedSelf producedCapacityDocument : Prop) : Prop :=
  verifiedApplicableVersion ∧ (inspectorAsked → identifiedSelf ∧ producedCapacityDocument)

/-- C-8.2.1, s. 16. -/
def emergencyCentreCorrectiveOrderGate (verifiedApplicableVersion : Prop)
    (noncompliant911Centre noncompliantCoveredSecondaryCentre : Prop) : Prop :=
  verifiedApplicableVersion ∧ (noncompliant911Centre ∨ noncompliantCoveredSecondaryCentre)

/-- C-8.2.1, s. 17. -/
def emergencyInterventionLiabilityShieldGate (verifiedApplicableVersion : Prop)
    (coveredCertifiedPrimaryOrCompliantSecondaryCentreOrCoveredStaff interventionActOrOmission intentionalOrGrossFaultCausedInjury : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredCertifiedPrimaryOrCompliantSecondaryCentreOrCoveredStaff ∧ interventionActOrOmission ∧ ¬ intentionalOrGrossFaultCausedInjury)

/-- C-8.2.1, s. 18. -/
def emergencyCentreAnnualReportDuty (verifiedApplicableVersion : Prop)
    (certifiedCentre sentMinisterActivityReportAndRequestedInformation : Prop) (filingMonthDay : Nat) : Prop :=
  verifiedApplicableVersion ∧ (certifiedCentre → sentMinisterActivityReportAndRequestedInformation ∧ filingMonthDay ≤ 331)

/-- C-8.2.1, s. 19. -/
def improper911Communication (verifiedApplicableVersion : Prop)
    (communicatesWith911 frivolousOrVexatiousPurposeOrFalsePretense : Prop) : Prop :=
  verifiedApplicableVersion ∧ (communicatesWith911 ∧ frivolousOrVexatiousPurposeOrFalsePretense)

/-- C-8.2.1, s. 20. -/
def automaticAlarmConnectionBar (verifiedApplicableVersion : Prop)
    (alarmAutomaticallyConnectedTo911 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (¬ alarmAutomaticallyConnectedTo911)

/-- C-8.2.1, s. 21. -/
def inspectionRelatedOffenceFineRange (verifiedApplicableVersion : Prop)
    (coveredSection21Offence : Prop) (naturalPerson : Bool) (fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredSection21Offence ∧ (if naturalPerson then 1000 ≤ fineDollars ∧ fineDollars ≤ 5000 else 3000 ≤ fineDollars ∧ fineDollars ≤ 15000))

/-- C-8.2.1, s. 22. -/
def improper911UseFineRange (verifiedApplicableVersion : Prop)
    (contravenesSection19OrFirstParagraphOfSection20 : Prop) (naturalPerson : Bool) (fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (contravenesSection19OrFirstParagraphOfSection20 ∧ (if naturalPerson then 500 ≤ fineDollars ∧ fineDollars ≤ 2500 else 1500 ≤ fineDollars ∧ fineDollars ≤ 7500))

/-- C-8.2.1, s. 23. -/
def emergencyCentreOffenceParticipationGate (verifiedApplicableVersion : Prop)
    (helpsByActOrOmission inducesBySpecifiedMeans underlyingOffenceCommitted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (underlyingOffenceCommitted ∧ (helpsByActOrOmission ∨ inducesBySpecifiedMeans))

/-- C-8.2.1, s. 24. -/
def corporate911MisuseOfficerPresumption (verifiedApplicableVersion : Prop)
    (coveredSection22Offence qualifyingDirectorOrOfficer establishesDueDiligenceAndNecessaryPrecautions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredSection22Offence ∧ qualifyingDirectorOrOfficer ∧ ¬ establishesDueDiligenceAndNecessaryPrecautions)

/-- C-8.2.1, s. 25. -/
def subsequentEmergencyCentreOffenceFine (verifiedApplicableVersion : Prop)
    (subsequentOffence : Prop) (ordinaryFine enhancedFine : Nat) : Prop :=
  verifiedApplicableVersion ∧ (subsequentOffence ∧ enhancedFine = 2 * ordinaryFine)

/-- C-8.2.1, s. 26. -/
def noncomplianceRemedyApplicationGate (verifiedApplicableVersion : Prop)
    (convictedOfFailureToComply partiesPresentBeforeJudge prosecutorGaveTenDaysPriorNotice : Prop) : Prop :=
  verifiedApplicableVersion ∧ (convictedOfFailureToComply ∧ (partiesPresentBeforeJudge ∨ prosecutorGaveTenDaysPriorNotice))

/-- C-8.2.1, s. 27. -/
def municipalEmergencyCentreProsecutionGate (verifiedApplicableVersion : Prop)
    (offenceUnderAct occurredInProsecutingLocalMunicipality : Prop) : Prop :=
  verifiedApplicableVersion ∧ (offenceUnderAct ∧ occurredInProsecutingLocalMunicipality)

/-- C-8.2.1, s. 28. -/
def emergencyCentreActAdministration (verifiedApplicableVersion : Prop)
    (ministerOfPublicSecurityResponsible : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerOfPublicSecurityResponsible)

end QuebecLaw.EmergencyCommunicationCentres.Provisions001To073
