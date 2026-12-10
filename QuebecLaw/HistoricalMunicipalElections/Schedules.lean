namespace QuebecLaw.HistoricalMunicipalElections.Schedules

inductive ScheduleAMunicipality where
  | montreal
  | quebec
  | other
  deriving DecidableEq

/-- E-2.1, s. 33.7. The historical Schedule A route is limited to the named cities
    and a mayoral or councillor vacancy more than twelve months before the fixed election. -/
def scheduleANoticeRoute (verifiedHistoricalApplicability isMayorOrCouncillorVacancy
    moreThanTwelveMonthsBeforeFixedElection : Prop) (municipality : ScheduleAMunicipality) :
    Prop :=
  verifiedHistoricalApplicability ∧ isMayorOrCouncillorVacancy ∧
    moreThanTwelveMonthsBeforeFixedElection ∧ municipality ≠ .other

/-- E-2.1, Schedule A. The fields describe the form, with statutory
    necessity, date choice and list completeness independently verified. -/
structure VacancyNotice where
  electionDateStated : Prop
  electionConditionalOnStatutoryNecessity : Prop
  listsAllVacantOffices : Prop
  placeAndDateOfIssueStated : Prop
  signedByReturningOfficer : Prop

/-- Schedule A, as called for by s. 33.7. Elapsed days must be measured
    from the vacancy to publication under the applicable day-counting rules. -/
def scheduleANoticeMeetsModeledRequirements (verifiedRouteApplies : Prop)
    (notice : VacancyNotice) (elapsedDays : Nat) : Prop :=
  verifiedRouteApplies ∧ elapsedDays ≤ 8 ∧ notice.electionDateStated ∧
    notice.electionConditionalOnStatutoryNecessity ∧ notice.listsAllVacantOffices ∧
    notice.placeAndDateOfIssueStated ∧ notice.signedByReturningOfficer

/-- E-2.1 repeal schedule, under R-3, s. 17. The target must be from
    S.Q. 1978, c. 63 as in force on November 1, 1980. -/
def consolidationRepealsPredecessor
    (verifiedScheduleApplies targetInNovember1980Edition revisedChapterCommenced : Prop)
    (targetSection : Nat) : Prop :=
  verifiedScheduleApplies ∧ targetInNovember1980Edition ∧ revisedChapterCommenced ∧ targetSection ≠ 123

end QuebecLaw.HistoricalMunicipalElections.Schedules
