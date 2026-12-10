namespace QuebecLaw.HighwaySafety.DriverAssessmentsAndRecords


/-- Section 110. Demerit division applies to qualifying actual or deemed convictions except cyclists and pedestrians. -/
def demeritDivisionApplies
    (cyclist pedestrian convictedOrDeemedConvicted pointsPrescribed : Prop) : Prop :=
  ¬ cyclist ∧ ¬ pedestrian ∧ convictedOrDeemedConvicted ∧ pointsPrescribed

/-- Section 111. Classifies Highway Safety Code, corresponding municipal or federal, and prescribed off-highway routes. -/
def offenceWithinDemeritSystem
    (codeOffence correspondingMunicipalOffence correspondingNonCriminalFederalOffenceInFederalTerritory regulatedOffHighwayOffence : Prop) : Prop :=
  codeOffence ∨ correspondingMunicipalOffence ∨ correspondingNonCriminalFederalOffenceInFederalTerritory ∨ regulatedOffHighwayOffence

/-- Section 112. Listed officials notify Société of point-bearing conviction and qualifying payment recipient also notifies. -/
def convictionOrPaymentNoticeRequired
    (listedActor qualifyingConviction acceptsQualifyingPayment : Prop) : Prop :=
  (listedActor ∧ qualifyingConviction) ∨ acceptsQualifyingPayment

/-- Section 113. Notice, judgment or proof triggers file creation or updating and entry of prescribed points. -/
def demeritEntryRequired
    (notifiedUnder112 hasJudgmentOrProof : Prop) : Prop :=
  notifiedUnder112 ∨ hasJudgmentOrProof

/-- Section 114. Send notice once points reach prescribed threshold. -/
def thresholdNoticeDue
    (enteredPoints prescribedThreshold : Nat) : Prop :=
  0 < prescribedThreshold ∧ prescribedThreshold ≤ enteredPoints

/-- Section 115. Missing threshold notice alone does not invalidate later notice or prevent listed powers and duties. -/
def laterExerciseUnaffectedByMissingNotice
    (subsequentWithinListedPowers : Prop) : Prop :=
  subsequentWithinListedPowers

/-- Section 116. Demerit points become nil two years from date of conviction judgment. -/
def demeritPointsExpire
    (twoCalendarYearsSinceConviction : Prop) : Prop :=
  twoCalendarYearsSinceConviction

/-- Section 117. Remove the points justifying sanction and cap remaining points one below applicable threshold. -/
def remainingPointsAfterDecisionCorrect
    (section185Or191Point2Decision : Prop) (total justified threshold remaining : Nat) : Prop :=
  section185Or191Point2Decision ∧ justified ≤ total ∧ 0 < threshold ∧ remaining = min (total - justified) (threshold - 1)

/-- Section 117.1. Cancellation or suspension remains applicable despite a different points threshold. -/
def demeritDecisionRetainsEffect
    (cancellationOrSuspensionDecision : Prop) : Prop :=
  cancellationOrSuspensionDecision

/-- Section 117.2. Decision reaches any road-vehicle driving licence held when operative despite expired probationary licence or changed threshold. -/
def probationaryCancellationReachesHeldLicence
    (probationaryCancellationDecision roadVehicleLicenceHeldAtEffectiveDate : Prop) : Prop :=
  probationaryCancellationDecision ∧ roadVehicleLicenceHeldAtEffectiveDate

/-- Section 118. Qualifying cancellation and Court of Québec order on proven principal livelihood necessity. -/
def restrictedLicenceRouteAvailable
    (cancelledDriverLicenceUnder185 cancelledProbationaryLicenceUnder191Point2 judgeOrders provenDrivingNecessaryForPrincipalLivelihood : Prop) : Prop :=
  (cancelledDriverLicenceUnder185 ∨ cancelledProbationaryLicenceUnder191Point2) ∧ judgeOrders ∧ provenDrivingNecessaryForPrincipalLivelihood

/-- Section 119. Chambers application in appropriate court and service at least ten days ahead. -/
def restrictedLicenceApplicationServiceSatisfied
    (daysBeforePresentation : Nat) (judgeInChambers domicileOrEstablishmentCourt societeServed : Prop) : Prop :=
  10 ≤ daysBeforePresentation ∧ judgeInChambers ∧ domicileOrEstablishmentCourt ∧ societeServed

/-- Section 120. Société must send held section 121 information before presentation. -/
def societeInformationTransmissionRequired
    (servedUnder119 holdsApplicableSection121Information : Prop) : Prop :=
  servedUnder119 ∧ holdsApplicableSection121Information

/-- Section 121. Six operative disqualification grounds, including prior sanction subject to pardon, current or pending suspension and learner’s licence. -/
def restrictedLicenceBarApplies
    (qualifyingPriorSanctionWithinTwoYears pardon currentOrPendingSuspension wrongCancellationRoute wouldExpandDrivingClass specifiedPassengerTransportDisqualification learnerLicenceCancelled : Prop) : Prop :=
  (qualifyingPriorSanctionWithinTwoYears ∧ ¬ pardon) ∨ currentOrPendingSuspension ∨ wrongCancellationRoute ∨ wouldExpandDrivingClass ∨ specifiedPassengerTransportDisqualification ∨ learnerLicenceCancelled

/-- Section 122. Restricted licence valid from issue to end of period of ineligibility after cancellation. -/
def restrictedLicenceWithinValidity
    (issueDay ineligibilityPeriodEnd currentDay : Nat) : Prop :=
  issueDay ≤ currentDay ∧ currentDay ≤ ineligibilityPeriodEnd

/-- Section 123. Decisions under sections 118–121 are final and without appeal. -/
def restrictedLicenceDecisionFinal
    (decisionUnder118To121 : Prop) : Prop :=
  decisionUnder118To121

/-- Section 124. Société informs judge when disqualification applies at receipt or suspension intervenes. -/
def postOrderNotificationRequired
    (section121AppliesAtOrderReceipt suspensionEffectiveOrPendingBetweenPresentationAndIssue : Prop) : Prop :=
  section121AppliesAtOrderReceipt ∨ suspensionEffectiveOrPendingBetweenPresentationAndIssue

/-- Section 125. Driving outside principal livelihood attracts section 105 presumption. -/
def drivingWhileCancelledOrSuspendedPresumed
    (restrictedLicenceHolder drivesOtherwiseThanForPrincipalLivelihood : Prop) : Prop :=
  restrictedLicenceHolder ∧ drivesOtherwiseThanForPrincipalLivelihood

/-- Section 126. Sections 69, 93, 95–98 and 102–104 apply with adaptations. -/
def restrictedLicenceCrossReferencesApply
    (restrictedLicence : Prop) : Prop :=
  restrictedLicence

end QuebecLaw.HighwaySafety.DriverAssessmentsAndRecords
