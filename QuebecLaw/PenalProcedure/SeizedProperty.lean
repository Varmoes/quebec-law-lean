/-! Partial Code of Penal Procedure rules for seized property and associated records. -/
namespace QuebecLaw.PenalProcedure.SeizedProperty

inductive InterimRecipient where
  | objector | prosecutor | seizingOfficer
  deriving DecidableEq

def recipientByProceedingStatus (proceedingsInstituted : Bool) : InterimRecipient :=
  if proceedingsInstituted then .prosecutor else .seizingOfficer

inductive ConfidentialityFinding where
  | allConfidential | noneConfidential | someConfidential
  deriving DecidableEq

def confidentialityDisposition (finding : ConfidentialityFinding)
    (proceedingsInstituted : Bool) : InterimRecipient :=
  if finding = .allConfidential then .objector else recipientByProceedingStatus proceedingsInstituted

def copyOfSeizedThingAvailable (inspectionAuthorized prescribedFeesPaid : Prop) : Prop :=
  inspectionAuthorized ∧ prescribedFeesPaid

inductive PublicSearchRecord where
  | warrantAndWrittenStatement | telewarrantAndOralRecord | reasonsForWarrantlessSearch
  | executionReport | seizureMinutes
  deriving DecidableEq

def ongoingInvestigationRestrictionCanContinue (submittedInEvidence : Prop) : Prop :=
  ¬ submittedInEvidence

def sealedCustodyCompliant (sealedUnlessOrderProvidesOtherwise courtOrAuthorizedCustody
    disposedOfOnlyUnderJudicialTerms : Prop) : Prop :=
  sealedUnlessOrderProvidesOtherwise ∧ courtOrAuthorizedCustody ∧ disposedOfOnlyUnderJudicialTerms

def alterationOrTerminationForumAllowed (issuingJudge judgeOfProspectiveTrialCourt : Prop) :
    Prop := issuingJudge ∨ judgeOfProspectiveTrialCourt

inductive StatutoryCustodian where
  | seizingOfficer | clerk
  deriving DecidableEq

def saleCompletionCompliant (judicialTermsFollowed proceedsDepositedInBureau : Prop) : Prop :=
  judicialTermsFollowed ∧ proceedsDepositedInBureau

/-- Section 131. Imminent danger can support emergency disposal and triggers prompt reporting. -/
def imminentDangerDisposalCompliant (imminentDanger promptJudgeReport
    promptNoticeToPersonSeizedFromAndKnownRightsHolders : Prop) : Prop :=
  imminentDanger ∧ promptJudgeReport ∧ promptNoticeToPersonSeizedFromAndKnownRightsHolders

def furtherRetentionExtensionEligible (appliedBeforeFirstExtensionExpires
    superiorCourtOfFirstOrderDistrict necessityShownFromComplexityOrDifficulty priorNotice :
    Prop) : Prop :=
  appliedBeforeFirstExtensionExpires ∧ superiorCourtOfFirstOrderDistrict ∧
    necessityShownFromComplexityOrDifficulty ∧ priorNotice

inductive TransferRecipient where
  | revenueMinister | financeMinister | consolidatedRevenueFund
  deriving DecidableEq

def forfeitureDestinationUnderDefaultRule (soldBeforeOrder : Bool) : TransferRecipient :=
  if soldBeforeOrder then .consolidatedRevenueFund else .revenueMinister

def unknownRecipientTransferDestination (saleProceeds : Bool) : TransferRecipient :=
  if saleProceeds then .financeMinister else .revenueMinister

def ordinaryDispositionForum (hasWarrantJurisdictionWhereHeldOrHeldBeforeSale : Prop) :
    Prop := hasWarrantJurisdictionWhereHeldOrHeldBeforeSale

def section137AlternativeForum (qualifyingPlea judicialDistrictUnderSection187 : Prop) : Prop :=
  qualifyingPlea ∧ judicialDistrictUnderSection187


/-- Section 118. Eligible confidentiality applicant, competent judge and one clear day’s notice served within fifteen days. -/
def confidentialityApplicationNoticeCompliant
    (daysAfterClerkReceived clearDaysBeforeApplication : Nat) (eligibleApplicant competentJudge allRequiredPersonsServed : Prop) : Prop :=
  eligibleApplicant ∧ competentJudge ∧ daysAfterClerkReceived ≤ 15 ∧ 1 ≤ clearDaysBeforeApplication ∧ allRequiredPersonsServed

/-- Section 119. Private hearing and necessary safeguards, with judicial examination and evidence powers. -/
def confidentialityHearingCompliant
    (inCamera necessaryConfidentialityMeasuresTaken : Prop) : Prop :=
  inCamera ∧ necessaryConfidentialityMeasuresTaken

/-- Section 120. Full protection returns item to objector, no protection returns it to prosecutor or seizing officer, partial protection allows return after excision and delivery to objector. -/
def confidentialityOrderDispositionCompliant
    (finding : ConfidentialityFinding) (proceedingsInstituted : Bool) (recipient : InterimRecipient) (confidentialPartRemovedAndReturnedToObjector : Prop) : Prop :=
  recipient = confidentialityDisposition finding proceedingsInstituted ∧ (finding = .someConfidential → confidentialPartRemovedAndReturnedToObjector)

/-- Section 121. Decision executable after fifteen days or waiver. -/
def confidentialityDecisionExecutable
    (elapsedDays : Nat) (partiesWaived : Prop) : Prop :=
  15 ≤ elapsedDays ∨ partiesWaived

/-- Section 122. Interested person inspection with judicial authorization and one clear-day notice. Copying requires costs. -/
def interestedPersonMayExamine
    (clearDaysBefore : Nat) (interest competentJudgeAuthorized custodianAndProsecutorServed : Prop) : Prop :=
  interest ∧ competentJudgeAuthorized ∧ 1 ≤ clearDaysBefore ∧ custodianAndProsecutorServed

/-- Section 123. Public examination of the five statutory categories after search absent restriction. -/
def searchRecordAvailableForPublicInspection
    (searchPerformed accessRestricted : Prop) (_ : PublicSearchRecord) : Prop :=
  searchPerformed ∧ ¬ accessRestricted

/-- Section 124. Necessity and public-access balancing, with tailored terms, sealing and review. -/
def accessRestrictionJudicialGateMet
    (qualifyingApplicant restrictionNecessary judicialFindingPrejudiceOrUnlawfulUse riskOutweighsAccess : Prop) : Prop :=
  qualifyingApplicant ∧ restrictionNecessary ∧ judicialFindingPrejudiceOrUnlawfulUse ∧ riskOutweighsAccess

/-- Section 125. Conditional access or temporary or permanent restrictions for life or safety risks, with notice for third-party applicants. -/
def safetyOrderApplicationCompliant
    (riskToLifeOrSafety qualifyingDocument applicationByThirdParty : Prop) (clearDaysNotice : Nat) (servedExecutorAndProsecutorAsApplicable : Prop) : Prop :=
  riskToLifeOrSafety ∧ qualifyingDocument ∧ (applicationByThirdParty → 1 ≤ clearDaysNotice ∧ servedExecutorAndProsecutorAsApplicable)

/-- Section 126. Discretionary privacy conditions or temporary prohibition, preserving named actors’ access and ending by admission into evidence. -/
def privacyAccessOrderCompliant
    (clearDaysNotice : Nat) (interestedApplicant justiceAndPrivacyConsidered protectedActorsAccessPreserved expiresByEvidenceIfTemporary executorAndProsecutorServedAsApplicable : Prop) : Prop :=
  interestedApplicant ∧ justiceAndPrivacyConsidered ∧ protectedActorsAccessPreserved ∧ expiresByEvidenceIfTemporary ∧ 1 ≤ clearDaysNotice ∧ executorAndProsecutorServedAsApplicable

/-- Section 127. Issuing judge or court with prospective jurisdiction, plus minutes-only alternative. -/
def accessApplicationForumAllowed
    (judgeIssuedAuthorization courtMayHearResultingProceeding minutesOfSeizureOnly judgeOfDuplicateFilingDistrictWithWarrantJurisdiction : Prop) : Prop :=
  judgeIssuedAuthorization ∨ courtMayHearResultingProceeding ∨ (minutesOfSeizureOnly ∧ judgeOfDuplicateFilingDistrictWithWarrantJurisdiction)

/-- Section 128. Sections 124–127 apply to two specified records, with district where statement filed available. -/
def accessRulesApplyToWarrantlessSearchRecords
    (searchWithoutWarrantOrTelewarrant : Prop) (record : PublicSearchRecord) : Prop :=
  searchWithoutWarrantOrTelewarrant ∧ (record = .reasonsForWarrantlessSearch ∨ record = .seizureMinutes)

/-- Section 128.1. Superior Court review in decision district and one clear-day notice to first-instance parties. -/
def accessReviewApplicationCompliant
    (clearDaysBefore : Nat) (decisionUnderSpecifiedProvisions superiorCourtOfDecisionDistrict firstInstancePartiesServed : Prop) : Prop :=
  decisionUnderSpecifiedProvisions ∧ superiorCourtOfDecisionDistrict ∧ 1 ≤ clearDaysBefore ∧ firstInstancePartiesServed

/-- Section 129. Seizing officer initially, clerk on admission into evidence. Custodian must arrange preservation. -/
def custodyCompliant
    (submittedInEvidence : Bool) (custodian : StatutoryCustodian) (preservationEnsured : Prop) : Prop :=
  preservationEnsured ∧ custodian = (if submittedInEvidence then .clerk else .seizingOfficer)

/-- Section 130. Judicially authorized sale on specified ground, with notice or judicial waiver for imminent deterioration. -/
def judicialSaleEligible
    (perishableOrRapidDepreciation custodianApplied imminentDeterioration judgeWaivedNotice servedPersonAndClaimants : Prop) (clearDaysBefore : Nat) : Prop :=
  perishableOrRapidDepreciation ∧ custodianApplied ∧ ((imminentDeterioration ∧ judgeWaivedNotice) ∨ (1 ≤ clearDaysBefore ∧ servedPersonAndClaimants))

/-- Section 131. Serious danger allows judicial permission, with separate imminent-danger and reporting rules. -/
def judicialDestructionEligible
    (seriousDanger custodianApplied allRequiredRecipientsServed : Prop) (clearDaysBefore : Nat) : Prop :=
  seriousDanger ∧ custodianApplied ∧ allRequiredRecipientsServed ∧ 1 ≤ clearDaysBefore

/-- Section 132. Ninety-day retention limit except prosecution or enumerated grounds. -/
def originalRetentionAllowed
    (daysSinceSeizure : Nat) (proceedingsInstituted exceptionUnderSections133Through137 : Prop) : Prop :=
  daysSinceSeizure ≤ 90 ∨ proceedingsInstituted ∨ exceptionUnderSections133Through137

/-- Section 133. Initial extension before expiry and at most one year from seizure. Later extension requires specified Superior Court and timely filing. -/
def firstRetentionExtensionEligible
    (appliedBeforeNinetyDayExpiry endsWithinOneYearOfSeizure necessityShownFromComplexityOrDifficulty priorNoticeToAllEntitled : Prop) : Prop :=
  appliedBeforeNinetyDayExpiry ∧ endsWithinOneYearOfSeizure ∧ necessityShownFromComplexityOrDifficulty ∧ priorNoticeToAllEntitled

/-- Section 134. Prompt return on notice, expiry or enforceable return order. -/
def promptReturnRequired
    (noProceedingsOrNoEvidenceNotice retentionExpired executableReturnOrder : Prop) : Prop :=
  noProceedingsOrNoEvidenceNotice ∨ retentionExpired ∨ executableReturnOrder

/-- Section 135. Otherwise returnable item may be retained for proved possession dispute, or recipient designated if dispute unproved. -/
def possessionDisputeDecisionAllowed
    (otherwiseReturnable eligibleApplicant requiredPersonsNotified : Prop) : Prop :=
  otherwiseReturnable ∧ eligibleApplicant ∧ requiredPersonsNotified

/-- Section 136. Judicial retention and custody for another proceeding with notice and terms. -/
def otherProceedingRetentionEligible
    (otherwiseReturnable requiredInOtherProceeding eligibleApplicant personSeizedFromAndOtherEligibleApplicantsNotified : Prop) : Prop :=
  otherwiseReturnable ∧ requiredInOtherProceeding ∧ eligibleApplicant ∧ personSeizedFromAndOtherEligibleApplicantsNotified

/-- Section 137. Forfeiture on established unlawful possession, otherwise identify proper recipient. Specifies government disposition subject to special rules. -/
def forfeitureRequired
    (unlawfulPossessionPreventsReturn appliedBySeizingOfficerOrProsecutor statutoryNoticeProvided : Prop) : Prop :=
  unlawfulPossessionPreventsReturn ∧ appliedBySeizingOfficerOrProsecutor ∧ statutoryNoticeProvided

/-- Section 138. Judicial return where claimant entitled and justice and statutory retention or forfeiture permit. -/
def returnOnClaimRequired
    (claimantEntitled justiceNotHindered retentionOrForfeitureNotRequired allRequiredPersonsNotified : Prop) : Prop :=
  claimantEntitled ∧ justiceNotHindered ∧ retentionOrForfeitureNotRequired ∧ allRequiredPersonsNotified

/-- Section 139. Return to entitled person or judicial ministerial transfer if unknown or untraceable. -/
def unknownRecipientTransferMayBeOrdered
    (entitledPersonUnknownOrUntraceable seizingOfficerOrProsecutorApplied : Prop) : Prop :=
  entitledPersonUnknownOrUntraceable ∧ seizingOfficerOrProsecutorApplied

/-- Section 140. Return or forfeiture order executable after thirty days or waiver. -/
def returnOrForfeitureOrderExecutable
    (elapsedDays : Nat) (partiesWaived : Prop) : Prop :=
  30 ≤ elapsedDays ∨ partiesWaived

/-- Section 141. Rules for district and qualifying pleas, with special judicial authority for ordering return of evidence pending judgment. -/
def seizureDispositionJurisdiction
    (warrantJurisdictionWhereHeldOrHeldBeforeSale qualifyingSection137PleaAndDistrict : Prop) (evidentiaryPropertyReturnPendingJudgment : Bool) (judgeResponsibleForJudgment : Prop) : Prop :=
  if evidentiaryPropertyReturnPendingJudgment then judgeResponsibleForJudgment else warrantJurisdictionWhereHeldOrHeldBeforeSale ∨ qualifyingSection137PleaAndDistrict

end QuebecLaw.PenalProcedure.SeizedProperty
