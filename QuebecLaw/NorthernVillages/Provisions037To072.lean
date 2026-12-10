namespace QuebecLaw.NorthernVillages.Provisions037To072

/-- V-6.1, s. 35. Appointed councillor may discharge duties in absence or vacancy. -/
def actingMayorMayDischargeDuties (councillorAppointed mayorAbsentOrOfficeVacant : Prop) : Prop :=
  councillorAppointed ∧ mayorAbsentOrOfficeVacant

/-- V-6.1, s. 36. Supervision and control scope. -/
def mayoralOversightApplies (municipalDepartmentOrOfficer : Prop) : Prop :=
  municipalDepartmentOrOfficer

/-- V-6.1, s. 37. Mayor’s refusal overcome by majority reapproval at next sitting. -/
def municipalInstrumentSurvivesMayorRefusal (mayorRefused resubmittedAtNextSitting majorityApprovedAgain : Prop) : Prop :=
  mayorRefused ∧ resubmittedAtNextSitting ∧ majorityApprovedAgain

/-- V-6.1, s. 38. Publication upon request of council or Minister. -/
def ministerialCommunicationPublicationDuty (councilOrMinisterRequiresPublication : Prop) : Prop :=
  councilOrMinisterRequiresPublication

/-- V-6.1, s. 39. Information on municipal law or other available information with council concurrence. -/
def mayoralInformationDemandDuty (governmentOrMinisterDemand concernsMunicipalLawExecution otherInformationAvailableWithCouncilConcurrence : Prop) : Prop :=
  governmentOrMinisterDemand ∧ (concernsMunicipalLawExecution ∨ otherInformationAvailableWithCouncilConcurrence)

/-- V-6.1, s. 40. Mayor and councillor minimum annual remuneration in cents. -/
def minimumCouncilRemunerationCents (isMayor : Bool) (population : Nat) : Nat :=
  if isMayor then max (40 * population) 40000 else max (20 * population) 20000

/-- V-6.1, s. 40.1. Eligibility linked to municipal officers’ pension plan. -/
def pensionParticipantSeveranceEligible (councilMember participatesInPlan : Prop) : Prop :=
  councilMember ∧ participatesInPlan

/-- V-6.1, s. 40.2. Bylaw allowance and 24-month service gate. -/
def mayoralTransitionAllowanceAvailable (bylawProvides ceasedMayoralOffice : Prop) (monthsImmediatelyBeforeTermEnd : Nat) : Prop :=
  bylawProvides ∧ ceasedMayoralOffice ∧ 24 ≤ monthsImmediatelyBeforeTermEnd

/-- V-6.1, s. 41. Mayoral territorial jurisdiction with interested-party exclusion. -/
def mayorMayHearAsJustice (currentMayor withinTerritory interestedMunicipalParty : Prop) : Prop :=
  currentMayor ∧ withinTerritory ∧ ¬ interestedMunicipalParty

/-- V-6.1, s. 42. Committee summons with chair signature and inquiry gate. -/
def municipalInquirySummonsAvailable (qualifiedCommittee municipalInterestRequiresInquiry summonsSignedByChair : Prop) : Prop :=
  qualifiedCommittee ∧ municipalInterestRequiresInquiry ∧ summonsSignedByChair

/-- V-6.1, s. 43. Municipality must have a secretary-treasurer. -/
def secretaryTreasurerRequired (municipality : Prop) : Prop :=
  municipality

/-- V-6.1, s. 44. Resolution, prompt communication and personal notice for covered action. -/
def officerResolutionNoticeComplies (resolutionAdopted promptlyCommunicated protectedSecretaryTreasurerAction personallyNotified : Prop) : Prop :=
  resolutionAdopted ∧ promptlyCommunicated ∧ (protectedSecretaryTreasurerAction → personallyNotified)

/-- V-6.1, s. 45. Prior oath and 15-day limit for covered officers. -/
def officerOathRequirementComplies (coveredOfficer tookOathBeforeDuties : Prop) (daysAfterAppointment : Nat) : Prop :=
  coveredOfficer → tookOathBeforeDuties ∧ daysAfterAppointment ≤ 15

/-- V-6.1, s. 46. Prompt municipal filing by the person taking the oath. -/
def oathCertificateFilingComplies (oathTakerFiled promptlyInMunicipalOffice : Prop) : Prop :=
  oathTakerFiled ∧ promptlyInMunicipalOffice

/-- V-6.1, s. 47. Return trigger covering former officer or representative/heir branches. -/
def formerOfficerPropertyDeliveryRequired (officeDutiesCeased absentOrDeceased municipalPropertyHeld : Prop) : Prop :=
  (officeDutiesCeased ∨ absentOrDeceased) ∧ municipalPropertyHeld

/-- V-6.1, s. 48. Official act cannot be set aside solely due to unlawful office holding. -/
def officialActProtectedAgainstSoleOfficeDefect (officialAct soleChallengeGroundIllegalOfficeHolding : Prop) : Prop :=
  officialAct ∧ soleChallengeGroundIllegalOfficeHolding

/-- V-6.1, s. 49. Municipal responsibility for official acts and qualifying loss from refusal or neglect. -/
def municipalityResponsibleForOfficerConduct (actWithinDuties damageFromNegligenceOrRefusal : Prop) : Prop :=
  actWithinDuties ∨ damageFromNegligenceOrRefusal

/-- V-6.1, s. 50. Written report and accounting. -/
def officerAccountingDutyComplies (accurateWrittenReport accountedForCollectedMoneys : Prop) : Prop :=
  accurateWrittenReport ∧ accountedForCollectedMoneys

/-- V-6.1, s. 51. Council action to account. -/
def accountingActionAvailable (officerResponsibleForMunicipalMoney : Prop) : Prop :=
  officerResponsibleForMunicipalMoney

/-- V-6.1, s. 52. Tariff bylaw for eligible services and cases. -/
def officerFeeTariffAvailable (tariffBylaw coveredServicesAndCases : Prop) : Prop :=
  tariffBylaw ∧ coveredServicesAndCases

/-- V-6.1, s. 53. Custodial link for municipal or deposited documents. -/
def recordInSecretaryTreasurerCustody (municipalProperty properlyDepositedFiledOrPreserved : Prop) : Prop :=
  municipalProperty ∨ properlyDepositedFiledOrPreserved

/-- V-6.1, s. 54. Council discretion to require security. -/
def secretaryTreasurerSecurityMayBeRequired (employedAsSecretaryTreasurer councilDeemsNecessary : Prop) : Prop :=
  employedAsSecretaryTreasurer ∧ councilDeemsNecessary

/-- V-6.1, s. 55. Attendance and minute-book recording duties. -/
def councilMinutesDutyComplies (attendedSitting recordedProceedingsInMinuteBook : Prop) : Prop :=
  attendedSitting ∧ recordedProceedingsInMinuteBook

/-- V-6.1, s. 56. Collection and qualifying deposit gate. -/
def municipalCollectionsHandledCompliantly (allSumsCollected eligibleDesignatedDepository applicableLawsRespected : Prop) : Prop :=
  allSumsCollected ∧ eligibleDesignatedDepository ∧ applicableLawsRespected

/-- V-6.1, s. 57. Payment out of municipal funds upon authorization. -/
def municipalPaymentAuthorizedByResolution (sumDue municipalFunds councilResolution : Prop) : Prop :=
  sumDue ∧ municipalFunds ∧ councilResolution

/-- V-6.1, s. 58. Books, counterparties and vouchers. -/
def treasurerAccountsComply (chronologicalReceiptsAndExpenditures counterpartiesIdentified vouchersRetained : Prop) : Prop :=
  chronologicalReceiptsAndExpenditures ∧ counterpartiesIdentified ∧ vouchersRetained

/-- V-6.1, s. 60. Evidentiary route for certified copies and extracts. -/
def secretaryTreasurerCertifiedCopyEvidentiaryGate (sourceInOfficeOrCustody certifiedBySecretaryTreasurer : Prop) : Prop :=
  sourceInOfficeOrCustody ∧ certifiedBySecretaryTreasurer

/-- V-6.1, s. 61. General inspection during regular hours. -/
def municipalArchivesInspectionAvailable (coveredArchiveRecord duringRegularWorkingHours : Prop) : Prop :=
  coveredArchiveRecord ∧ duringRegularWorkingHours

/-- V-6.1, s. 62. Duplicate return within 60 days and prior Regional Government review. -/
def municipalAnnualReturnTimely (ministerGetsDuplicate regionalReviewBeforeSending : Prop) (daysAfterFiscalYear : Nat) : Prop :=
  ministerGetsDuplicate ∧ regionalReviewBeforeSending ∧ daysAfterFiscalYear ≤ 60

/-- V-6.1, s. 62.1. Copy or extract issuance upon request. -/
def archiveCopyRequestMustBeFulfilled (requested coveredCustodyOrArchiveRecord : Prop) : Prop :=
  requested ∧ coveredCustodyOrArchiveRecord

/-- V-6.1, s. 62.2. Proof of contents through access officer certification. -/
def accessOfficerCertifiedCopyEvidentiaryGate (municipalDocument certifiedTrueByAccessOfficer : Prop) : Prop :=
  municipalDocument ∧ certifiedTrueByAccessOfficer

/-- V-6.1, s. 63. List and disqualification conditions. -/
def listedElectorCanVote (onCurrentListUsedAtPoll naturalPerson disqualifiedAtEitherStatutoryTime : Prop) : Prop :=
  onCurrentListUsedAtPoll ∧ (naturalPerson → ¬ disqualifiedAtEitherStatutoryTime)

/-- V-6.1, s. 64. Ordinary 12-month qualification for adult Canadian citizens. -/
def ordinaryNaturalPersonListEligibility (adult canadianCitizen : Prop) (municipalDomicileOrResidenceMonths : Nat) : Prop :=
  adult ∧ canadianCitizen ∧ 12 ≤ municipalDomicileOrResidenceMonths

/-- V-6.1, s. 65. Ministerial power within initial 12-month window. -/
def newMunicipalityResidencyPeriodAdjustmentAvailable (withinTwelveMonthsAfterConstitution : Prop) : Prop :=
  withinTwelveMonthsAfterConstitution

/-- V-6.1, s. 66. Three-year ordinary general election interval. -/
def ordinaryGeneralElectionIntervalYears : Nat :=
  3

end QuebecLaw.NorthernVillages.Provisions037To072
