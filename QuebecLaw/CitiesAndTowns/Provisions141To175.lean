namespace QuebecLaw.CitiesAndTowns.Provisions141To175

/-- C-19, s. 70.3. Two-thirds bylaw threshold subject to six excluded power categories. -/
def executiveCommitteeDelegationAllowed (councilBylaw listedNondelegablePower : Prop) (votesFor votesCast : Nat) : Prop := councilBylaw ∧ ¬ listedNondelegablePower ∧ 0 < votesCast ∧ votesFor ≤ votesCast ∧ 2 * votesCast ≤ 3 * votesFor

/-- C-19, s. 70.4. Strict expenditure ceiling under C-65.01 §29. -/
def executiveCommitteeBelowAwardThreshold (expense threshold : Nat) : Prop := expense < threshold

/-- C-19, s. 70.5. Chair fixes special sittings and committee fixes regular sittings. -/
def executiveSittingScheduleAuthority (specialSitting fixedByChair fixedByCommittee : Prop) : Prop := (specialSitting ∧ fixedByChair) ∨ (¬ specialSitting ∧ fixedByCommittee)

/-- C-19, s. 70.6. Remote attendance condition covering participants and attendees. -/
def remoteExecutiveParticipationAllowed (memberWishes everyParticipantAndAttendeeCanSeeAndHearOthersInRealTime : Prop) : Prop := memberWishes ∧ everyParticipantAndAttendeeCanSeeAndHearOthersInRealTime

/-- C-19, s. 70.7. Default closed sitting and two routes to public access. -/
def executiveSittingClosed (committeeOpens councilBylawProvidesException : Prop) : Prop := ¬ (committeeOpens ∨ councilBylawProvidesException)

/-- C-19, s. 70.8. Majority-of-members quorum. -/
def executiveMeetingQuorum (membersPresent members : Nat) : Prop := members < 2 * membersPresent ∧ membersPresent ≤ members

/-- C-19, s. 70.9. Subdelegation by internal bylaw within council limits. -/
def executiveSubdelegationAllowed (internalBylaw permittedByCouncilBylaws municipalOfficerOrEmployee : Prop) : Prop := internalBylaw ∧ permittedByCouncilBylaws ∧ municipalOfficerOrEmployee

/-- C-19, s. 70.10. Bylaw terms for member report requests. -/
def councilMaySetReportRequestTerms (requestByCouncilMember forExecutiveActivityReportToCouncil : Prop) : Prop := requestByCouncilMember ∧ forExecutiveActivityReportToCouncil

/-- C-19, s. 70.11. Charter-based exclusion. -/
def generalExecutiveSubdivisionApplies (charterEstablishesExecutiveCommittee : Prop) : Prop := ¬ charterEstablishesExecutiveCommittee

/-- C-19, s. 71. Absolute majority of members or two-thirds for chief auditor. -/
def protectedDisciplineVoteThreshold (isChiefAuditor : Bool) (votesFor totalCouncilMembers : Nat) : Prop := votesFor ≤ totalCouncilMembers ∧ 0 < totalCouncilMembers ∧ (if isChiefAuditor then 2 * totalCouncilMembers ≤ 3 * votesFor else totalCouncilMembers < 2 * votesFor)

/-- C-19, s. 72. Written Administrative Labour Tribunal complaint period and Police Act qualification. -/
def disciplineComplaintFilingAllowed (protectedMeasure complaintInWriting withinThirtyDaysOfService policeActRestrictionApplies : Prop) : Prop := protectedMeasure ∧ complaintInWriting ∧ withinThirtyDaysOfService ∧ ¬ policeActRestrictionApplies

/-- C-19, s. 72.1. Application of the specified T-15.1 provisions and C-27 §100.12, with modifications. -/
def adaptedLabourTribunalRulesApply (coveredDisciplineComplaint : Prop) : Prop := coveredDisciplineComplaint

/-- C-19, s. 72.2. Salary indemnity cap. -/
def labourTribunalSalaryIndemnityWithinCap (award normalButForSalary : Nat) : Prop := award ≤ normalButForSalary

/-- C-19, s. 73. Preserves application of §§72–72.2 and 73.1 despite specified charter variation. -/
def protectedDisciplineRecourseSurvivesCharterVariation (coveredRecourse : Prop) : Prop := coveredRecourse

/-- C-19, s. 73.1. Strict working-day limit or recurrence after end of qualifying prior suspension. -/
def unpaidSuspensionPassesStatutoryGate (workingDays : Nat) (withinTwelveMonthsFollowingQualifyingEarlierSuspension : Prop) : Prop := 20 < workingDays ∨ withinTwelveMonthsFollowingQualifyingEarlierSuspension

/-- C-19, s. 73.2. Delegation and §477 funding gate. -/
def delegatedHiringEffective (authorizedNonLabourCodeDelegate hiredLabourCodeEmployee fundsAvailableUnderBylaw : Prop) : Prop := authorizedNonLabourCodeDelegate ∧ hiredLabourCodeEmployee ∧ fundsAvailableUnderBylaw

/-- C-19, s. 73.3. Deeming for French Language Charter §§20 and 26. -/
def deemedOfficerOfRecognizedBorough (recognizedUnderFrenchLanguageCharter29_1 functionsWithinBoroughPowers : Prop) : Prop := recognizedUnderFrenchLanguageCharter29_1 ∧ functionsWithinBoroughPowers

/-- C-19, s. 77. Bylaw power over duties left undefined. -/
def municipalOfficerDutyBylawScope (dutyDefinedByActOrCharter : Prop) : Prop := ¬ dutyDefinedByActOrCharter

/-- C-19, s. 78. Majority execution where more than two officers required, subject to exceptions. -/
def multiOfficerActMayBeExecutedByMajority (requiredOfficers executingOfficers : Nat) (exceptionProvided : Prop) : Prop := 2 < requiredOfficers ∧ requiredOfficers < 2 * executingOfficers ∧ executingOfficers ≤ requiredOfficers ∧ ¬ exceptionProvided

/-- C-19, s. 79. Eight-day return duty after leaving office. -/
def departingOfficerDeliveryTimely (deliveredToMayorOrCouncilOffice : Prop) (elapsedDays : Nat) : Prop := deliveredToMayorOrCouncilOffice ∧ elapsedDays ≤ 8

/-- C-19, s. 80. Representative or heir delivery obligation. -/
def representativeDeliveryRequired (deathOrAbsenceFromMunicipalTerritory representativeOrHeir : Prop) : Prop := deathOrAbsenceFromMunicipalTerritory ∧ representativeOrHeir

/-- C-19, s. 81. Recovery from covered former officeholder, representative or refusing possessor. -/
def mayRecoverMunicipalProperty (section79Or80Recovery otherPossessorRefusesDelivery : Prop) : Prop := section79Or80Recovery ∨ otherPossessorRefusesDelivery

/-- C-19, s. 82. Written duties report. -/
def officerWrittenReportComplies (accurateAndWritten councilDeterminedManner councilOrAuthorizedRecipient : Prop) : Prop := accurateAndWritten ∧ councilDeterminedManner ∧ councilOrAuthorizedRecipient

/-- C-19, s. 83. Accounting action authority. -/
def councilMayBringAccountingAction (employeeResponsibleForMunicipalMoney : Prop) : Prop := employeeResponsibleForMunicipalMoney

/-- C-19, s. 84. Tariff authority for services without fees already fixed by law. -/
def municipalServiceTariffAllowed (coveredMunicipalService feesFixedByLaw : Prop) : Prop := coveredMunicipalService ∧ ¬ feesFixedByLaw

/-- C-19, s. 84.1. Both archived editions flag this section as deferred. -/
def labourRelationsServiceFundingRequired
    (commenced municipality eeyouIstcheeJamesBayRegionalGovernment : Prop) : Prop :=
  commenced ∧ municipality ∧ ¬ eeyouIstcheeJamesBayRegionalGovernment

/-- At least one qualifying service must be financed under its supplier's rules. -/
def labourRelationsServiceFundingSatisfied {Service : Type}
    (qualifyingService contributes followsSupplierRules : Service → Prop) : Prop :=
  ∃ service, qualifyingService service ∧ contributes service ∧ followsSupplierRules service

/-- C-19, s. 85. Council must have a clerk as office and archive keeper. -/
def clerkIsMunicipalOfficeAndArchiveKeeper (municipalOfficerOrEmployee keepsOfficeAndArchives : Prop) : Prop := municipalOfficerOrEmployee ∧ keepsOfficeAndArchives

/-- C-19, s. 86. Council sitting locale or alternate resolved locale. -/
def validClerksOfficeLocation (councilSittingLocation otherLocationFixedByResolution : Prop) : Prop := councilSittingLocation ∨ otherLocationFixedByResolution

/-- C-19, s. 87. Custody based on municipal ownership or office connection. -/
def recordInClerkCustody (coveredDocument belongsToMunicipality producedFiledOrKeptInOffice : Prop) : Prop := coveredDocument ∧ (belongsToMunicipality ∨ producedFiledOrKeptInOffice)

/-- C-19, s. 88. Two authorizations for relinquishing custody. -/
def clerkMayRelinquishCustody (councilPermission courtOrder : Prop) : Prop := councilPermission ∨ courtOrder

end QuebecLaw.CitiesAndTowns.Provisions141To175
