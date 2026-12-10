namespace QuebecLaw.MiningCompanies.Provisions001To025

/-- C-47, s. 1. -/
def coveredMiningCompany (verifiedApplicableVersion : Prop)
    (miningCompany incorporatedByQuebecLettersPatent : Prop) : Prop :=
  verifiedApplicableVersion ∧ (miningCompany ∧ incorporatedByQuebecLettersPatent)

/-- C-47, s. 2. -/
def companiesActDefaultApplicability (verifiedApplicableVersion : Prop)
    (constitutedUnderMiningCompaniesAct specialRuleDisplacesDefault : Prop) : Prop :=
  verifiedApplicableVersion ∧ (constitutedUnderMiningCompaniesAct ∧ ¬ specialRuleDisplacesDefault)

/-- C-47, s. 3. -/
def miningCompanyExplorationPower (verifiedApplicableVersion : Prop)
    (coveredCompany prospectingOrExploration compliesWithMiningAct : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredCompany ∧ prospectingOrExploration ∧ compliesWithMiningAct)

/-- C-47, s. 4. -/
def capitalStockDivisionScope (verifiedApplicableVersion : Prop)
    (existedOnMarch231900 constitutedUnderListedEnactment : Prop) : Prop :=
  verifiedApplicableVersion ∧ (existedOnMarch231900 ∨ constitutedUnderListedEnactment)

/-- C-47, s. 5. -/
def shareholderPersonalLiabilityLimitGate (verifiedApplicableVersion : Prop)
    (limitationStatedInLettersPatent allIssuesAtParOrHigherAndAtFixedPrice compliantBylawForAllExceptionalIssues certifiedCopySentByRegisteredMailByDay30 ratifiedAtProperlyNoticedMeeting : Prop) : Prop :=
  verifiedApplicableVersion ∧ (limitationStatedInLettersPatent ∧ (allIssuesAtParOrHigherAndAtFixedPrice ∨ (compliantBylawForAllExceptionalIssues ∧ certifiedCopySentByRegisteredMailByDay30 ∧ ratifiedAtProperlyNoticedMeeting)))

/-- C-47, s. 6. -/
def legendDefaultFine (verifiedApplicableVersion : Prop)
    (liableCompanyOrAuthorizingDirectorOrManager : Prop) (defaultDays fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (liableCompanyOrAuthorizingDirectorOrManager ∧ fineDollars = 20 * defaultDays)

/-- C-47, s. 7. -/
def unpaidShareCallForfeitureGate (verifiedApplicableVersion : Prop)
    (callUnpaidAfterNoticeOrDemand : Prop) (elapsedDays : Nat) : Prop :=
  verifiedApplicableVersion ∧ (callUnpaidAfterNoticeOrDemand ∧ 60 ≤ elapsedDays)

/-- C-47, s. 8. -/
def shareIssueBylawPrerequisites (verifiedApplicableVersion : Prop)
    (constitutedUnderAct sentToRegistrarByRegisteredMail meetingRatificationUnderSection5 : Prop) (daysSincePassageAtMailing : Nat) : Prop :=
  verifiedApplicableVersion ∧ (constitutedUnderAct ∧ sentToRegistrarByRegisteredMail ∧ daysSincePassageAtMailing ≤ 30 ∧ meetingRatificationUnderSection5)

/-- C-47, s. 9. -/
def underParIssueRequiresConformingBylaw (verifiedApplicableVersion : Prop)
    (issuedUnderPar conformingBylaw : Prop) : Prop :=
  verifiedApplicableVersion ∧ (issuedUnderPar → conformingBylaw)

/-- C-47, s. 10. -/
def wageActionAgainstDirectorGate (verifiedApplicableVersion : Prop)
    (employeeOrApprenticeDebtForServiceDuringDirectorship companyTimelySued directorTimelySued executionAlreadyReturnedUnsatisfiedInWholeOrPart : Prop) : Prop :=
  verifiedApplicableVersion ∧ (employeeOrApprenticeDebtForServiceDuringDirectorship ∧ companyTimelySued ∧ directorTimelySued ∧ executionAlreadyReturnedUnsatisfiedInWholeOrPart)

/-- C-47, s. 11. -/
def requestedShareReturnsDuty (verifiedApplicableVersion : Prop)
    (registrarRequested sentRegistrarIssuedShareCountIssueRateAndRequestedInformation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (registrarRequested → sentRegistrarIssuedShareCountIssueRateAndRequestedInformation)

/-- C-47, s. 21. -/
def knowingMaterialFalseDeclarationFineScope (verifiedApplicableVersion : Prop)
    (requiredDocument knowinglyFalseMaterialDeclaration : Prop) (fineDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (requiredDocument ∧ knowinglyFalseMaterialDeclaration ∧ fineDollars ≤ 1000)

/-- C-47, s. 23. -/
def administrationAllocation (verifiedApplicableVersion : Prop)
    (concernsEnterpriseRegistrar financeMinister employmentAndSocialSolidarityMinister : Prop) : Prop :=
  verifiedApplicableVersion ∧ ((concernsEnterpriseRegistrar → employmentAndSocialSolidarityMinister) ∧ (¬ concernsEnterpriseRegistrar → financeMinister))

end QuebecLaw.MiningCompanies.Provisions001To025
