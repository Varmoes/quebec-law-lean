namespace QuebecLaw.MunicipalCode.Provisions901To945


/-- Section 689. Annulment for illegality with costs against municipality. -/
def municipalInstrumentAnnulmentAvailable
    (coveredMunicipalInstrumentOrOfficerAct illegal : Prop) : Prop :=
  coveredMunicipalInstrumentOrOfficerAct ∧ illegal

/-- Section 690. Interested party judicial review filing, initial $50 security and possible court increase. -/
def municipalAnnulmentFilingCompliant
    (interestedParty judicialReviewApplication securityDepositedWithCourtClerk : Prop) (initialDepositCents : Nat) : Prop :=
  interestedParty ∧ judicialReviewApplication ∧ securityDepositedWithCourtClerk ∧ initialDepositCents = 5000

/-- Section 691. Merits appeal, 30-day deadline and judgment remedies, with interlocutory rulings addressed on appeal of merits. -/
def finalAnnulmentJudgmentAppealTimely
    (appealFromMeritsJudgment toCourtOfAppeal : Prop) (elapsedDays : Nat) : Prop :=
  appealFromMeritsJudgment ∧ toCourtOfAppeal ∧ elapsedDays ≤ 30

/-- Section 692. Three-month statutory prescription subject to Municipal Taxation Act. -/
def annulmentRecoursePrescribed
    (subjectToArticle689 noMunicipalTaxationOverride threeMonthsFromPassingAcquired : Prop) : Prop :=
  subjectToArticle689 ∧ noMunicipalTaxationOverride ∧ threeMonthsFromPassingAcquired

/-- Section 693. Bailiff auction of qualifying movables and ten-day vehicle abandonment rule. -/
def municipallyHeldMovableAuctionAllowed
    (bailiffAuction civilCodeNoticesGiven lostOrForgottenUnclaimedSixtyDays heldMovableUnderCcq943 ownerlessCollectedInTerritory : Prop) : Prop :=
  bailiffAuction ∧ civilCodeNoticesGiven ∧ (lostOrForgottenUnclaimedSixtyDays ∨ heldMovableUnderCcq943 ∨ ownerlessCollectedInTerritory)

/-- Section 694. Special superintendent required after qualifying application by ten interested persons. -/
def constitutedRentSuperintendentAppointmentDue
    (requestConcernsRedemptionOfRentsOnLocalLand : Prop) (interestedApplicants : Nat) : Prop :=
  requestConcernsRedemptionOfRentsOnLocalLand ∧ 10 ≤ interestedApplicants

/-- Section 695. Sworn superintendent's public meeting and notice. -/
def constitutedRentMeetingCompliant
    (superintendentSworn calledPublicMeeting fixedTimeAndPlace publicNoticeGiven heldAndPresided : Prop) : Prop :=
  superintendentSworn ∧ calledPublicMeeting ∧ fixedTimeAndPlace ∧ publicNoticeGiven ∧ heldAndPresided

/-- Section 696. Feasibility determines procès-verbal or reasons in report. -/
def constitutedRentAssessmentCompliant
    (financingFeasibleAtFixedRate preparedProcesVerbal reportGivesReasons : Prop) : Prop :=
  (financingFeasibleAtFixedRate → preparedProcesVerbal) ∧ (¬ financingFeasibleAtFixedRate → reportGivesReasons)

/-- Section 697. Six required topics, instalment ceiling and minimum one-percent sinking fund. -/
def constitutedRentProcesVerbalCompliant
    (namesRatepayers describesRentAndLots statesTotalAndCosts designatesAttorney specifiesInstalments describesBondsAndRedemption : Prop) (instalment priorRentAmount sinkingFundBasisPoints : Nat) : Prop :=
  namesRatepayers ∧ describesRentAndLots ∧ statesTotalAndCosts ∧ designatesAttorney ∧ specifiesInstalments ∧ describesBondsAndRedemption ∧ instalment ≤ priorRentAmount ∧ 100 ≤ sinkingFundBasisPoints

/-- Section 698. Collection method and remuneration in procès-verbal. -/
def constitutedRentCollectionTermsCompliant
    (specifiesInstalmentCollectionMethod specifiesCollectionOfficerRemuneration : Prop) : Prop :=
  specifiesInstalmentCollectionMethod ∧ specifiesCollectionOfficerRemuneration

/-- Section 699. Council may homologate, amend or reject following public notice. -/
def councilRentProcesVerbalDispositionAvailable
    (clerkTreasurerPublishedNoticeOfExaminationTimeAndPlace : Prop) : Prop :=
  clerkTreasurerPublishedNoticeOfExaminationTimeAndPlace

/-- Section 700. Incorporates Chapters I and II of Title XXVI. -/
def rentBorrowingFollowsTitleTwentySix
    (loanOrBondIssueUnderThisTitle : Prop) : Prop :=
  loanOrBondIssueUnderThisTitle

/-- Section 701. Legal municipal subrogation to covered proprietary rights. -/
def municipalRentSubrogationApplies
    (rightsOfSeigniorOrConstitutedRentProprietor : Prop) : Prop :=
  rightsOfSeigniorOrConstitutedRentProprietor

/-- Section 702. Issue necessary municipal bonds for local rent capital redemption. -/
def municipalRentBondPurposeAllowed
    (bondsNeededToRedeemCapitalOfLocalConstitutedRents : Prop) : Prop :=
  bondsNeededToRedeemCapitalOfLocalConstitutedRents

/-- Section 703. Instalments only from interested ratepayers, no tax on nonbenefiting property, municipality remains liable. -/
def rentRedemptionChargeCompliant
    (isInterestedRatepayer benefitedPropertyIfTaxed municipalityRemainsResponsible : Prop) : Prop :=
  isInterestedRatepayer ∧ benefitedPropertyIfTaxed ∧ municipalityRemainsResponsible

/-- Section 704. Municipal pension plan authority, integrated resolution route and staff beneficiaries. -/
def municipalPensionAuthorizationCompliant
    (bylawOrAuthorizedResolution eligibleOfficersOrEmployees establishingMaintainingOrParticipating : Prop) : Prop :=
  bylawOrAuthorizedResolution ∧ eligibleOfficersOrEmployees ∧ establishingMaintainingOrParticipating

/-- Section 705. Integration of eligible related employee body, majority and terms. -/
def relatedBodyEmployeesPensionIntegrationAllowed
    (mandataryOrCoveredSupramunicipalBody requestsByResolution employeeMajorityApproved termsInIntegratingInstrument : Prop) : Prop :=
  mandataryOrCoveredSupramunicipalBody ∧ requestsByResolution ∧ employeeMajorityApproved ∧ termsInIntegratingInstrument

/-- Section 706. Employee majority approval, certified representation route and specified stabilization amendments. -/
def pensionPlanApprovalGate
    (planEstablished requiredEmployeeMajorityApproval qualifyingStabilizationFundAmendment : Prop) : Prop :=
  planEstablished ∧ ¬ qualifyingStabilizationFundAmendment → requiredEmployeeMajorityApproval

/-- Section 707. Employee-requested transfer on reemployment, except plans subject to R-15.1. -/
def municipalBenefitTransferAvailable
    (employeeOrOfficer requestsTransfer newMunicipalEmployerOffersBenefits accumulatedBenefits supplementalPensionPlanApplies : Prop) : Prop :=
  employeeOrOfficer ∧ requestsTransfer ∧ newMunicipalEmployerOffersBenefits ∧ accumulatedBenefits ∧ ¬ supplementalPensionPlanApplies

/-- Section 708. Group and liability insurance for employee classes. -/
def municipalEmployeeInsuranceAllowed
    (bylawOrAuthorizedResolution coveredEmployeeClass eligibleGroupOrLiabilityInsurance : Prop) : Prop :=
  bylawOrAuthorizedResolution ∧ coveredEmployeeClass ∧ eligibleGroupOrLiabilityInsurance

/-- Section 709. Municipal redemption of accumulated sick leave under authorizing instrument. -/
def sickDayRedemptionAllowed
    (bylawOrAuthorizedResolution employeesOrOfficers accumulatedSickDays : Prop) : Prop :=
  bylawOrAuthorizedResolution ∧ employeesOrOfficers ∧ accumulatedSickDays

/-- Section 710. Regional retirement fund agreement for eligible local staff. -/
def regionalRetirementFundAgreementAllowed
    (agreementBetweenRcmAndIncludedLocalMunicipality benefitsLocalOfficersOrEmployees compliesWithTitle : Prop) : Prop :=
  agreementBetweenRcmAndIncludedLocalMunicipality ∧ benefitsLocalOfficersOrEmployees ∧ compliesWithTitle

/-- Section 711. Active council member enrollment and same-type protection, with former member helper. -/
def councilMemberInsuranceParticipationAllowed
    (memberStillInOffice sameConditionsAsEmployees insuresCouncilMembersExclusively employeesBenefitFromSameType : Prop) : Prop :=
  memberStillInOffice ∧ sameConditionsAsEmployees ∧ (insuresCouncilMembersExclusively → employeesBenefitFromSameType)

/-- Section 711.0.1. Association group insurance participation and prior tender route, with restricted application of C-65.01. -/
def associationInsuranceParticipationAllowed
    (bylawOrAuthorizedResolution eligibleAssociationPolicyholder coveredInsuranceType coversCouncilMembers employeesBenefitFromSameType premiumShareTerms : Prop) : Prop :=
  bylawOrAuthorizedResolution ∧ eligibleAssociationPolicyholder ∧ coveredInsuranceType ∧ (coversCouncilMembers → employeesBenefitFromSameType) ∧ premiumShareTerms

/-- Section 711.1. Resolution alternative for articles 704–706, 708, 709, 711 and 711.0.1. -/
def resolutionMayExerciseListedBenefitsPowers
    (powerUnderListedArticles exercisedByResolution : Prop) : Prop :=
  powerUnderListedArticles ∧ exercisedByResolution

/-- Section 711.2. Joint incorporation application with exclusive damage insurance object. -/
def municipalInsurerFormationApplicationAllowed
    (jointApplicationByLocalMunicipalities filedWithMinister exclusiveDamageInsuranceForEligibleBeneficiaries : Prop) : Prop :=
  jointApplicationByLocalMunicipalities ∧ filedWithMinister ∧ exclusiveDamageInsuranceForEligibleBeneficiaries

/-- Section 711.3. By-law of each applicant approves agreement and filing. -/
def municipalInsurerApplicationBylawsCompliant
    (everyApplicantCouncilAdoptedBylaw approvesAgreement authorizesFiling : Prop) : Prop :=
  everyApplicantCouncilAdoptedBylaw ∧ approvesAgreement ∧ authorizesFiling

/-- Section 711.4. Seven agreement requirements and names governed by S-31.1. -/
def municipalInsurerAgreementCompliant
    (eligibleName namesApplicants headOfficeInQuebec proposedClasses statedFirstDirectors contributionRules compatibleOperationsAndMembershipRules : Prop) : Prop :=
  eligibleName ∧ namesApplicants ∧ headOfficeInQuebec ∧ proposedClasses ∧ statedFirstDirectors ∧ contributionRules ∧ compatibleOperationsAndMembershipRules

/-- Section 711.5. Business plan, three-year or longer projections and directors' résumés. -/
def municipalInsurerAttachmentsCompliant
    (developmentPlan attachedProjectionsWithAssumptions resumesForEachDirector : Prop) (projectedYears : Nat) : Prop :=
  developmentPlan ∧ attachedProjectionsWithAssumptions ∧ resumesForEachDirector ∧ 3 ≤ projectedYears

/-- Section 711.6. Minister or AMF can request necessary evaluation material. -/
def municipalInsurerSupplementalRequestAllowed
    (requestedByMinisterOrAmf consideredNecessaryForEvaluation : Prop) : Prop :=
  requestedByMinisterOrAmf ∧ consideredNecessaryForEvaluation

/-- Section 711.7. Favourable AMF advice and compliant name before ministerial request. -/
def municipalInsurerPatentRequestAllowed
    (amfFinancialViabilityAdvice nameCompliesWithStatutoryRequirements ministerRequestsIssuance : Prop) : Prop :=
  amfFinancialViabilityAdvice ∧ nameCompliesWithStatutoryRequirements ∧ ministerRequestsIssuance

/-- Section 711.8. Incorporates on issuance of letters patent. -/
def municipalInsurerConstituted
    (lettersPatentIssued : Prop) : Prop :=
  lettersPatentIssued

/-- Section 711.9. Two-thirds member ratification and ministerial request for supplementary letters. -/
def supplementaryMunicipalInsurerPatentsAllowed
    (ministerRequested namePassesAdaptedGate : Prop) (membersApproving allMembers : Nat) : Prop :=
  ministerRequested ∧ namePassesAdaptedGate ∧ 0 < allMembers ∧ membersApproving ≤ allMembers ∧ 2 * allMembers ≤ 3 * membersApproving

/-- Section 711.10. AMF correction or cancellation only absent adverse claim. -/
def municipalInsurerPatentCorrectionAllowed
    (misnomerMisdescriptionOrClericalError adverseClaim : Prop) : Prop :=
  misnomerMisdescriptionOrClericalError ∧ ¬ adverseClaim

/-- Section 711.10.1. Adapted Business Corporations Act name remedy. -/
def municipalInsurerNamingRemedyAvailable
    (nameOfCoveredLegalPerson adaptedSection25OfS311Applies : Prop) : Prop :=
  nameOfCoveredLegalPerson ∧ adaptedSection25OfS311Applies

/-- Section 711.10.2. Public body under A-2.1 regardless of municipal council majority on board. -/
def municipalInsurerDeemedPublicBody
    (coveredMunicipalInsurer : Prop) : Prop :=
  coveredMunicipalInsurer

/-- Section 711.11. Deemed mutual company's special restrictions, patrimony distribution and exemptions. -/
def municipalInsurerMutualCompanyRulesCompliant
    (exclusiveObject noCapitalStock titleOnlyPatentAmendments noContinuationOrMergerWithMutual : Prop) : Prop :=
  exclusiveObject ∧ noCapitalStock ∧ titleOnlyPatentAmendments ∧ noContinuationOrMergerWithMutual

/-- Section 711.12. Two investment routes under Civil Code and Code. -/
def municipalInsurerInvestmentAllowed
    (civilCodePresumedSound withinSecondParagraphOf203 : Prop) : Prop :=
  civilCodePresumedSound ∨ withinSecondParagraphOf203

/-- Article 693. A motorless or ruinous vehicle in public is deemed ownerless
if left unclaimed for the required ten days. -/
def vehicleDeemedAbandoned (motorlessOrRuinous leftInPublicPlace unclaimed : Prop)
    (elapsedDays : Nat) : Prop :=
  motorlessOrRuinous ∧ leftInPublicPlace ∧ unclaimed ∧ 10 ≤ elapsedDays

/-- Article 711. A former member must receive an eligible retirement pension
and pay the entire premium, under an authorizing instrument. -/
def formerCouncillorInsuranceAllowed (servedDuringSpecifiedPeriod eligibleCouncilPension
    authorizingInstrument paysFullPremium : Prop) : Prop :=
  servedDuringSpecifiedPeriod ∧ eligibleCouncilPension ∧ authorizingInstrument ∧ paysFullPremium

/-- Article 711.0.1. Subsequent participation needs advance inclusion and equal treatment. -/
def joinExistingAssociationPolicyAllowed (eligibleParticipation providedForInCallForTenders
    allTenderersTreatedEqually : Prop) : Prop :=
  eligibleParticipation ∧ providedForInCallForTenders ∧ allTenderersTreatedEqually

/-- Article 711.11. The winding-up share is proportional to three-year payments. -/
def municipalInsurerRemainingPropertyShare (memberDuringThreePrecedingYears : Prop)
    (paidByMember totalEligiblePayments remainingProperty share : Nat) : Prop :=
  memberDuringThreePrecedingYears ∧ 0 < totalEligiblePayments ∧
    paidByMember ≤ totalEligiblePayments ∧
    share * totalEligiblePayments = paidByMember * remainingProperty

end QuebecLaw.MunicipalCode.Provisions901To945
