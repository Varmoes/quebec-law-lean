namespace QuebecLaw.IndustrialAccidents.CompensationSchedules

/-- Schedule II. Base dollars by age, before annual revalorization. -/
private def bodilyInjuryAmounts : Array Nat :=
    #[50000, 49468, 48936, 48404, 47872, 47340, 46809, 46277,
    45745, 45213, 44681, 44149, 43617, 43085, 42553, 42021,
    41489, 40957, 40426, 39894, 39362, 38830, 38298, 37766,
    37234, 36702, 36170, 35638, 35106, 34754, 34043, 33511,
    32979, 32447, 31915, 31383, 30851, 30319, 29787, 29255,
    28723, 28191, 27660, 27128, 26596, 26064, 25532, 25000]

def bodilyInjuryAmountDollars (age : Nat) : Nat :=
  bodilyInjuryAmounts[min age 65 - 18]!

/-- Schedule III. The age bands return the factor in hundredths. -/
def deathBenefitFactorHundredths (age : Nat) : Nat :=
  if age ≤ 24 then 200
  else if age ≤ 29 then 225
  else if age ≤ 34 then 250
  else if age ≤ 39 then 275
  else if age ≤ 44 then 300
  else if age ≤ 49 then 275
  else if age ≤ 54 then 250
  else if age ≤ 59 then 225
  else if age ≤ 64 then 200 - 20 * (age - 60)
  else 100

/-- Schedule IV. Duration of the temporary spouse indemnity. -/
def spousePensionYears (age : Nat) : Nat :=
  if age ≤ 34 then 1
  else if age ≤ 44 then 2
  else if age ≤ 54 then 3
  else 2

/-- Schedule V. Rates are in cents before annual revalorization.
The day nursery rate is per child per day, with assistance deducted. -/
def nurseryAllowanceCents (childDays assistanceCents : Nat) : Nat :=
  1300 * childDays - assistanceCents

def homeChildCareHourlyRateCents : Nat → Nat
  | 0 => 0
  | 1 => 150
  | 2 => 175
  | _ => 200

def homeChildCareDailyRateCents : Nat → Nat
  | 0 => 0
  | 1 => 2000
  | 2 => 2200
  | _ => 2500

inductive BenefitRecipient where
  | injuredWorker | survivingSpouse

private def redistributionFactors : Array (Nat × Option Nat) :=
    #[(1055, none), (1057, none), (1060, none), (1062, none), (1065, none), (1067, some 1102), (1070, some 1107), (1073, some 1111),
    (1076, some 1115), (1080, some 1120), (1083, some 1125), (1087, some 1130), (1091, some 1136), (1095, some 1142), (1100, some 1148), (1104, some 1155),
    (1109, some 1162), (1115, some 1169), (1120, some 1177), (1126, some 1185), (1133, some 1194), (1140, some 1203), (1147, some 1214), (1155, some 1224),
    (1163, some 1236), (1172, some 1248), (1182, some 1262), (1193, some 1276), (1204, some 1292), (1217, some 1308), (1230, some 1327), (1245, some 1347),
    (1262, some 1369), (1280, some 1393), (1300, some 1419), (1322, some 1448), (1347, some 1481), (1375, some 1517), (1406, some 1558), (1442, some 1604),
    (1483, some 1656), (1530, some 1717), (1585, some 1786), (1649, some 1868), (1726, some 1966), (1819, some 2083), (1934, some 2227), (2079, some 2408),
    (2266, some 2641), (2517, some 2953), (2870, some 3391), (3403, some 4049), (4295, some 5149), (6084, some 7353), (11466, some 13971)]

private def smoothingFactors : Array (Nat × Option Nat) :=
    #[(52, none), (54, none), (56, none), (58, none), (61, none), (63, some 93), (66, some 96), (68, some 100),
    (71, some 103), (74, some 107), (77, some 111), (80, some 115), (83, some 120), (87, some 124), (91, some 129), (95, some 134),
    (99, some 139), (103, some 145), (107, some 150), (112, some 156), (117, some 162), (122, some 169), (128, some 176), (134, some 183),
    (140, some 191), (147, some 199), (154, some 207), (162, some 216), (170, some 226), (178, some 236), (187, some 246), (197, some 257),
    (208, some 269), (219, some 282), (231, some 295), (244, some 309), (258, some 325), (273, some 341), (289, some 358), (307, some 376),
    (326, some 396), (346, some 417), (369, some 440), (394, some 465), (421, some 491), (450, some 520), (483, some 551), (519, some 585),
    (559, some 621), (603, some 661), (652, some 705), (706, some 753), (767, some 806), (836, some 864), (913, some 928)]

private def factorForAge (table : Array (Nat × Option Nat)) (age : Nat)
    (recipient : BenefitRecipient) : Option Nat := do
  if age < 10 then none
  else
    let (worker, spouse) ← table[age - 10]?
    match recipient with
    | .injuredWorker => some worker
    | .survivingSpouse => spouse

/-- Schedule VIII. Values are thousandths; missing published cells stay absent. -/
def redistributionFactorThousandths (age : Nat) (recipient : BenefitRecipient) : Option Nat :=
  factorForAge redistributionFactors age recipient

/-- Schedule IX. Values are thousandths; missing published cells stay absent. -/
def smoothingFactorThousandths (age : Nat) (recipient : BenefitRecipient) : Option Nat :=
  factorForAge smoothingFactors age recipient

/-- Repeal Schedules. Each list preserves the targets at its corresponding update.
The original repeal excepts only paragraphs 1 and 3 of section 480. -/
def originalRepealExceptedSections : List Nat := [475, 479, 481, 483, 594, 596]

def originalRepealExceptedSection480Paragraphs : List Nat := [1, 3]

def april2002RepealedSections : List Nat := [479, 481, 483]

def april2002RepealedSection480Paragraphs : List Nat :=
  originalRepealExceptedSection480Paragraphs

end QuebecLaw.IndustrialAccidents.CompensationSchedules
