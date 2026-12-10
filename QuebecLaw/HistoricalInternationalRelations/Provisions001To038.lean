/-! Partial models for M-25.1 archive positions 1–38. -/

namespace QuebecLaw.HistoricalInternationalRelations.Provisions001To038

/-- Verify the historical edition separately from the repeal date and any saving. -/
def historicalApplicability (verifiedVersion : Prop) (eventDate : Nat)
    (verifiedSaving : Prop) : Prop :=
  verifiedVersion ∧ (eventDate < 19881221 ∨ verifiedSaving)


/-- Section 1. Minister directs the department under an appointment made under E-18. -/
def ministryUnderMinister (applies : Prop) (internationalRelationsMinister appointedUnderExecutivePowerAct : Prop) : Prop :=
  applies ∧ (internationalRelationsMinister ∧ appointedUnderExecutivePowerAct)

/-- Section 2. Government appoints the deputy under the Public Service Act. -/
def deputyAppointmentCompliant (applies : Prop) (appointedByGovernment compliesWithPublicServiceAct : Prop) : Prop :=
  applies ∧ (appointedByGovernment ∧ compliesWithPublicServiceAct)

/-- Section 3. Deputy administers under ministerial direction. -/
def deputyAdministrationDuty (applies : Prop) (deputyMinister administersUnderMinisterDirection : Prop) : Prop :=
  applies ∧ (deputyMinister ∧ administersUnderMinisterDirection)

/-- Section 4. Deputy has the Minister's authority in discharging duties. -/
def deputyHasMinisterialAuthority (applies : Prop) (deputyMinister dischargingDuties : Prop) : Prop :=
  applies ∧ (deputyMinister ∧ dischargingDuties)

/-- Section 5. Ministry staffing, appointment and remuneration. -/
def ministryStaffingCompliant (applies : Prop) (necessaryPublicServants appointedAndPaidUnderPublicServiceAct : Prop) : Prop :=
  applies ∧ (necessaryPublicServants ∧ appointedAndPaidUnderPublicServiceAct)

/-- Section 6. Minister sets duties left unspecified by law or Government. -/
def ministerDeterminesStaffDuties (applies : Prop) (ministryPublicServant dutiesFixedByLawOrGovernment : Prop) : Prop :=
  applies ∧ (ministryPublicServant ∧ ¬ dutiesFixedByLawOrGovernment)

/-- Section 7. Necessary signature route for attribution or binding effect. -/
def instrumentHasQualifyingSignature (applies : Prop) (signedByMinister signedByDeputy signedByPublicServant governedByPublishedRegulation withinAuthorizedScope : Prop) : Prop :=
  applies ∧ (signedByMinister ∨ signedByDeputy ∨ (signedByPublicServant ∧ governedByPublishedRegulation ∧ withinAuthorizedScope))

/-- Section 8. Facsimile authorization and countersignature. -/
def facsimileRouteAvailable (applies : Prop) (governmentPermission designatedDocument countersignedByMinisterialDesignee : Prop) : Prop :=
  applies ∧ (governmentPermission ∧ designatedDocument ∧ countersignedByMinisterialDesignee)

/-- Section 8.1. Authenticity of qualifying copies or departmental records. -/
def departmentalDocumentAuthentic (applies : Prop) (fromDepartmentOrRecords signedOrCertifiedBySection7Person : Prop) : Prop :=
  applies ∧ (fromDepartmentOrRecords ∧ signedOrCertifiedBySection7Person)

/-- Section 9. Detailed report within 15 days of each session opening. -/
def sessionReportTimely (applies : Prop) (detailedPriorFiscalYearActivityReport tabledInNationalAssembly : Prop) (daysFromSessionOpening : Nat) : Prop :=
  applies ∧ (detailedPriorFiscalYearActivityReport ∧ tabledInNationalAssembly ∧ daysFromSessionOpening ≤ 15)

/-- Section 10. Development, proposal and implementation of international relations policy. -/
def ministerialPolicyDutiesMet (applies : Prop) (developed proposedToGovernment implemented : Prop) : Prop :=
  applies ∧ (developed ∧ proposedToGovernment ∧ implemented)

/-- Section 11. Development promotion through agreed international relations work. -/
def developmentPromotionWithinMandate (applies : Prop) (agreedWithInterestedDepartmentsAndAgencies promotesQuebecDevelopment throughInternationalRelations : Prop) : Prop :=
  applies ∧ (agreedWithInterestedDepartmentsAndAgencies ∧ promotesQuebecDevelopment ∧ throughInternationalRelations)

/-- Section 12. Responsibility for official communications. -/
def ministerResponsibleForOfficialCommunication (applies : Prop) (quebecGovernment foreignGovernmentOrInternationalOrganization officialCommunication : Prop) : Prop :=
  applies ∧ (quebecGovernment ∧ foreignGovernmentOrInternationalOrganization ∧ officialCommunication)

/-- Section 13. Duty to ensure respect for constitutional jurisdiction. -/
def protectQuebecJurisdictionRequired (applies : Prop) (conductingInternationalAffairs : Prop) : Prop :=
  applies ∧ (conductingInternationalAffairs)

/-- Section 14. Interdepartmental cooperation on overseas implementation. -/
def ministerialCooperationRequired (applies : Prop) (anotherQuebecDepartment responsibleForPolicy overseasImplementation : Prop) : Prop :=
  applies ∧ (anotherQuebecDepartment ∧ responsibleForPolicy ∧ overseasImplementation)

/-- Section 15. Recommendation of ratification in fields of Québec jurisdiction. -/
def ratificationRecommendationRequired (applies : Prop) (treatyOrAgreement withinQuebecJurisdiction : Prop) : Prop :=
  applies ∧ (treatyOrAgreement ∧ withinQuebecJurisdiction)

/-- Section 16. Chapter definition of international agreement. -/
def isInternationalAgreement (applies : Prop) (quebecGovernmentOrDepartmentOrAgency qualifyingForeignCounterparty : Prop) : Prop :=
  applies ∧ (quebecGovernmentOrDepartmentOrAgency ∧ qualifyingForeignCounterparty)

/-- Section 17. Validity gates of government approval and qualified signature. -/
def internationalAgreementMeetsSection17 (applies : Prop) (governmentApproved ministerSigned designeeSigned writtenAuthorizationInMinisterName : Prop) : Prop :=
  applies ∧ (governmentApproved ∧ (ministerSigned ∨ (designeeSigned ∧ writtenAuthorizationInMinisterName)))

/-- Section 18. Retains additional statutory signature requirement absent contrary order. -/
def additionalSignatoryRequired (applies : Prop) (anotherPersonStatutorilyAuthorized governmentOrdersOtherwise : Prop) : Prop :=
  applies ∧ (anotherPersonStatutorilyAuthorized ∧ ¬ governmentOrdersOtherwise)

/-- Section 19. Minister's sole signature substitutes for empowered person's signature when authorized. -/
def ministerMaySignAsSoleSignatory (applies : Prop) (governmentAuthorization otherPersonEmpoweredByLaw : Prop) : Prop :=
  applies ∧ (governmentAuthorization ∧ otherPersonEmpoweredByLaw)

/-- Section 20. Direct-agreement prohibition. -/
def directAgreementProhibited (applies : Prop) (listedLocalOrEducationEntityOrControlledAgency qualifyingForeignCounterparty negotiatesOrConcludes expressStatutoryException : Prop) : Prop :=
  applies ∧ (listedLocalOrEducationEntityOrControlledAgency ∧ qualifyingForeignCounterparty ∧ negotiatesOrConcludes ∧ ¬ expressStatutoryException)

/-- Section 21. Prior government approval gate. -/
def approvalRequiredBeforeForeignAgreement (applies : Prop) (publicAgencyOrControlledEntity foreignGovernmentOrDepartmentOrAgency : Prop) : Prop :=
  applies ∧ (publicAgencyOrControlledEntity ∧ foreignGovernmentOrDepartmentOrAgency)

/-- Section 22. Government exclusions and statutory parliamentary exclusion. -/
def agreementExcluded (applies : Prop) (designatedExclusionCoversAgreement nationalAssemblyParliamentaryRelations : Prop) : Prop :=
  applies ∧ (designatedExclusionCoversAgreement ∨ nationalAssemblyParliamentaryRelations)

/-- Section 23. Minister manages Québec representation abroad. -/
def ministerManagesRepresentation (applies : Prop) (quebecRepresentationAbroad : Prop) : Prop :=
  applies ∧ (quebecRepresentationAbroad)

/-- Section 24. Delegate-general appointment and scope. -/
def delegateGeneralAppointmentAuthorized (applies : Prop) (governmentAppoints greatSealCommission designatedCountry representsWithinQuebecJurisdiction : Prop) : Prop :=
  applies ∧ (governmentAppoints ∧ greatSealCommission ∧ designatedCountry ∧ representsWithinQuebecJurisdiction)

/-- Section 25. Delegate appointment with government approval and minister-designated scope. -/
def delegateAppointmentAuthorized (applies : Prop) (ministerAppoints governmentApproves designatedCountry ministerDeterminesSector : Prop) : Prop :=
  applies ∧ (ministerAppoints ∧ governmentApproves ∧ designatedCountry ∧ ministerDeterminesSector)

/-- Section 27. Canadian mission cooperation in shared jurisdiction where Québec has no delegate. -/
def representativeMayActWithinCanadianMission (applies : Prop) (lawfulCanadaAgreement sharedConstitutionalJurisdiction canadianDiplomaticOrConsularMission countryWithoutQuebecDelegate : Prop) : Prop :=
  applies ∧ (lawfulCanadaAgreement ∧ sharedConstitutionalJurisdiction ∧ canadianDiplomaticOrConsularMission ∧ countryWithoutQuebecDelegate)

/-- Section 28. Provision of necessary premises, personnel and services. -/
def ministerProvidesAssignmentResources (applies : Prop) (personAssignedAbroad necessaryForDuties : Prop) : Prop :=
  applies ∧ (personAssignedAbroad ∧ necessaryForDuties)

/-- Section 29. Deputy authority and supervision of delegation personnel. -/
def delegationManagementRequirementsMet (applies : Prop) (delegateOrDelegateGeneral underDeputyAuthority supervisesOwnDelegationPersonnel : Prop) : Prop :=
  applies ∧ (delegateOrDelegateGeneral ∧ underDeputyAuthority ∧ supervisesOwnDelegationPersonnel)

/-- Section 30. Exclusive ministerial assignment with consent of another responsible minister when applicable. -/
def assignmentAbroadAuthorized (applies : Prop) (assignedByMinister responsibleToAnotherMinister thatMinisterConsents : Prop) : Prop :=
  applies ∧ (assignedByMinister ∧ (responsibleToAnotherMinister → thatMinisterConsents))

/-- Section 33. Treasury Board sets assignment employment conditions after consultation. -/
def assignmentEmploymentConditionsDetermined (applies : Prop) (treasuryBoard determinedSpecificConditions consultedMinister : Prop) : Prop :=
  applies ∧ (treasuryBoard ∧ determinedSpecificConditions ∧ consultedMinister)

/-- Section 34. Government delegation authorization and express mandate to take a Government position. -/
def officialDelegationCompliant (applies : Prop) (officialConferenceDelegation constitutedAndCommissionedByGovernment : Prop) : Prop :=
  applies ∧ (officialConferenceDelegation ∧ constitutedAndCommissionedByGovernment)

/-- Section 34. Government delegation authorization and express mandate to take a Government position. -/
def mayTakePositionForGovernment (applies : Prop) (coveredConferenceMeetingOrMission expressMandateUnderMinister : Prop) : Prop :=
  applies ∧ (coveredConferenceMeetingOrMission ∧ expressMandateUnderMinister)

/-- Section 35. Cooperation program responsibilities under covered agreements. -/
def cooperationProgramDuty (applies : Prop) (qualifyingForeignCooperationOrLawfulCanadaAgreement : Prop) : Prop :=
  applies ∧ (qualifyingForeignCooperationOrLawfulCanadaAgreement)

/-- Section 36. Francophone institutions and international development participation duties. -/
def francophoneCooperationRequirementsMet (applies : Prop) (foreignCooperationProgram supportsQualifyingFrancophoneInstitutions ensuresQuebecDevelopmentParticipation : Prop) : Prop :=
  applies ∧ (foreignCooperationProgram ∧ supportsQualifyingFrancophoneInstitutions ∧ ensuresQuebecDevelopmentParticipation)

end QuebecLaw.HistoricalInternationalRelations.Provisions001To038
