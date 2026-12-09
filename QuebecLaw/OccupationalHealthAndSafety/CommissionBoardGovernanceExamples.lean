import QuebecLaw.OccupationalHealthAndSafety.CommissionBoardGovernance

namespace QuebecLaw.OccupationalHealthAndSafety

example : section137CommissionName =
    "Commission des normes, de l’équité, de la santé et de la sécurité du travail" := rfl
example : section138CommissionIsLegalPerson = true := rfl
example : section139HeadOfficeComplies true false = false := rfl
example : section140BoardCompositionComplies 17 true true = true := rfl
example : section140ChairAppointmentComplies true false true = false := rfl
example : section141DesignationsComply 8 7 1 = true := rfl
example : section141_1CEOAppointmentComplies true true true = false := rfl
example : section142ViceChairAppointmentsComply true true true false = false := rfl
example : section142_1ExecutiveConditionsComply true false true = false := rfl
example : section143LeadershipTermComplies 6 = false := rfl
example : section143LeadershipTermRenewable = true := rfl
example : section144OtherMemberTermComplies 4 = false := rfl
example : section144OtherMemberReappointmentPermitted 2 true = true := rfl
example : section144OtherMemberReappointmentPermitted 3 true = false := rfl
example : section145ObserverArrangementComplies true true false = false := rfl
example : section146ExecutiveFullTimeRequired true = true := rfl
example : section147HoldsOfficeAfterTermExpiry true false = true := rfl
example : section148AppointmentRulesApplyToVacancy true true = false := rfl
example : section149GovernmentFixesBoardCompensation true false = true := rfl
example : section150MeetingPlacePermitted true = true := rfl
example : section151HasQuorum ⟨9, true, 4, 4⟩ = false := rfl
example : section151HasQuorum ⟨10, true, 4, 4⟩ = true := rfl
example : section151HasQuorum ⟨11, true, 3, 7⟩ = false := rfl
example : section151ChairCastingVoteAvailable true true = true := rfl
example : section152ExecutiveForfeitureApplies true true true true = false := rfl
example : section152ExecutiveForfeitureApplies true true true false = true := rfl
example : section152DisclosureRequired true true = true := rfl
example : section152ConflictFromSection136_3FunctionsAlone = false := rfl
example : section153AbstentionRequired true = true := rfl
example : section153_1ConcurrentMembershipProhibited true true true = true := rfl

end QuebecLaw.OccupationalHealthAndSafety
