namespace QuebecLaw.CybersecurityAndDigitalMinistry.Provisions020To038

/-- The archived edition and any transitional limits must be verified for the case. -/
structure Context where
  applicableEditionVerified : Prop

/-- Section 10.7. Minister is prohibited from using register data to profile persons. -/
def registerDataProfilingProhibited (c : Context) (ministerUsesRegisterData toProfileNaturalPersons : Prop) : Prop :=
  c.applicableEditionVerified ∧ (ministerUsesRegisterData ∧ toProfileNaturalPersons)

/-- Section 10.8. Government may condition a public-body interoperability agreement, including requiring joint execution. -/
def interoperabilityAgreementConditionsComply (c : Context) (qualifyingPublicBodyAgreement governmentConditionsMet jointSignatureRequired ministerCoexecutes : Prop) : Prop :=
  c.applicableEditionVerified ∧ (qualifyingPublicBodyAgreement ∧ governmentConditionsMet ∧ (jointSignatureRequired → ministerCoexecutes))

/-- Section 10.9. Scope of government regulation-making authority for digital identity. -/
def governmentDigitalIdentityRegulationWithinScope (c : Context) (concernsRegisterTerms dataQualityOrProtection biometricDataAuthorization otherChapterImplementation : Prop) : Prop :=
  c.applicableEditionVerified ∧ (concernsRegisterTerms ∨ dataQualityOrProtection ∨ biometricDataAuthorization ∨ otherChapterImplementation)

/-- Section 10.10. Minister may prescribe identification and authentication rules by regulation. -/
def ministerIdentityRegulationWithinScope (c : Context) (relatesToIdentificationOrAuthenticationOfPersons : Prop) : Prop :=
  c.applicableEditionVerified ∧ (relatesToIdentificationOrAuthenticationOfPersons)

/-- Section 11. Minister directs department. -/
def ministryIsUnderMinisterDirection (c : Context) (responsibleMinisterOfCybersecurityAndDigitalTechnology : Prop) : Prop :=
  c.applicableEditionVerified ∧ (responsibleMinisterOfCybersecurityAndDigitalTechnology)

/-- Section 12. Government appoints deputy minister under Public Service Act. -/
def deputyMinisterAppointmentComplies (c : Context) (appointedByGovernment conformsToPublicServiceAct : Prop) : Prop :=
  c.applicableEditionVerified ∧ (appointedByGovernment ∧ conformsToPublicServiceAct)

/-- Section 13. Deputy administers under Minister's direction and performs other assigned functions. -/
def deputyFunctionWithinScope (c : Context) (administersDepartmentUnderMinisterDirection assignedByGovernmentOrMinister : Prop) : Prop :=
  c.applicableEditionVerified ∧ (administersDepartmentUnderMinisterDirection ∨ assignedByGovernmentOrMinister)

/-- Section 14. Ministerial authority when deputy exercises their functions. -/
def deputyHasMinisterAuthority (c : Context) (actsInExerciseOfDeputyFunctions : Prop) : Prop :=
  c.applicableEditionVerified ∧ (actsInExerciseOfDeputyFunctions)

/-- Section 15. Written delegation limited to specified functions and eligible recipients. -/
def delegationToPublicServantComplies (c : Context) (writtenDelegation recipientIsPublicServantOrPositionHolder withinSpecifiedExtent : Prop) : Prop :=
  c.applicableEditionVerified ∧ (writtenDelegation ∧ recipientIsPublicServantOrPositionHolder ∧ withinSpecifiedExtent)

/-- Section 16. Ministry staff appointed as required under Public Service Act. -/
def ministryPersonnelAppointmentComplies (c : Context) (requiredForMinisterialFunctions appointedUnderPublicServiceAct : Prop) : Prop :=
  c.applicableEditionVerified ∧ (requiredForMinisterialFunctions ∧ appointedUnderPublicServiceAct)

/-- Section 17. Signature prerequisite for binding or attributable documents. -/
def ministryDocumentSignaturePrerequisiteMet (c : Context) (ministerOrDeputySigned staffMemberOrPositionHolderSigned withinRegulatoryAuthorization : Prop) : Prop :=
  c.applicableEditionVerified ∧ (ministerOrDeputySigned ∨ (staffMemberOrPositionHolderSigned ∧ withinRegulatoryAuthorization))

/-- Section 18. Regulatory permission for technology-based signature subject to conditions. -/
def technologyBasedSignaturePermitted (c : Context) (ministerRegulationAllowsSignature conditionsMet : Prop) : Prop :=
  c.applicableEditionVerified ∧ (ministerRegulationAllowsSignature ∧ conditionsMet)

/-- Section 19. Authenticity of qualifying documents or copies signed or certified by eligible persons. -/
def ministryDocumentAuthentic (c : Context) (documentOrCopyFromDepartmentOrItsRecords signedOrCertifiedTrueBySection17Person : Prop) : Prop :=
  c.applicableEditionVerified ∧ (documentOrCopyFromDepartmentOrItsRecords ∧ signedOrCertifiedTrueBySection17Person)

/-- Section 20. Fund established under Minister's responsibility. -/
def ministerResponsibleForDigitalFund (c : Context) (cybersecurityAndDigitalTechnologyFund : Prop) : Prop :=
  c.applicableEditionVerified ∧ (cybersecurityAndDigitalTechnologyFund)

/-- Section 21. Four categories of dedicated fund purpose. -/
def expenditureWithinFundPurpose (c : Context) (publicBodySharedInfrastructureOrSupport ministerialService cybersecurityOrDigitalProjectOrActivity assistanceUnderAct : Prop) : Prop :=
  c.applicableEditionVerified ∧ (publicBodySharedInfrastructureOrSupport ∨ ministerialService ∨ cybersecurityOrDigitalProjectOrActivity ∨ assistanceUnderAct)

/-- Section 22. Five enumerated credit categories. -/
def receiptCreditedToFund (c : Context) (serviceRevenue statutoryFinanceTransfer qualifyingAppropriationTransfer giftsLegaciesOrContributions earnedInterest : Prop) : Prop :=
  c.applicableEditionVerified ∧ (serviceRevenue ∨ statutoryFinanceTransfer ∨ qualifyingAppropriationTransfer ∨ giftsLegaciesOrContributions ∨ earnedInterest)

/-- Section 23. Fund debits for section 21 expenses exclude Minister's administrative expenses. -/
def expenseDebitedFromFund (c : Context) (neededForSection21Purpose ministerialAdministrativeExpense : Prop) : Prop :=
  c.applicableEditionVerified ∧ (neededForSection21Purpose ∧ ¬ ministerialAdministrativeExpense)

/-- Section 24. Surplus transfer to general fund on dates and to extent set by government. -/
def surplusTransferComplies (c : Context) (accumulatedSurplus toGeneralFund onGovernmentDate withinGovernmentDeterminedExtent : Prop) : Prop :=
  c.applicableEditionVerified ∧ (accumulatedSurplus ∧ toGeneralFund ∧ onGovernmentDate ∧ withinGovernmentDeterminedExtent)

/-- Section 25. Auditor General audits annually and when ordered by government. -/
def fundAuditRequired (c : Context) (annualAuditDue governmentOrdersAudit : Prop) : Prop :=
  c.applicableEditionVerified ∧ (annualAuditDue ∨ governmentOrdersAudit)

end QuebecLaw.CybersecurityAndDigitalMinistry.Provisions020To038
