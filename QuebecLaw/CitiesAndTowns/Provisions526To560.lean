namespace QuebecLaw.CitiesAndTowns.Provisions526To560

def fineWithinPermitRange (subsequentOffence : Prop)
    (firstMinimum firstMaximum fine : Nat) : Prop :=
  (¬ subsequentOffence ∧ firstMinimum ≤ fine ∧ fine ≤ firstMaximum) ∨
    (subsequentOffence ∧ 2 * firstMinimum ≤ fine ∧ fine ≤ 2 * firstMaximum)

/-- Section 369. Dollar ceilings for ordinary municipal regulatory fines. -/
def ordinaryMunicipalFineCap : Bool → Bool → Nat
  | false, false => 1000
  | false, true => 2000
  | true, false => 2000
  | true, true => 4000


/-- Section 348.4. Interim council suspension and access prohibition, with reasons, supporting copies, filing and effect on notice. -/
def interimSuspensionOrderEffective
    (proceedingUnder348ThreeFirstGround councilOrder reasonedDecision supportingRecordsAttached filedInCourtRecord holderNotified : Prop) : Prop :=
  proceedingUnder348ThreeFirstGround ∧ councilOrder ∧ reasonedDecision ∧ supportingRecordsAttached ∧ filedInCourtRecord ∧ holderNotified

/-- Section 348.5. Nonexclusive relevant public tranquility factors. Model follows French section 348.3 reference. -/
def publicTranquilityFactorMayBeConsidered
    (publicTranquilityAtIssueUnder348ThreeSecondGround qualifyingDisturbanceOrFailureToPreventUnlawfulConduct : Prop) : Prop :=
  publicTranquilityAtIssueUnder348ThreeSecondGround ∧ qualifyingDisturbanceOrFailureToPreventUnlawfulConduct

/-- Section 348.6. Court can restrict permits or access at affected premises up to 12 months with early end helper. -/
def postCancellationRestrictionAvailable
    (courtCancelledPermitCertificateOrAuthorization appliedByCouncil premisesCoveredByCancellation : Prop) (months : Nat) : Prop :=
  courtCancelledPermitCertificateOrAuthorization ∧ appliedByCouncil ∧ premisesCoveredByCancellation ∧ months ≤ 12

/-- Section 348.7. Council or court decision posted at covered premises with penalty notice. -/
def permitDecisionPostingCompliant
    (coveredDecision postedAtPremises postedNoticeOfPenalty : Prop) : Prop :=
  coveredDecision → postedAtPremises ∧ postedNoticeOfPenalty

/-- Section 348.8. Distinct fine ranges and doubling for subsequent offence. -/
def permitViolationFineCompliant
    (continuesProhibitedUse unauthorizedUnexcusedPresence subsequentOffence : Prop) (fineDollars : Nat) : Prop :=
  (continuesProhibitedUse ∧ fineWithinPermitRange subsequentOffence 600 2000 fineDollars) ∨ (unauthorizedUnexcusedPresence ∧ fineWithinPermitRange subsequentOffence 300 1000 fineDollars)

/-- Section 350. Council passes by-laws, resolutions and orders in session. -/
def municipalOrderPassedCompliantly
    (councilPassedInSession : Prop) : Prop :=
  councilPassedInSession

/-- Section 352. Special illegality remedy follows by-law procedural requirements under sections 397–408. -/
def councilOrderSetAsideRouteAvailable
    (coveredCouncilInstrument allegedIllegality routeUnder397Through408Compliant compatibleWithMunicipalTaxationAct : Prop) : Prop :=
  coveredCouncilInstrument ∧ allegedIllegality ∧ routeUnder397Through408Compliant ∧ compatibleWithMunicipalTaxationAct

/-- Section 352.1. Facsimile equivalence in covered municipalities for repeated documents, subject to exclusions for specified originals, copies and extracts. -/
def municipalFacsimileSignatureEffective
    (populationRuleApplies authorizingBylawInForce repeatedlyProducedOrManyCopies officialSignature followsBylaw restrictedOriginalOrAuthentication : Prop) : Prop :=
  populationRuleApplies ∧ authorizingBylawInForce ∧ repeatedlyProducedOrManyCopies ∧ officialSignature ∧ followsBylaw ∧ ¬ restrictedOriginalOrAuthentication

/-- Section 353. Default notice method and place for publication required by law or Council. -/
def requiredCouncilPublicationCompliant
    (lawOrCouncilRequiresPublication exceptionOtherwiseProvided postedInPublicNoticeMannerAndPlace : Prop) : Prop :=
  lawOrCouncilRequiresPublication ∧ ¬ exceptionOtherwiseProvided → postedInPublicNoticeMannerAndPlace

/-- Section 353.1. Subscription service and publication of information documents by by-law. -/
def councilPublicationBylawWithinPower
    (mailSubscriptionsWithRates municipalInformationPublication : Prop) : Prop :=
  mailSubscriptionsWithRates ∨ municipalInformationPublication

/-- Section 354. Return original filed document to producer on request after disposition and acknowledgment. -/
def filedDocumentReturnDue
    (producedAndFiled producerRequests filedQuestionDecided receiptAcknowledged : Prop) : Prop :=
  producedAndFiled ∧ producerRequests ∧ filedQuestionDecided ∧ receiptAcknowledged

/-- Section 355. Equivalent personal notification to clerk elsewhere. -/
def offsiteCouncilNotificationEquivalent
    (noticeNormallyAtCouncilOffice servedOnClerkPersonally : Prop) : Prop :=
  noticeNormallyAtCouncilOffice ∧ servedOnClerkPersonally

/-- Section 356. Four express nullity grounds and separate public copy and disclosure duties. -/
def bylawAvoidsStatedNullityGrounds
    (priorNoticeOfMotion properDraftFilingOrSpecialActCompliance adoptionAtDistinctSitting objectUnchanged : Prop) (daysAfterLaterPreAdoptionSitting : Nat) : Prop :=
  priorNoticeOfMotion ∧ properDraftFilingOrSpecialActCompliance ∧ adoptionAtDistinctSitting ∧ 2 ≤ daysAfterLaterPreAdoptionSitting ∧ objectUnchanged

/-- Section 357. Authentic original and separate approval, publication and certificate requirements. -/
def bylawAuthenticationCompliant
    (signedByPresidingOfficerAtPassing signedByClerk : Prop) : Prop :=
  signedByPresidingOfficerAtPassing ∧ signedByClerk

/-- Section 358. Approval's effect is executory force after commencement, including conditional or partial approval. -/
def approvalRendersExecutoryOnCommencement
    (requiredAuthorityApprovedOrAuthorized bylawOrProceedingInForce portionWithinScopeOfApproval : Prop) : Prop :=
  requiredAuthorityApprovedOrAuthorized ∧ bylawOrProceedingInForce ∧ portionWithinScopeOfApproval

/-- Section 359. Registration of original and attached certified notice, signatures and clerk custody. -/
def bylawRegisterCompliant
    (enteredAtLength mayorSigned clerkCountersigned certifiedPublicationNoticeEntered clerkCustodian : Prop) : Prop :=
  enteredAtLength ∧ mayorSigned ∧ clerkCountersigned ∧ certifiedPublicationNoticeEntered ∧ clerkCustodian

/-- Section 360. Whole-by-law approvals suffice without separate subject approvals. -/
def multiSubjectApprovalSufficient
    (allRequiredApprovalsApplyToBylawAsWhole : Prop) : Prop :=
  allRequiredApprovalsApplyToBylawAsWhole

/-- Section 361. Default commencement date is publication. -/
def defaultBylawCommencementOnPublication
    (published contraryLaw contraryBylawProvision : Prop) : Prop :=
  published ∧ ¬ contraryLaw ∧ ¬ contraryBylawProvision

/-- Section 362. Publication by clerk-signed notice after adoption or final approval with requisite content. -/
def bylawPublicationNoticeCompliant
    (passedAndFinalApprovalIfRequired signedByClerk ordinaryPublication statesObjectDateAndAccessPlace statesEachRequiredApprovalDateAndFact : Prop) : Prop :=
  passedAndFinalApprovalIfRequired ∧ signedByClerk ∧ ordinaryPublication ∧ statesObjectDateAndAccessPlace ∧ statesEachRequiredApprovalDateAndFact

/-- Section 363. Council may additionally publish by-laws in newspapers. -/
def newspaperPublicationPermitted
    (municipalBylaw : Prop) : Prop :=
  municipalBylaw

/-- Section 364. By-law executory until lawful replacement, repeal, annulment or expiry. -/
def bylawRemainsInForce
    (commenced replacedRepealedOrAnnulledByCompetentAuthority expired : Prop) : Prop :=
  commenced ∧ ¬ replacedRepealedOrAnnulledByCompetentAuthority ∧ ¬ expired

/-- Section 365. Approved by-law later amended or repealed with equivalent approval, plus limited pre-approval resolution exception. -/
def amendRepealApprovedBylawCompliant
    (originalWasSubmittedToApproval amendingOrRepealingBylaw approvedInSameManner : Prop) : Prop :=
  originalWasSubmittedToApproval → amendingOrRepealingBylaw ∧ approvedInSameManner

/-- Section 365.1. No fresh approval or authorization for covered consolidation. -/
def consolidationReapprovalUnnecessary
    (consolidatesAtLeastTwoBylaws oneRequiredApprovalOrAuthorization : Prop) : Prop :=
  consolidatesAtLeastTwoBylaws ∧ oneRequiredApprovalOrAuthorization

/-- Section 366. Amending or repealing instrument ordinarily must be by-law. -/
def bylawAmendmentFormCompliant
    (amendsOrRepeals municipalBylawUsed : Prop) : Prop :=
  amendsOrRepeals → municipalBylawUsed

/-- Section 367. Published by-law deemed public law within council jurisdiction without special pleading. -/
def publishedBylawDeemedPublicLaw
    (passedByCouncil published withinCouncilJurisdiction : Prop) : Prop :=
  passedByCouncil ∧ published ∧ withinCouncilJurisdiction

/-- Section 368. Certified and sealed by-law copy received in evidence without independent seal or signature proof. -/
def bylawCopyAdmissible
    (dulyEnacted signedAndCertifiedByClerkOrAccessOfficer municipalitySeal : Prop) : Prop :=
  dulyEnacted ∧ signedAndCertifiedByClerkOrAccessOfficer ∧ municipalitySeal

/-- Section 369. Fine ceiling by offender type and conviction history when law supplies no penalty. -/
def ordinaryMunicipalFineCapCompliant
    (penaltyAlreadyProvidedByLaw coveredRegulatoryOffence bylawSetsFine : Prop) (legalPerson repeatConviction : Bool) (fixedOrMaximumFineDollars : Nat) : Prop :=
  ¬ penaltyAlreadyProvidedByLaw ∧ coveredRegulatoryOffence ∧ bylawSetsFine ∧ fixedOrMaximumFineDollars ≤ ordinaryMunicipalFineCap legalPerson repeatConviction

/-- Section 348.4. An effective interim order continues pending court determination
unless the court orders otherwise. -/
def interimOrderContinues (effectiveOrder courtDeterminedCancellation courtOrderedOtherwise :
    Prop) : Prop :=
  effectiveOrder ∧ ¬ courtDeterminedCancellation ∧ ¬ courtOrderedOtherwise

/-- Section 348.6. A changed activity or use may justify earlier lifting. -/
def earlyEndOfPostCancellationRestrictionAvailable (changeOfActivityOrUse
    councilFindsChangeJustifiesEarlyEnd : Prop) : Prop :=
  changeOfActivityOrUse ∧ councilFindsChangeJustifiesEarlyEnd

/-- Section 356. Public access and disclosure duties outside the enumerated express nullity grounds. -/
def bylawPublicDisclosureCompliant (copiesAvailablePromptlyAndAtAdoptionSitting
    objectAndDifferencesStated involvesExpenditure expenditureAndFinancingDisclosed :
    Prop) : Prop :=
  copiesAvailablePromptlyAndAtAdoptionSitting ∧ objectAndDifferencesStated ∧
    (involvesExpenditure → expenditureAndFinancingDisclosed)

/-- Section 357. Required approvals precede both publication and commencement. -/
def bylawPublicationApprovalGate (requiresApproval allRequiredApprovalsReceived
    mayorAndClerkCertificateWithApprovalDates : Prop) : Prop :=
  requiresApproval → allRequiredApprovalsReceived ∧ mayorAndClerkCertificateWithApprovalDates

/-- Section 365. The exception applies before approval and preserves object and ratepayer charges. -/
def preApprovalAmendmentByResolutionAllowed (requiresListedExternalApproval notYetApproved
    councilResolution increasesRatepayerCharges changesObject : Prop) : Prop :=
  requiresListedExternalApproval ∧ notYetApproved ∧ councilResolution ∧
    ¬ increasesRatepayerCharges ∧ ¬ changesObject

end QuebecLaw.CitiesAndTowns.Provisions526To560
