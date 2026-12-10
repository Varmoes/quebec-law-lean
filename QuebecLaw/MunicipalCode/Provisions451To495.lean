namespace QuebecLaw.MunicipalCode.Provisions451To495

/-- C-27.1 art. 410. The Minister may act if the appointment or designation is overdue. -/
def ministerialMunicipalAppointmentPermitted
    (appointmentOrDesignationProvidedByCode overdueUnderApplicableLimit : Prop) : Prop :=
  appointmentOrDesignationProvidedByCode ∧ overdueUnderApplicableLimit

/-- C-27.1 art. 410. The otherwise competent actor may act late with ministerial permission. -/
def lateMunicipalAppointmentPermitted
    (appointmentOrDesignationProvidedByCode competentActor ministerPermitted : Prop) : Prop :=
  appointmentOrDesignationProvidedByCode ∧ competentActor ∧ ministerPermitted

/-- C-27.1 art. 410. The Minister has discretion to set remuneration after appointing. -/
def ministerMaySetMunicipalRemuneration
    (ministerAppointedUnder410 noRemunerationFixed ministerFindsFixedAmountInappropriate :
      Prop) : Prop :=
  ministerAppointedUnder410 ∧ (noRemunerationFixed ∨ ministerFindsFixedAmountInappropriate)

/-- C-27.1 art. 410. The actor otherwise competent is deemed to have taken the relevant action. -/
def ministerialActAttributedToCompetentActor
    (appointmentDesignationOrRemunerationUnder410 otherwiseCompetentActor : Prop) : Prop :=
  appointmentDesignationOrRemunerationUnder410 ∧ otherwiseCompetentActor

/-- C-27.1 art. 415. Applies the Title's formalities to notices in the specified categories. -/
def municipalNoticeFormalitiesRequired
    (noticeUnderCode noticeUnderCouncilOrder municipalPurpose : Prop) : Prop :=
  noticeUnderCode ∨ noticeUnderCouncilOrder ∨ municipalPurpose

/-- C-27.1 art. 416. A notice governed by article 415 is special or public. -/
def municipalNoticeIsSpecialOrPublic (special public : Prop) : Prop :=
  special ∨ public

/-- C-27.1 art. 417. Contents of a written notice, including response details when summoned. -/
def writtenMunicipalNoticeContents
    (issuedByMunicipalOfficerOrHead includesMunicipalityName signerNameCapacityAndSignature
      addresseesSufficient placeAndDate purpose summonsToRespond
      placeDayAndHourForSummonedResponse : Prop) : Prop :=
  (issuedByMunicipalOfficerOrHead → includesMunicipalityName) ∧
    signerNameCapacityAndSignature ∧ addresseesSufficient ∧ placeAndDate ∧ purpose ∧
    (summonsToRespond → placeDayAndHourForSummonedResponse)

end QuebecLaw.MunicipalCode.Provisions451To495
