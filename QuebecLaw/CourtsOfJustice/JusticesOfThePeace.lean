namespace QuebecLaw.CourtsOfJustice.JusticesOfThePeace

/-- Section 158. Appointment and territory by assigned court. -/
def administrativeAppointmentTerritory
    (ministerAppointedByOrder superiorAndQuebecCourtsAssigned throughoutQuebec : Prop)
    (municipalCourtAssigned orderSpecifiesJurisdiction : Prop) : Prop :=
  ministerAppointedByOrder ∧ ((superiorAndQuebecCourtsAssigned ∧ throughoutQuebec) ∨ (municipalCourtAssigned ∧ orderSpecifiesJurisdiction))

/-- Section 159. Tenure during pleasure. -/
def administrativeTenure
    (holdsDuringPleasure : Prop) : Prop :=
  holdsDuringPleasure

/-- Section 160. Class-dependent Schedule IV powers. -/
def administrativePowers
    (scheduleIVConfersPowerForAppointedClass : Prop) : Prop :=
  scheduleIVConfersPowerForAppointedClass

/-- Section 161. Appointment, tenure and specified residence. -/
def presidingAppointment
    (governmentCommissionUnderGreatSeal duringGoodBehaviour specifiesResidence : Prop) : Prop :=
  governmentCommissionUnderGreatSeal ∧ duringGoodBehaviour ∧ specifiesResidence

/-- Section 162. Professional category and ten years’ qualifying experience. -/
def presidingExperience
    (qualifyingYears : Nat)
    (advocateOrNotary : Prop) : Prop :=
  advocateOrNotary ∧ 10 ≤ qualifyingYears

/-- Section 162.1. Candidate’s undertaking to complete specified professional development. -/
def presidingCandidateUndertaking
    (undertakesCouncilProgramIfAppointed : Prop) : Prop :=
  undertakesCouncilProgramIfAppointed

/-- Section 162.2. Domicile and residence in Québec. -/
def presidingDomicileAndResidence
    (domiciledInQuebec residesInQuebec : Prop) : Prop :=
  domiciledInQuebec ∧ residesInQuebec

/-- Section 163. Selection procedure preceding appointment. -/
def presidingSelection
    (selectedBeforeAppointmentUnderGovernmentRegulation : Prop) : Prop :=
  selectedBeforeAppointmentUnderGovernmentRegulation

/-- Section 164. Exception to unpaid committee service. -/
def selectionCommitteeRemuneration
    (governmentExceptionAndConditionsMet : Prop) : Prop :=
  governmentExceptionAndConditionsMet

/-- Section 165. Cessation on reaching 70. -/
def presidingAgeCessation
    (ageYears : Nat) : Prop :=
  70 ≤ ageYears

/-- Section 165.1. Eligibility for discretionary authorization of retired justice. -/
def retiredAuthorizationGate
    (retiredPresidingJustice chiefJudgeRequested governmentConsidersInterestsOfJusticeServed : Prop)
    (completedCouncilProgram : Prop) : Prop :=
  retiredPresidingJustice ∧ chiefJudgeRequested ∧ governmentConsidersInterestsOfJusticeServed ∧ completedCouncilProgram

/-- Section 166. Grounds for cessation before age 70. -/
def earlyCessationGround
    (ageYears : Nat)
    (retires resigns dismissedUnder167 : Prop)
    (relievedUnder168 : Prop) : Prop :=
  ageYears < 70 ∧ (retires ∨ resigns ∨ dismissedUnder167 ∨ relievedUnder168)

/-- Section 167. Court of Appeal report after minister-requested inquiry. -/
def dismissalGate
    (courtOfAppealReport inquiryRequestedByJusticeMinister : Prop) : Prop :=
  courtOfAppealReport ∧ inquiryRequestedByJusticeMinister

/-- Section 168. Permanent incapacity and resulting relief of duties. -/
def permanentIncapacityRelief
    (permanentIncapacityEstablishedByCouncilAfterMinisterRequestedInquiry governmentConsidersDutiesCannotBeEffectivelyPerformed : Prop) : Prop :=
  permanentIncapacityEstablishedByCouncilAfterMinisterRequestedInquiry ∧ governmentConsidersDutiesCannotBeEffectivelyPerformed

/-- Section 169. Court of Québec assignment and authority. -/
def chiefJudgeAuthority
    (servesWithinCourtOfQuebec underChiefJudgeAuthority : Prop) : Prop :=
  servesWithinCourtOfQuebec ∧ underChiefJudgeAuthority

/-- Section 169.1. Designation, government approval and three-year maximum. -/
def responsibleJusticeDesignation
    (termYears : Nat)
    (chiefJudgeDesignatesPresidingJustice governmentApproves : Prop) : Prop :=
  chiefJudgeDesignatesPresidingJustice ∧ governmentApproves ∧ termYears ≤ 3

/-- Section 169.2. Continued service until replacement or redesignation. -/
def responsibleJusticeHoldover
    (termExpired replacedOrRedesignated : Prop) : Prop :=
  termExpired ∧ ¬ replacedOrRedesignated

/-- Section 170. Delegation to a designated Court of Québec judge. -/
def chiefJudgeSubstitution
    (courtOfQuebecJudge designatedByChiefJudge withinSpecifiedScope : Prop) : Prop :=
  courtOfQuebecJudge ∧ designatedByChiefJudge ∧ withinSpecifiedScope

/-- Section 171. Listed incompatibilities with exclusive judicial office. -/
def incompatibleOffice
    (isDirectorOrManagerOfEntity directlyOrIndirectlyConductsCommercialActivities : Prop) : Prop :=
  isDirectorOrManagerOfEntity ∨ directlyOrIndirectlyConductsCommercialActivities

/-- Section 172. Québec-wide territory regardless of assignment. -/
def presidingTerritorialJurisdiction
    (locationInQuebec : Prop) : Prop :=
  locationInQuebec

/-- Section 173. Powers limited to Schedule V. -/
def presidingPowers
    (scheduleVConfersPower : Prop) : Prop :=
  scheduleVConfersPower

/-- Section 174 is marked not in force in both archived editions.
Its prospective rule requires independent commencement verification. -/
def telephoneAppearanceCoverage (commencementVerified weekend holiday weekday
    outsideBusinessHours : Prop) : Prop :=
  commencementVerified ∧ (weekend ∨ holiday ∨ (weekday ∧ outsideBusinessHours))

/-- Section 175. Salary, working conditions and additional remuneration by order. -/
def conditionsOrder
    (governmentOrderFixesSalaryEmploymentConditionsAndExtraPay : Prop) : Prop :=
  governmentOrderFixesSalaryEmploymentConditionsAndExtraPay

/-- Section 176. Part VI.4 prerequisites to order. -/
def conditionsOrderPrerequisite
    (partSixPointFourRequirementsObserved : Prop) : Prop :=
  partSixPointFourRequirementsObserved

/-- Section 177. Publication date or special date in order. -/
def conditionsOrderCommencement
    (effectiveDate gazettePublicationDate : Nat)
    (specifiedDate : Option Nat) : Prop :=
  effectiveDate = specifiedDate.getD gazettePublicationDate

/-- Section 178.1. Replacement’s additional pay entitlement while serving. -/
def substituteExtraPay
    (designatedForAbsentOrUnableResponsibleJustice presentlyServesAsReplacement : Prop) : Prop :=
  designatedForAbsentOrUnableResponsibleJustice ∧ presentlyServesAsReplacement

/-- Section 178.2. Exact daily rate relation in common monetary units. -/
def retiredDailyPay
    (workingDaysInYear dailyPayUnits annualPayUnits : Nat) : Prop :=
  0 < workingDaysInYear ∧ dailyPayUnits * workingDaysInYear = annualPayUnits

/-- Section 179. Funding for sections 175, 178.1 and 178.2. -/
def conditionsFunding
    (paidFromConsolidatedRevenueFund : Prop) : Prop :=
  paidFromConsolidatedRevenueFund

/-- Section 180. Pre-office oath and authorized judge. -/
def oathBeforeOffice
    (scheduleIIOath beforeCourtOfQuebecJudge takenBeforeEnteringOffice : Prop) : Prop :=
  scheduleIIOath ∧ beforeCourtOfQuebecJudge ∧ takenBeforeEnteringOffice

end QuebecLaw.CourtsOfJustice.JusticesOfThePeace
