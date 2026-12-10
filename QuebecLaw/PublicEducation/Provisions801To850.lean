namespace QuebecLaw.PublicEducation.Provisions801To850

/-- The archived edition and any transitional limits must be verified for the case. -/
structure Context where
  applicableEditionVerified : Prop

/-- Inclusive fine limits, with both bounds doubled for a repeat case. -/
def fineInRange (repeatCase : Bool) (minimum maximum fine : Nat) : Prop :=
  let multiplier := if repeatCase then 2 else 1
  minimum * multiplier ≤ fine ∧ fine ≤ maximum * multiplier

/-- Section 478. Dwelling entry under inspection power requires authorization or warrant. -/
def dwellingInspectionEntryAuthorized (c : Context) (personDesignatedByMinister withinStatutoryInspectionScope reasonableTime occupantAuthorization penalProcedureWarrant : Prop) : Prop :=
  c.applicableEditionVerified ∧ (personDesignatedByMinister ∧ withinStatutoryInspectionScope ∧ reasonableTime ∧ (occupantAuthorization ∨ penalProcedureWarrant))

/-- Section 478.0.1. Document or information demand with required service and reasonable deadline. -/
def designatedPersonDocumentDemandAuthorized (c : Context) (designatedUnderSection478 concernsApplicationOfAct servedByRegisteredMailOrPersonally specifiesReasonableTime : Prop) : Prop :=
  c.applicableEditionVerified ∧ (designatedUnderSection478 ∧ concernsApplicationOfAct ∧ servedByRegisteredMailOrPersonally ∧ specifiesReasonableTime)

/-- Section 478.0.2. Minister may designate person to inquire into application of Act. -/
def applicationInquiryDesignationAuthorized (c : Context) (ministerDesignated inquiryRelatesToApplicationOfAct : Prop) : Prop :=
  c.applicableEditionVerified ∧ (ministerDesignated ∧ inquiryRelatesToApplicationOfAct)

/-- Section 478.1. Identification and signed capacity certificate on request. -/
def identityAndCapacityShownOnRequest (c : Context) (requested identificationShown ministerSignedCapacityCertificateShown : Prop) : Prop :=
  c.applicableEditionVerified ∧ (requested ∧ identificationShown ∧ ministerSignedCapacityCertificateShown)

/-- Section 478.2. Protection against prosecution for good-faith acts of designated person in official functions. -/
def goodFaithDesignatedActProtected (c : Context) (ministerDesignated actWithinOfficialFunctions goodFaith : Prop) : Prop :=
  c.applicableEditionVerified ∧ (ministerDesignated ∧ actWithinOfficialFunctions ∧ goodFaith)

/-- Section 478.3. Inquiry into service quality or administration, organization or operation of listed bodies. -/
def educationalInstitutionInquiryAuthorized (c : Context) (ministerDesignated coveredInstitutionOrBody inquiryConcernsEducationQualityOrInstitutionAdministrationOrganizationOrOperation : Prop) : Prop :=
  c.applicableEditionVerified ∧ (ministerDesignated ∧ coveredInstitutionOrBody ∧ inquiryConcernsEducationQualityOrInstitutionAdministrationOrganizationOrOperation)

/-- Section 478.4. Minister and deputy have ex officio verification and inquiry powers. -/
def officialInquiryAuthorityApplies (c : Context) (isMinisterOrDeputyMinister verificationOrInquiry : Prop) : Prop :=
  c.applicableEditionVerified ∧ (isMinisterOrDeputyMinister ∧ verificationOrInquiry)

/-- Section 478.5. Minister may recommend or order specified measures during or after review. -/
def ministerMayRequireCorrectiveMeasures (c : Context) (duringOrAfterVerificationOrInquiry coveredSchoolServiceCentreOrTaxCommittee specifiedOversightMonitoringOrCorrectiveMeasure : Prop) : Prop :=
  c.applicableEditionVerified ∧ (duringOrAfterVerificationOrInquiry ∧ coveredSchoolServiceCentreOrTaxCommittee ∧ specifiedOversightMonitoringOrCorrectiveMeasure)

/-- Section 479. Initial suspension limited to six months and appointment of administrator. -/
def initialAdministrativeSuspensionWithinAuthority (c : Context) (duringOrAfterVerificationOrInquiry coveredBody functionsSuspended administratorAppointed : Prop) (months : Nat) : Prop :=
  c.applicableEditionVerified ∧ (duringOrAfterVerificationOrInquiry ∧ coveredBody ∧ functionsSuspended ∧ administratorAppointed ∧ months ≤ 6)

/-- Section 479. The Minister may extend a suspension after examining the
administrator's report. The cap applies to each extension period. -/
def administrativeSuspensionExtensionWithinAuthority (c : Context)
    (ministerExaminedAdministratorReport : Prop) (extensionDays : Nat) : Prop :=
  c.applicableEditionVerified ∧ ministerExaminedAdministratorReport ∧ extensionDays ≤ 120

/-- Section 479.1. Prohibition on reprisals or deterrent threats for qualifying good-faith activity. -/
def protectedReporterReprisalProhibited (c : Context) (goodFaithCoveredActivity reprisalOrThreatToDissuade : Prop) : Prop :=
  c.applicableEditionVerified ∧ (goodFaithCoveredActivity ∧ reprisalOrThreatToDissuade)

/-- Section 480. Offence for former officeholder failing to surrender covered property following required notice. -/
def formerOfficerFailureToSurrenderOffence (c : Context) (coveredFormerOfficeholder possessesCentreOrCommitteeProperty servedAsRequired failedToSurrender : Prop) : Prop :=
  c.applicableEditionVerified ∧ (coveredFormerOfficeholder ∧ possessesCentreOrCommitteeProperty ∧ servedAsRequired ∧ failedToSurrender)

/-- Section 481. Reprisal and intimidation fine ranges, doubled for subsequent offence. -/
def reprisalFineWithinBounds (c : Context) (coveredSection481Conduct : Prop) (naturalPerson subsequentOffence : Bool) (dollars : Nat) : Prop :=
  c.applicableEditionVerified ∧ (coveredSection481Conduct ∧ fineInRange subsequentOffence (if naturalPerson then 2000 else 10000) (if naturalPerson then 20000 else 250000) dollars)

/-- Section 487. Section 480 offence fine ranges for natural and legal persons and subsequent convictions. -/
def failureToSurrenderFineWithinBounds (c : Context) (section480Offence : Prop) (naturalPerson subsequentConviction : Bool) (dollars : Nat) : Prop :=
  c.applicableEditionVerified ∧ (section480Offence ∧ fineInRange subsequentConviction (if naturalPerson then 100 else 300) (if naturalPerson then 1000 else 3000) dollars)

/-- Section 488.1. Fine ranges for section 18.0.1 offence by class and prior conviction. -/
def section18_0_1OffenceFineWithinBounds (c : Context) (contravenesSection18_0_1 : Prop) (naturalPerson subsequentConviction : Bool) (dollars : Nat) : Prop :=
  c.applicableEditionVerified ∧ (contravenesSection18_0_1 ∧ fineInRange subsequentConviction (if naturalPerson then 1000 else 3000) (if naturalPerson then 10000 else 30000) dollars)

/-- Section 488.2. Fine ranges for hindrance, misrepresentation or refusal to provide required material. -/
def inspectionOffenceFineWithinBounds (c : Context) (hindersOrMisleadsDesignatedPerson refusesMaterialLawfullyRequiredBySection478Designate : Prop) (naturalPerson subsequentConviction : Bool) (dollars : Nat) : Prop :=
  c.applicableEditionVerified ∧ ((hindersOrMisleadsDesignatedPerson ∨ refusesMaterialLawfullyRequiredBySection478Designate) ∧ fineInRange subsequentConviction (if naturalPerson then 500 else 1500) (if naturalPerson then 5000 else 15000) dollars)

/-- Section 489. Potential liability for aiding where probable assistance known or reasonably knowable. -/
def aidingOffenceGroundSatisfied (c : Context) (aidedByActOrOmission knewOrShouldKnowOfProbableAid : Prop) : Prop :=
  c.applicableEditionVerified ∧ (aidedByActOrOmission ∧ knewOrShouldKnowOfProbableAid)

/-- Section 490. Potential liability for inducement with specified knowledge standard. -/
def inducingOffenceGroundSatisfied (c : Context) (leadsToOffenceByEncouragementAdviceOrOrder knewOrShouldKnowOfProbableCommission : Prop) : Prop :=
  c.applicableEditionVerified ∧ (leadsToOffenceByEncouragementAdviceOrOrder ∧ knewOrShouldKnowOfProbableCommission)

/-- Section 491. Covered bodies may prosecute subject to Code of Penal Procedure and two exceptions. -/
def localEducationAuthorityMayProsecute (c : Context) (schoolServiceCentreOrMontrealTaxCommittee offenceInChapter offenceUnder488_1Or488_2 compliesWithCodeArticle10 : Prop) : Prop :=
  c.applicableEditionVerified ∧ (schoolServiceCentreOrMontrealTaxCommittee ∧ offenceInChapter ∧ ¬ offenceUnder488_1Or488_2 ∧ compliesWithCodeArticle10)

/-- Section 492. Fine belongs to school service centre or tax committee when it prosecuted. -/
def fineAccruesToProsecutingEducationBody (c : Context) (offenceWithinSection491 schoolServiceCentreOrTaxCommitteeProsecuted : Prop) : Prop :=
  c.applicableEditionVerified ∧ (offenceWithinSection491 ∧ schoolServiceCentreOrTaxCommitteeProsecuted)

end QuebecLaw.PublicEducation.Provisions801To850
