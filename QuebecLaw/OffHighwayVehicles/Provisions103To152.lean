namespace QuebecLaw.OffHighwayVehicles.Provisions103To152

/-- V-1.3 s. 102. Identification and credential on request.. -/
def offHighwayOfficerIdentificationComplies
    (requested identified showedBadgeOrCertificate : Prop) : Prop :=
  requested → identified ∧ showedBadgeOrCertificate

/-- V-1.3 s. 103. Limits disclosure to purposes of the Act.. -/
def trailOfficerDutyInformationDisclosurePermitted
    (informationObtainedInPerformanceOfDuties disclosureForActPurposes : Prop) : Prop :=
  informationObtainedInPerformanceOfDuties → disclosureForActPurposes

/-- V-1.3 s. 104. Official good-faith legal protection.. -/
def offHighwayOfficerGoodFaithActionBar
    (coveredOfficer officialAct goodFaith inPerformanceOfStatutoryDuties : Prop) : Prop :=
  coveredOfficer ∧ officialAct ∧ goodFaith ∧ inPerformanceOfStatutoryDuties

/-- V-1.3 s. 105. Fixed amount for listed contraventions. -/
def offHighwayAdministrativePenaltyAmount : Nat := 125

/-- V-1.3 s. 106. Notice sequence, claim contents and minimum payment period. -/
def offHighwayPenaltyNoticeComplies
    (daysToPay : Nat) (imposerDesignated priorNonComplianceNotice claimIdentifiesFailureAndPayment
      explainsReviewAndContestationRights : Prop) : Prop :=
  30 ≤ daysToPay ∧ imposerDesignated ∧ priorNonComplianceNotice ∧ claimIdentifiesFailureAndPayment ∧
    explainsReviewAndContestationRights

/-- V-1.3 s. 107. Designations and structural separation.. -/
def offHighwayPenaltyReviewAdministrativeSeparation
    (bothOfficialsDesignatedByMinister differentAdministrativeAuthorities : Prop) : Prop :=
  bothOfficialsDesignatedByMinister ∧ differentAdministrativeAuthorities

/-- V-1.3 s. 108. Review period and destination. -/
def offHighwayPenaltyReviewApplicationTimely
    (daysAfterClaimNotification : Nat) (sentInWritingToMinister : Prop) : Prop :=
  daysAfterClaimNotification ≤ 30 ∧ sentInWritingToMinister

/-- V-1.3 s. 109. Limitation period and separate continuing-failure rule.. -/
def offHighwayPenaltyStillWithinTime (twoYearsHavePassedSinceFailure : Prop) : Prop :=
  ¬ twoYearsHavePassedSinceFailure

/-- V-1.3 s. 110. Non-accumulation and prior offence notice restrictions.. -/
def offHighwaySameFailurePenaltyBar
    (sameProvision sameDay sameFacts offenceStatementAlreadyServed penaltyWouldAccumulate : Prop) :
      Prop :=
  sameProvision ∧ sameDay ∧ sameFacts ∧ (offenceStatementAlreadyServed ∨ penaltyWouldAccumulate)

/-- V-1.3 s. 111. Enforcement as final judgment. -/
def offHighwayRecoveryDecisionEnforceableAsJudgment
    (ministerIssuedDefinitiveRecoveryCertificate filedCertificateAndDebtDecisionAtCompetentCourt :
      Prop) : Prop :=
  ministerIssuedDefinitiveRecoveryCertificate ∧ filedCertificateAndDebtDecisionAtCompetentCourt

/-- V-1.3 s. 112. Original statutory fine range. -/
def offHighwaySection112FineBounds
    (naturalPerson : Bool) : Nat × Nat := if naturalPerson then (450, 900) else (2500, 25000)

/-- V-1.3 s. 113. Original statutory fine range. -/
def offHighwaySection113FineBounds
    (naturalPerson : Bool) : Nat × Nat := if naturalPerson then (350, 700) else (2000, 20000)

/-- V-1.3 s. 114. Original statutory fine range. -/
def offHighwaySection114FineBounds
    (naturalPerson : Bool) : Nat × Nat := if naturalPerson then (250, 500) else (1000, 15000)

/-- V-1.3 s. 115. Original statutory fine range. -/
def offHighwaySection115FineBounds
    (naturalPerson : Bool) : Nat × Nat := if naturalPerson then (150, 300) else (600, 6000)

/-- V-1.3 s. 116. Register breach and differentiated fine ranges separately modeled.. -/
def offHighwayRegisterOffence (lessorOrEnterprise failedSection23RecordKeeping : Prop) : Prop :=
  lessorOrEnterprise ∧ failedSection23RecordKeeping

/-- V-1.3 s. 117. Statutory increment per 5 km/h by excess bracket. -/
def offHighwaySpeedingRatePerFive
    (excessKmh : Nat) : Option Nat := if excessKmh = 0 then none else if excessKmh ≤ 20 then some 15
      else if excessKmh ≤ 30 then some 20 else if excessKmh ≤ 45 then some 25 else if excessKmh ≤ 60
      then some 30 else some 35

/-- V-1.3 s. 118. Original statutory fine range for listed offences. -/
def offHighwaySection118FineBounds
    (naturalPerson : Bool) : Nat × Nat := if naturalPerson then (350, 700) else (2000, 10000)

/-- V-1.3 s. 119. Doubles on repeat offence.. -/
def offHighwayRepeatFine
    (ordinaryFine : Nat) (secondOrSubsequent : Bool) : Nat := if secondOrSubsequent then 2 *
      ordinaryFine else ordinaryFine

/-- V-1.3 s. 120. Registered persons responsible for owner-imputable offences.. -/
def registeredHolderResponsibleForOwnerOffence
    (registeredVehicleHolder offenceImputableToOwner : Prop) : Prop :=
  registeredVehicleHolder ∧ offenceImputableToOwner

/-- V-1.3 s. 121. Defendant must prove compulsory coverage.. -/
def defendantBearsOffHighwayInsuranceProofBurden (proceedingConcernsSection25Or90 : Prop) : Prop :=
  proceedingConcernsSection25Or90

/-- V-1.3 s. 122. Identifies persons within organizational offence provision. -/
def offHighwayOrganizationalOfficerLiabilityScope
    (coveredOrganizationCommittedOffence directorOfficerRepresentativeOrEmployee : Prop) : Prop :=
  coveredOrganizationCommittedOffence ∧ directorOfficerRepresentativeOrEmployee

/-- V-1.3 s. 123. Assistance and inducement routes.. -/
def offHighwayAssistanceOffenceGround
    (helpedByActOrOmission inducedByEncouragementAdviceAuthorizationOrOrder : Prop) : Prop :=
  helpedByActOrOmission ∨ inducedByEncouragementAdviceAuthorizationOrOrder

/-- V-1.3 s. 124. Selected discretionary aggravating factor. -/
def offHighwayAggravatingSafetyFactor (seriousSafetyHarmOrRisk : Prop) : Prop :=
  seriousSafetyHarmOrRisk

/-- V-1.3 s. 125. General fund allocation subject to municipal exception under section 126.. -/
def offHighwayFinesCreditedToNetworkFund
    (fineFromProceedingUnderAct municipalityInstitutedProceeding : Prop) : Prop :=
  fineFromProceedingUnderAct ∧ ¬ municipalityInstitutedProceeding

/-- V-1.3 s. 126. Territorial prosecution, with separate fine allocation.. -/
def offHighwayMunicipalityMayProsecute
    (localMunicipality offenceUnderActOrRegulations offenceCommittedInItsTerritory : Prop) : Prop :=
  localMunicipality ∧ offenceUnderActOrRegulations ∧ offenceCommittedInItsTerritory

/-- V-1.3 s. 127. Notice to Société by listed court actors and collector.. -/
def offHighwayInsuranceConvictionNoticeRequired (section25InsuranceConviction : Prop) : Prop :=
  section25InsuranceConviction

/-- V-1.3 s. 144. Historical action bar and exceptions, narrowed to interregional trails from November 29, 2006. -/
def historicalOffHighwayNuisanceActionBar
    (withinDec16_2001ThroughDec31_2020 coveredNuisanceFromAuthorizedVehicleUse onOrAfterNov29_2006
      qualifyingInterregionalTrail injuryDueToContravention intentionalOrGrossFault : Prop) : Prop
      :=
  withinDec16_2001ThroughDec31_2020 ∧ coveredNuisanceFromAuthorizedVehicleUse ∧ (onOrAfterNov29_2006
    → qualifyingInterregionalTrail) ∧ ¬ injuryDueToContravention ∧ ¬ intentionalOrGrossFault

/-- V-1.3 s. 145. Legacy construction date exemption.. -/
def offHighwaySpeedometerRequirementExempt (builtBeforeJan1_1998 : Prop) : Prop :=
  builtBeforeJan1_1998

/-- V-1.3 s. 146. Continuation of former regulations. -/
def formerOffHighwayRegulationContinues
    (regulationUnderV12 amendedOrRepealedUnderCurrentAct : Prop) : Prop :=
  regulationUnderV12 ∧ ¬ amendedOrRepealedUnderCurrentAct

/-- V-1.3 s. 147. Historical adjustment period for qualifying coverage.. -/
def offHighwayInsuranceTransitionalAdjustmentWindow
    (heldRequiredInsuranceOnDec29_2020 noLaterThanJune29_2021 : Prop) : Prop :=
  heldRequiredInsuranceOnDec29_2020 ∧ noLaterThanJune29_2021

/-- V-1.3 s. 148. Exceptions continue until first amendment of V-1.2 r. -/
def formerOffHighwayProvisionTemporarilyContinued
    (listedSavingsProvision firstReplacementRegulationMade : Prop) : Prop :=
  listedSavingsProvision ∧ ¬ firstReplacementRegulationMade

/-- V-1.3 s. 149. Redirects to Act or corresponding provision. -/
def formerOffHighwayReferenceRedirected
    (referenceToReplacedActOrProvision contraryContext : Prop) : Prop :=
  referenceToReplacedActOrProvision ∧ ¬ contraryContext

/-- V-1.3 s. 150. Responsible minister.. -/
def offHighwayActAdministrationAssigned (ministerOfTransport : Prop) : Prop :=
  ministerOfTransport

/-- V-1.3 s. 108. A confirmed penalty may be contested at the Tribunal within 30 days. -/
def offHighwayConfirmedPenaltyContestationTimely
    (daysAfterReviewDecisionNotification : Nat)
    (confirmedPenalty appliedToAdministrativeTribunal : Prop) : Prop :=
  daysAfterReviewDecisionNotification ≤ 30 ∧ confirmedPenalty ∧
    appliedToAdministrativeTribunal

/-- V-1.3 s. 109. Each day of a continuing failure counts separately. -/
def offHighwayContinuingFailureCount (daysOfContinuingFailure : Nat) : Nat :=
  daysOfContinuingFailure

/-- V-1.3 s. 116. Original fine range for a prescribed recordkeeping failure. -/
def offHighwaySection116FineBounds (naturalPerson : Bool) : Nat × Nat :=
  if naturalPerson then (75, 150) else (400, 2000)

/-- V-1.3 s. 126. A municipality keeps the fine when it brings the proceedings. -/
def offHighwayFineBelongsToMunicipalProsecutor (municipalityInstitutedProceeding : Prop) : Prop :=
  municipalityInstitutedProceeding

end QuebecLaw.OffHighwayVehicles.Provisions103To152
