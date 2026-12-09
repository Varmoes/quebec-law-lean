namespace QuebecLaw.Property

inductive PropertyLiberalInstrument where
  | gift
  | will
  | other

def PropertyLiberalInstrument.isGiftOrWill : PropertyLiberalInstrument → Bool
  | .gift | .will => true
  | .other => false

structure InalienabilityStipulation where
  instrument : PropertyLiberalInstrument
  writtenAtTransfer : Bool
  transfersOwnershipOrDismembermentToPersonOrTrust : Bool
  temporary : Bool
  lastsForDurationOfSubstitutionOrTrust : Bool
  seriousLegitimateInterest : Bool

/-- Article 1212. Tying duration to a substitution or trust addresses the duration
    requirement. A serious and legitimate interest is checked separately. -/
def InalienabilityStipulation.meetsArticle1212 (facts : InalienabilityStipulation) : Bool :=
  facts.instrument.isGiftOrWill && facts.writtenAtTransfer &&
    facts.transfersOwnershipOrDismembermentToPersonOrTrust && facts.seriousLegitimateInterest &&
    (facts.temporary || facts.lastsForDurationOfSubstitutionOrTrust)

/-- Article 1213. The court may set conditions protecting the relevant interests when authorizing. -/
def courtMayAuthorizeAlienationOfInalienableProperty
    (propertyInalienable justifyingInterestDisappeared greaterInterestRequiresAlienation : Bool) :
    Bool :=
  propertyInalienable && (justifyingInterestDisappeared || greaterInterestRequiresAlienation)

/-- Article 1214. -/
def inalienabilityStipulationOpposableToThirdPersons
    (validStipulation publishedInAppropriateRegister : Bool) : Bool :=
  validStipulation && publishedInAppropriateRegister

/-- Article 1215. The exception input includes applicable civil procedure rules. -/
def stipulatedInalienabilityProtectsAgainstSeizure
    (validStipulation debtOfRecipient contractedBeforeOrDuringInalienability
      legalExceptionApplies : Bool) : Bool :=
  validStipulation && debtOfRecipient && contractedBeforeOrDuringInalienability &&
    !legalExceptionApplies

/-- Article 1216. Applies equally to a penal clause. -/
def inalienabilityClauseDeemedUnwritten
    (tendsToPreventValidityChallenge tendsToPreventAuthorizationApplication : Bool) : Bool :=
  tendsToPreventValidityChallenge || tendsToPreventAuthorizationApplication

inductive InalienablePropertyNullityClaimant where
  | stipulatedInalienability
  | successorOfStipulator
  | beneficiaryOfStipulation
  | other

/-- Article 1217. -/
def claimantMayInvokeNullityOfUnauthorizedAlienation
    (claimant : InalienablePropertyNullityClaimant)
    (alienationContraryToStipulation courtAuthorized : Bool) : Bool :=
  alienationContraryToStipulation && !courtAuthorized && match claimant with
    | .other => false
    | _ => true

/-- Article 1218. Publication requirement is checked along with the written instrument. -/
def establishedSubstitutionMeetsArticle1218
    (instrument : PropertyLiberalInstrument)
    (receivedWithDutyToHandOverToThirdPersonAfterPeriod evidencedInWriting
      publishedAtRegistryOffice : Bool) : Bool :=
  instrument.isGiftOrWill && receivedWithDutyToHandOverToThirdPersonAfterPeriod &&
    evidencedInWriting && publishedAtRegistryOffice

/-- Article 1219. The initial recipient bound to hand over is the institute.
    A substitute who takes on the same duty becomes the next institute. -/
def substituteBecomesNextInstitute (substituteTakesWithDutyToHandOver : Bool) : Bool :=
  substituteTakesWithDutyToHandOver

/-- Article 1220. The benefit is for intestate heirs of the donee or legatee. -/
def unexplainedTestamentaryDisposalProhibitionEntailsSubstitution
    (prohibitionOnDoneeOrLegateeWithoutFurtherIndication givenOrBequeathedPropertyRemainsAtDeath :
      Bool) : Bool :=
  prohibitionOnDoneeOrLegateeWithoutFurtherIndication && givenOrBequeathedPropertyRemainsAtDeath

/-- Article 1221. Zero denotes the initial institute's rank. -/
def substitutionRankWithinLimit (successiveRank : Nat) : Bool := decide (successiveRank ≤ 2)

def stipulatedAccretionBetweenCoinstitutesKeepsRank
    (coinstituteDied shareStipulatedToPassToSurvivingInstitutes : Bool) : Bool :=
  coinstituteDied && shareStipulatedToPassToSurvivingInstitutes

/-- Articles 1222 and 1223. -/
def adaptedSuccessionRulesApplyToOpenedSubstitution (substitutionOpened : Bool) : Bool :=
  substitutionOpened

def instituteOwnsSeparateSubstitutionPatrimonyBeforeOpening
    (substitutionProperty beforeOpening : Bool) : Bool :=
  substitutionProperty && beforeOpening

/-- Article 1224. The deadline runs from gift or acceptance of the legacy, as applicable. -/
def substitutionInventoryMeetsArticle1224
    (withinTwoMonths followsPropertyAdministrationInventoryRules
      atInstitutesExpense substituteSummoned : Bool) : Bool :=
  withinTwoMonths && followsPropertyAdministrationInventoryRules &&
    atInstitutesExpense && substituteSummoned

/-- Article 1225. -/
def instituteConductMeetsArticle1225
    (prudent diligent tookSubstitutesRightsIntoAccount : Bool) : Bool :=
  prudent && diligent && tookSubstitutesRightsIntoAccount

inductive SubstitutionAdministrationAct where
  | maintenanceOrPreservation
  | paymentOfChargesOrDebts
  | collectingClaims
  | givingAcquittance
  | judicialRecourse

/-- Article 1226. The applicability input expresses necessity for preservation acts,
    pre-opening maturity for payments and connection to substituted property for other acts. -/
def instituteResponsibleForSubstitutionAdministrationAct
    (_act : SubstitutionAdministrationAct) (applicableUnderArticle1226 : Bool) : Bool :=
  applicableUnderArticle1226

/-- Article 1227. -/
def instituteMustInsureOrdinaryRisks (premiumTooHighRelativeToRisks : Bool) : Bool :=
  !premiumTooHighRelativeToRisks

def substitutionInsuranceIndemnityJoinsSubstitutedProperty : Bool := true

inductive SubstitutedLandOperation where
  | agriculture
  | forestry
  | mining
  | other

/-- Article 1228. Covers both beginning and continuing an operation. -/
def usufructRulesGovernSubstitutedLandOperation
    (operation : SubstitutedLandOperation) (onSubstitutedLand : Bool) : Bool :=
  onSubstitutedLand && match operation with
    | .other => false
    | _ => true

inductive InstituteOrdinaryPropertyTransaction where
  | onerousAlienation
  | lease
  | hypothec (neededForMaintenanceAndPreservation neededForInvestmentInNameOfSubstitution : Bool)

/-- Article 1229. -/
def instituteMayMakeOrdinaryPropertyTransaction
    (transaction : InstituteOrdinaryPropertyTransaction) : Bool :=
  match transaction with
  | .onerousAlienation | .lease => true
  | .hypothec preservation investment => preservation || investment

def authorizedSubstitutionTransactionRightsSurviveOpening
    (validAcquirersCreditorsOrLesseesRights : Bool) : Bool :=
  validAcquirersCreditorsOrLesseesRights

inductive SubstitutionReinvestmentSource where
  | substitutedPropertyAlienationProceeds
  | capitalPaidBeforeOpening
  | capitalReceivedFromGrantor
  | other

/-- Article 1230 with the derogation in article 1232 limited to alienation proceeds. -/
def instituteMustReinvestInNameOfSubstitution
    (source : SubstitutionReinvestmentSource) (instrumentAllowsOmittingProceedsReinvestment :
      Bool) : Bool :=
  match source with
  | .substitutedPropertyAlienationProceeds => !instrumentAllowsOmittingProceedsReinvestment
  | .capitalPaidBeforeOpening | .capitalReceivedFromGrantor => true
  | .other => false

def reinvestmentMeetsArticle1230 (inSubstitutionsName followsPresumedSoundInvestmentRules : Bool) :
    Bool :=
  inSubstitutionsName && followsPresumedSoundInvestmentRules

/-- Article 1231. The second check concerns any reinvestment of alienation proceeds. -/
def annualSubstitutionDisclosureMeetsArticle1231
    (propertyChangesDisclosedOnInventoryAnniversary applicableProceedsReinvestmentDisclosed :
      Bool) : Bool :=
  propertyChangesDisclosedOnInventoryAnniversary && applicableProceedsReinvestmentDisclosed

inductive InstituteExceptionalDisposition where
  | gratuitousDisposition
  | omissionOfProceedsReinvestment
  | bequest

/-- Article 1232. Bequests must be expressly permitted. -/
def instituteMayMakeExceptionalDisposition (action : InstituteExceptionalDisposition)
    (instrumentProvidesForAction instrumentExpresslyPermitsBequest : Bool) : Bool :=
  match action with
  | .gratuitousDisposition | .omissionOfProceedsReinvestment => instrumentProvidesForAction
  | .bequest => instrumentExpresslyPermitsBequest

def propertyRemainsSubjectToSubstitutionUnderArticle1232
    (disposedOfUnderArticle1232 : Bool) : Bool :=
  !disposedOfUnderArticle1232

end QuebecLaw.Property
