namespace QuebecLaw.CivilProcedure

def article450SupportRegisterDuties (supportAwardedOrVaried relevantInformationEntered
    judgmentAndStatementsSentToRevenueMinister promptly : Bool) : Bool :=
  !supportAwardedOrVaried || (relevantInformationEntered && judgmentAndStatementsSentToRevenueMinister && promptly)

def article450RegisterInformationConfidential (enteredInSupportRegister : Bool) : Bool :=
  enteredInSupportRegister

def article451DeprivationOrWithdrawalProcedure (servedParentalAuthorityHoldersAndChildsTutor
    notifiedDirectorForChildsResidence : Bool) : Bool :=
  servedParentalAuthorityHoldersAndChildsTutor && notifiedDirectorForChildsResidence

def article451DirectorMayInterveneAsOfRight (deprivationOrWithdrawalApplication
    directorHasJurisdictionAtChildsResidence : Bool) : Bool :=
  deprivationOrWithdrawalApplication && directorHasJurisdictionAtChildsResidence

def article451RestorationProcedure (applyingParentOrParents
    servedAuthorityHolderOrApplicableTutor notifiedPriorParties : Bool) : Bool :=
  applyingParentOrParents && servedAuthorityHolderOrApplicableTutor && notifiedPriorParties

inductive Article452CouncilAdvice where
  | parentalAuthorityDesignation
  | tutorAppointment
  deriving Repr, DecidableEq

def article452CourtMayEstablishCouncilFor (_purpose : Article452CouncilAdvice) : Bool :=
  true

inductive Article453Judgment where
  | annulmentOfMarriageOrCivilUnion
  | separationFromBedAndBoard
  | divorce
  | civilUnionDissolution
  deriving Repr, DecidableEq

def article453AncillaryApplicationsDecidedAtJudgment (_judgment : Article453Judgment)
    (ancillaryApplicationsDecidedAtSameTime : Bool) : Bool :=
  ancillaryApplicationsDecidedAtSameTime

def article453PatrimonialDeterminationTimingCompliant (_judgment : Article453Judgment)
    (decidedAtSameTime laterDeterminationWarranted : Bool) : Bool :=
  decidedAtSameTime || laterDeterminationWarranted

inductive Article454Disposition where
  | amend (basedOnInterestOfChildOrSpouse : Bool)
  | postponeUntilPartiesAmend
  | denyAndProceedingContinues
  deriving Repr, DecidableEq

def article454IdentifiedResponseAvailable (seizedOfHomologationApplication : Bool)
    (disposition : Article454Disposition) : Bool :=
  seizedOfHomologationApplication &&
    match disposition with
    | .amend grounded => grounded
    | .postponeUntilPartiesAmend | .denyAndProceedingContinues => true

inductive Article455CivilStatusJudgment where
  | drawUpAct
  | correctAct
  | alterRegister
  deriving Repr, DecidableEq

def article455RequiredEntriesSpecified (_judgment : Article455CivilStatusJudgment)
    (entriesSpecified : Bool) : Bool :=
  entriesSpecified

def article455BindingOnRegistrar (_judgment : Article455CivilStatusJudgment) : Bool :=
  true

inductive Article456Judgment where
  | annulmentOfMarriageOrCivilUnion
  | separationFromBedAndBoardOrAsToProperty
  | divorce
  | civilUnionDissolution
  deriving Repr, DecidableEq

structure Article456Notices where
  civilStatusRegistrar : Bool
  personalAndMovableRealRightsRegistrar : Bool
  retraiteQuebec : Bool
  applicableMarriageOrCivilUnionContractDepositary : Bool
  applicableRegimeModificationDepositary : Bool
  deriving Repr

def article456ClerkNoticesCompliant (_judgment : Article456Judgment)
    (notice : Article456Notices) : Bool :=
  notice.civilStatusRegistrar && notice.personalAndMovableRealRightsRegistrar &&
    notice.retraiteQuebec && notice.applicableMarriageOrCivilUnionContractDepositary &&
    notice.applicableRegimeModificationDepositary

def article456DepositaryDisclosureCompliant (personConsultsContractOrItsCopy
    judgmentBroughtToAttention dateRecordNumberCourtDistrictAndAccessInformationGiven : Bool) :
    Bool :=
  !personConsultsContractOrItsCopy ||
    (judgmentBroughtToAttention && dateRecordNumberCourtDistrictAndAccessInformationGiven)

def article456_1AdoptionNoticeCompliant (minorAdoptionJudgment directorForChildsResidenceNotified
    childOrAdopterDomiciledOutsideQuebec healthMinisterNotified applicable573_1CertificateSent :
    Bool) : Bool :=
  !minorAdoptionJudgment ||
    (directorForChildsResidenceNotified &&
      (!childOrAdopterDomiciledOutsideQuebec || (healthMinisterNotified && applicable573_1CertificateSent)))

def article456_2HealthMinisterNoticeRequired (surrogacyFiliationJudgment
    birthParentDomiciledOutsideQuebec : Bool) : Bool :=
  surrogacyFiliationJudgment && birthParentDomiciledOutsideQuebec

def article457InitialDistrictClerkMustReceive (judgmentVariesSupportCustodyOrProvisionalMeasure
    differentJudicialDistricts : Bool) : Bool :=
  judgmentVariesSupportCustodyOrProvisionalMeasure && differentJudicialDistricts

def article457_1JudgmentTransmissionRequired (surrogacyFiliationJudgment allPartiesDomiciledInQuebec
    finalJudgment : Bool) : Bool :=
  surrogacyFiliationJudgment && allPartiesDomiciledInQuebec && finalJudgment

def article457_1TransmissionCompliant
    (sentJudgmentToEmploymentAndSocialSolidarityMinisterOnFinalityForRegister542_10
      informationFiledUnder431_0_3AlsoSent : Bool) : Bool :=
  sentJudgmentToEmploymentAndSocialSolidarityMinisterOnFinalityForRegister542_10 &&
    informationFiledUnder431_0_3AlsoSent

def article458OppositionNoticeCompliant (daysBeforePresentation : Nat)
    (officiantRegistrarAndIntendedSpousesNotified : Bool) : Bool :=
  decide (5 ≤ daysBeforePresentation) && officiantRegistrarAndIntendedSpousesNotified

def article458CourtMustAdmitAndSetEarlyHearing (oppositionAbusive : Bool) : Bool :=
  !oppositionAbusive

def article458SolemnizationStayed (oppositionAdmitted : Bool) : Bool :=
  oppositionAdmitted

def article458PartyMayObtainDefaultCertificate (oppositionNotPresentedOnScheduledDate : Bool) :
    Bool :=
  oppositionNotPresentedOnScheduledDate

def article458OfficiantMayProceedAfterDefault (notifiedOfDefaultCertificate : Bool) : Bool :=
  notifiedOfDefaultCertificate

def article458CourtMayAwardOrHearDamagesOnDismissal (oppositionDismissed damagesRequested : Bool) :
    Bool :=
  oppositionDismissed && damagesRequested

def article458CourtMayAwardReprisalDamages (opposerApplied
    actualOrThreatenedReprisalsBecauseOfOpposition : Bool) : Bool :=
  opposerApplied && actualOrThreatenedReprisalsBecauseOfOpposition

def article459SpecialClerkMayExemptAndDesignateRecipients (impracticalOrTooCostlyToCallAllKnownSuccessors :
    Bool) : Bool :=
  impracticalOrTooCostlyToCallAllKnownSuccessors

inductive Article460OrderedDestination where
  | courtOffice
  | designatedNotaryForExamination
  deriving Repr, DecidableEq

def article460SpecialClerkMayOrderDestination (_destination : Article460OrderedDestination)
    (originalWillHeldByThirdPerson : Bool) : Bool :=
  originalWillHeldByThirdPerson

inductive Article461ProbateType where
  | court
  | notary
  deriving Repr, DecidableEq

inductive Article461RecordLocation where
  | courtOffice
  | attachedToMinutesInNotarysRecords
  deriving Repr, DecidableEq

def article461RecordLocation : Article461ProbateType → Article461RecordLocation
  | .court => .courtOffice
  | .notary => .attachedToMinutesInNotarysRecords

inductive Article461CertifiedCopy where
  | will
  | probateJudgment
  | supportingEvidenceIfProduced
  | probateMinutes
  deriving Repr, DecidableEq

def article461CopiesOnRequest (probate : Article461ProbateType)
    (requestedByInterestedPerson : Bool) : List Article461CertifiedCopy :=
  if !requestedByInterestedPerson then []
  else
    match probate with
    | .court => [.will, .probateJudgment, .supportingEvidenceIfProduced]
    | .notary => [.will, .probateMinutes]

def article462SubsequentContestAvailable (probatedWill interestedPerson previouslyOpposed
    raisesGroundsPreviouslyUnavailable : Bool) : Bool :=
  probatedWill && interestedPerson && (!previouslyOpposed || raisesGroundsPreviouslyUnavailable)

inductive Article463Capacity where
  | heir
  | legateeByParticularTitle
  | successionLiquidator
  | other
  deriving Repr, DecidableEq

def article463MayRequestLetters (interestedPerson forUseOutsideQuebec : Bool)
    (capacityToProve : Article463Capacity) : Bool :=
  interestedPerson && forUseOutsideQuebec && capacityToProve != .other

inductive Article463SuccessionCertificate where
  | intestate (recipientsAndProportionsCertified : Bool)
  | onlyWill (copyAttached certifiedProvedOnlyWill : Bool)
  | lastWill (copyAttached certifiedProvedLastWill certifiedRevocationOfPriorWills : Bool)
  deriving Repr, DecidableEq

def article463LettersContentsCompliant (certifiesOpening identifiesLiquidator : Bool)
    (certificate : Article463SuccessionCertificate) : Bool :=
  certifiesOpening && identifiesLiquidator &&
    match certificate with
    | .intestate certified => certified
    | .onlyWill copy proof => copy && proof
    | .lastWill copy proof revocation => copy && proof && revocation

def article464VerificationNoticeCompliant (liquidatorKnown liquidatorNotified
    allKnownQuebecResidentHeirsAndParticularLegateesNotified : Bool) : Bool :=
  (!liquidatorKnown || liquidatorNotified) && allKnownQuebecResidentHeirsAndParticularLegateesNotified

end QuebecLaw.CivilProcedure
