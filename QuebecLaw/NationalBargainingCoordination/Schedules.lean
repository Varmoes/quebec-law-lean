namespace QuebecLaw.NationalBargainingCoordination.Schedules

inductive SelectedGovernmentBody where
  | revenuQuebec | financialMarketsAuthority | publicProcurementAuthority
  | nationalLibraryAndArchives | independentInvestigationsBureau
  deriving DecidableEq, Repr

/-- Schedule I, section 4. The type names only the selected listed bodies. -/
def selectedGovernmentBodyListed
    (verifiedScheduleApplies : Prop) (_body : SelectedGovernmentBody) : Prop :=
  verifiedScheduleApplies

inductive SelectedCastingVoteMatter where
  | recognitionOfLocalParties
  | postingOfUnionNotices
  | hiringOrMovement
  | vacationOfSupportOrNonTeachingProfessionalStaff
  | grievanceOrArbitration

/-- Schedule II, section 47. The additional condition supplies the applicable
    carve-out or subject limitation for the selected matter. -/
def selectedCastingVoteMatter
    (verifiedScheduleApplies qualifyingCommitteeDeliberation
      membersOtherThanMinisterAppointees : Prop)
    (matter : SelectedCastingVoteMatter) (subjectLimitationMet : Prop) : Prop :=
  verifiedScheduleApplies ∧ qualifyingCommitteeDeliberation ∧
    membersOtherThanMinisterAppointees ∧
    match matter with
    | .recognitionOfLocalParties | .postingOfUnionNotices => True
    | .hiringOrMovement | .vacationOfSupportOrNonTeachingProfessionalStaff
    | .grievanceOrArbitration => subjectLimitationMet

end QuebecLaw.NationalBargainingCoordination.Schedules
