namespace QuebecLaw.FarmLandAcquisition.Provisions024To046

/-- A-4.1, s. 20. Selected steps of Government recall and decision after Commission advice. -/
def governmentApplicationTakeoverComplies (writtenNoticeToCommission recordTransmitted interestedPartiesNotified adviceObtained : Prop) : Prop :=
  writtenNoticeToCommission ∧ recordTransmitted ∧ interestedPartiesNotified ∧ adviceObtained

/-- A-4.1, s. 21. Four registration fields. -/
def registrationInformationComplete (nonResidenceDeclared localityNamed areaStated authorizationOrExceptionGroundProvided : Prop) : Prop :=
  nonResidenceDeclared ∧ localityNamed ∧ areaStated ∧ authorizationOrExceptionGroundProvided

/-- A-4.1, s. 23. Notification package by day 15 of following month for filings in that month. -/
def registrarNotificationComplies (applicationCopySent summaryApplication accompanyingDocumentSent : Prop) (dayOfFollowingMonth : Nat) : Prop :=
  applicationCopySent ∧ (summaryApplication → accompanyingDocumentSent) ∧ 1 ≤ dayOfFollowingMonth ∧ dayOfFollowingMonth ≤ 15

/-- A-4.1, s. 24. Mandatory refusal for incomplete non-resident registration application. -/
def registrarMustRefuse (nonResidentAcquisition missingRequiredInformation : Prop) : Prop :=
  nonResidentAcquisition ∧ missingRequiredInformation

/-- A-4.1, s. 25. Commission order power for known Act or condition contravention. -/
def commissionCessationOrderAvailable (commissionAware ofCoveredContravention : Prop) : Prop :=
  commissionAware ∧ ofCoveredContravention

/-- A-4.1, s. 26. Superior Court application route. -/
def superiorCourtComplianceApplicationAvailable (existingSection25Order noncompliance attorneyGeneralOrCommission : Prop) : Prop :=
  existingSection25Order ∧ noncompliance ∧ attorneyGeneralOrCommission

/-- A-4.1, s. 27. Nullity with Québec resident transferee protection. -/
def nullityOpposableUnderSection27 (contravenedSections8To11 protectedResidentTransferee : Prop) : Prop :=
  contravenedSections8To11 ∧ ¬ protectedResidentTransferee

/-- A-4.1, s. 28. Divestiture order when §27 action is unexercised. -/
def divestitureOrderAvailable (contravenedSections8To11 section27ActionExercised : Prop) : Prop :=
  contravenedSections8To11 ∧ ¬ section27ActionExercised

/-- A-4.1, s. 29. Five classified offence grounds. -/
def offenceGroundPresent (actOrRegulationContravention knowingUnlawfulPurchaseOrSale knowingUnlawfulAlienation inspectorObstruction commissionOrderOrDecisionNoncompliance : Prop) : Prop :=
  actOrRegulationContravention ∨ knowingUnlawfulPurchaseOrSale ∨ knowingUnlawfulAlienation ∨ inspectorObstruction ∨ commissionOrderOrDecisionNoncompliance

/-- A-4.1, s. 30. Knowing assistance or inducement. -/
def knowingParticipantIsParty (knowingAid knowingAdviceEncouragementOrIncitement : Prop) : Prop :=
  knowingAid ∨ knowingAdviceEncouragementOrIncitement

/-- A-4.1, s. 31. Ten percent for natural persons and twenty for legal persons, for the classified acquisition offences. -/
def landValueFineMinimumPercent (naturalPerson : Bool) : Nat :=
  if naturalPerson then 10 else 20

/-- A-4.1, s. 31.1. Fine bands for §29(1). -/
def generalContraventionFineBounds (naturalPerson : Bool) : Nat × Nat :=
  if naturalPerson then (1000, 10000) else (2000, 20000)

/-- A-4.1, s. 31.2. Fine bands for §29(4). -/
def inspectorObstructionFineBounds (naturalPerson : Bool) : Nat × Nat :=
  if naturalPerson then (2500, 25000) else (5000, 50000)

/-- A-4.1, s. 31.3. Fine bands for §29(5). -/
def commissionNoncomplianceFineBounds (naturalPerson : Bool) : Nat × Nat :=
  if naturalPerson then (10000, 100000) else (20000, 200000)

/-- A-4.1, s. 31.4. Doubling and tripling prescribed ranges. -/
def repeatFineMultiplier (priorOffences : Nat) : Nat :=
  match priorOffences with | 0 => 1 | 1 => 2 | _ => 3

/-- A-4.1, s. 32. Deemed party for covered role and involvement. -/
def offendingEntityParticipantQualifies (legalPersonOffence coveredRole prescribedAuthorizedOrConsented : Prop) : Prop :=
  legalPersonOffence ∧ coveredRole ∧ prescribedAuthorizedOrConsented

/-- A-4.1, s. 33. Classified taking in payment or resolutive clause exemptions. -/
def creditorAcquisitionExempt (takesInPayment realSecurityLendingMainBusiness notMainlyAvoidance qualifyingAcquisitionMechanism unpaidVendor registeredBeforeCutoff : Prop) : Prop :=
  (takesInPayment ∧ realSecurityLendingMainBusiness ∧ notMainlyAvoidance) ∨ (qualifyingAcquisitionMechanism ∧ (unpaidVendor ∨ registeredBeforeCutoff))

/-- A-4.1, s. 34. Lists P-41.1 provisions applied to Commission oversight. -/
def commissionOversightCrossReferences : List String :=
  ["7", "8", "10.1", "11", "13", "13.1", "14", "16", "17", "18.5–18.9", "19", "21.1–21.5"]

/-- A-4.1, s. 35. Gazette publication or later date. -/
def regulationCommencementDay (gazettePublicationDay : Nat) (laterRegulationDay : Option Nat) : Nat :=
  max gazettePublicationDay (laterRegulationDay.getD gazettePublicationDay)

/-- A-4.1, s. 36. Statutory designation of the responsible Minister. -/
def responsibleMinister : String :=
  "Minister of Agriculture, Fisheries and Food"

end QuebecLaw.FarmLandAcquisition.Provisions024To046
