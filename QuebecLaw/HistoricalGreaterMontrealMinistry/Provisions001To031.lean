namespace QuebecLaw.HistoricalGreaterMontrealMinistry.Provisions001To031

/-- The archive records repeal on 27 October 1999. -/
def historicalScope (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) : Prop :=
  verifiedApplicableVersion ∧ dateYYYYMMDD < 19991027

/-- M-19.1.1, s. 1. -/
def greaterMontrealMinisterAppointment (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (appointedUnderExecutivePowerAct bearsOfficeOfMinisterOfStateForGreaterMontreal directsDepartment : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (appointedUnderExecutivePowerAct ∧ bearsOfficeOfMinisterOfStateForGreaterMontreal ∧ directsDepartment)

/-- M-19.1.1, s. 2. -/
def greaterMontrealDevelopmentMission (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (promotesAndSupportsEconomicCulturalSocialDevelopment advancesDynamismAndInfluence consultsConcernedMinisters : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (promotesAndSupportsEconomicCulturalSocialDevelopment ∧ advancesDynamismAndInfluence ∧ consultsConcernedMinisters)

/-- M-19.1.1, s. 3. -/
def greaterMontrealDecisionMechanismDuty (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (ministerCollaboratesWithLocalAndRegionalAuthorities developsMetropolitanDecisionSimplificationMechanisms : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (ministerCollaboratesWithLocalAndRegionalAuthorities ∧ developsMetropolitanDecisionSimplificationMechanisms)

/-- M-19.1.1, s. 4. -/
def greaterMontrealMinisterOpinionRequired (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (measureSignificantlyAffectsGreaterMontreal submittedToConseilDuTresorOrGovernmentForDecision ministerOpinionPreviouslySought : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (measureSignificantlyAffectsGreaterMontreal ∧ submittedToConseilDuTresorOrGovernmentForDecision → ministerOpinionPreviouslySought)

/-- M-19.1.1, s. 5. -/
def greaterMontrealDevelopmentPolicyDuty (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (guidelinesAndPoliciesPrepared proposedToGovernment ministerSupervisesImplementation : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (guidelinesAndPoliciesPrepared ∧ proposedToGovernment ∧ ministerSupervisesImplementation)

/-- M-19.1.1, s. 6. -/
def greaterMontrealMinisterTerritorialScope (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (areaWithinThenApplicableStatutorySchedule : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (areaWithinThenApplicableStatutorySchedule)

/-- M-19.1.1, s. 7. -/
def greaterMontrealExternalAgreementGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (servesGreaterMontrealInterest statutoryExternalCounterparty consistentWithLaw : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (servesGreaterMontrealInterest ∧ statutoryExternalCounterparty ∧ consistentWithLaw)

/-- M-19.1.1, s. 8. -/
def greaterMontrealGeneralAgreementGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (personAssociationPartnershipOrBody matterWithinMinisterAuthority : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (personAssociationPartnershipOrBody ∧ matterWithinMinisterAuthority)

/-- M-19.1.1, s. 9. -/
def greaterMontrealMunicipalAgreementGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (ministerIsParty montrealUrbanCommunityOrMunicipalityInScheduleIsParty : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (ministerIsParty ∧ montrealUrbanCommunityOrMunicipalityInScheduleIsParty)

/-- M-19.1.1, s. 10. -/
def greaterMontrealAnnualReportDuty (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (assemblySitting tabledWithinSixMonthsOfFiscalYearEnd tabledWithinThirtyDaysOfResumption : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ ((assemblySitting → tabledWithinSixMonthsOfFiscalYearEnd) ∧ (¬ assemblySitting → tabledWithinThirtyDaysOfResumption))

/-- M-19.1.1, s. 11. -/
def greaterMontrealDeputyAppointmentDuty (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (governmentAppointedDeputy compliedWithPublicServiceAct : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (governmentAppointedDeputy ∧ compliedWithPublicServiceAct)

/-- M-19.1.1, s. 12. -/
def greaterMontrealDeputyAdministration (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (administersDepartmentUnderMinisterDirection performsAssignedFunctions : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (administersDepartmentUnderMinisterDirection ∧ performsAssignedFunctions)

/-- M-19.1.1, s. 13. -/
def greaterMontrealDeputyMinisterialAuthority (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (deputyExercisesOfficialFunctions deputyHasMinisterAuthority : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (deputyExercisesOfficialFunctions → deputyHasMinisterAuthority)

/-- M-19.1.1, s. 14. -/
def greaterMontrealDelegationAndSubdelegationGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (writtenDelegation specifiedScope publicServantOrOfficeHolder subdelegationIsAuthorized namedSubdelegatePositionInInstrument : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (writtenDelegation ∧ specifiedScope ∧ publicServantOrOfficeHolder ∧ (subdelegationIsAuthorized → namedSubdelegatePositionInInstrument))

/-- M-19.1.1, s. 15. -/
def greaterMontrealPersonnelPublicServiceDuty (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (coveredPersonnelAppointment remunerationAndAppointmentComplyWithPublicServiceAct : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (coveredPersonnelAppointment → remunerationAndAppointmentComplyWithPublicServiceAct)

/-- M-19.1.1, s. 16. -/
def greaterMontrealBindingSignatureDuty (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (documentBindsOrAttributedToMinister authorizedSignatureWithinGovernmentDeterminedLimits : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (documentBindsOrAttributedToMinister → authorizedSignatureWithinGovernmentDeterminedLimits)

/-- M-19.1.1, s. 17. -/
def greaterMontrealFacsimileSignatureGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (permittedByGovernment onPermittedDocument countersignedByPersonAuthorizedByMinister : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (permittedByGovernment ∧ onPermittedDocument ∧ countersignedByPersonAuthorizedByMinister)

/-- M-19.1.1, s. 18. -/
def greaterMontrealDocumentAuthenticityGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (departmentOriginOrRecord signedOrCertifiedTrueBySection16Person : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (departmentOriginOrRecord ∧ signedOrCertifiedTrueBySection16Person)

/-- M-19.1.1, s. 29. -/
def greaterMontrealLegacyPersonnelTransfer (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (coveredGovernmentEmployee performsMinisterialFunctionsWithinSecretariat transferredWithoutFurtherFormality : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (coveredGovernmentEmployee ∧ performsMinisterialFunctionsWithinSecretariat → transferredWithoutFurtherFormality)

/-- M-19.1.1, s. 30. -/
def greaterMontrealPriorAppropriationTransfer (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat)
    (coveredAppropriationFor1996To1997 concerningMatterWithinMinisterResponsibility transfersToDepartmentToExtentGovernmentDetermines : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (coveredAppropriationFor1996To1997 ∧ concerningMatterWithinMinisterResponsibility → transfersToDepartmentToExtentGovernmentDetermines)

end QuebecLaw.HistoricalGreaterMontrealMinistry.Provisions001To031
