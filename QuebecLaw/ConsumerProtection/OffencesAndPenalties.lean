/-! Partial P-40.1 model of proceedings and Office governance. -/
namespace QuebecLaw.ConsumerProtection.OffencesAndPenalties

def finalInjunctionJudgmentRequired (requestPending penalFinalJudgmentRendered : Prop) : Prop :=
  requestPending ∧ penalFinalJudgmentRendered

inductive PrescriptionClass where
  | plannedObsolescence227Point0Point4 | otherActOrRegulationOffence

def PrescriptionClass.yearLimit : PrescriptionClass → Nat
  | .plannedObsolescence227Point0Point4 => 5
  | .otherActOrRegulationOffence => 2

inductive LocalProsecutor where
  | municipality (inTerritory coveredByAgreement : Prop)
  | indigenousCommunity (governmentAgreement bandCouncil assignedAndPoliceAgreementTerritory : Prop)
  | creeCommunity (governmentAgreement bandCouncil specifiedPartOf102Point6 : Prop)
  | naskapiVillage (governmentAgreement territoryUnder99 : Prop)
  | creeNationGovernment (governmentAgreement territoryUnder102Point6 creeCommunityAgreement : Prop)
  | kativikRegionalGovernment (governmentAgreement territoryUnder369 : Prop)

def LocalProsecutor.territorialAuthority : LocalProsecutor → Prop
  | .municipality inside displaced => inside ∧ ¬ displaced
  | .indigenousCommunity agreement council territory
  | .creeCommunity agreement council territory => agreement ∧ council ∧ territory
  | .naskapiVillage agreement territory | .kativikRegionalGovernment agreement territory =>
    agreement ∧ territory
  | .creeNationGovernment agreement territory displaced => agreement ∧ territory ∧ ¬ displaced

def competentMunicipalCourtAvailable
    (qualifyingOffence offenceInMunicipalTerritory courtCompetent : Prop) : Prop :=
  qualifyingOffence ∧ offenceInMunicipalTerritory ∧ courtCompetent

def localCollectedFinesBelongToProsecutor (fineCollectedUnderSection290Point2 : Prop) : Prop :=
  fineCollectedUnderSection290Point2

def municipalCourtCostsBelongToMunicipality
    (institutedBeforeMunicipalCourt remittedUnder345Point2 remittedOrImposedUnder223 : Prop) : Prop :=
  institutedBeforeMunicipalCourt ∧ ¬ (remittedUnder345Point2 ∨ remittedOrImposedUnder223)

inductive OfficeMandate where
  | superviseStatutes | receiveComplaints | publicEducation | studiesAndRecommendations
  | supportConsumerProtectionBodies | informBusinessesOfConsumerNeeds
  | representConsumersBeforeGovernmentBodies | repealedH
  | cooperateAndCoordinateQuebecBodies | repealedJ

def OfficeMandate.assigned : OfficeMandate → Prop
  | .repealedH | .repealedJ => False
  | _ => True

def sittingLocationPermitted (inQuebec : Prop) : Prop := inQuebec

inductive OfficeRole where
  | president | vicePresident | otherMember

def OfficeRole.maximumTermYears : OfficeRole → Nat
  | .president | .vicePresident => 5
  | .otherMember => 3

/-- Section 288. Judge's order to disseminate judgment conclusions and corrective information after prohibited-practice or section 279 conviction. -/
def correctionOrderMayIssue
    (judgeActs prosecutorApplied qualifyingConviction appropriateTerms requiredPreNotice partiesBeforeJudge : Prop) : Prop :=
  judgeActs ∧ prosecutorApplied ∧ qualifyingConviction ∧ appropriateTerms ∧ (requiredPreNotice ∨ partiesBeforeJudge)

/-- Section 289. Written Office report on economic and commercial activities for sentencing. -/
def sentencingReportMayBeRequested
    (courtActs convictedUnder277Through280 writtenOfficeReportForSentence : Prop) : Prop :=
  courtActs ∧ convictedUnder277Through280 ∧ writtenOfficeReportForSentence

/-- Section 290. Attorney General can seek interlocutory cessation injunction after penal proceedings instituted. Final-injunction stage modeled separately. -/
def interlocutoryInjunctionApplicationAllowed
    (attorneyGeneralAppliesToSuperiorCourt repeatedActOrRegulationOffences dcppAlreadyInstitutedPenalProceedings : Prop) : Prop :=
  attorneyGeneralAppliesToSuperiorCourt ∧ repeatedActOrRegulationOffences ∧ dcppAlreadyInstitutedPenalProceedings

/-- Section 290.1. Two years from commission generally and five years for planned obsolescence under section 227.0.4. -/
def penalPrescriptionYears
    (offence : PrescriptionClass) : Nat :=
  offence.yearLimit

/-- Section 290.2. Specified offences, municipality and agreement-authorized Indigenous or regional prosecutors, municipal venue and allocation modeled separately. -/
def localPenalProceedingAuthorized
    (qualifyingOffence : Prop) (prosecutor : LocalProsecutor) : Prop :=
  qualifyingOffence ∧ prosecutor.territorialAuthority

/-- Section 291. Creates the named Office. -/
def establishedBodyName : String :=
  "Office de la protection du consommateur"

/-- Section 292. Enumerates operative duties. Nested paragraphs (h) and (j) repealed in both editions. -/
def officeHasMandate
    (mandate : OfficeMandate) : Prop :=
  mandate.assigned

/-- Section 293. Government fixes seat, notice published and sittings may take place anywhere in Québec. -/
def officeSeatPublicationCompliant
    (governmentDeterminedPlace seatNoticePublishedInGazette : Prop) : Prop :=
  governmentDeterminedPlace ∧ seatNoticePublishedInGazette

/-- Section 294. At most ten members, including president and vice-president, appointed by government with appropriate activities. -/
def officeCompositionCompliant
    (members : Nat) (includesPresidentAndVicePresident governmentAppointed appropriateMemberActivities : Prop) : Prop :=
  members ≤ 10 ∧ includesPresidentAndVicePresident ∧ governmentAppointed ∧ appropriateMemberActivities

/-- Section 295. Up to five years for president and vice-president and three for other members. -/
def appointmentTermCompliant
    (role : OfficeRole) (years : Nat) : Prop :=
  years ≤ role.maximumTermYears

/-- Section 296. Officeholder continues after expiry until replaced or reappointed. -/
def officeMemberHoldsOver
    (termExpired replaced reappointed : Prop) : Prop :=
  termExpired ∧ ¬ replaced ∧ ¬ reappointed

/-- Section 297. Government fills incomplete term of other member for remainder. -/
def remainderAppointmentRequired
    (memberOtherThanPresidentOrVicePresident didNotCompleteTerm : Prop) : Prop :=
  memberOtherThanPresidentOrVicePresident ∧ didNotCompleteTerm

/-- Section 298. Government fixes compensation, with R-10 applicable to president and vice-president. -/
def officeCompensationCompliant
    (governmentFixedFeesAllowancesOrSalaries presidentAndVicePresidentUnderR10 : Prop) : Prop :=
  governmentFixedFeesAllowancesOrSalaries ∧ presidentAndVicePresidentUnderR10

/-- Section 299. Public Service Act appointment rules and president's agency-head powers. -/
def staffAppointmentCompliant
    (staffAppointmentsUnderPublicServiceAct presidentExercisesAgencyHeadPowers : Prop) : Prop :=
  staffAppointmentsUnderPublicServiceAct ∧ presidentExercisesAgencyHeadPowers

/-- Section 300. Both executive officeholders serve full-time. -/
def executiveTimeCommitmentCompliant
    (presidentFullTime vicePresidentFullTime : Prop) : Prop :=
  presidentFullTime ∧ vicePresidentFullTime

/-- Section 301. President chairs meetings and administers Office. -/
def presidentDutiesSatisfied
    (presidesAtOfficeMeetings administersOffice : Prop) : Prop :=
  presidesAtOfficeMeetings ∧ administersOffice

/-- Section 302. Vice-president substitutes in absence or incapacity. -/
def vicePresidentSubstitutes
    (presidentAbsentOrUnableToAct : Prop) : Prop :=
  presidentAbsentOrUnableToAct

/-- Section 303. Annual Office report to Minister and tabling, with thirty-day deadline if Assembly out of session. -/
def annualReportAndTablingCompliant
    (officeSubmittedPriorFiscalYearReportToMinister ministerTabledReport assemblyNotInSession tabledWithinThirtyDaysOfNextOpeningOrResumption : Prop) : Prop :=
  officeSubmittedPriorFiscalYearReportToMinister ∧ ministerTabledReport ∧ (assemblyNotInSession → tabledWithinThirtyDaysOfNextOpeningOrResumption)

end QuebecLaw.ConsumerProtection.OffencesAndPenalties
