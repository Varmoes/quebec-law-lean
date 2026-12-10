namespace QuebecLaw.CitiesAndTowns.Provisions1156To1190

/-- C-19, s. 573.3.4: Personal liability gate for a councillor's knowing contravention and municipal loss. -/
def CityContractAwardCouncilPersonalLiabilityGate (councilMember knowinglyViolatedSection48 knowinglyAuthorizedOrEffectedNoncompliantAward municipalitySufferedLossOrDamage : Prop) : Prop :=
  councilMember ∧ (knowinglyViolatedSection48 ∨ knowinglyAuthorizedOrEffectedNoncompliantAward) ∧ municipalitySufferedLossOrDamage

/-- C-19, s. 573.14: Statutory office includes appointed person or statutory body. -/
def CityMunicipalOmbudsmanDefined (personAppointedUnder573Point15 bodyCreatedUnder573Point15 : Prop) : Prop :=
  personAppointedUnder573Point15 ∨ bodyCreatedUnder573Point15

/-- C-19, s. 573.15: Two-thirds majority resolution for appointment or creation. -/
def CityMunicipalOmbudsmanAppointmentVoteSatisfied (resolutionAdopted : Prop) (affirmativeVotes councilMembers : Nat) : Prop :=
  resolutionAdopted ∧ 2 * councilMembers ≤ 3 * affirmativeVotes

/-- C-19, s. 573.16: Listed office disqualifications. -/
def CityMunicipalOmbudsmanDisqualified (councilOrBoroughMember associateOfSuchMember directOrIndirectInterestInMunicipalContract : Prop) : Prop :=
  councilOrBoroughMember ∨ associateOfSuchMember ∨ directOrIndirectInterestInMunicipalContract

/-- C-19, s. 573.17: Entitlement to obtain information considered necessary in exercise of office. -/
def CityMunicipalOmbudsmanInformationEntitlement (exercisingOffice considersInformationNecessary : Prop) : Prop :=
  exercisingOffice ∧ considersInformationNecessary

/-- C-19, s. 573.18: Civil action barred by reason of the report. -/
def CityMunicipalOmbudsmanReportCivilActionBarred (civilActionByReasonOfAnnualReport : Prop) : Prop :=
  civilActionByReasonOfAnnualReport

/-- C-19, s. 573.19: Protection against compelling testimony or production for information obtained in duties. -/
def CityMunicipalOmbudsmanEvidenceCompulsionBarred (protectedActor informationObtainedInPerformanceOfDuties proposedTestimonyOrProductionConcernsThatInformation : Prop) : Prop :=
  protectedActor ∧ informationObtainedInPerformanceOfDuties ∧ proposedTestimonyOrProductionConcernsThatInformation

/-- C-19, s. 573.20: Bar on judicial review or injunction subject to jurisdictional exception. -/
def CityMunicipalOmbudsmanReviewOrInjunctionBarred (protectedOfficialActor officialCapacity seeksReviewOrInjunction questionOfJurisdiction : Prop) : Prop :=
  protectedOfficialActor ∧ officialCapacity ∧ seeksReviewOrInjunction ∧ ¬ questionOfJurisdiction

/-- C-19, s. 573.20.1: Government may prescribe municipal information to disseminate in reusable open format. -/
def CityOpenInformationRegulationPowerAvailable (prescribesInformationForMunicipalDissemination inReusableOpenDocumentFormat : Prop) : Prop :=
  prescribesInformationForMunicipalDissemination ∧ inReusableOpenDocumentFormat

/-- C-19, s. 576: Municipality may institute penal proceedings for enumerated offence sources. -/
def CityMunicipalPenalProceedingsAvailable (offenceUnderActCharterBylawResolutionOrCouncilOrder : Prop) : Prop :=
  offenceUnderActCharterBylawResolutionOrCouncilOrder

/-- C-19, s. 577: Municipality receives fine in qualifying proceeding before a nonmunicipal court. -/
def CityMunicipalPenalFineBelongsToMunicipality (municipalityInstitutedProceedings courtOtherThanMunicipal fineForCoveredOffence : Prop) : Prop :=
  municipalityInstitutedProceedings ∧ courtOtherThanMunicipal ∧ fineForCoveredOffence

/-- C-19, s. 577.1: Service against municipality on clerk or clerk-treasurer at office or domicile. -/
def CityPenalServiceAgainstMunicipalityRecipientAndVenueSatisfied (proceedingsAgainstMunicipality servedOnClerkOrClerkTreasurer atOfficeOrDomicile : Prop) : Prop :=
  proceedingsAgainstMunicipality ∧ servedOnClerkOrClerkTreasurer ∧ atOfficeOrDomicile

end QuebecLaw.CitiesAndTowns.Provisions1156To1190
