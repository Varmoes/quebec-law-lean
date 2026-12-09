import QuebecLaw.Police.PoliceSchoolAndSureteGovernance

namespace QuebecLaw.Police

example : section43ContributionRequired .kativikRegionalGovernment = false := rfl
example : section43GovernmentPayrollIncludes (.specializedPoliceForceMember true) = false := rfl
example : section43GovernmentContributionTermsComply true 101 = false := by decide
example : section46TablingTimely (.fromResumption 30) = true := by decide
example : section49MunicipalOfficerDeemedMinisterAgent .thirdPersonCivilLiability
    true true false = false := rfl
example : section50SureteHasJurisdiction (.municipalByLawOffence true false) = false := rfl
example : section51AgreedServiceArrangementPermitted .french true false true true = false := rfl
example : section51AgreedServiceArrangementPermitted .english true false true true = true := rfl
example : section52MinisterMayExtendInformationAccess true true false = false := rfl
example : section55OfficerClass .sergeant = .juniorOfficer := rfl
example : section56DirectorAppointmentComplies ⟨true, true, true, true, true, 15, 120, 80⟩ =
    true := by decide
example : section56DirectorAppointmentComplies ⟨true, true, true, true, true, 15, 120, 79⟩ =
    false := by decide
example : section56_2MinisterMustPublishNewCall true 1 = true := by decide
example : section56_4PaidProvisionalReliefPermitted false true = true := rfl
example : section56_5AssemblyDismissalRequirementsMet ⟨true, true, true, false, true, 120, 80⟩ =
    false := by decide
example : section56_5_1UnpaidSuspensionRequirementsMet true true true false = false := rfl
example : section56_5_2PublicInquiryPowerOrImmunityApplies true true true = false := rfl
example : section56_8DeputyMayActDuringVacancy true true false = false := rfl
example : section56_9DirectorGeneralAppoints .deputyDirector = false := rfl

end QuebecLaw.Police
