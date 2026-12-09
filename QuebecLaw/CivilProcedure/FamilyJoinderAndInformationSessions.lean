namespace QuebecLaw.CivilProcedure

def article412PatrimonialClaimMayBeJoined
    (custodyOrParentalSupportApplication betweenParents formerDeFactoSpouses
      concernsPatrimonialRightsFromCommonLife partitionsParentalUnionPatrimony : Bool) :
    Bool :=
  custodyOrParentalSupportApplication && betweenParents && formerDeFactoSpouses &&
    concernsPatrimonialRightsFromCommonLife && !partitionsParentalUnionPatrimony

def article412_1ContributionClaimMayBeJoined
    (childBornAsResultOfAssault claimOrContestChildFiliation victimClaimsSupportForChildNeeds :
      Bool) : Bool :=
  childBornAsResultOfAssault && claimOrContestChildFiliation && victimClaimsSupportForChildNeeds

def article412_1DeprivationApplicationMayBeJoined
    (childBornAsResultOfAssault claimFiliationWithPersonWhoCommittedAssault
      seeksDeprivationOfThatPersonsAuthority : Bool) : Bool :=
  childBornAsResultOfAssault && claimFiliationWithPersonWhoCommittedAssault &&
    seeksDeprivationOfThatPersonsAuthority

def article413PropertyStatementRequired (partitionOfFamilyOrParentalUnionPatrimonySought :
    Bool) : Bool :=
  partitionOfFamilyOrParentalUnionPatrimonySought

def article413ClaimantsFinancialFilingRequirementsMet
    (seeksSupportForSelf statementAndBalanceSheetFiled : Bool) (daysBeforePresentation : Nat) :
    Bool :=
  !seeksSupportForSelf || (statementAndBalanceSheetFiled && decide (10 ≤ daysBeforePresentation))

def article413DefendantsFinancialFilingRequirementsMet
    (admitsMeansToPay statementAndBalanceSheetFiled : Bool) (daysBeforePresentation : Nat) :
    Bool :=
  admitsMeansToPay || (statementAndBalanceSheetFiled && decide (5 ≤ daysBeforePresentation))

def article414AffidavitCountAllowed (plaintiff defendantUsesAffidavit authorizedByCourt : Bool)
    (count : Nat) : Bool :=
  let ordinaryLimit := if plaintiff && defendantUsesAffidavit then 2 else 1
  authorizedByCourt || decide (count ≤ ordinaryLimit)

def article415AgreementReviewConditionsMet
    (allPartiesConsentedFreely sufficientlyProtectsPartiesAndChildrensInterestsAndRights : Bool) :
    Bool :=
  allPartiesConsentedFreely && sufficientlyProtectsPartiesAndChildrensInterestsAndRights

def article416CourtMayOrderProvisionForCosts (circumstancesWarrant : Bool) : Bool :=
  circumstancesWarrant

inductive FamilySessionCertificate where
  | priorDisputeParticipation
  | recognizedDomesticViolenceAssistance
  | other
  deriving DecidableEq, Repr

def article417ExemptionCertificateQualifies (filed : Bool)
    (certificate : FamilySessionCertificate) : Bool :=
  filed && certificate != .other

inductive FamilySessionTrialRoute where
  | mayProceedOrdinarily
  | sessionRequiredBeforeTrial
  | mayProceedWithThreeMonthParticipationOrder
  | mayProceedWithoutParticipationOrder
  deriving DecidableEq, Repr

def article417TrialRoute
    (coveredDispute allPartiesParticipated remainingPartiesExempt
      courtRequiresExemptPartiesToParticipate exceptionalCircumstances
      followUpOrderInappropriate : Bool) : FamilySessionTrialRoute :=
  if !coveredDispute || allPartiesParticipated ||
      (remainingPartiesExempt && !courtRequiresExemptPartiesToParticipate) then
    .mayProceedOrdinarily
  else if !exceptionalCircumstances then .sessionRequiredBeforeTrial
  else if followUpOrderInappropriate then .mayProceedWithoutParticipationOrder
  else .mayProceedWithThreeMonthParticipationOrder

structure FamilySessionTopics where
  parentingIssues : Bool
  effectsOnChildren : Bool
  parentalResponsibilities : Bool
  naturePurposeAndProcessOfMediation : Bool
  selectionOfMediator : Bool

def article418RequiredTopicsCovered (topics : FamilySessionTopics) : Bool :=
  topics.parentingIssues && topics.effectsOnChildren && topics.parentalResponsibilities &&
    topics.naturePurposeAndProcessOfMediation && topics.selectionOfMediator

inductive Article419MediatorComposition where
  | exactlyOneLegalProfessional
  | atLeastOneLegalProfessional
  deriving DecidableEq, Repr

def article419GroupSessionCompliant (reading : Article419MediatorComposition)
    (groupSetting separateSessionPreferenceRespected certificateIssuedByFamilyMediationService :
      Bool) (certifiedMediators legalProfessionalsAmongMediators : Nat) : Bool :=
  groupSetting && separateSessionPreferenceRespected &&
    certificateIssuedByFamilyMediationService && certifiedMediators == 2 &&
    match reading with
    | .exactlyOneLegalProfessional => legalProfessionalsAmongMediators == 1
    | .atLeastOneLegalProfessional => decide (1 ≤ legalProfessionalsAmongMediators ∧
        legalProfessionalsAmongMediators ≤ certifiedMediators)

end QuebecLaw.CivilProcedure
