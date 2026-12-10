namespace QuebecLaw.MunicipalCode.Provisions541To585

/-- C-27.1, s. 449: Required approvals may be given to a multi-subject by-law as a whole. -/
def MunicipalMultiSubjectBylawApprovalSatisfiedAsWhole (multiSubjectBylaw requiredApprovalsGivenToBylawAsWhole : Prop) : Prop :=
  multiSubjectBylaw ∧ requiredApprovalsGivenToBylawAsWhole

/-- C-27.1, s. 450: Publication is default commencement in absence of contrary provision. -/
def MunicipalBylawCommencesOnPublicationByDefault (published lawProvidesOtherwise bylawProvidesOtherwise : Prop) : Prop :=
  published ∧ ¬ lawProvidesOtherwise ∧ ¬ bylawProvidesOtherwise

/-- C-27.1, s. 451: Applicable passage or final approval precedes publication by public notice. -/
def MunicipalBylawPublicationNoticeGate (passedOrFinallyApprovedAsApplicable noticeMentionsRequiredMatter : Prop) : Prop :=
  passedOrFinallyApprovedAsApplicable ∧ noticeMentionsRequiredMatter

/-- C-27.1, s. 452: Continued force until competent intervention or expiry. -/
def MunicipalBylawRemainsExecutory (alreadyInForce amendedRepealedOrAnnulledByCompetentAuthority termExpired : Prop) : Prop :=
  alreadyInForce ∧ ¬ amendedRepealedOrAnnulledByCompetentAuthority ∧ ¬ termExpired

/-- C-27.1, s. 453: Same-manner approval for change to by-law previously subject to article 446 approvals. -/
def MunicipalBylawAmendmentOrRepealApprovalSatisfied (originalHadCoveredApproval changingInstrumentIsBylaw approvedInSameManner : Prop) : Prop :=
  changingInstrumentIsBylaw ∧ (originalHadCoveredApproval → approvedInSameManner)

/-- C-27.1, s. 453.1: No repeat approval or authorization for covered consolidation. -/
def MunicipalConsolidationNewApprovalUnnecessary (consolidatesTwoOrMoreBylaws oneRequiredApprovalOrAuthorization : Prop) : Prop :=
  consolidatesTwoOrMoreBylaws ∧ oneRequiredApprovalOrAuthorization

/-- C-27.1, s. 454: Amendment or repeal requires another by-law. -/
def MunicipalBylawChangeFormSatisfied (changingInstrumentIsAnotherBylaw : Prop) : Prop :=
  changingInstrumentIsAnotherBylaw

/-- C-27.1, s. 455: Fixed or maximum fines in dollars according to offender class and previous conviction. -/
def municipalBylawFineCeiling (legalPerson repeatConviction : Bool) : Nat :=
  if legalPerson then (if repeatConviction then 4000 else 2000) else (if repeatConviction then 2000 else 1000)

/-- C-27.1, s. 486: Clerk's external approval submission once required qualified-voter approval obtained. -/
def MunicipalBylawExternalApprovalSubmissionDutyTriggered (externalApprovalRequired voterApprovalRequired votersApproved : Prop) : Prop :=
  externalApprovalRequired ∧ (voterApprovalRequired → votersApproved)

/-- C-27.1, s. 488: Pre-approval amendment without further approval for a qualifying by-law under stated limits. -/
def MunicipalBylawMayBeAmendedByResolutionBeforeApproval (passedBylawRequiresListedApproval notYetApproved councilActsByResolution increasesCharges changesObject : Prop) : Prop :=
  passedBylawRequiresListedApproval ∧ notYetApproved ∧ councilActsByResolution ∧ ¬ increasesCharges ∧ ¬ changesObject

/-- C-27.1, s. 489: Required approval or equivalent authorization makes measure executory at commencement. -/
def MunicipalApprovedBylawExecutoryAtCommencement (requiredApprovalOrAuthorizationGiven inForce : Prop) : Prop :=
  requiredApprovalOrAuthorizationGiven ∧ inForce

/-- C-27.1, s. 491: By-laws assigning duties the Code leaves undetermined. -/
def LocalOfficerDutyBylawAvailable (dutiesOfLocalMunicipalOfficerOrEmployee dutiesUndeterminedByCode : Prop) : Prop :=
  dutiesOfLocalMunicipalOfficerOrEmployee ∧ dutiesUndeterminedByCode

/-- C-27.1, s. 492: Authorized officer inspection for listed purpose during statutory 7 a.m.–7 p.m. window. -/
def LocalOfficerPropertyInspectionBylawTimeGate (officerAuthorizedByBylaw listedStatutoryPurpose : Prop) (minutesAfterMidnight : Nat) : Prop :=
  officerAuthorizedByBylaw ∧ listedStatutoryPurpose ∧ 420 ≤ minutesAfterMidnight ∧ minutesAfterMidnight ≤ 1140

end QuebecLaw.MunicipalCode.Provisions541To585
