import Std.Internal.Rat

namespace QuebecLaw.ProfessionalCode.StatutoryProtectionsFundingAndFinalRules

open Std.Internal (Rat mkRat)

/-- Section 192. The actor's statutory classification and the connection to
the actor's duties must both be established for a covered request. -/
def accessRequestAuthorized (actorCoveredBySection192 actingInPerformanceOfDuties : Prop) :
    Prop :=
  actorCoveredBySection192 ∧ actingInPerformanceOfDuties

def accessResponseConforms (authorizedRequest allowedExaminationAndProvidedInformation : Prop) :
    Prop :=
  authorizedRequest → allowedExaminationAndProvidedInformation

/-- Sections 193 and 193.1. Protection for official acts and for good-faith
information or cooperation in an inquiry. -/
def officialActProtected (actorCoveredBySection193 actedInGoodFaith performedOfficialDuties :
    Prop) : Prop :=
  actorCoveredBySection193 ∧ actedInGoodFaith ∧ performedOfficialDuties

def syndicParticipationProtected (goodFaith sentOffenceInformationToSyndic
    cooperatedWithSyndicInquiry : Prop) : Prop :=
  goodFaith ∧ (sentOffenceInformationToSyndic ∨ cooperatedWithSyndicInquiry)

/-- Sections 194 and 195. The jurisdictional exception applies to covered
persons or bodies acting in their official capacities. -/
def officialProceedingBarApplies (actorCoveredBySection193 actsInOfficialCapacity
    questionOfJurisdiction : Prop) : Prop :=
  actorCoveredBySection193 ∧ actsInOfficialCapacity ∧ ¬ questionOfJurisdiction

/-- Section 196. Summary annulment power applies to a covered decision or
order rendered contrary to sections 193 and 194, on application. -/
def maySummarilyAnnul (courtOfAppealJudge applicationMade
    coveredDispositionContraryToApplicableBar : Prop) : Prop :=
  courtOfAppealJudge ∧ applicationMade ∧ coveredDispositionContraryToApplicableBar

inductive ContributionEdition where
  | french | english

/-- Section 196.2. The editions give opposite signs for the previous year's
surplus or deficit. The signed forecast and fee adjustment is an input to
both calculations, and membership is determined as of March 31. -/
def annualContributionCents (edition : ContributionEdition)
    (budgetedExpenditure priorYearSurplus forecastAndFeeAdjustment : Int)
    (membersAtMarch31 : Nat) : Option Rat :=
  if membersAtMarch31 = 0 then none
  else
    let adjusted := match edition with
      | .french => budgetedExpenditure - priorYearSurplus
      | .english => budgetedExpenditure + priorYearSurplus
    some (mkRat (adjusted + forecastAndFeeAdjustment) membersAtMarch31)

def contributionConsultationConforms (finance immigration healthAndSocialServices
    treasuryBoardChairConsulted : Prop) : Prop :=
  finance ∧ immigration ∧ healthAndSocialServices ∧ treasuryBoardChairConsulted

/-- Section 196.4. The written request must meet the relevant January 1
deadline. Dates are YYYYMMDD. -/
def remittanceRequestConforms (sentDate januaryDeadline : Nat) (written : Prop) : Prop :=
  written ∧ sentDate ≤ januaryDeadline

/-- Section 196.6. The collection duty is based on roll entries from the
specified April 1. Establish the reference April 1 separately. -/
def collectionRequired (rollEntryDate specifiedAprilFirst : Nat) : Prop :=
  specifiedAprilFirst ≤ rollEntryDate

/-- Section 196.7. Contributions collected after the ordinary May deadline
are remitted by March 31 of the collection fiscal year. -/
def remittanceTimely (collectionDate remittanceDate mayDeadline fiscalYearMarchDeadline :
    Nat) : Prop :=
  collectionDate ≤ remittanceDate ∧
    remittanceDate ≤ (if mayDeadline < collectionDate then fiscalYearMarchDeadline else mayDeadline)

/-- Section 196.8. Prescribed charges apply to covered requests or acts. -/
def officeChargeRequired (coveredRequestOrAct chargePrescribedAfterConsultation : Prop) : Prop :=
  coveredRequestOrAct ∧ chargePrescribedAfterConsultation

inductive AdministrationSubject where
  | general
  | disciplineOrSpecifiedTribunalProvisions
  | accessAndPrivacyDivision

inductive ResponsibleMinister where
  | designated | justice | accessAndPrivacy
  deriving DecidableEq, Repr

/-- Section 197. The source also includes the Order in Council assigning
general administration to the Minister of Labour. -/
def responsibleMinister : AdministrationSubject → ResponsibleMinister
  | .general => .designated
  | .disciplineOrSpecifiedTribunalProvisions => .justice
  | .accessAndPrivacyDivision => .accessAndPrivacy

/-- Section 198. Subsidies are discretionary and follow the Government's
terms with regard to the order's membership. -/
def subsidyConditionsMet (governmentConditionsMet membershipCountConsidered
    supportsCodeObligations : Prop) : Prop :=
  governmentConditionsMet ∧ membershipCountConsidered ∧ supportsCodeObligations

/-- Section 198.1. Selected conditions for a Minister-authorized pilot. -/
def pilotAuthorizationConforms (withinStatutorySubject meetsStatutoryObjectives
    ministerOrOfficeInitiated coveredConsultationHeld authorizedByOrder : Prop) : Prop :=
  withinStatutorySubject ∧ meetsStatutoryObjectives ∧ authorizedByOrder ∧
    (ministerOrOfficeInitiated → coveredConsultationHeld)

def pilotTermConforms (initialMonths extensionMonths : Nat) : Prop :=
  initialMonths ≤ 24 ∧ extensionMonths ≤ 12

def pilotEvaluationTimely (monthsAfterPilotEnds : Nat) : Prop := monthsAfterPilotEnds ≤ 6

/-- Section 198.2. Selected reporting requirements for the scheduled
implementation review. Identify time origins independently. -/
def implementationReviewConforms (boardReportsProvided absentRegulationsExplained
    reportsAttachedToMinistersReport : Prop) (monthsToGovernment daysToTable : Nat) : Prop :=
  boardReportsProvided ∧ absentRegulationsExplained ∧ reportsAttachedToMinistersReport ∧
    monthsToGovernment ≤ 6 ∧ daysToTable ≤ 30

end QuebecLaw.ProfessionalCode.StatutoryProtectionsFundingAndFinalRules
