namespace QuebecLaw.NaturalHeritage.Provisions055To108

/-- C-61.01, s. 27. -/
def protectedAreaDesignationPower (stateLand protectedAreaClassListed : Prop) : Prop :=
  stateLand ∧ protectedAreaClassListed

/-- C-61.01, s. 28. -/
def designationPreparationConsulted
    (governmentBodiesCollaborated affectedMunicipalitiesConsulted : Prop) : Prop :=
  governmentBodiesCollaborated ∧ affectedMunicipalitiesConsulted

/-- C-61.01, s. 29. -/
def conservationPlanMinimumContents
    (ecologicalOverview occupationUses conservationDevelopmentObjectives map : Prop) : Prop :=
  ecologicalOverview ∧ occupationUses ∧ conservationDevelopmentObjectives ∧ map

/-- C-61.01, s. 30. -/
def planManagementDutySatisfied (implementsPlan updatesPlan : Prop) : Prop :=
  implementsPlan ∧ updatesPlan

/-- C-61.01, s. 31. -/
def informationPeriodSufficient
    (days : Nat) (beforeDesignation websiteAndLocalNotice tellsWherePlanAvailable : Prop) : Prop :=
  30 ≤ days ∧ beforeDesignation ∧ websiteAndLocalNotice ∧ tellsWherePlanAvailable

/-- C-61.01, s. 32. -/
def publicConsultationRequestTimely (withinInformationPeriod sentToMinister : Prop) : Prop :=
  withinInformationPeriod ∧ sentToMinister

/-- C-61.01, s. 33. -/
def frivolousRequestMayBeRefused (ministerFindsFrivolous : Prop) : Prop :=
  ministerFindsFrivolous

/-- C-61.01, s. 34. -/
def consultationFormListed (publicHearing targetedConsultation : Prop) : Prop :=
  publicHearing ∨ targetedConsultation

/-- C-61.01, s. 35. -/
def consultationAnnouncementCompliant
    (websiteNotice localPopulationInformedByOtherMeans : Prop) : Prop :=
  websiteNotice ∧ localPopulationInformedByOtherMeans

/-- C-61.01, s. 36. -/
def consultationMandateAvailable
    (bureauOrDesignatedCommissioner listedConsultationForm : Prop) : Prop :=
  bureauOrDesignatedCommissioner ∧ listedConsultationForm

/-- C-61.01, s. 37. -/
def bureauConsultationCrossReference (consultationHeldByBureau : Prop) : Prop :=
  consultationHeldByBureau

/-- C-61.01, s. 38. -/
def consultationTimingCompliant
    (mandateMonths daysFromReportReceipt : Nat) (reportedWithinMandate : Prop) : Prop :=
  mandateMonths ≤ 12 ∧ reportedWithinMandate ∧ daysFromReportReceipt ≤ 30

/-- C-61.01, s. 39. -/
def ordinaryConsultationRulesExcluded (otherMeansClarifyIssues : Prop) : Prop :=
  otherMeansClarifyIssues

/-- C-61.01, s. 40. -/
def designationTakesEffect (gazettePublication : Prop) : Prop :=
  gazettePublication

/-- C-61.01, s. 41. -/
def conservationPlanPublicationCompliant
    (onMinistryWebsite publicInformedByOtherMeans : Prop) : Prop :=
  onMinistryWebsite ∧ publicInformedByOtherMeans

/-- C-61.01, s. 42. -/
def protectedStatusChangeCore
    (publicInterest localAndIndigenousInterestsConsidered reasonsGiven totalAreaDecreases conservationCompensation : Prop) : Prop :=
  publicInterest ∧
    localAndIndigenousInterestsConsidered ∧ reasonsGiven ∧ (totalAreaDecreases → conservationCompensation)

/-- C-61.01, s. 43. -/
def statusChangeProcedureApplies (section42Decision : Prop) : Prop :=
  section42Decision

/-- C-61.01, s. 44. -/
def protectedAreaRegulationCompatibility
    (accountedForStatusFeatures permittedActivitiesCompatibleWithObjectives : Prop) : Prop :=
  accountedForStatusFeatures ∧ permittedActivitiesCompatibleWithObjectives

/-- C-61.01, s. 45. -/
def protectedAreaAuthorizationCrossReference (underSection44Paragraph2Or3 : Prop) : Prop :=
  underSection44Paragraph2Or3

/-- C-61.01, s. 46. -/
def protectedAreaRegulatoryExemptionAvailable
    (underSection44Paragraph2Or3 publicInterest meetsMinisterialConditions : Prop) : Prop :=
  underSection44Paragraph2Or3 ∧ publicInterest ∧ meetsMinisterialConditions

/-- C-61.01, s. 47. -/
def sustainableUseProtectedAreaCore
    (predominantlyNatural sustainableResourceUse benefitsCommunities : Prop) : Prop :=
  predominantlyNatural ∧ sustainableResourceUse ∧ benefitsCommunities

/-- C-61.01, s. 48. -/
def biodiversityReservePurpose
    (preservesNaturalMonument representsBiologicalDiversity : Prop) : Prop :=
  preservesNaturalMonument ∨ representsBiologicalDiversity

/-- C-61.01, s. 49. -/
def biodiversityElectricityTransmissionExclusion
    (powerTransmissionLine : Prop) (voltageInVolts : Nat) : Prop :=
  powerTransmissionLine ∧ voltageInVolts < 44000

/-- C-61.01, s. 50. -/
def ecologicalReservePurpose
    (permanentNaturalBiodiversity researchOrEducation threatenedOrVulnerableHabitat : Prop) : Prop :=
  permanentNaturalBiodiversity ∨ researchOrEducation ∨ threatenedOrVulnerableHabitat

/-- C-61.01, s. 51. -/
def ecologicalReserveBaselineProhibition (presenceOrActivity inEcologicalReserve : Prop) : Prop :=
  presenceOrActivity ∧ inEcologicalReserve

/-- C-61.01, s. 52. -/
def ecologicalReserveAuthorizedActivity
    (coveredOfficerOrAssistant necessaryToFunction ministerAuthorized listedEducationalResearchOrManagement : Prop) : Prop :=
  (coveredOfficerOrAssistant ∧
    necessaryToFunction) ∨ (ministerAuthorized ∧ listedEducationalResearchOrManagement)

/-- C-61.01, s. 53. -/
def recoveryEntryPermitted
    (forStatutoryRecovery bigGameWoundedOutside necessaryForLegalCompliance : Prop) : Prop :=
  forStatutoryRecovery ∧ bigGameWoundedOutside ∧ necessaryForLegalCompliance

/-- C-61.01, s. 54. -/
def marineReservePurpose
    (mainlySalineOrBrackish biophysicalInterest representsMarineBiodiversity : Prop) : Prop :=
  mainlySalineOrBrackish ∧ biophysicalInterest ∧ representsMarineBiodiversity

/-- C-61.01, s. 55. -/
def marineElectricityTransmissionExclusion
    (powerTransmissionLine : Prop) (voltageInVolts : Nat) : Prop :=
  powerTransmissionLine ∧ voltageInVolts < 44000

/-- C-61.01, s. 56. -/
def natureReserveRecognitionScope (privateLand naturalSetting ofConservationInterest : Prop) : Prop :=
  privateLand ∧ naturalSetting ∧ ofConservationInterest

/-- C-61.01, s. 57. -/
def recognitionApplicationCore (filedByOwner filedInWriting filedWithMinister : Prop) : Prop :=
  filedByOwner ∧ filedInWriting ∧ filedWithMinister

/-- C-61.01, s. 58. -/
def recognitionAgreementCore
    (cadastralDesignation durationSpecified characteristics management conservation sanctions : Prop) : Prop :=
  cadastralDesignation ∧
    durationSpecified ∧ characteristics ∧ management ∧ conservation ∧ sanctions

/-- C-61.01, s. 59. -/
def recognitionAgreementOpposable (registeredInLandRegister : Prop) : Prop :=
  registeredInLandRegister

/-- C-61.01, s. 60. -/
def natureReserveNoticeCompliant (gazetteNotice informedPublicByOtherMeans : Prop) : Prop :=
  gazetteNotice ∧ informedPublicByOtherMeans

/-- C-61.01, s. 61. -/
def recognizedNatureReserveDesignationAllowed (validRecognitionCertificateHeld : Prop) : Prop :=
  validRecognitionCertificateHeld

/-- C-61.01, s. 62. -/
def natureReserveTransferNoticeTimely (daysAfterRegistration : Nat) : Prop :=
  daysAfterRegistration ≤ 30

/-- C-61.01, s. 63. -/
def natureReserveAmendmentAvailable
    (consentOfParties contraryToConservationObjectives : Prop) : Prop :=
  consentOfParties ∧ ¬ contraryToConservationObjectives

/-- C-61.01, s. 64. -/
def amendedNatureReserveCrossReference (recognitionAgreementAmended : Prop) : Prop :=
  recognitionAgreementAmended

/-- C-61.01, s. 65. -/
def natureReserveRecognitionEnds
    (termExpired transferIntoStateDomain lawfulMinisterialTermination : Prop) : Prop :=
  termExpired ∨ transferIntoStateDomain ∨ lawfulMinisterialTermination

/-- C-61.01, s. 65.1. -/
def terminationAnnouncementCompliant (gazetteNotice publicInformedByOtherMeans : Prop) : Prop :=
  gazetteNotice ∧ publicInformedByOtherMeans

/-- C-61.01, s. 65.2. -/
def landscapeTermAllowed (termYears : Option Nat) : Prop :=
  match termYears with | none => True | some years => 25 ≤ years

/-- C-61.01, s. 65.3. -/
def landscapeApplicationCore
    (regionalOrMetropolitanApplicant localAndIndigenousApplicants priorPublicConsultation : Prop) : Prop :=
  regionalOrMetropolitanApplicant ∧ localAndIndigenousApplicants ∧ priorPublicConsultation

/-- C-61.01, s. 65.4. -/
def landscapeConservationPlanStep
    (eligibilityNoticeReceived representativePreparedPlan sentForApproval : Prop) : Prop :=
  eligibilityNoticeReceived ∧ representativePreparedPlan ∧ sentForApproval

/-- C-61.01, s. 65.5. -/
def landscapeRecognitionEffective (gazetteNoticePublished : Prop) : Prop :=
  gazetteNoticePublished

/-- C-61.01, s. 65.6. -/
def planningAlignmentDuty (coveredAuthority planningConsistentWithConservationPlan : Prop) : Prop :=
  coveredAuthority ∧ planningConsistentWithConservationPlan

/-- C-61.01, s. 65.7. -/
def landscapeReportDutySatisfied (fiveYearReportSubmitted toMinister : Prop) : Prop :=
  fiveYearReportSubmitted ∧ toMinister

/-- C-61.01, s. 65.8. -/
def amendedLandscapePlanCrossReference (conservationPlanAmended : Prop) : Prop :=
  conservationPlanAmended

/-- C-61.01, s. 65.9. -/
def landscapeTerminationAvailable
    (consultationHeld recognizedOnMisleadingBasis noncompliance conservationNoLongerOfInterest publicInterest unauthorizedAmendment : Prop) : Prop :=
  consultationHeld ∧
    (recognizedOnMisleadingBasis ∨ noncompliance ∨ conservationNoLongerOfInterest ∨ publicInterest ∨ unauthorizedAmendment)

/-- C-61.01, s. 66. -/
def enforcementChapterApplies
    (forActOrRegulation inspection investigation executionNotice : Prop) : Prop :=
  forActOrRegulation ∧ (inspection ∨ investigation ∨ executionNotice)

end QuebecLaw.NaturalHeritage.Provisions055To108
