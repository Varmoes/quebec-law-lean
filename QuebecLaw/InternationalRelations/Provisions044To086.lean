namespace QuebecLaw.InternationalRelations.Provisions044To086

/-- M-25.1.1, s. 30. -/
def foreignRepresentationSupportDutySatisfied
    (verifiedEditionApplicability : Prop) (coveredRepresentativeOrForeignPosting necessaryPremisesPersonnelAndServicesFurnished : Prop) : Prop :=
  verifiedEditionApplicability ∧ (coveredRepresentativeOrForeignPosting → necessaryPremisesPersonnelAndServicesFurnished)

/-- M-25.1.1, s. 30(3). Offering property or a real right as security requires Government
authorization on the recommendation of the Minister of Finance. -/
def foreignRepresentationPropertySecurityAvailable
    (verifiedEditionApplicability requiredForRepresentation coveredPropertyOrRealRight
      governmentAuthorized financeMinisterRecommended : Prop) : Prop :=
  verifiedEditionApplicability ∧ requiredForRepresentation ∧ coveredPropertyOrRealRight ∧
    governmentAuthorized ∧ financeMinisterRecommended

/-- M-25.1.1, s. 31. -/
def foreignDelegationHeadAuthorityCompliant
    (verifiedEditionApplicability : Prop) (underDeputyMinisterAuthority directsAssignedDelegationStaff : Prop) : Prop :=
  verifiedEditionApplicability ∧ (underDeputyMinisterAuthority ∧ directsAssignedDelegationStaff)

/-- M-25.1.1, s. 32. -/
def foreignAssignmentOrRecruitmentAuthorized
    (verifiedEditionApplicability : Prop) (recruitingOnForeignSoil : Bool) (ministerOrDeputyMinister designatedByMinisterOrDeputy consultationRequired concernedMinisterConsulted : Prop) : Prop :=
  verifiedEditionApplicability ∧ ((ministerOrDeputyMinister ∨ (recruitingOnForeignSoil = true ∧
    designatedByMinisterOrDeputy)) ∧ (consultationRequired → concernedMinisterConsulted))

/-- M-25.1.1, s. 33. -/
def foreignPostingEmploymentTermsDeterminedCompliantly
    (verifiedEditionApplicability : Prop) (treasuryBoardDetermined applicableClassIdentified ministerConsulted : Prop) : Prop :=
  verifiedEditionApplicability ∧ (treasuryBoardDetermined ∧ applicableClassIdentified ∧ ministerConsulted)

/-- M-25.1.1, s. 34. -/
def internationalConferencePositionProhibitedWithoutMandate
    (verifiedEditionApplicability : Prop) (internationalConferenceOrMeeting takingGovernmentPosition expressMinisterialMandate : Prop) : Prop :=
  verifiedEditionApplicability ∧ (internationalConferenceOrMeeting ∧ takingGovernmentPosition ∧ ¬ expressMinisterialMandate)

/-- M-25.1.1, s. 34. The Government constitutes and commissions official delegations. -/
def officialInternationalDelegationConstitutedAndCommissioned
    (verifiedEditionApplicability officialQuebecDelegationToConferenceOrMeeting
      constitutedByGovernment commissionedByGovernment : Prop) : Prop :=
  verifiedEditionApplicability ∧ officialQuebecDelegationToConferenceOrMeeting ∧
    constitutedByGovernment ∧ commissionedByGovernment

/-- M-25.1.1, s. 35. -/
def foreignMissionPositionProhibitedWithoutMandate
    (verifiedEditionApplicability : Prop) (memberOfMissionToCoveredForeignOrInternationalRecipient actingInGovernmentName expressMinisterialMandate : Prop) : Prop :=
  verifiedEditionApplicability ∧ (memberOfMissionToCoveredForeignOrInternationalRecipient ∧
    actingInGovernmentName ∧ ¬ expressMinisterialMandate)

end QuebecLaw.InternationalRelations.Provisions044To086
