import QuebecLaw.AdministrativeLabourTribunal.AdministrationAndPersonnel

namespace QuebecLaw.AdministrativeLabourTribunal

example : tribunalAdministrativeTermMeetsSection79 true 5 = true := by decide
example : tribunalAdministrativeOfficeMayEndPrematurely .other = false := rfl
example : governmentMayRemoveTribunalPresidentOrVicePresident
    (.councilRecommendation true false true) = false := rfl
example : presidentResponsibleForEnumeratedTribunalFunction .coordinateAndAssignMembersWork =
    true := rfl
example : presidentsTribunalAssignmentMeetsSection83 (.changedOrTemporary true) true false true =
    false := rfl
example : presidentMayAppointOutsidePartTimeOrTemporaryAssessorAndSetFees true false = false :=
  rfl
example : presidentAppointsTribunalConciliatorsToAssistAgreement = true := rfl
example : labourRelationsOfficerMayExerciseSection86Function .investigateSection12Contravention
    true false false = false := rfl
example : presidentAppointsChapterV_1InvestigatorsOrAgreementAssistants = true := rfl
example : tribunalPersonnelMayHoldOfficesConcurrently .conciliator .labourRelationsOfficer =
    true := rfl
example : publicServiceInvestigatorMakesRecommendationsInReport true false = false := rfl
example : tribunalPersonnelEthicsCodeRequirementsMet .assessor true true false = false := rfl
example : presidentMayDelegateTribunalPowersAndDuties .other = false := rfl
example : tribunalVicePresidentAdministrativeRoleComplies true false = false := rfl
example : tribunalMayMakeAgreementWith .otherGovernmentInternationalOrganizationOrTheirBody
    false = false := rfl
example : tribunalPersonnelAppointmentMeetsPublicServiceAct true = true := rfl
example : tribunalSecretaryHasCustodyOfRecords = true := rfl
example : tribunalDocumentAuthentic true true .designatedByPresident = true := rfl
example : unclaimedTribunalMaterialsMayBeDestroyed true true true = false := rfl
example : administrativeLabourTribunalFundEstablishedForTribunalActivities = true := rfl

end QuebecLaw.AdministrativeLabourTribunal
