namespace QuebecLaw.CourtsOfJustice.RemunerationCommitteeAndJudicialCouncil

/-- Section 246.29. Quadrennial adequacy review, beginning July 1 of the year after formation, and separate review of specified changes. -/
def periodicJudicialRemunerationReviewComplies
    (assessesSalaryPensionAndSocialBenefits coveredJudicialGroups reportedWithRecommendations :
    Prop) (intervalYears : Nat) : Prop :=
  assessesSalaryPensionAndSocialBenefits ∧ coveredJudicialGroups ∧ reportedWithRecommendations ∧
    intervalYears = 4

/-- Section 246.30. Three three-member panels and status of their reports. -/
def remunerationPanelSchemeComplies
    (distinctCoveredJudicialGroups panelReportsAreCommitteeReports : Prop) (panels
    membersPerPanel : Nat) : Prop :=
  distinctCoveredJudicialGroups ∧ panelReportsAreCommitteeReports ∧ panels = 3 ∧ membersPerPanel
    = 3

/-- Section 246.31. Five members and four-year appointments, exclusions, designation procedure and fallback panels. -/
def remunerationCommitteeCompositionComplies
    (governmentAppointed mutualAgreementOrFallback allMembersEligible : Prop) (members termYears
    : Nat) : Prop :=
  governmentAppointed ∧ mutualAgreementOrFallback ∧ allMembersEligible ∧ members = 5 ∧ termYears
    = 4

/-- Section 246.32. September 1 appointment deadline from 2018 at four-year intervals. -/
def remunerationAppointmentsComply
    (governmentAppointed byApplicableSeptember1 commencedWithoutDelay : Prop) : Prop :=
  governmentAppointed ∧ byApplicableSeptember1 ∧ commencedWithoutDelay

/-- Section 246.33. Member continues after expiry pending replacement or reappointment. -/
def remunerationCommitteeHoldover
    (termExpired replacedOrReappointed : Prop) : Prop :=
  termExpired ∧ ¬ replacedOrReappointed

/-- Section 246.34. Government replacement and unexpired term. -/
def remunerationSubstituteAppointmentComplies
    (deathResignationOrInability appointedByGovernment underSection246_31 : Prop) (remainingTerm
    substituteTerm : Nat) : Prop :=
  deathResignationOrInability ∧ appointedByGovernment ∧ underSection246_31 ∧ substituteTerm =
    remainingTerm

/-- Section 246.35. Fee and expense-reimbursement order. -/
def remunerationCommitteeFeeOrderComplies
    (governmentOrder determinesFees reimbursementCasesConditionsAndExtentSet : Prop) : Prop :=
  governmentOrder ∧ determinesFees ∧ reimbursementCasesConditionsAndExtentSet

/-- Section 246.36. Chair's financial and support powers, with expert mandates subject to applicable financial rules. -/
def remunerationAdministrativePowersAvailable
    (withinApplicableFinancialRules supportOrProfessionalServicesNeeded
    temporaryAssignmentAgreementOrCoveredExpertMandate : Prop) : Prop :=
  withinApplicableFinancialRules ∧ (supportOrProfessionalServicesNeeded ∨
    temporaryAssignmentAgreementOrCoveredExpertMandate)

/-- Section 246.37. A-6.001 chief executive powers for covered requests; sections 30 and 31 excluded. -/
def financialAdministrationPowerAvailable
    (committeeChair commitmentOrPaymentRequest : Prop) : Prop :=
  committeeChair ∧ commitmentOrPaymentRequest

/-- Section 246.38. Fiscal year ends March 31. -/
def remunerationFiscalYearEndComplies
    (month day : Nat) : Prop :=
  month = 3 ∧ day = 31

/-- Section 246.39. Annual and additional estimates, with separate 10-day ministerial tabling. -/
def remunerationBudgetSubmissionComplies
    (annualBudgetSentToMinister disbursementsExceededBudget supplementaryBudgetSent : Prop) :
    Prop :=
  annualBudgetSentToMinister ∧ (disbursementsExceededBudget → supplementaryBudgetSent)

/-- Section 246.40. Auditor General audit. -/
def remunerationAccountsAuditComplies
    (auditorGeneralAuditsBooksAndAccounts : Prop) : Prop :=
  auditorGeneralAuditsBooksAndAccounts

/-- Section 246.41. Receive statutory constituencies' observations; additional invitees and public meetings discretionary. -/
def remunerationObservationsComply
    (applicableJudicialConstituencies government municipalAssociations : Prop) : Prop :=
  applicableJudicialConstituencies ∧ government ∧ municipalAssociations

/-- Section 246.42. All ten factor categories, including presiding justices. -/
def remunerationFactorsConsidered
    (functions adequatePay attractsCandidates costOfLiving quebecEconomy realIncome
    publicFinances comparativePublicPay canadianJudicialPay otherRelevant : Prop) : Prop :=
  functions ∧ adequatePay ∧ attractsCandidates ∧ costOfLiving ∧ quebecEconomy ∧ realIncome ∧
    publicFinances ∧ comparativePublicPay ∧ canadianJudicialPay ∧ otherRelevant

/-- Section 246.43. Six months from appointments or proposed change submission, with ministerial tabling separately modeled. -/
def remunerationReportFilingComplies
    (reportFiledWithGovernment containsRecommendations : Prop) (monthsAfterApplicableTrigger :
    Nat) : Prop :=
  reportFiledWithGovernment ∧ containsRecommendations ∧ monthsAfterApplicableTrigger ≤ 6

/-- Section 246.44. Implement Assembly resolution or recommendations after 30 sitting days without timely resolution. -/
def remunerationImplementationComplies
    (assemblyAdoptedTimelyResolution implementedResolution implementedRecommendations
    proceededDiligently : Prop) : Prop :=
  proceededDiligently ∧ (assemblyAdoptedTimelyResolution → implementedResolution) ∧ (¬
    assemblyAdoptedTimelyResolution → implementedRecommendations)

/-- Section 246.45. Required financial source. -/
def remunerationCommitteeFundsSourceComplies
    (drawnFromConsolidatedRevenueFund : Prop) : Prop :=
  drawnFromConsolidatedRevenueFund

/-- Section 247. Establishment under statutory name. -/
def judicialCouncilStatutoryIdentity
    (identifiedAsConseilDeLaMagistrature : Prop) : Prop :=
  identifiedAsConseilDeLaMagistrature

/-- Section 248. Sixteen seats, with counts and role categories separately represented. Paragraph d.2 repealed. -/
def judicialCouncilCompositionComplies
    (satisfiesStatutorySeatRolesAndAppointments : Prop) (members : Nat) : Prop :=
  satisfiesStatutorySeatRolesAndAppointments ∧ members = 16

/-- Section 249. Government appointments and oath for listed seats, three-year ceiling, election of vice-chair and holdover. -/
def judicialCouncilMemberAppointmentComplies
    (coveredMember governmentAppointed scheduleIIIOathBeforeAuthorizedJudge : Prop) (termYears :
    Nat) : Prop :=
  coveredMember → governmentAppointed ∧ scheduleIIIOathBeforeAuthorizedJudge ∧ termYears ≤ 3

/-- Section 250. Judge indemnity and nonjudge pay exception and expenses. -/
def judicialCouncilPayComplies
    (isJudge receivesRemuneration governmentAllowsNonJudgePay judicialIndemnityUnder119
    nonJudgeExpensesComply : Prop) : Prop :=
  (isJudge → judicialIndemnityUnder119) ∧ (¬ isJudge → (receivesRemuneration →
    governmentAllowsNonJudgePay) ∧ nonJudgeExpensesComply)

/-- Section 251. At least nine including chair or vice-chair. -/
def judicialCouncilQuorum
    (chairOrViceChairPresent : Prop) (membersPresent : Nat) : Prop :=
  chairOrViceChairPresent ∧ 9 ≤ membersPresent

/-- Section 252. Chair convenes as needed anywhere in Québec, with in camera power and head-office location separately tracked. -/
def judicialCouncilMeetingComplies
    (chairConvened sitsInQuebec : Prop) : Prop :=
  chairConvened ∧ sitsInQuebec

/-- Section 253. Internal management or establishing committees and their roles. -/
def judicialCouncilBylawPowerAvailable
    (internalManagement orEstablishesCommitteesAndFunctions : Prop) : Prop :=
  internalManagement ∨ orEstablishesCommitteesAndFunctions

/-- Section 254. Approved minutes or documents certified true by chair or secretary. -/
def judicialCouncilDocumentAuthentic
    (minutes approvedByRelevantBody councilOriginOrRecord certifiedTrueByChairOrSecretary :
    Prop) : Prop :=
  (minutes ∧ approvedByRelevantBody) ∨ (councilOriginOrRecord ∧ certifiedTrueByChairOrSecretary)

/-- Section 255. Five-year appointment by chair and at least ten years on Bar roll; separate government remuneration and public-service consequences. -/
def judicialCouncilSecretaryAppointmentComplies
    (chairAppoints advocateOnRoll : Prop) (yearsOnRoll termYears : Nat) : Prop :=
  chairAppoints ∧ advocateOnRoll ∧ 10 ≤ yearsOnRoll ∧ termYears = 5

/-- Section 255.1. Exclusivity, chair authority, and prior Schedule III oath. -/
def judicialCouncilSecretaryOfficeComplies
    (exclusiveFunctions underChairsAuthority
    scheduleIIIOathBeforeTakingOfficeAndBeforeChiefJudge : Prop) : Prop :=
  exclusiveFunctions ∧ underChairsAuthority ∧
    scheduleIIIOathBeforeTakingOfficeAndBeforeChiefJudge

/-- Section 255.2. Continues until replacement or reappointment. -/
def judicialCouncilSecretaryHoldsOver
    (fiveYearTermExpired replacedOrReappointed : Prop) : Prop :=
  fiveYearTermExpired ∧ ¬ replacedOrReappointed

/-- Section 246.29. The study period starts on July 1 after the formation year. -/
def periodicCompensationStudyStartYear (formationYear : Nat) : Nat :=
  formationYear + 1

/-- Section 246.29. Qualifying proposed changes receive a separate assessment and report. -/
def proposedBenefitChangeReviewComplies (proposedByAuthorizedActor
    changesPensionRelatedBenefitsOrGroupInsurance assessedAdequacy reportedAndRecommended : Prop) :
    Prop :=
  proposedByAuthorizedActor ∧ changesPensionRelatedBenefitsOrGroupInsurance →
    assessedAdequacy ∧ reportedAndRecommended

/-- Section 246.31. These four categories cannot be appointed to the committee. -/
def remunerationCommitteeCandidateEligible (judge presidingJustice publicServant municipalEmployee :
    Prop) : Prop :=
  ¬ judge ∧ ¬ presidingJustice ∧ ¬ publicServant ∧ ¬ municipalEmployee

inductive RemunerationPanel where
  | courtOfQuebec | municipalJudges | presidingJustices

/-- Section 246.31. Paragraph numbers for fallback designations to each panel. -/
def fallbackDesignationParagraphs : RemunerationPanel → List Nat
  | .courtOfQuebec => [1, 4, 5]
  | .municipalJudges => [2, 4, 5]
  | .presidingJustices => [3, 4, 5]

/-- Sections 246.31 and 246.32. The designation and appointment cycle repeats every four years. -/
def remunerationAppointmentCycleYear (year : Nat) : Prop :=
  2018 ≤ year ∧ (year - 2018) % 4 = 0

/-- Sections 246.39 and 246.43. The relevant clock starts on receipt during sitting,
or on resumption if the Assembly was not sitting. -/
def ministerialTablingTimely (daysAfterApplicableTrigger : Nat) : Prop :=
  daysAfterApplicableTrigger ≤ 10

/-- Section 246.44. A timely resolution includes reasons and may approve, amend or reject all
or part of the recommendations. -/
def remunerationResolutionComplies (reasonsStated approvesAmendsOrRejects : Prop)
    (sittingDaysAfterTabling : Nat) : Prop :=
  reasonsStated ∧ approvesAmendsOrRejects ∧ sittingDaysAfterTabling ≤ 30

inductive JudicialCouncilSeat where
  | chiefJudge | seniorAssociateChiefJudge | associateChiefJudge | chiefMunicipalJudge
  | humanRightsOrProfessionsTribunalHead | courtOfQuebecJudge | municipalJudge
  | presidingJustice | advocate | notary | layperson | victimAssistanceOrganizationWorker

/-- Section 248. Required number of seats in each active role category. -/
def judicialCouncilSeatCount : JudicialCouncilSeat → Nat
  | .associateChiefJudge | .courtOfQuebecJudge | .advocate | .layperson => 2
  | .chiefJudge | .seniorAssociateChiefJudge | .chiefMunicipalJudge
  | .humanRightsOrProfessionsTribunalHead | .municipalJudge | .presidingJustice
  | .notary | .victimAssistanceOrganizationWorker => 1

/-- Section 249. Council elects a vice-chair among its own members. -/
def judicialCouncilViceChairAppointmentComplies (electedByCouncil wasMember : Prop) : Prop :=
  electedByCouncil ∧ wasMember

/-- Section 249. Appointed council members continue until replacement or reappointment. -/
def judicialCouncilMemberHoldsOver (appointedMember termExpired replacedOrReappointed : Prop) :
    Prop :=
  appointedMember ∧ termExpired ∧ ¬ replacedOrReappointed

/-- Section 252. The Government selects the head office in Québec or Montréal. -/
def judicialCouncilHeadOfficeComplies (cityOfQuebec cityOfMontreal selectedByGovernment : Prop) :
    Prop :=
  selectedByGovernment ∧ (cityOfQuebec ∨ cityOfMontreal)

/-- Section 255. The Government determines secretary pay, benefits and terms. -/
def judicialCouncilSecretaryConditionsComply (governmentDeterminesSalaryBenefitsAndTerms
    applicablePublicServiceConsequencesSatisfied : Prop) : Prop :=
  governmentDeterminesSalaryBenefitsAndTerms ∧ applicablePublicServiceConsequencesSatisfied

end QuebecLaw.CourtsOfJustice.RemunerationCommitteeAndJudicialCouncil
