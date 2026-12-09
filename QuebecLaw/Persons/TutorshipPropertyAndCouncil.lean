namespace QuebecLaw.Persons

/-- Related juridical acts are treated as one act for the appraisal rule. -/
def article214ActsTreatedAsOne (relatedByNature relatedByObject relatedByTiming : Bool) : Bool :=
  relatedByNature || relatedByObject || relatedByTiming

/-- Amount is for the single act or the combined juridical acts treated as one. -/
def article214PriorAppraisalRequired (valueInCents : Nat)
    (qualifyingExchangeListedAndTradedSecurities : Bool) : Bool :=
  decide (4000000 < valueInCents) && !qualifyingExchangeListedAndTradedSecurities

def article214AttachAppraisalToAnnualAccount (appraisalRequired : Bool) : Bool :=
  appraisalRequired

inductive IndivisionAgreementApproval where
  | tutorActedAlone
  | bothCouncilAndCourtAuthorized
  | other
  deriving Repr, DecidableEq

inductive IndivisionAgreementEffect where
  | mayEndWithinOneYearAfterMajority
  | bindsOnReachingFullAge
  | noModeledEffect
  deriving Repr, DecidableEq

def article215Effect : IndivisionAgreementApproval → IndivisionAgreementEffect
  | .tutorActedAlone => .mayEndWithinOneYearAfterMajority
  | .bothCouncilAndCourtAuthorized => .bindsOnReachingFullAge
  | .other => .noModeledEffect

/-- Notice is due without delay to the tutorship council and the Public Curator. -/
def article216ClerkMustGiveNotice
    (judgmentRelatesToMinorsPatrimonialInterests transactionInActionWithTutorAsSuch : Bool) :
    Bool :=
  judgmentRelatesToMinorsPatrimonialInterests || transactionInActionWithTutorAsSuch

inductive MinorPropertyNoticeSource where
  | qualifyingSuccessionTransmission (propertyValueInCents : Nat)
  | qualifyingGift (propertyValueInCents : Nat)
  | indemnityPaidForMinor (makesGoodOnParentalSupport : Bool)
  | other
  deriving Repr, DecidableEq

inductive PublicCuratorTransmissionNotice where
  | noNoticeRequiredUnderThisRule
  | noticeWithValueAtLeastFifteenDaysBeforeTransmissionOrPayment
  | noticeWithoutFifteenDayMinimum
  deriving Repr, DecidableEq

def article217PublicCuratorNotice : MinorPropertyNoticeSource → PublicCuratorTransmissionNotice
  | .qualifyingSuccessionTransmission value | .qualifyingGift value =>
      if 4000000 < value then .noticeWithValueAtLeastFifteenDaysBeforeTransmissionOrPayment
      else .noNoticeRequiredUnderThisRule
  | .indemnityPaidForMinor true => .noticeWithoutFifteenDayMinimum
  | .indemnityPaidForMinor false => .noticeWithValueAtLeastFifteenDaysBeforeTransmissionOrPayment
  | .other => .noNoticeRequiredUnderThisRule

def article218TutorDrawsFromAdministeredProperty (necessaryForTutorshipExpenses
    necessaryToSupplementParentalSupportForMaintenanceOrEducation : Bool) : Bool :=
  necessaryForTutorshipExpenses || necessaryToSupplementParentalSupportForMaintenanceOrEducation

inductive TutorshipExpenseDecisionMaker where
  | agreementOfTutors
  | tutorshipCouncil
  | court
  deriving Repr, DecidableEq

def article219ExpenseDecisionMaker (tutorsAgreeOnAmountsAndPayment councilCanDecide : Bool) :
    TutorshipExpenseDecisionMaker :=
  if tutorsAgreeOnAmountsAndPayment then .agreementOfTutors
  else if councilCanDecide then .tutorshipCouncil
  else .court

inductive MinorsManagedFunds where
  | earningsFromWork
  | allowanceForOrdinaryAndUsualNeeds
  | other
  deriving Repr, DecidableEq

/-- Identifies the starting rule before any court-imposed amounts. -/
def article220FundsManagedByMinor : MinorsManagedFunds → Bool
  | .earningsFromWork | .allowanceForOrdinaryAndUsualNeeds => true
  | .other => false

def article220CourtMayFixAmount
    (revenuesConsiderable orCircumstancesJustify tutorAdviceObtained councilAdviceApplicable
      councilAdviceObtained : Bool) : Bool :=
  (revenuesConsiderable || orCircumstancesJustify) && tutorAdviceObtained &&
    (!councilAdviceApplicable || councilAdviceObtained)

def article221CourtAuthorizationRequired
    (directorOfYouthProtectionOrRecommendedTutor lawRequiresCouncilAdviceOrAuthorization : Bool) :
    Bool :=
  directorOfYouthProtectionOrRecommendedTutor && lawRequiresCouncilAdviceOrAuthorization

/-- Applies in the youth-protection tutorship setting of this article. -/
def article221PropertyTutorshipConferredOnPublicCurator (propertyValueInCents : Nat)
    (courtOrders : Bool) : Bool :=
  decide (4000000 < propertyValueInCents) || courtOrders

/-- The council supervises the tutorship. The three-member council is designated by the meeting. -/
def article222RequiredCouncilSize (courtOrdersSingleMember : Bool) : Nat :=
  if courtOrdersSingleMember then 1 else 3

inductive TutorshipCouncilContext where
  | dative
  | legal (parentsMustInventoryFurnishSecurityOrAccountAnnually : Bool)
  | directorOfYouthProtectionOrRecommendedTutor
  | publicCurator
  deriving Repr, DecidableEq

def article223CouncilEstablished : TutorshipCouncilContext → Bool
  | .dative => true
  | .legal qualifyingDuties => qualifyingDuties
  | .directorOfYouthProtectionOrRecommendedTutor | .publicCurator => false

def article224InterestedPersonMayInitiate
    (applicantInterested appliesToNotaryOrCourtOfMinorsDomicileOrResidence : Bool) : Bool :=
  applicantInterested && appliesToNotaryOrCourtOfMinorsDomicileOrResidence

def article224CourtMayInitiateOnOwnMotion (examiningAppointmentOrReplacementApplication : Bool) :
    Bool :=
  examiningAppointmentOrReplacementApplication

/-- Applies where a council is to be established under the preceding rules. -/
def article225MustInitiate (tutorAppointedByParent parentsActAsApplicable : Bool) : Bool :=
  tutorAppointedByParent || parentsActAsApplicable

inductive ParentsTutorshipCouncilInitiation where
  | callMeetingOfRelativesAffinesOrFriends
  | applyForCourtDesignatedSingleMember
  | other
  deriving Repr, DecidableEq

def article225ParentsMayUse (route : ParentsTutorshipCouncilInitiation) : Bool :=
  route != .other

end QuebecLaw.Persons
