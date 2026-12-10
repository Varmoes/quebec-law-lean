namespace QuebecLaw.HighwaySafety.FlashingGreenLights

/-- Operative conditions common to the initial and renewal applications. -/
structure CommonConditions where
  applied : Prop
  authorizingResolution : Prop
  validLicence : Prop
  recordAttachedAndNoSpecifiedSanctionInPriorTwoYears : Prop
  employmentRecordShowsProtocolCompliance : Prop

def CommonConditions.satisfied (c : CommonConditions) : Prop :=
  c.applied ∧ c.authorizingResolution ∧ c.validLicence ∧
    c.recordAttachedAndNoSpecifiedSanctionInPriorTwoYears ∧
    c.employmentRecordShowsProtocolCompliance

/-- Section 1. Initial authorization and the statutory use context. -/
def initialAuthorizationRequired (c : CommonConditions)
    (memberOfAuthorityService completedTraining nonEmergencyRoadVehicle
      respondingToFireServiceEmergencyCall : Prop) : Prop :=
  c.satisfied ∧ memberOfAuthorityService ∧ completedTraining ∧
    nonEmergencyRoadVehicle ∧ respondingToFireServiceEmergencyCall

/-- Section 2. September 15 in the legally determined expiry year. -/
def onOrBeforeExpiry (expiryYear year month day : Nat) : Prop :=
  year < expiryYear ∨
    (year = expiryYear ∧ (month < 9 ∨ (month = 9 ∧ day ≤ 15)))

inductive Edition where
  | french
  | english
  deriving DecidableEq

inductive Issuer where
  | municipalAuthority
  | societe
  deriving DecidableEq

/-- Section 3 first paragraph names different issuers in the archives. -/
def initialCertificateIssuer : Edition → Issuer
  | .french => .municipalAuthority
  | .english => .societe

/-- Section 3 and Schedule 1. The certificate is the scheduled form with a validation contact. -/
def certificateFormCompliant (scheduleOneForm : Prop) (municipalValidationContacts : Nat) : Prop :=
  scheduleOneForm ∧ 1 ≤ municipalValidationContacts

/-- Section 4. The renewal uses only the enumerated selection of section 1 conditions. -/
def renewalRequired (c : CommonConditions) : Prop :=
  c.satisfied

def renewalTermYears : Nat := 2

def renewalCertificateIssuer : Issuer := .municipalAuthority

/-- Section 5. Any one of the grounds makes revocation available. -/
def revocationAvailable (resolutionEndsUse employmentRecordShowsNoncompliance
    noLongerMember licenceInvalid : Prop) : Prop :=
  resolutionEndsUse ∨ employmentRecordShowsNoncompliance ∨ noLongerMember ∨ licenceInvalid

/-- Section 6. Flash rate in millihertz and conformance with a specified or later SAE edition. -/
def lightStandardSatisfied (ledModules qualifyingSaeEdition : Prop) (milliHz : Nat) : Prop :=
  (ledModules ∧ 1000 ≤ milliHz ∧ milliHz ≤ 4000) ∨ qualifyingSaeEdition

structure Dimensions where
  widthMm : Nat
  heightMm : Nat
  depthMm : Nat

def Dimensions.within (d : Dimensions) (width height depth : Nat) : Prop :=
  d.widthMm ≤ width ∧ d.heightMm ≤ height ∧ d.depthMm ≤ depth

/-- Section 7. Interior firefighter installation, measured excluding attachments. -/
def firefighterInstallationCompliant (d : Dimensions)
    (windshieldInterior inWiperArea outsideRestrictedTint shieldAndSafePlacement : Prop) : Prop :=
  windshieldInterior ∧ inWiperArea ∧ outsideRestrictedTint ∧
    d.within 260 76 185 ∧ shieldAndSafePlacement

/-- Section 8. A single viewing direction for the tow-truck dimensional and count limits. -/
def towDirectionCompliant (lights : List Dimensions) (greenArea amberArea : Nat) : Prop :=
  lights.length ≤ 3 ∧
    (lights ≠ [] → greenArea < amberArea) ∧
    ∀ light ∈ lights, if lights.length = 1 then light.within 260 76 185
      else light.within 158 61 185

inductive TowView where
  | front
  | rear
  | left
  | right

/-- Section 8. The use gate and installation limits are evaluated together. -/
def towUseCompliant (section227AmberActivated requiredByEmergencyService
    noRotatingOrSimulatedLight interiorLightsMeetSection7Paragraph2 : Prop)
    (greenLightCount : Nat) (lights : TowView → List Dimensions)
    (greenArea amberArea : TowView → Nat) : Prop :=
  section227AmberActivated ∧ requiredByEmergencyService ∧
    1 ≤ greenLightCount ∧ greenLightCount ≤ 8 ∧
    noRotatingOrSimulatedLight ∧ interiorLightsMeetSection7Paragraph2 ∧
    ∀ view, towDirectionCompliant (lights view) (greenArea view) (amberArea view)

end QuebecLaw.HighwaySafety.FlashingGreenLights
