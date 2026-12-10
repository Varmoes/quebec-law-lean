namespace QuebecLaw.PetroleumExplorationCessation.Provisions040To078

/-- R-1.01, s. 39. -/
def finalCompensationFiscalConditions (verifiedApplicableVersion : Prop)
    (finalPayment eligibleFilerFiledRequiredReturnsAndReports noOverdueFiscalAmount : Prop) : Prop :=
  verifiedApplicableVersion ∧ (finalPayment → eligibleFilerFiledRequiredReturnsAndReports ∧ noOverdueFiscalAmount)

/-- R-1.01, s. 40. -/
def compensationBeforeDeclarationGate (verifiedApplicableVersion : Prop)
    (paidBeforeRequiredDeclaration expensesUnderSection34ThirdParagraphSubparagraph3 pilotProgramFundsCoveredExpenses : Prop) : Prop :=
  verifiedApplicableVersion ∧ (paidBeforeRequiredDeclaration → expensesUnderSection34ThirdParagraphSubparagraph3 ∨ pilotProgramFundsCoveredExpenses)

/-- R-1.01, s. 41. -/
def revocationCompensationExclusive (verifiedApplicableVersion : Prop)
    (section7Revocation claimsCompensationOrReparation : Prop) (providedUnderCompensationProgram : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section7Revocation ∧ claimsCompensationOrReparation → providedUnderCompensationProgram)

/-- R-1.01, s. 42. -/
def pilotProjectProhibitedPurpose (verifiedApplicableVersion : Prop)
    (pilotProjectAllowsProhibitedExplorationOrProduction : Prop) : Prop :=
  verifiedApplicableVersion ∧ (¬ pilotProjectAllowsProhibitedExplorationOrProduction)

/-- R-1.01, s. 43. -/
def pilotOrderAuthorizationPrerequisites (verifiedApplicableVersion : Prop)
    (wellSubjectToSection10 environmentMinisterConsulted environmentAuthorizationRequired environmentAuthorizationAlreadyIssued qualifyingKnowledgePurpose publishedOrder : Prop) : Prop :=
  verifiedApplicableVersion ∧ (wellSubjectToSection10 ∧ environmentMinisterConsulted ∧ (environmentAuthorizationRequired → environmentAuthorizationAlreadyIssued) ∧ qualifyingKnowledgePurpose ∧ publishedOrder)

/-- R-1.01, s. 44. -/
def pilotSiteAccessGate (verifiedApplicableVersion : Prop)
    (ministerAuthorized overlapsLocalMunicipality notifiedLocalAndRegionalCountyMunicipalitiesInWritingAtLeast30Days overlapsPrivateOrStateLeasedLand writtenPermissionAtLeast30Days agreedNecessaryRealRightOrProperty : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerAuthorized ∧ (overlapsLocalMunicipality → notifiedLocalAndRegionalCountyMunicipalitiesInWritingAtLeast30Days) ∧ (overlapsPrivateOrStateLeasedLand → writtenPermissionAtLeast30Days ∨ agreedNecessaryRealRightOrProperty))

/-- R-1.01, s. 45. -/
def pilotProjectDuration (verifiedApplicableVersion : Prop)
    (initialYears extensionYears : Nat) (ministerConsidersExtensionNecessary : Prop) : Prop :=
  verifiedApplicableVersion ∧ (initialYears ≤ 3 ∧ extensionYears ≤ 2 ∧ (0 < extensionYears → ministerConsidersExtensionNecessary))

/-- R-1.01, s. 46. -/
def pilotResultsPublicationDuty (verifiedApplicableVersion : Prop)
    (pilotEnded publishedResultsOnDepartmentWebsite : Prop) (elapsedYears : Nat) : Prop :=
  verifiedApplicableVersion ∧ (pilotEnded → publishedResultsOnDepartmentWebsite ∧ elapsedYears ≤ 2)

/-- R-1.01, s. 47. -/
def pilotOrderClosureAllocation (verifiedApplicableVersion : Prop)
    (allocationApplicable identifiesResponsiblePerson setsTimeLimits : Prop) : Prop :=
  verifiedApplicableVersion ∧ (allocationApplicable → identifiesResponsiblePerson ∧ setsTimeLimits)

/-- R-1.01, s. 48. -/
def inspectorEntryGate (verifiedApplicableVersion : Prop)
    (authorizedByMinister reasonableTime regulatoryInspectionPurpose : Prop) : Prop :=
  verifiedApplicableVersion ∧ (authorizedByMinister ∧ reasonableTime ∧ regulatoryInspectionPurpose)

/-- R-1.01, s. 49. -/
def inspectorInformationRequestGate (verifiedApplicableVersion : Prop)
    (communicationRelatesToActOrRegulations requestByRegisteredMailOrPersonalService reasonableDeadline : Prop) : Prop :=
  verifiedApplicableVersion ∧ (communicationRelatesToActOrRegulations ∧ requestByRegisteredMailOrPersonalService ∧ reasonableDeadline)

/-- R-1.01, s. 50. -/
def wellActivitySuspensionGate (verifiedApplicableVersion : Prop)
    (inspectorHasReasonableGroundsOfContravention : Prop) : Prop :=
  verifiedApplicableVersion ∧ (inspectorHasReasonableGroundsOfContravention)

/-- R-1.01, s. 51. -/
def investigationGate (verifiedApplicableVersion : Prop)
    (ministerOrDesignatedInvestigator matterRelatesToAdministrationOfActOrRegulations : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerOrDesignatedInvestigator ∧ matterRelatesToAdministrationOfActOrRegulations)

/-- R-1.01, s. 52. -/
def simultaneousInvestigationReportDuty (verifiedApplicableVersion : Prop)
    (investigationForDecisionAffectingRevokedHolderRights sentReportToMinister simultaneouslySentCopyToHolder : Prop) : Prop :=
  verifiedApplicableVersion ∧ (investigationForDecisionAffectingRevokedHolderRights → sentReportToMinister ∧ simultaneouslySentCopyToHolder)

/-- R-1.01, s. 53. -/
def inspectorOrInvestigatorIdentificationDuty (verifiedApplicableVersion : Prop)
    (inspectorOrInvestigatorAsked producedIdentification producedMinisterSignedCertificate : Prop) : Prop :=
  verifiedApplicableVersion ∧ (inspectorOrInvestigatorAsked → producedIdentification ∧ producedMinisterSignedCertificate)

/-- R-1.01, s. 54. -/
def goodFaithOfficialImmunityGate (verifiedApplicableVersion : Prop)
    (inspectorOrInvestigator actingInFunctions goodFaith : Prop) : Prop :=
  verifiedApplicableVersion ∧ (inspectorOrInvestigator ∧ actingInFunctions ∧ goodFaith)

private def fineWithinRange (naturalPerson : Bool)
    (personMin personMax otherMin otherMax fine : Nat) : Prop :=
  if naturalPerson then personMin ≤ fine ∧ fine ≤ personMax
  else otherMin ≤ fine ∧ fine ≤ otherMax

/-- R-1.01, s. 55. -/
def recordAndCommunicationOffenceFine (verifiedApplicableVersion : Prop)
    (section55Offence : Prop) (naturalPerson : Bool) (fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (section55Offence ∧ fineWithinRange naturalPerson 1000 100000 3000 600000 fineDollars)

/-- R-1.01, s. 56. -/
def accessOrEquipmentOffenceFine (verifiedApplicableVersion : Prop)
    (section56Offence : Prop) (naturalPerson : Bool) (fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (section56Offence ∧ fineWithinRange naturalPerson 2500 250000 7500 1500000 fineDollars)

/-- R-1.01, s. 57. -/
def restorationOrInterferenceOffenceFine (verifiedApplicableVersion : Prop)
    (section57Offence : Prop) (naturalPerson : Bool) (fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (section57Offence ∧ fineWithinRange naturalPerson 5000 500000 15000 3000000 fineDollars)

/-- R-1.01, s. 58. -/
def prohibitedActivityOrClosureOffenceFine (verifiedApplicableVersion : Prop)
    (section58Offence : Prop) (naturalPerson : Bool) (fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (section58Offence ∧ fineWithinRange naturalPerson 10000 1000000 30000 6000000 fineDollars)

/-- R-1.01, s. 59. -/
def directorOrOfficerOffencePresumption (verifiedApplicableVersion : Prop)
    (qualifyingUnderlyingOffence personIsDirectorOrOfficer dueDiligence allNecessaryPrecautions : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingUnderlyingOffence ∧ personIsDirectorOrOfficer ∧ ¬ (dueDiligence ∧ allNecessaryPrecautions))

/-- R-1.01, s. 60. -/
def directorOrOfficerFineBounds (verifiedApplicableVersion : Prop)
    (coveredDirectorOrOfficerCommittedOffence : Prop) (naturalPersonMinimum naturalPersonMaximum directorMinimum directorMaximum : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredDirectorOrOfficerCommittedOffence ∧ directorMinimum = 2 * naturalPersonMinimum ∧ directorMaximum = 2 * naturalPersonMaximum)

/-- R-1.01, s. 61. -/
def penalProceedingsTimeGate (verifiedApplicableVersion : Prop)
    (withinOneYearFromProsecutorAwareness noMoreThanFiveYearsSinceOffence : Prop) : Prop :=
  verifiedApplicableVersion ∧ (withinOneYearFromProsecutorAwareness ∧ noMoreThanFiveYearsSinceOffence)

/-- R-1.01, s. 62. -/
def subsequentOffenceFine (verifiedApplicableVersion : Prop)
    (subsequentOffence : Prop) (ordinaryFine enhancedFine : Nat) : Prop :=
  verifiedApplicableVersion ∧ (subsequentOffence ∧ enhancedFine = 2 * ordinaryFine)

/-- R-1.01, s. 63. -/
def delegationEffectiveDate (verifiedApplicableVersion : Prop)
    (gazettePublication : Nat) (statedLaterDate : Option Nat) (effectiveDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (effectiveDate = max gazettePublication (statedLaterDate.getD gazettePublication))

/-- R-1.01, s. 64. -/
def transitionalUnapprovedClosurePlanDuty (verifiedApplicableVersion : Prop)
    (section10RevokedHolder hasApprovedFormerPlan submittedFormerPlanBeforeSection10 submittedConformingPlansByFixedTime : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section10RevokedHolder ∧ ¬ hasApprovedFormerPlan ∧ ¬ submittedFormerPlanBeforeSection10 → submittedConformingPlansByFixedTime)

/-- R-1.01, s. 65. -/
def formerGuaranteeReturnDuty (verifiedApplicableVersion : Prop)
    (qualifyingFormerGuarantee returnedOrReimbursed : Prop) (daysAfterSection10Commencement : Nat) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingFormerGuarantee → returnedOrReimbursed ∧ daysAfterSection10Commencement ≤ 120)

/-- R-1.01, s. 66. -/
def transitionalClosureDeemedCompliance (verifiedApplicableVersion : Prop)
    (withinStatutoryTransitionPeriod compliesWithFormerAct compliesWithCurrentActIncludingStudy : Prop) : Prop :=
  verifiedApplicableVersion ∧ (withinStatutoryTransitionPeriod ∧ compliesWithFormerAct ∧ compliesWithCurrentActIncludingStudy)

/-- R-1.01, s. 67. -/
def closureProgressPublicationDuty (verifiedApplicableVersion : Prop)
    (workAndInspectionProgressPublishedOnDepartmentWebsite : Prop) : Prop :=
  verifiedApplicableVersion ∧ (workAndInspectionProgressPublishedOnDepartmentWebsite)

private def statutoryLicenceForAuthorization : String → Option String
  | "2005FC130" => some "2005RS120"
  | "1971FA158" => some "2006RS184"
  | "1980FA196" => some "2006RS184"
  | "1981FA198" => some "2006RS184"
  | "2003FA239" => some "2006RS184"
  | "2003FA241" => some "2006RS184"
  | "2003FA242" => some "2006RS184"
  | "2004FA247" => some "2006RS184"
  | "2000FB303" => some "2006RS185"
  | "2007FC133" => some "2007RS213"
  | "1983FC100" => some "2008PG989"
  | "2008FA257" => some "2008RS224"
  | "2005FC129" => some "2009PG505"
  | "2008FA269" => some "2009PG551"
  | "2009FA270" => some "2009PG551"
  | "CZ017" => some "2009PG556"
  | "1985FA202" => some "2009RS277"
  | "1956FA003" => some "2010RS284"
  | "2006FA251" => some "2010RS285"
  | "2007FA255" => some "2010RS285"
  | _ => none

/-- R-1.01, s. 68. -/
def deemedLicenceForSection10 (verifiedApplicableVersion : Prop)
    (authorizationOrSurvey licence : String) : Prop :=
  verifiedApplicableVersion ∧ (statutoryLicenceForAuthorization authorizationOrSurvey = some licence)

/-- R-1.01, s. 69. -/
def closureEnvironmentalExemptionBranch (verifiedApplicableVersion : Prop)
    (emanationBelowFiftyCubicMetresPerDay : Prop) : Prop :=
  verifiedApplicableVersion ∧ (emanationBelowFiftyCubicMetresPerDay)

/-- R-1.01, s. 70. -/
def postRevocationSolvencyAndCommitteeDuty (verifiedApplicableVersion : Prop)
    (revokedLicenceHolder satisfactionDeclaredForAllWells maintainsPrescribedSolvencyProof maintainsMonitoringCommitteeAsPrescribed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (revokedLicenceHolder ∧ ¬ satisfactionDeclaredForAllWells → maintainsPrescribedSolvencyProof ∧ maintainsMonitoringCommitteeAsPrescribed)

/-- R-1.01, s. 71. -/
def pipelineActCrossApplication (verifiedApplicableVersion : Prop)
    (wellDrilledForListedExplorationOrProduction : Prop) : Prop :=
  verifiedApplicableVersion ∧ (wellDrilledForListedExplorationOrProduction)

/-- R-1.01, s. 72. -/
def deemedOnLandRegulationSection (verifiedApplicableVersion : Prop)
    (sectionNumber : Nat) : Prop :=
  verifiedApplicableVersion ∧ ((6 ≤ sectionNumber ∧ sectionNumber ≤ 21) ∨ (24 ≤ sectionNumber ∧ sectionNumber ≤ 25) ∨ (110 ≤ sectionNumber ∧ sectionNumber ≤ 119) ∨ (298 ≤ sectionNumber ∧ sectionNumber ≤ 315))

/-- R-1.01, s. 73. -/
def deemedLicensingRegulationPortion (verifiedApplicableVersion : Prop)
    (wholeSection : Bool) (sectionNumber : Nat) : Prop :=
  verifiedApplicableVersion ∧ (if wholeSection then (7 ≤ sectionNumber ∧ sectionNumber ≤ 15) ∨ sectionNumber = 160 ∨ (165 ≤ sectionNumber ∧ sectionNumber ≤ 171) else sectionNumber = 116)

/-- R-1.01, s. 74. -/
def validatingPetroleumRegulations (verifiedApplicableVersion : Prop)
    (regulationNumber : Nat) : Prop :=
  verifiedApplicableVersion ∧ (1 ≤ regulationNumber ∧ regulationNumber ≤ 3)

/-- R-1.01, s. 75. -/
def validatingFormerRestrictiveDecisions (verifiedApplicableVersion : Prop)
    (decisionDate : Nat) (governmentMinisterEmployeeOrMandatary limitedOrProhibitedCoveredPetroleumActivities : Prop) : Prop :=
  verifiedApplicableVersion ∧ (decisionDate < 20220413 ∧ governmentMinisterEmployeeOrMandatary ∧ limitedOrProhibitedCoveredPetroleumActivities)

/-- R-1.01, s. 76. -/
def validatedAnnualFees (verifiedApplicableVersion : Prop)
    (collectionDate : Nat) (ministerCollectedCoveredAnnualFeesUnderListedAct : Prop) : Prop :=
  verifiedApplicableVersion ∧ (20110613 ≤ collectionDate ∧ ministerCollectedCoveredAnnualFeesUnderListedAct)

/-- R-1.01, s. 77. -/
def ministerialAdministrationAssignment (verifiedApplicableVersion : Prop)
    (administeredByMinisterOfEconomyInnovationAndEnergy : Prop) : Prop :=
  verifiedApplicableVersion ∧ (administeredByMinisterOfEconomyInnovationAndEnergy)

end QuebecLaw.PetroleumExplorationCessation.Provisions040To078
