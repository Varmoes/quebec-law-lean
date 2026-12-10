namespace QuebecLaw.QuebecPensionPlan.AustriaSchedules

inductive Party where
  | quebec
  | austria
  deriving DecidableEq

/-- Understanding art. 3. The last alternative covers derivative rights. -/
def personalScope (understandingApplies subjectToQuebec subjectToAustria
    derivesRightsFromCoveredPerson : Prop) : Prop :=
  understandingApplies ∧ (subjectToQuebec ∨ subjectToAustria ∨ derivesRightsFromCoveredPerson)

/-- Understanding art. 6, subject to arts. 7–10. -/
def workplaceLaw (understandingApplies workedInTerritory noSpecialRuleApplies : Prop)
    (territory governingLaw : Party) : Prop :=
  understandingApplies ∧ workedInTerritory ∧ noSpecialRuleApplies ∧ governingLaw = territory

/-- Understanding art. 7. -/
def selfEmploymentLaw (understandingApplies compulsorilyCoveredByBoth residesInParty : Prop)
    (residence governingLaw : Party) : Prop :=
  understandingApplies ∧ compulsorilyCoveredByBoth ∧ residesInParty ∧ governingLaw = residence

/-- Understanding art. 8. Months are counted from one. -/
def detachmentLaw (understandingApplies employedAndSubjectToSendingLaw employerSentToOtherParty : Prop)
    (month : Nat) (sendingParty governingLaw : Party) : Prop :=
  understandingApplies ∧ employedAndSubjectToSendingLaw ∧ employerSentToOtherParty ∧
    1 ≤ month ∧ month ≤ 60 ∧ governingLaw = sendingParty

/-- Understanding art. 10. -/
def mayModifyApplicableLaw (understandingApplies bothAuthoritiesConsent : Prop)
    (employeeRequested employerRequested selfEmployedRequested consideredNatureAndCircumstances : Prop) : Prop :=
  understandingApplies ∧ bothAuthoritiesConsent ∧ consideredNatureAndCircumstances ∧
    ((employeeRequested ∧ employerRequested) ∨ selfEmployedRequested)

/-- Understanding art. 11(2)(b). -/
def austrianCreditsResidenceMonth (understandingApplies eligibleResidenceUnderOldAgeSecurity
    overlapsQuebecPensionPlanInsurance : Prop) (daysOfResidence : Nat) : Prop :=
  understandingApplies ∧ eligibleResidenceUnderOldAgeSecurity ∧
    ¬ overlapsQuebecPensionPlanInsurance ∧ 15 ≤ daysOfResidence

/-- Understanding art. 13. Twelve months represent one year of credited insurance. -/
def shortPeriodRule (understandingApplies ineligibleOnDomesticPeriodsAlone : Prop)
    (insuranceMonths : Nat) : Prop :=
  understandingApplies ∧ ineligibleOnDomesticPeriodsAlone ∧ insuranceMonths < 12

/-- Understanding art. 16(2)(a). Months refer to a single certified calendar year. -/
def quebecRecognizesAustrianYear (understandingApplies totalizationRequired austriaCertifies
    includedInQuebecContributoryPeriod : Prop) (months : Nat) : Prop :=
  understandingApplies ∧ totalizationRequired ∧ austriaCertifies ∧
    includedInQuebecContributoryPeriod ∧ 3 ≤ months

/-- Understanding art. 24(2). -/
def authenticationRequirementBarred (understandingApplies documentRequiredUnderUnderstanding : Prop) : Prop :=
  understandingApplies ∧ documentRequiredUnderUnderstanding

/-- Understanding art. 25(2). -/
def languageOnlyRejectionBarred (understandingApplies submittedToCompetentInstitution
    otherPartyOfficialLanguage onlyReasonForRejection : Prop) : Prop :=
  understandingApplies ∧ submittedToCompetentInstitution ∧
    otherPartyOfficialLanguage ∧ onlyReasonForRejection

/-- Understanding art. 26(3). Deadlines and submission dates use the same calendar scale. -/
def timelyCrossBorderSubmission (understandingApplies eligibleSubmission
    submittedToOtherCorrespondingInstitution : Prop) (submissionDate deadline : Nat) : Prop :=
  understandingApplies ∧ eligibleSubmission ∧ submittedToOtherCorrespondingInstitution ∧
    submissionDate ≤ deadline

/-- Understanding art. 27(2). -/
def administrativeDeductionBarred (understandingApplies deductionFromBenefit
    deductionForAdministrativeExpenses : Prop) : Prop :=
  understandingApplies ∧ deductionFromBenefit ∧ deductionForAdministrativeExpenses

/-- Understanding art. 31(1). The month and day are December 31. -/
def terminationYear (notificationYear : Nat) : Nat := notificationYear + 1

/-- Understanding art. 32. Month indices must use a continuous calendar scale. -/
def commencementMonth (quebecReceivedNoticeMonth austriaReceivedNoticeMonth : Nat) : Nat :=
  max quebecReceivedNoticeMonth austriaReceivedNoticeMonth + 3

/-- Administrative Arrangement art. 3(a). -/
def certificateRequired (arrangementApplies coveredByArticle7Or8Or10
    requestFromEmployerOrSelfEmployedPerson : Prop) : Prop :=
  arrangementApplies ∧ coveredByArticle7Or8Or10 ∧ requestFromEmployerOrSelfEmployedPerson

/-- Administrative Arrangement art. 9(b). -/
def reimbursementMustBePaid (arrangementApplies requestWithinArticle9 disputed : Prop) : Prop :=
  arrangementApplies ∧ requestWithinArticle9 ∧ ¬ disputed

/-- Administrative Arrangement art. 11(b). -/
def mayModifyArrangement (arrangementApplies bothCompetentAuthoritiesConsent consentInWriting : Prop) : Prop :=
  arrangementApplies ∧ bothCompetentAuthoritiesConsent ∧ consentInWriting

end QuebecLaw.QuebecPensionPlan.AustriaSchedules
