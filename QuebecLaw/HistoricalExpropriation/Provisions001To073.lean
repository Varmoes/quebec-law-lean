namespace QuebecLaw.HistoricalExpropriation.Provisions001To073

/-- Historical applicability of the archived provision. A verified saving can apply after repeal. -/
structure HistoricalContext where
  archivedVersionVerified : Prop
  ordinaryHistoricalApplication : Prop
  savedUnderApplicableTransition : Prop

def HistoricalContext.applies (context : HistoricalContext) : Prop :=
  context.archivedVersionVerified ∧
    (context.ordinaryHistoricalApplication ∨ context.savedUnderApplicableTransition)

/-- E-24, s. 35. Title applies to expropriations authorized by Québec laws. -/
def titleAppliesToAuthorizedExpropriation (historical : HistoricalContext) (authorizedByQuebecLaw : Prop) : Prop :=
  historical.applies ∧ (authorizedByQuebecLaw)

/-- E-24, s. 36. Government decision or authorization required unless expropriator is in an exempt class. -/
def governmentAuthorizationRequired (historical : HistoricalContext) (coveredExpropriation exceptedEntity : Prop) : Prop :=
  historical.applies ∧ (coveredExpropriation ∧ ¬ exceptedEntity)

/-- E-24, s. 38. Accessory movable property can be included. -/
def accessoryMovableMayBeExpropriated (historical : HistoricalContext) (accessoryToImmovableBeingExpropriated : Prop) : Prop :=
  historical.applies ∧ (accessoryToImmovableBeingExpropriated)

/-- E-24, s. 39. Land surveyor plan and description or general plan for multiple immovables before notice service. -/
def planFiledBeforeService (historical : HistoricalContext) (filedBeforeNoticeWithTribunal signedPlanAndDescription severalImmovables signedGeneralPlan : Prop) : Prop :=
  historical.applies ∧ (filedBeforeNoticeWithTribunal ∧ (signedPlanAndDescription ∨ (severalImmovables ∧ signedGeneralPlan)))

/-- E-24, s. 40. Service of compliant notice on owner or real-right holder begins proceeding. -/
def proceedingCommencedByNotice (historical : HistoricalContext) (servedOwnerOrRealRightHolder prescribedNoticeContents scheduleITextIncluded : Prop) : Prop :=
  historical.applies ∧ (servedOwnerOrRealRightHolder ∧ prescribedNoticeContents ∧ scheduleITextIncluded)

/-- E-24, s. 40.1. Tribunal member may authorize service mode when required by Code. -/
def tribunalMemberMayAuthorizeServiceMode (historical : HistoricalContext) (codeRequiresAuthorizationOfMode : Prop) : Prop :=
  historical.applies ∧ (codeRequiresAuthorizationOfMode)

/-- E-24, s. 41. Appearance and written disclosure due within 15 days after service. -/
def appearanceAndDisclosureTimely (historical : HistoricalContext) (appearanceDays disclosureDays : Nat) (writtenRequiredParticulars : Prop) : Prop :=
  historical.applies ∧ (appearanceDays ≤ 15 ∧ disclosureDays ≤ 15 ∧ writtenRequiredParticulars)

/-- E-24, s. 42. Registration with required documents within 20 days after service. -/
def noticeRegistrationTimely (historical : HistoricalContext) (daysSinceService : Nat) (registeredWithSection39DocumentsAndAuthenticAuthorization : Prop) : Prop :=
  historical.applies ∧ (daysSinceService ≤ 20 ∧ registeredWithSection39DocumentsAndAuthenticAuthorization)

/-- E-24, s. 42.1. Tribunal filing of duplicate with proof within 20 days after registration. -/
def registeredNoticeFilingTimely (historical : HistoricalContext) (daysSinceRegistration : Nat) (duplicateWithServiceAndCertifiedRegistration : Prop) : Prop :=
  historical.applies ∧ (daysSinceRegistration ≤ 20 ∧ duplicateWithServiceAndCertifiedRegistration)

/-- E-24, s. 43. Continues against expropriated party unless new rights holder resumes or intervenes. -/
def continuesAgainstOriginalParty (historical : HistoricalContext) (noticeFiled newRightHolderResumedOrIntervened : Prop) : Prop :=
  historical.applies ∧ (noticeFiled ∧ ¬ newRightHolderResumedOrIntervened)

/-- E-24, s. 44. Thirty-day Superior Court contestation by expropriated party. -/
def rightToExpropriateContestFilingGate (historical : HistoricalContext) (daysSinceService : Nat) (expropriatedParty properSuperiorCourtDistrict : Prop) : Prop :=
  historical.applies ∧ (daysSinceService ≤ 30 ∧ expropriatedParty ∧ properSuperiorCourtDistrict)

/-- E-24, s. 44.1. Urgency and prejudice gate for application to continue despite suspension. -/
def urgentContinuationApplicationGate (historical : HistoricalContext) (servedOnExpropriatedParty urgencyDelayWouldCauseConsiderablePrejudice causesIrreparablePrejudiceToExpropriatedParty : Prop) : Prop :=
  historical.applies ∧ (servedOnExpropriatedParty ∧ urgencyDelayWouldCauseConsiderablePrejudice ∧ ¬ causesIrreparablePrejudiceToExpropriatedParty)

/-- E-24, s. 44.2. Court of Appeal leave required from section 44 judgment. -/
def contestationAppealLeaveRequired (historical : HistoricalContext) (judgmentOnSection44Application : Prop) : Prop :=
  historical.applies ∧ (judgmentOnSection44Application)

/-- E-24, s. 44.3. Successful contestation and damage from authorized continuation permit recourse. -/
def urgentContinuationDamageRecourseAvailable (historical : HistoricalContext) (contestationMaintained damageFromAuthorizedContinuation : Prop) : Prop :=
  historical.applies ∧ (contestationMaintained ∧ damageFromAuthorizedContinuation)

/-- E-24, s. 45. Notify lessees and good-faith occupants within 15 days and advise them to appear in 15 days. -/
def lesseeAndOccupantNoticeTimely (historical : HistoricalContext) (daysSinceInformationReceived : Nat) (notifiedOfProceedingsAndFifteenDayAppearance : Prop) : Prop :=
  historical.applies ∧ (daysSinceInformationReceived ≤ 15 ∧ notifiedOfProceedingsAndFifteenDayAppearance)

/-- E-24, s. 46. Detailed declaration may be filed before the relevant trigger and is due within 30 days afterward. -/
def indemnityDeclarationDeadlineSatisfied (historical : HistoricalContext) (filedBeforeRelevantTrigger : Prop) (daysAfterTrigger : Nat) (detailedOfferOrClaimFiled : Prop) : Prop :=
  historical.applies ∧ (detailedOfferOrClaimFiled ∧ (filedBeforeRelevantTrigger ∨ daysAfterTrigger ≤ 30))

/-- E-24, s. 48. Expropriating party proves value component. -/
def expropriatorBearsValueProofBurden (historical : HistoricalContext) (componentConcernsValueOfImmovableOrRealRight : Prop) : Prop :=
  historical.applies ∧ (componentConcernsValueOfImmovableOrRealRight)

/-- E-24, s. 52.1. Tribunal can allow total or partial discontinuance on served application before provisional payment. -/
def discontinuanceApplicationGate (historical : HistoricalContext) (provisionalIndemnityPaid expropriatorApplicationServed : Prop) : Prop :=
  historical.applies ∧ (¬ provisionalIndemnityPaid ∧ expropriatorApplicationServed)

/-- E-24, s. 53. Three historical title-transfer mechanisms. -/
def titleTransferModeRecognized (historical : HistoricalContext) (registeredStatutoryNotice urgentSuperiorCourtJudgment registeredTribunalOrderWithClerkCertificate : Prop) : Prop :=
  historical.applies ∧ (registeredStatutoryNotice ∨ urgentSuperiorCourtJudgment ∨ registeredTribunalOrderWithClerkCertificate)

end QuebecLaw.HistoricalExpropriation.Provisions001To073
