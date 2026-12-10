namespace QuebecLaw.MunicipalTaxation.Provisions241To280

/-- F-2.1 s. 171. Separate whole-roll and entry timing. -/
def assessmentRollQuashApplicationTimely
    (wholeRoll : Bool) (beforeMay1FollowingDeposit before61stDayAfterApplicableNotice : Prop) : Prop
      :=
  if wholeRoll then beforeMay1FollowingDeposit else beforeMay1FollowingDeposit ∨
    before61stDayAfterApplicableNotice

/-- F-2.1 s. 172. One-year outer deadline for the specified judicial review.. -/
def assessmentJudicialReviewTimely (withinOneYearAfterSection171Deadline : Prop) : Prop :=
  withinOneYearAfterSection171Deadline

/-- F-2.1 s. 173. Discretionary tribunal suspension when the same entry is before both forums.. -/
def assessmentTribunalMaySuspend
    (sameEntrySubjectToBothProceedings partyAppliedForSuspension : Prop) : Prop :=
  sameEntrySubjectToBothProceedings ∧ partyAppliedForSuspension

/-- F-2.1 s. 174. Ownership-change alteration and separate replacement of quashed entry. -/
def ownershipChangeRollAlterationRequired (immovableOwnershipChanged : Prop) : Prop :=
  immovableOwnershipChanged

/-- F-2.1 s. 174.3. Predate events can still require correction. -/
def predateEventRollAlterationStillRequired
    (section174EventBeforeReferenceDate rollFailsToReflectConditionGivenEvent : Prop) : Prop :=
  section174EventBeforeReferenceDate ∧ rollFailsToReflectConditionGivenEvent

/-- F-2.1 s. 175. Mandatory enumerated grounds and conditional cases for an actual section 174 alteration. -/
def newAssessmentRequiredForAlteration
    (paragraph : Nat) (proposalRequiresNewAssessment unitChanged : Prop) : Prop :=
  paragraph ∈ [2, 4, 6, 7, 8, 12, 18, 19] ∨ (if paragraph = 1 then proposalRequiresNewAssessment
    else unitChanged)

/-- F-2.1 s. 176. Global certificate option and qualifying address events. -/
def globalAddressAlterationCertificateAllowed
    (multipleAddresses qualifyingConstitutionReorganizationOrPostalEvent : Prop) : Prop :=
  multipleAddresses ∧ qualifyingConstitutionReorganizationOrPostalEvent

/-- F-2.1 s. 177. Earliest certificate date for ordinary section 177 paragraph 5 cases. -/
def ordinaryCertificateEffectiveDateComplies
    (effectiveDate eventDate priorFiscalPeriodStart : Nat) : Prop :=
  eventDate ≤ effectiveDate ∧ priorFiscalPeriodStart ≤ effectiveDate

/-- F-2.1 s. 178. Separate certificate alters roll in force on effective date. -/
def priorAssessmentRollNeedsSeparateCertificate (effectiveBeforeCurrentRoll : Prop) : Prop :=
  effectiveBeforeCurrentRoll

/-- F-2.1 s. 179. Basic recipient routing. -/
def assessmentCertificateCoreRoutingComplies
    (sentToLocalClerk sentCopyToSchoolAuthority assessorIsEmployeeOfAssessingBody
      sentCopyToAssessingBody : Prop) : Prop :=
  sentToLocalClerk ∧ sentCopyToSchoolAuthority ∧ (¬ assessorIsEmployeeOfAssessingBody →
    sentCopyToAssessingBody)

/-- F-2.1 s. 180. Ordinary notice with global certificate exception. -/
def individualAssessmentAlterationNoticeRequired
    (localClerkReceivedCertificate globalCertificateUnder176 : Prop) : Prop :=
  localClerkReceivedCertificate ∧ ¬ globalCertificateUnder176

/-- F-2.1 s. 180.1. Public notice trigger. -/
def globalAlterationPublicNoticeRequired (multipleAlterationsByGlobalCertificate : Prop) : Prop :=
  multipleAlterationsByGlobalCertificate

/-- F-2.1 s. 181. Administrative review exclusions and separate judicial gate. -/
def assessmentAlterationReviewAvailable
    (alterationUnder174 globalCertificateUnder176 correctionUnder174Para1 filedWithinApplicableLimit
      : Prop) : Prop :=
  alterationUnder174 ∧ ¬ globalCertificateUnder176 ∧ ¬ correctionUnder174Para1 ∧ filedWithinApplicableLimit

/-- F-2.1 s. 182. Compliance grounds and finality. -/
def decisionBasedRollAlterationRequired
    (section1384Agreement enforceableTribunalDecision finalJudgmentFollowingTribunal
      finalJudgmentQuashesEntryWithoutQuashingEntireRoll : Prop) : Prop :=
  section1384Agreement ∨ enforceableTribunalDecision ∨ finalJudgmentFollowingTribunal ∨
    finalJudgmentQuashesEntryWithoutQuashingEntireRoll

/-- F-2.1 s. 183. Preparation duty on whole-roll invalidation. -/
def replacementAssessmentRollRequired (wholeRollQuashedOrSetAside : Prop) : Prop :=
  wholeRollQuashedOrSetAside

/-- F-2.1 s. 184. Collection roll adjustment or recreation when necessary.. -/
def collectionRollAdaptationRequired
    (assessmentRollAlteredUnder174Or182 newAssessmentRollDepositedUnder183 updateNecessary : Prop) :
      Prop :=
  (assessmentRollAlteredUnder174Or182 ∨ newAssessmentRollDepositedUnder183) ∧ updateNecessary

/-- F-2.1 s. 195. Two qualifying assessment bodies may delegate assessment jurisdiction.. -/
def assessmentDelegationAgreementPartiesEligible
    (bothMunicipalBodiesResponsibleForAssessment : Prop) : Prop :=
  bothMunicipalBodiesResponsibleForAssessment

/-- F-2.1 s. 196. Eligible parties and delegation types.. -/
def administrativeTaxDelegationScope
    (qualifyingMunicipalParties sendsAssessmentNoticesAndTaxAccounts collectsTaxes
      sendsAlterationNotices : Prop) : Prop :=
  qualifyingMunicipalParties ∧ (sendsAssessmentNoticesAndTaxAccounts ∨ collectsTaxes ∨
    sendsAlterationNotices)

/-- F-2.1 s. 196.1. Local filing under agreement for reviews of property in territory.. -/
def reviewApplicationMunicipalFilingApplies
    (assessmentBodyHasJurisdiction validDelegationAgreement coveredReview municipalProperty : Prop)
      : Prop :=
  assessmentBodyHasJurisdiction ∧ validDelegationAgreement ∧ coveredReview ∧ municipalProperty

/-- F-2.1 s. 197. One fiscal period when duration omitted and separate expense terms requirement. -/
def assessmentDelegationFiscalPeriods
    (specifiedFiscalPeriods : Option Nat) : Nat := specifiedFiscalPeriods.getD 1

/-- F-2.1 s. 174 para. 2. Replacement of quashed entry when court leaves content open. -/
def quashedAssessmentEntryReplacementRequired
    (entryQuashedOrSetAside courtPrescribedReplacement wholeRollQuashedOrSetAside : Prop) :
    Prop :=
  entryQuashedOrSetAside ∧ ¬ courtPrescribedReplacement ∧ ¬ wholeRollQuashedOrSetAside

/-- F-2.1 s. 181. Judicial recourse has the global certificate exclusion. -/
def assessmentAlterationJudicialRecourseAvailable
    (alterationUnder174 globalCertificateUnder176 filedWithinApplicableLimit : Prop) : Prop :=
  alterationUnder174 ∧ ¬ globalCertificateUnder176 ∧ filedWithinApplicableLimit

/-- F-2.1 s. 197. Covered agreements must allocate expenses. -/
def assessmentDelegationExpensesComply (containsExpenseApportionmentTerms : Prop) : Prop :=
  containsExpenseApportionmentTerms

end QuebecLaw.MunicipalTaxation.Provisions241To280
