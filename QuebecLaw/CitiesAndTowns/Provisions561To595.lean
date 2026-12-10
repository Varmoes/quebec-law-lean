namespace QuebecLaw.CitiesAndTowns.Provisions561To595

/-- C-19, s. 397. Standing and alleged illegality for review of municipal bylaw, with applicable C-25.01 rules. -/
def maySeekBylawQuashing (personConcerned councilBylawOrPart allegedIllegality judicialReviewProcedureSatisfied : Prop) : Prop := personConcerned ∧ councilBylawOrPart ∧ allegedIllegality ∧ judicialReviewProcedureSatisfied

/-- C-19, s. 399. Reasons and certified copy when obtainable. -/
def quashingApplicationContentsSufficient (clearAndPreciseReasons certifiedCopyObtainable certifiedCopyAttached : Prop) : Prop := clearAndPreciseReasons ∧ (certifiedCopyObtainable → certifiedCopyAttached)

/-- C-19, s. 400. Service at council office at least four days before presentation. -/
def quashingApplicationServiceTimely (servedAtCouncilOffice : Prop) (daysBeforeCourtPresentation : Nat) : Prop := servedAtCouncilOffice ∧ 4 ≤ daysBeforeCourtPresentation

/-- C-19, s. 401. Receipt condition requiring conforming security for costs before service. -/
def quashingApplicationSecurityGate (securityGivenBeforeService properJudicialSecurityManner : Prop) : Prop := securityGivenBeforeService ∧ properJudicialSecurityManner

/-- C-19, s. 402. Discretion to permit written answering. -/
def mayPermitWrittenAnswer (courtOrJudgeDeemsExpedient : Prop) : Prop := courtOrJudgeDeemsExpedient

/-- C-19, s. 403. Priority for hearing and deciding a covered contestation. -/
def quashingContestationHeardAndDecidedByPreference (coveredContestation : Prop) : Prop := coveredContestation

/-- C-19, s. 404. Cessation from judgment date for the quashed bylaw or part. -/
def bylawCeasesFromQuashingJudgment (quashedByCourt : Bool) (judgmentDate : Nat) : Option Nat := if quashedByCourt then some judgmentDate else none

/-- C-19, s. 405. Enforceability against sureties for legal costs after notice. -/
def costJudgmentExecutableAgainstSurety (copyNotifiedToSurety : Prop) (elapsedDays : Nat) : Prop := copyNotifiedToSurety ∧ 15 ≤ elapsedDays

/-- C-19, s. 406. Responsibility for consequences arising from implementing the quashed provision. -/
def municipalityAloneResponsibleForQuashedBylawConsequences (bylawQuashed damageOrSuitArisesFromPuttingItIntoForce : Prop) : Prop := bylawQuashed ∧ damageOrSuitArisesFromPuttingItIntoForce

/-- C-19, s. 407. Three-month application limit. -/
def quashingApplicationWithinStatutoryWindow (withinThreeMonthsOfBylawCommencement : Prop) : Prop := withinThreeMonthsOfBylawCommencement

/-- C-19, s. 408. Thirty-day appeal window for qualifying final judgment. -/
def finalQuashingAppealTimely (finalJudgmentInSection352Or397Matter : Prop) (daysAfterJudgment : Nat) : Prop := finalJudgmentInSection352Or397Matter ∧ daysAfterJudgment ≤ 30

end QuebecLaw.CitiesAndTowns.Provisions561To595
