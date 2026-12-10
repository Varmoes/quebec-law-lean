namespace QuebecLaw.CitiesAndTowns.Provisions736To770

/-- C-19, s. 465. Transfer of accumulated eligible fringe benefits at employee request. -/
def municipalFringeBenefitsTransferAvailable (employeeChangesMunicipality newMunicipalityOffersBenefits transferRequested supplementalPensionPlansActApplies : Prop) : Prop :=
  employeeChangesMunicipality ∧ newMunicipalityOffersBenefits ∧ transferRequested ∧ ¬ supplementalPensionPlansActApplies

/-- C-19, s. 465.1. Joint application for damage insurer limited to statutory beneficiaries. -/
def jointMunicipalInsurerApplicationAvailable (qualifiedMunicipalApplicants jointApplication exclusiveStatutoryInsuranceObject : Prop) : Prop :=
  qualifiedMunicipalApplicants ∧ jointApplication ∧ exclusiveStatutoryInsuranceObject

/-- C-19, s. 465.2. Approval and filing authorization by each applicant council. -/
def municipalInsurerApplicationBylawComplies (allApplicantCouncilsAdoptBylaw approveAgreement authorizeFiling : Prop) : Prop :=
  allApplicantCouncilsAdoptBylaw ∧ approveAgreement ∧ authorizeFiling

/-- C-19, s. 465.3. Selected agreement contents. -/
def municipalInsurerAgreementSelectedContents (namesAndHeadOffice proposedDamageClasses directorInformation contributionTerms : Prop) : Prop :=
  namesAndHeadOffice ∧ proposedDamageClasses ∧ directorInformation ∧ contributionTerms

/-- C-19, s. 465.4. At least three years of projections and proposed directors’ résumés. -/
def municipalInsurerApplicationDocumentsComply (developmentPlanAndBudgetAssumptions allDirectorResumes : Prop) (projectedYears : Nat) : Prop :=
  developmentPlanAndBudgetAssumptions ∧ allDirectorResumes ∧ 3 ≤ projectedYears

/-- C-19, s. 465.5. Additional information request for evaluating application or attachments. -/
def additionalInsurerDocumentRequestAvailable (ministerOrAuthority considersNecessaryForEvaluation : Prop) : Prop :=
  ministerOrAuthority ∧ considersNecessaryForEvaluation

/-- C-19, s. 465.6. Ministerial request after positive viability advice and qualifying name. -/
def municipalInsurerLettersPatentRequestAvailable (positiveAuthorityViabilityAdvice compliantName : Prop) : Prop :=
  positiveAuthorityViabilityAdvice ∧ compliantName

/-- C-19, s. 465.7. Incorporation upon issuance. -/
def municipalInsurerConstituted (lettersPatentIssued : Prop) : Prop :=
  lettersPatentIssued

/-- C-19, s. 465.8. AMF issues supplementary letters on qualifying request. -/
def supplementaryInsurerLettersPatentDutyApplies (ministerRequests applicableNameGateMet : Prop) : Prop :=
  ministerRequests ∧ applicableNameGateMet

/-- C-19, s. 465.9. Corrections or replacement on specified errors absent adverse claim. -/
def insurerLettersPatentCorrectionAvailable (misnomerOrMisdescriptionOrClericalError adverseClaim : Prop) : Prop :=
  misnomerOrMisdescriptionOrClericalError ∧ ¬ adverseClaim

/-- C-19, s. 465.9.1. Adapted Business Corporations Act name remedy. -/
def municipalInsurerNameRemedyAvailable (adaptedCorporationsAct25Conditions : Prop) : Prop :=
  adaptedCorporationsAct25Conditions

/-- C-19, s. 465.9.2. Public body for access statute regardless of ordinary board composition. -/
def municipalInsurerPublicBodyDeemingApplies (qualifiesAsSubdivisionLegalPerson : Prop) : Prop :=
  qualifiesAsSubdivisionLegalPerson

/-- C-19, s. 465.10. Mutual company deeming. -/
def municipalInsurerMutualCompanyDeemingApplies (qualifiesAsSubdivisionLegalPerson applyingInsurersAct : Prop) : Prop :=
  qualifiesAsSubdivisionLegalPerson ∧ applyingInsurersAct

/-- C-19, s. 465.11. Two investment routes. -/
def municipalInsurerInvestmentAvailable (qualifyingFormerCivilCodeInvestment section99SecondParagraphInvestment : Prop) : Prop :=
  qualifyingFormerCivilCodeInvestment ∨ section99SecondParagraphInvestment

/-- C-19, s. 465.12. Council membership is unnecessary for otherwise eligible director. -/
def municipalInsurerDirectorCouncillorStatusNotRequired (otherwiseEligibleDirector : Prop) : Prop :=
  otherwiseEligibleDirector

/-- C-19, s. 465.13. Contribution increase power after insufficiency finding and opportunity to comment. -/
def municipalInsurerContributionIncreaseOrderAvailable (amfFindsCapitalContributionInsufficient opportunityToCommentGiven : Prop) : Prop :=
  amfFindsCapitalContributionInsufficient ∧ opportunityToCommentGiven

/-- C-19, s. 465.14. Contribution loan bylaw requiring only Minister approval. -/
def municipalContributionLoanBylawGate (bylawOrdersLoanForContribution ministerApproved : Prop) : Prop :=
  bylawOrdersLoanForContribution ∧ ministerApproved

/-- C-19, s. 465.15. Five-year waiting period and AMF authorization. -/
def municipalInsurerMemberWithdrawalAuthorized (authorityAuthorized : Prop) (yearsSinceMembership : Nat) : Prop :=
  5 ≤ yearsSinceMembership ∧ authorityAuthorized

/-- C-19, s. 465.16. Ministerial authorization required for voluntary winding up. -/
def municipalInsurerVoluntaryWindingUpPermitted (ministerAuthorized : Prop) : Prop :=
  ministerAuthorized

/-- C-19, s. 465.17. Exemption from recognized compensation body membership under A-32.1 §89. -/
def municipalInsurerCompensationMembershipExemption (qualifiesAsSubdivisionLegalPerson : Prop) : Prop :=
  qualifiesAsSubdivisionLegalPerson

end QuebecLaw.CitiesAndTowns.Provisions736To770
