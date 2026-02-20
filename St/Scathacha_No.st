;===============================================================================================
;---| 基本攻擊狀態列 |--------------------------------------------------------------------------
;===============================================================================================
;===========================================================================
;-| 站立 - 輕拳 |-----------------------------------------------------------
[Statedef 200]
Type     = S                      
MoveType = A                      
Physics  = S                      
Juggle   = 1
Ctrl     = 0
PowerAdd = 30*FVar(13)

[State 200];動作確認
Type = ChangeAnim
Trigger1 = Anim != 200
Value = 200

[State 200, ];某些射程很近的技能  AttackDist 修正
Type = AttackDist
Trigger1 = 1
Value = 75

[State 200, Width]
Type = Width
Trigger1 = (FrontEdgedist < 33) && (Animelem = 4)
Edge = 33,17

[State 200, Width]
Type = Width
Trigger1 = (FrontEdgedist < 33) && (Animelem = 7)
Edge = 17,17

[State 200, Turn]
Type = Turn
Trigger1 = (Var(59) > 0) && (AnimElemTime(1) = 0) && ((Enemynear,Pos x - Pos X)*Facing < 0)
Persistent = 0
IgnoreHitPause = 1

[State 200, NotHitBy]
Type = NotHitBy
TriggerAll = (!IsHelper) && (Var(48) > 0)
Trigger1 = Prevstateno != 4830
Trigger1 = (AnimElemTime(1) = 0)
Value = SCA
Time = 3+(2*Var(48))
IgnoreHitPause =  1

[State 200, 1];
Type = PlaySnd
Trigger1 = AnimElemTime(3) = 0
Value = 300, 0

;--------------------速度
[State 200]
Type = VelMul
Trigger1 = AnimElemTime(1) = 0
X = 0.5

[State 200]
Type = VelSet
Trigger1 = AnimElemTime(1) = 0
Y = 0

[State 200]
Type = VelAdd
Trigger1 = AnimElemTime(1) = 0
X = 1

[State 200]
Type = VelMul
Trigger1 = Vel X != [-0.5,0.5]
X = 0.9

[State 200, 1]                  ; ????(f)
Type = HitDef
Trigger1      = Time
Trigger1      = AnimElemTime(3) = 0
Attr          = S, NA
Damage        = 25*FVar(10),3*FVar(10)
GetPower      = 30*FVar(13),25*FVar(13)
GivePower     = 0,0
AnimType      = Light
GuardFlag     = MA
HitFlag       = MAF
Priority      = 3, Hit
PauseTime     = 3, 4
Sparkno       = S6000
Guard.Sparkno = S6021
Sparkxy       = -5, -79
Hitsound      = S400, 0
Guardsound    = S124, 0
Guard.Sparkno = S6021
Ground.Type   = High
Ground.SlideTime = 15
Ground.HitTime  =  15
Guard.HitTime = 11
Guard.SlideTime = 11
Ground.Velocity = -3.2
AirGuard.Velocity = -1.5,-2
Air.Velocity = -1.1,-2.4; -1*(Enemynear,Pos Y > -25)
Air.Type = High
Air.HitTime = 12
Air.Fall = 1
ID = 200
Fall.Recover =1
Fall.RecoverTime = 25
YAccel = 0.45

[State 200, Power]
Type = VarAdd
Trigger1 = AnimElemTime(1) = 0
var(52) = (30)*(Fvar(13))
IgnoreHitPause = 1
Persistent     = 0

[State 200, Power]
Type = VarAdd
Trigger1 = MoveHit = 1
Trigger2 = MoveGuarded = 1
var(52) = (30-(5*(MoveGuarded=1)))*(Fvar(13))
IgnoreHitPause = 1
Persistent     = 0

[State 200, NP];
Type = VarAdd
Trigger1 = Fvar(3) > 0
Trigger1 = MoveHit = 1
FV = 2
Value = (25*Fvar(10))*FVar(3)
IgnoreHitPause = 1
Persistent     = 0

[State 200, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;===========================================================================
;-| 站立 - 橫踢 |-----------------------------------------------------------
[Statedef 210]
Type     = S
MoveType = A
Physics  = S
Juggle   = 1
PowerAdd = 50*FVar(13)
Ctrl     = 0

[State 210];動作確認
Type = ChangeAnim
Trigger1 = Anim != 210
Value = 210

[State 210, Width];?面端?押???判定
Type = Width
Trigger1 = (FrontEdgedist < 44) && (Animelem = 4)
Edge = 44,17

[State 210, Width];?面端?押???判定
Type = Width
Trigger1 = Animelem = 9
Edge = 17,17

[State 210, NotHitBy]
Type = NotHitBy
TriggerAll = (!IsHelper) && (Var(48) > 0)
Trigger1 = Prevstateno != 4830
Trigger1 = (AnimElemTime(1) = 0)
Value = SCA
Time = 3+(6*Var(48))
IgnoreHitPause =  1

;--------------------速度
[State 210]
Type = VelMul
Trigger1 = PrevStateno != 100
Trigger1 = AnimElemTime(1) = 0
x = 0.3

[State 210]
Type = VelSet
Trigger1 = AnimElemTime(1) = 0
y = 0

[State 210]
Type = VelAdd
Trigger1 = AnimElemTime(2) = 0
x = 8

[State 210]
Type = VelMul
Trigger1 = Vel x != [-0.5,0.5]
x = 0.95

;---------------------[演出]
[State 210, 5];voice
Type = PlaySnd
Trigger1 = Animelem = 2
Value = 9200,3+(Random%3)
Channel = 0
LowPriority = 1

[State 210, 1];
Type = PlaySnd
Trigger1 = AnimElemTime(3) = 0
Value = 320, 0

;---------------------[攻?判定]
[State 210, HitDef]
Type = HitDef
TriggerAll = Time
Trigger1 = Animelem = 3
Trigger2 = Animelem = 5
Attr = S, NA
AnimType  = Medium
Damage    = ((25*(1+(0.5*Animelem=5)))*Fvar(8))*IfElse(Enemy,Const(Data.Defence)>150,Enemy,Const(Data.Defence)/150,1)*FVar(10),3*FVar(10)
Priority  = 4, Hit
GetPower  = 30*FVar(13),25*FVar(13)
GivePower = 0,0
GuardFlag = MA
PauseTime = 6,7
Sparkno   = S6000
Guard.Sparkno= S6021
Sparkxy   = -10,-70
Hitsound   = S410,1
Guardsound = S124,0+(Animelem=5)
Guard.Sparkno = s-1
Ground.Type = High
Ground.SlideTime = 15+(3*Animelem=5)
Ground.HitTime  = 15+(3*Animelem=5)
Guard.HitTime = 14
Guard.SlideTime = 14
Ground.Velocity = - 5.5
Air.Velocity = -4.5,-1.6
Guard.Velocity = - 6.5
AirGuard.Velocity = -2.2,-2.4
ID = 210
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = 25
Ground.CornerPush.VelOff   = -5
Air.CornerPush.VelOff      = -5
Down.CornerPush.VelOff     = -5
Guard.CornerPush.VelOff    = -5
YAccel = 0.45

[State 210, Power]
Type = VarAdd
Trigger1 = AnimElemTime(1) = 0
var(52) = (50) * (Fvar(13))
IgnoreHitPause = 1
Persistent     = 0

[State 210, Power]
Type = VarAdd
Trigger1 = MoveHit = 1
Trigger2 = MoveGuarded = 1
var(52) = (50+(10*(MoveHit=1))) * (Fvar(13))
IgnoreHitPause = 1
Persistent     = 0

[State 210, NP];
Type = VarAdd
Trigger1 = Fvar(3) > 0
Trigger1 = MoveHit = 1
FV = 2
Value = ((50*(1+(0.5*Animelem=5)))*Fvar(8))*Fvar(10)*FVar(3)
IgnoreHitPause = 1
Persistent     = 0

[State 210, Rate計算]
Type = VarSet
Trigger1 = MoveHit = 1
fvar(8) = fvar(8)*0.95
IgnoreHitPause = 1
Persistent     = 0


[State 210, 5]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;---------------------------------------------------------------------------

;===========================================================================
;-| 站立 - 後槍頂 |---------------------------------------------------------
[Statedef 230]
Type    = S
MoveType= A
Physics = S
Juggle  = 1
PowerAdd= 50*FVar(13)
Ctrl = 0

[State 230];動作確認
Type = ChangeAnim
Trigger1 = Anim != 230
Value = 230

[State 230, Turn]
Type = Turn
;Trigger1 = var(59)>0
Trigger1 = AnimElemTime(1) = 0
Trigger1 = ((EnemyNear(Var(55)),Pos X - Pos X)*Facing) < -5
IgnoreHitPause = 1
Persistent = 0

[State 230, NotHitBy]
Type = NotHitBy
TriggerAll = (!IsHelper) && (Var(48) > 0)
Trigger1 = Prevstateno != 4830
Trigger1 = (AnimElemTime(1) = 0)
Value = SCA
Time = 4+(7*Var(48))
IgnoreHitPause =  1

;--------------------速度
[State 230, 0]
Type = VelMul
Trigger1 = AnimElemTime(1) = 0
x = 0.5

[State 230, 1]
Type = VelSet
Trigger1 = AnimElemTime(1) = 0
y = 0
[State 230, 2]
Type = VelAdd
Trigger1 = AnimElemTime(4) = 0
x = 12   ;+ 6*(EnemyNear,MoveType != H) + 8*(EnemyNear,MoveType = H)*0.01*(P2dist x)*(0.4+0.3*(P2dist x<150)+0.3*(P2dist x<250))

[State 230, 3]
Type = VelMul
Trigger1 = Vel X != [-0.5,0.5]
x = 0.95

[State 230, 5]
Type = PlaySnd
Trigger1 = AnimElemTime(3) = 0
Value = 320, 0

[State 230, 6]                 ; ???? 12f
Type = HitDef
TriggerAll = Time
Trigger1 = AnimElemTime(5) = 0 || AnimElemTime(6) = 0
Trigger1 = MoveContact = 0 && MoveReversed = 0
Attr = S, NA
AnimType  = Hard
Damage    = ((60*Fvar(8))*Fvar(10)),4*FVar(10)
Priority = 4, Hit
GetPower  = 50*FVar(13),40*FVar(13)
GivePower = 0,0
GuardFlag = MA
PauseTime = 6,6
Sparkno = S6000
Sparkxy = -10,-75
Hitsound   = S400,1
Guardsound = S121,0
Guard.Sparkno = S6022
Ground.Type = Low
Ground.SlideTime = 20
Ground.HitTime  = 20
Guard.HitTime = 16
Guard.SlideTime = 16
Ground.Velocity = - 8.5
Air.Velocity = -7.2,-4.1
Guard.Velocity = - 9
AirGuard.Velocity = -2.5,-3
ID = 230
Fall = 0
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = 25
Ground.CornerPush.VelOff   = -11
Air.CornerPush.VelOff      = -11
Down.CornerPush.VelOff     = -11
Guard.CornerPush.VelOff    = -11
YAccel = 0.45
;---------------------------
Envshake.Time = 6
Envshake.ampl = 5
Envshake.freq = 40

[State 230, Power]
Type = VarAdd
Trigger1 = AnimElemTime(1) = 0
var(52) = (50)*(Fvar(13))
IgnoreHitPause = 1
Persistent     = 0

[State 230, Power]
Type = VarAdd
Trigger1 = MoveHit = 1
Trigger2 = MoveGuarded = 1
var(52) = (50-(10*(MoveGuarded=1)))*(Fvar(13))
IgnoreHitPause = 1
Persistent     = 0

[State 230, NP];
Type = VarAdd
Trigger1 = Fvar(3) > 0
Trigger1 = MoveHit = 1
FV = 2
Value = ((60*Fvar(8))*Fvar(10))*FVar(3)
IgnoreHitPause = 1
Persistent     = 0

[State 230, Rate計算]
Type = VarSet
Trigger1 = MoveHit = 1
fvar(8) = fvar(8)*0.90
IgnoreHitPause = 1
Persistent     = 0

[State 230, 7]
Type = TargetState
Trigger1 = Enemynear,StateType = A
Trigger1 = MoveHit && NumTarget(230)
Value = 4823
Ctrl = 0
IgnoreHitPause = 1         ;防止?住?方  所以?不?
Persistent     = 0

[State 230, 8]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;===========================================================================
;-| 站立 - 迴旋槍 |---------------------------------------------------------
[Statedef 260]
Type    = S
MoveType= A
Physics = S
Juggle  = 1
PowerAdd= 80*FVar(13)
Ctrl = 0

[State 260];動作確認
Type = ChangeAnim
Trigger1 = Anim != 260
Value = 260

[State 260, Turn]
Type = Turn
;Trigger1 = var(59)>0
Trigger1 = AnimElemTime(1) = 0
Trigger1 = ((EnemyNear(Var(55)),Pos X - Pos X)*Facing) < -5
IgnoreHitPause = 1
Persistent = 0

[State 260, NotHitBy]
Type = NotHitBy
TriggerAll = (!IsHelper) && (Var(48) > 0)
Trigger1 = Prevstateno != 4830
Trigger1 = (AnimElemTime(1) = 0)
Value = SCA
Time = 8+(7*Var(48))
IgnoreHitPause =  1

;--------------------速度
[State 260, 0]
Type = VelMul
Trigger1 = AnimElemTime(1) = 0
x = 0.5

[State 260, 1]
Type = VelSet
Trigger1 = AnimElemTime(1) = 0
y = 0

[State 260, 2]
Type = VelAdd
Trigger1 = AnimElemTime(2) = 0
x = 10  ; + 6*(EnemyNear,MoveType != H) + 8*(EnemyNear,MoveType = H)*0.01*(P2dist x)*(0.4+0.3*(P2dist x<150)+0.3*(P2dist x<250))

[State 260, 3]
Type = VelMul
Trigger1 = AnimElemTime(5) > 0
Trigger1 = Vel x != [-0.5,0.5]
x = 0.9

[State 260]
Type = Explod
Trigger1 = AnimelemTime(5) = 0
Anim = 6757
ID = 6757
Pos = 22,-67 ;-58
Scale = 0.5,0.5
PosType = P1
OwnPal = 1
BindTime = 7
SprPriority = 4
RemoveOnGetHit = 1
IgnoreHitPause = 1
Persistent = 0

[State 260, 4];voice
Type = PlaySnd
Trigger1 = (Alive) && (Random < 699)
Trigger1 = AnimElemTime(2) = 0
Value = 10200,3+(Random%2)
Channel = 9
LowPriority = 1

[State 260, 5];
Type = PlaySnd
Trigger1 = AnimElemTime(4) = 0
Value = 340, 0

[State 260, 6]                    ; ???? 18f
Type = HitDef
TriggerAll = Time
Trigger1 = AnimElemTime(5) = 0
Attr = S, NA
AnimType  = Hard
Damage    = ((95*Fvar(8))*Fvar(10))*(IfElse(Enemy,Const(Data.Defence)>200,Enemy,Const(Data.Defence)/200,1)),5*FVar(10)
Priority  = 4, Hit
GetPower  = 80*FVar(13),60*FVar(13)
GivePower = 0,0
GuardFlag = MA
PauseTime = 10,10
Sparkno = S6009+(Random%12)
Sparkxy = 0,-75
Hitsound   = S420,2
Guardsound = S122,0
Guard.Sparkno = s-1
Ground.Type = High
Ground.SlideTime = 25
Ground.HitTime  = 25
Guard.HitTime = 15
Guard.SlideTime = 15
Ground.Velocity = - 5.5
Air.Velocity = -4.2,-2.6
Guard.Velocity = - 7
AirGuard.Velocity = -3.5,-2
ID = 260
Fall = 0
Air.Fall = 1
Fall.Recover =1
Fall.RecoverTime = 25
Ground.CornerPush.VelOff   = -15
Air.CornerPush.VelOff      = -15
Down.CornerPush.VelOff     = -15
Guard.CornerPush.VelOff    = -15
YAccel = 0.45
;---------------------------
Envshake.Time = 4
Envshake.ampl = 4
Envshake.freq = 40

[State 260, Power]
Type = VarAdd
Trigger1 = AnimElemTime(1) = 0
var(52) = (80)*(Fvar(13))
IgnoreHitPause = 1
Persistent     = 0

[State 260, Power]
Type = VarAdd
Trigger1 = MoveHit = 1
Trigger2 = MoveGuarded = 1
var(52) = (80-(20*(MoveGuarded=1)))*(Fvar(13))
IgnoreHitPause = 1
Persistent     = 0

[State 260, NP];
Type = VarAdd
Trigger1 = Fvar(3) > 0
Trigger1 = MoveHit = 1
FV = 2
Value = ((95*Fvar(8))*Fvar(10))*FVar(3)
IgnoreHitPause = 1
Persistent     = 0

[State 260, Rate計算]
Type = VarSet
Trigger1 = MoveHit = 1
fvar(8) = fvar(8)*0.85
IgnoreHitPause = 1
Persistent     = 0

[State 260, 7]
Type = TargetState
Trigger1 = Enemynear,StateType = A
Trigger1 = MoveHit = 1 && NumTarget(260)
Trigger1 = (Target,PrevStateNo != 4823) && (Target,StateNo != 4823)
Value = 4820
Ctrl = 0
IgnoreHitPause = 1         ;防止?住?方  所以?不?
Persistent     = 0

[State 260, 7]
Type = TargetState
Trigger1 = Enemynear,StateType = A
Trigger1 = MoveHit = 1 && NumTarget(260)
Trigger1 = Target,PrevStateNo = 4823
Value = 4823
Ctrl = 0
IgnoreHitPause = 1         ;防止?住?方  所以?不?
Persistent     = 0

[State 260, 8]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1


;===========================================================================
;-| 236C - 站立 - 大劈落 |--------------------------------------------------
[Statedef 270]
Type     = S
MoveType = A
Physics  = S
Juggle   = 1
PowerAdd = 0
Ctrl = 0

[State 270, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 270
Value = 270

[State 270, Turn]
Type = Turn
;Trigger1 = var(59)>0
Trigger1 =  Time = 0
Trigger1 =  (  (EnemyNear(var(55)),Pos x - Pos x)*Facing  )    < -5
IgnoreHitPause = 1
Persistent = 0

[State 270, NotHitBy]
Type = NotHitBy
TriggerAll = (!IsHelper) && (Var(48) < 2) && (Var(40) <= 2)
Trigger1 = Prevstateno != 4830
Trigger1 = (AnimElemTime(1) = 0)
Value = SCA
Time = 10+(14*Var(48))
IgnoreHitPause =  1

[State 270, NotHitBy]
Type = NotHitBy
TriggerAll = (!IsHelper)
Trigger1 = (Var(48) >= 2)
Trigger2 = (Var(40) > 2)
Value = SCA
Time = 2
IgnoreHitPause =  1

[State 270]
Type = PosAdd
Trigger1 = AnimElemTime(2) < 0
Trigger1 = BackEdgeBodyDist > 160
X = -BackEdgeBodyDist + 160
Ignorehitpause = 1

[State 4000, Explod]
Type = Explod
Trigger1 = AnimElemTime(1) = 0
Anim = 18002
ID = 18002
PosType = back
Pos = 0,0 
Facing = 1
Scale = 20,20
BindTime = -1
OwnPal = 1
Sprpriority = -999
SupermoveTime = 9999
PausemoveTime = 9999

[State 270]                             ;----?光
Type = Explod
Trigger1 = AnimElemTime(1) = 0
Anim = 13170
ID = 13170
PosType = p1
Pos = -9,-85
Scale = 0.5,0.5
Sprpriority = 5
SupermoveTime = 9999
PausemoveTime = 9999
BindTime = -1
OwnPal = 1
Ignorehitpause = 1
Persistent = 0

[State 270, SuperPause]
Type = SuperPause
Trigger1 = AnimElemTime(1) = 0
Time = 25
MoveTime = 0
Anim = -1
Sound = S8000, 30
Darken = 190
PowerAdd = -1000
Persistent = 0

[State 270, Power]
Type = VarAdd
Trigger1 = AnimElemTime(1) = 0
var(52) = -1000
IgnoreHitPause = 0
Persistent = 0

[State 270, Width]
Type = Width
Trigger1 = (AnimElemTime(5) = 0)
Edge = 133,17

;--------------------速度
[State 270 ,0]
Type = VelMul
Trigger1 = AnimElemTime(1) = 0
x = 0.2

[State 270 ,1]
Type = VelSet
Trigger1 = AnimElemTime(1) = 0
y = 0

[State 270 ,2]
Type = VelAdd
Trigger1 = AnimElemTime(2) = 0
x = 5

[State 270 ,3]
Type = VelAdd
Trigger1 = AnimElemTime(5) = 0
x = 2

[State 270 ,4]
Type = VelAdd
Trigger1 = AnimElemTime(6) = 0
x = 0

[State 270 ,5]
Type = VelMul
Trigger1 = Vel x != [-0.5,0.5]
x = 0.9

[State 270]
Type = Explod
Trigger1 = AnimElemTime(4) = 0
Anim = 6760
ID = 6760   
Pos = 32,-10
Scale = 1,1
PosType = P1
Facing = -1
OwnPal = 1
BindTime = -1
SprPriority = 4
RemoveOnGetHit = 1
IgnoreHitPause = 1
Persistent = 0

[State 270]
Type = Explod
Trigger1 = NumExplod(7301) = 0
Trigger1 = AnimElemTime(6) = 0
Anim = 7301
ID = 7301
PosType = P1
Pos = 100,0
Scale = 0.5,0.5
BindTime = 1
Under = 0
OwnPal = 1
Sprpriority = 3
IgnorehitPause = 0

[State 270]
Type = Explod
Trigger1 = NumExplod(7301) = 0
Trigger1 = AnimElemTime(7) = 0
Anim = 7301
ID = 7301
PosType = P1
Pos = 150,0
Scale = 0.5,0.5
BindTime = 1
Under = 0
OwnPal = 1
Sprpriority = 3
IgnorehitPause = 0

[State 270, 5];voice
Type = PlaySnd
Trigger1 = Random < 700
Trigger1 = AnimElemTime(2) = 0
Value = 10200,16
Voulme = 440
Channel = 9
LowPriority = 1

[State 270, 1];
Type = PlaySnd
Trigger1 = AnimElemTime(2) = 0
Value = 500, 4

[State 270, 2]                    ; ???? 22f
Type = HitDef
TriggerAll = Time
Trigger1 = AnimElemTime(6) = 0 || AnimElemTime(7) = 0
Trigger1 = MoveContact = 0 && MoveReversed = 0
Attr          = S, NA
AnimType      = Hard
Damage        = ((115*Fvar(8))*Fvar(11))*(IfElse(Enemy,Const(Data.Defence)>100,Enemy,Const(Data.Defence)/100,1)),25*Fvar(11)
Priority      = 7, Hit
GetPower      = 0,0
GivePower     = 0,0
GuardFlag     = HA
PauseTime     = 0,10
Sparkno       = S6009+Random%12
Sparkxy       = -40+Random%40,-74+Random%50
Hitsound      = S420,3
Guardsound    = S122,0
Guard.Sparkno = S6022
Ground.Type  = High
Ground.SlideTime = 25
Ground.HitTime  = 25
Guard.HitTime = 18
Guard.SlideTime = 18
Ground.Velocity = - -7.5
Air.Velocity = -6.2,-4.1
Guard.Velocity = - 7
AirGuard.Velocity = -3.5,-3
ID = 270
Fall = 1
Air.Fall = 1
Fall.Recover =1
Fall.RecoverTime = 25
Ground.CornerPush.VelOff   = -15
Air.CornerPush.VelOff      = -15
Down.CornerPush.VelOff     = -15
Guard.CornerPush.VelOff    = -15
YAccel = 0.45
;---------------------------
Envshake.Time = 4
Envshake.ampl = 4
Envshake.freq = 40

[State 270, TargetBind]
Type = TargetBind
Trigger1 = (NumTarget) && (MoveHit = 1) && (Target,MoveType = H)
Pos = 110, -25
IgnoreHitPause = 1
Persistent     = 0

[State 270, NP];
Type = VarAdd
Trigger1 = Fvar(3) > 0
Trigger1 = MoveHit = 1
FV = 2
Value = ((115*Fvar(8))*Fvar(10))*FVar(3)
IgnoreHitPause = 1
Persistent     = 0

[State 270, Rate計算]
Type = VarSet
Trigger1 = MoveHit = 1
fvar(8) = fvar(8)*0.7
IgnoreHitPause = 1
Persistent     = 0

[State 270]
Type = TargetState
TriggerAll = (NumTarget) && (Target,Stateno != [120,159])
Trigger1 = (Target,MoveType = H) && (MoveHit = 1)
ID = 270
Value = 277
IgnoreHitPause = 1
Persistent     = 0

[State 1250];衝擊波
Type = Helper
Trigger1 = NumHelper(275) = 0
Trigger1 = AnimElemTime(5) = 0
HelperType = Player
Name = "Hel"
PosType = P1
Pos = 100,0
OwnPal = 1
Stateno = 275
ID = 275
IgnoreHitPause = 1

[State 270, 5]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;===========================================================================
;-| 236C - 站立 - 大劈落 - Helper |-----------------------------------------
[Statedef 275]
Type = S
MoveType = I
Physics = N
Ctrl = 0
VelSet = 0,0

[State 275]
Type = SelfState
Trigger1 = !Ishelper
Value = 0
Ignorehitpause = 1
PausemoveTime = 9999999
SupermoveTime = 9999999

[State 275];???確認
Type = ChangeAnim
Trigger1 = Anim != 275
Value = 275

[State 275, 時間]
Type = VarAdd
Trigger1 = 1
fvar(39) = 1

[State 275, ??]
Type = AssertSpecial
Trigger1 = 1
Flag = Invisible
Ignorehitpause=1

[State 275];???無視
Type = ScreenBound
Trigger1 = Ishelper
Value = 0

[State 275, 影??]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow


[State 275]
Type = Explod
Trigger1 = Fvar(39) < 12
Trigger1 = GameTime%2 = 0
Anim = 1390
Pos = 25*Fvar(39),0
Scale = 0.7,0.7;0.33,0.33
PosType = P1
OwnPal = 1
ID = 1390                ;
BindTime = 1
SprPriority = 4
RemoveongetHit = 1

[State 275]
Type = Explod
Trigger1 = Fvar(39) < 12
Trigger1 = GameTime%2 = 0
Anim = 1392
Pos = 25*Fvar(39),0
Scale = 0.7,0.7;0.33,0.33
PosType = P1
OwnPal = 1
ID = 1392                ;
BindTime = 1
SprPriority = 5

[State 210]
Type = Explod
Trigger1 = 1
Trigger1 = Fvar(39) < 12
Trigger1 = GameTime%2 = 0
Anim = 6820
ID = 6820
PosType = P1
Pos = 25*Fvar(39),0
Scale = 0.66,1.5
BindTime = -1
Under = 0
Ownpal = 1
Sprpriority = 6
IgnorehitPause = 0

[State 275, AttackMulSet]
Type = AttackMulSet
Trigger1 = 1
Value = Root,Fvar(10)*Root,Fvar(8)

[State 275, Projectile]               ;   ???? 27
Type = Projectile
Trigger1 = Fvar(39) = 1
ProjID = 1390
ProjAnim = 1391
ProjHitAnim = 9998
ProjremAnim = 9998
ProjcancelAnim = 9998
Projscale = 1.5,1.5
ProjRemove = 1
ProjRemoveTime = 9
Velocity = 0,0
RemVelocity = 0,0
ProjHits = 1
ProjPriority = 5
OffSet = 35,0
PosType = P1
Attr          = S, SP
Damage        = (70+Random%16)*(IfElse(Enemy,Const(Data.Defence)>100,Enemy,Const(Data.Defence)/100,1)),20
AnimType      = Hard
HitFlag       = MAF
GuardFlag     = MA
GetPower      = 30*Fvar(13), 30*Fvar(13)
GivePower     = 0,0
PauseTime     = 0,0
SparkNo          = S6009+Random%12
Guard.SparkNo    = S6021
SparkXY          = -40+Random%40,-50+Random%20
Hitsound      = S420,2
Guardsound    = S121,0
Ground.Type = High
Ground.SlideTime = 21
Ground.HitTime  = 21
Guard.HitTime = 16
Guard.SlideTime = 16
Ground.Velocity = -7.2,-1.7
Air.Velocity = -7.2,-1.7
Guard.Velocity = -5;-3.5
Air.Fall = 1
Fall = 1
Fall.RecoverTime = 15
ID = 1390
NochainID = 9999
YAccel = .40
P2StateNo = 276

[State 275, Projectile]               ;   ???? 27
Type = Projectile
Trigger1 = Fvar(39) = 4 || Fvar(39) = 7 || Fvar(39) = 10 || Fvar(39) = 13 || Fvar(39) = 16
ProjID = 1390
ProjAnim = 1391
ProjHitAnim = 9998
ProjremAnim = 9998
ProjcancelAnim = 9998
Projscale = 1.5,1.5
ProjRemove = 1
ProjRemoveTime = 9
Velocity = 0,0
RemVelocity = 0,0
ProjHits = 1
ProjPriority = 5
OffSet = 16.6*Fvar(39),0
PosType = P1
Attr          = S, SP
Damage        = (70+Random%16)*(IfElse(Enemy,Const(Data.Defence)>100,Enemy,Const(Data.Defence)/100,1)),6
AnimType      = Hard
HitFlag       = MAF
GuardFlag     = MA
GetPower      = 30*Fvar(13), 30*Fvar(13)
GivePower     = 0,0
PauseTime     = 0,0
SparkNo          = S6009+Random%12
Guard.SparkNo    = S6021
SparkXY          = -40+Random%40,-50+Random%20
Hitsound      = S420,2
Guardsound    = S121,0
Ground.Type = High
Ground.SlideTime = 21
Ground.HitTime  = 21
Guard.HitTime = 16
Guard.SlideTime = 16
Ground.Velocity = -7.2,-1.7
Air.Velocity = -7.2,-1.7
Guard.Velocity = -5;-3.5
Air.Fall = 1
Fall = 1
Fall.RecoverTime = 15
ID = 1390
NochainID = 9999
YAccel = .40
P2StateNo = 276
;-----------Color change-------------
;Palfx.Time = 48
;Palfx.Add = 122,11,66
;Palfx.SinAdd = 122,33,66,12
;Palfx.Color = 0
;Palfx.Invertall = 1
;-----------------;-----------------Proj

[State 275, DestroySelf]
Type = DestroySelf
Trigger1 = Fvar(39) > 15
IgnoreHitPause = 1

[State 275]
Type = Changestate
Trigger1 = 1
Value = 5150
Ignorehitpause = 1


;===========================================================================
;-| 236C - 站立 - 大劈落 - Helper - 對手狀態 |------------------------------
[Statedef 276]
Type    = A
MoveType= H
Physics = N
Sprpriority = 1

[State 276, 1]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 276
Ignorehitpause = 1

[State 276]
Type = Turn
Trigger1 = 1
Trigger1 = EnemyNear,Facing = Facing
;Trigger1 = (EnemyNear,Pos X - Pos X)*Facing  < 0
Trigger1 = Time = 0
Ignorehitpause = 1

[State 276, PlayerPush]
Type = PlayerPush
Trigger1 = 1
Value = 0     ;    碰撞  =1   ,?碰撞 = 0

[State 276, Width];?面端?押???判定
Type = Width
Trigger1 = 1;Animelem = 1
Edge = 12,12

[State 276, 0]
Type = PosAdd
Trigger1 = Time = 0
x = -33
Ignorehitpause = 1

[State 276, 0]
Type = PosSet
Trigger1 = Time = 0
Trigger1 = Pos Y < -50
Y = -50
Ignorehitpause = 1

[State 276, 0]
Type = VelSet
Trigger1 = Time = 0
x = -1;0.2
y = -1.7
Ignorehitpause = 1

[State 276, 1] ;          重力
Type = VelAdd
Trigger1 = 1
y = 0.5   +0.1*(Time > 20)   +0.1*(Time > 30)  +0.1*(Time > 40)
Ignorehitpause = 1

[State 276, 3]
Type = ChangeState
Trigger1 = Time > 5
Trigger1 = (BackEdgedist < 20) || (FrontEdgeBodyDist < 10)
Value = 4917
Ignorehitpause=1

[State 276, 2]
Type = SelfState
TriggerAll = Time > 11
Trigger1 = (Vel Y > 0) && (Pos Y >= 0)
Value = 5100
;Ignorehitpause = 1

[State 276, 3]            ;防止卡住
Type = SelfState
Trigger1 = Time > 59
Value = 5210
Ignorehitpause = 1

;===========================================================================
;-| 236C - 站立 - 大劈落 - 對手狀態 |---------------------------------------
[Statedef 277]
Type    = A
MoveType= H
Physics = N
Sprpriority = 1

[State 277, 1]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 276
Ignorehitpause = 1

[State 277]
Type = Turn
Trigger1 = 1
Trigger1 = EnemyNear,Facing = Facing
;Trigger1 = (EnemyNear,Pos X - Pos X)*Facing  < 0
Trigger1 = Time = 0
Ignorehitpause = 1

[State 277, PlayerPush]
Type = PlayerPush
Trigger1 = 1
Value = 0     ;    碰撞  =1   ,?碰撞 = 0

[State 277, Width];?面端?押???判定
Type = Width
Trigger1 = 1;Animelem = 1
Edge = 12,12

[State 277, 0]
Type = VelSet
Trigger1 = Time = 0
x = -15.2
y = -1.7
Ignorehitpause = 1

[State 277, 1] ;          重力
Type = VelAdd
Trigger1 = Time > 13
y = 0.5   +0.1*(Time > 20)   +0.1*(Time > 30)  +0.1*(Time > 40)
Ignorehitpause = 1

[State 277, 3]
Type = ChangeState
Trigger1 = 1
Trigger1 = (BackEdgedist < 20) || (FrontEdgeBodyDist < 10)
Value = 4917
Ignorehitpause=1

[State 277, 2]
Type = SelfState
TriggerAll = Time > 11
Trigger1 = (Vel Y > 0) && (Pos Y >= 0)
Value = 5100
;Ignorehitpause = 1

[State 277, 3]            ;防止卡住
Type = SelfState
Trigger1 = Time > 59
Value = 5210
Ignorehitpause=1

;===========================================================================
;-| 236B - 站立 - 雙槍突刺 |------------------------------------------------
[Statedef 240]
Type    = S
MoveType= A
Physics = S
Juggle  = 1
PowerAdd= 75*FVar(13)
Ctrl = 0

[State 240, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 240
Value = 240

[State 240, 5];voice
Type = PlaySnd
Trigger1 = AnimElemTime(2) = 0
Value = 10200,16
Voulme = 440
Channel = 9
LowPriority = 1

[State 240, NotHitBy]
Type = NotHitBy
TriggerAll = (!IsHelper)
Trigger1 = Prevstateno != 4830
Trigger1 = (AnimElemTime(1) = 0)
Value = SCA
Time = 10+(11*Var(48))
IgnoreHitPause =  1

;--------------------速度
[State 240, 0]
Type = VelMul
Trigger1 = AnimElemTime(1) = 0
x = 0.5

[State 240, 1]
Type = VelSet
Trigger1 = AnimElemTime(1) = 0
y = 0

[State 240, 2]
Type = VelAdd
Trigger1 = AnimElemTime(4) = 0
x = 8

[State 240, 3]
Type = VelSet
Trigger1 = AnimElemTime(8) = 0
x = 0

[State 240, 4]
Type = VelMul
Trigger1 = Vel x != [-0.5,0.5]
x = 0.8

[State 1300, 2];
Type = PlaySnd
Trigger1 = AnimElemTime(1) = 0
Value = 1300, 2

[State 240, 5];
Type = PlaySnd
Trigger1 = AnimElemTime(8) = 0
Value = 350, 0

[State 240, 6];
Type = PlaySnd
Trigger1 = AnimElemTime(13) = 0
Value = 360, 0

[State 240, HitDef]                    ; ???? 20f
Type = HitDef
TriggerAll = Time
Trigger1  = AnimElemTime(6) = 0
Attr      = S, NA
AnimType  = Hard
Damage    = ((70*Fvar(8))*Fvar(10))*(IfElse(Enemy,Const(Data.Defence)>200,Enemy,Const(Data.Defence)/200,1)),6
Priority      = 5, Hit
GetPower      = 75*Fvar(13), 60*Fvar(13)
GivePower     = 0,0
GuardFlag     = HA
PauseTime     = 0,6
SparkNo       = S6009+Random%12
Guard.SparkNo = S6021
SparkXY       = -40+Random%40,-74+Random%50
Hitsound      = S420,2
Guardsound    = S122,0
Ground.Type = High
Ground.SlideTime = 25
Ground.HitTime  = 25
Guard.HitTime = 14
Guard.SlideTime = 14
Ground.Velocity = - 2.5
Air.Velocity = -6.2,-4.1
Guard.Velocity = - 5
AirGuard.Velocity = -2,-3
ID = 240
Fall = 0
Air.Fall = 1
Fall.Recover =1
Fall.RecoverTime = 25
Ground.CornerPush.VelOff   = 0
Air.CornerPush.VelOff      = 0
Down.CornerPush.VelOff     = 0
Guard.CornerPush.VelOff    = 0
YAccel = 0.45
;---------------------------
Envshake.Time = 6
Envshake.ampl = 6
Envshake.freq = 60

[State 240, TargetState]
Type = TargetState
Trigger1 = (NumTarget) && (Target,StateNo != 245) && (Target,MoveType = H) && (Target,StateType != A)
Trigger1 = MoveHit = 1 && NumTarget(240)
Value = 245
Ctrl = 0
IgnoreHitPause = 1

[State 240, TargetBind]
Type = TargetBind
Trigger1 = (NumTarget) && (Target,StateNo = 245) && (Target,MoveType = H)
Trigger1 = (AnimElemTime(5) > 0 && AnimElemTime(12) < 0)
Pos = 115, -55

[State 240, TargetBind]
Type = TargetBind
Trigger1 = (NumTarget) && (Target,StateNo = 245) && (Target,MoveType = H)
Trigger1 = (AnimElemTime(12) = 0)
Pos = 114, -54

[State 240, TargetBind]
Type = TargetBind
Trigger1 = (NumTarget) && (Target,StateNo = 245) && (Target,MoveType = H)
Trigger1 = (AnimElemTime(13) = 0)
Pos = 113, -53

[State 200, Width]
Type = Width
Trigger1 = (NumTarget) && (Target,StateNo = 245) && (Target,MoveType = H)
Trigger1 = (AnimElemTime(14) < 0)
Edge = 125,17

[State 240, HitDef2]                    ; ???? 19f
Type = HitDef
TriggerAll = Time
Trigger1      = (AnimElemTime(14) = 0) || (AnimElemTime(15) = 0)
Attr          = S, NA
AnimType      = Hard
Damage        = ((70*Fvar(8))*Fvar(10))*(IfElse(Enemy,Const(Data.Defence)>100,Enemy,Const(Data.Defence)/100,1)),4
Priority      = 4, Hit
GetPower      = 75*Fvar(13), 60*Fvar(13)
GivePower     = 0,0
GuardFlag     = MA
PauseTime     = 10,10
SparkNo       = S6009+Random%12
Guard.SparkNo = S6021
SparkXY       = -40+Random%40,-74+Random%50
Hitsound      = S420,1
Guardsound    = S122,0
Ground.Type    = High
Ground.SlideTime = 25
Ground.HitTime  = 25
Guard.HitTime = 14
Guard.SlideTime = 14
Ground.Velocity = -12,-8
Air.Velocity = -12,-8
Guard.Velocity = 2
AirGuard.Velocity = 1,-3
ID = 245
Fall = 1
Air.Fall = 1
Fall.Recover =1
Fall.RecoverTime = 25
;Ground.CornerPush.VelOff   = 0
;Air.CornerPush.VelOff      = 0
;Down.CornerPush.VelOff     = 0
;Guard.CornerPush.VelOff    = 0
YAccel = 0.45
;---------------------------
;Envshake.Time = 4
;Envshake.ampl = 4
;Envshake.freq = 40

[State 240, TargetFacing]
Type = TargetFacing
Trigger1 = (NumTarget) && (Target,MoveType = H)
Trigger1 = (AnimElemTime(14) = 0)
Value = 1

[State 240, TargetState]
Type = TargetState
Trigger1 = (NumTarget) && (Target,StateNo = 245) && (Target,MoveType = H)
Trigger1 = (AnimElemTime(14) = 0) || (AnimElemTime(15) = 0)
Trigger2 = (NumTarget) && (Target,StateNo != 246) && (Target,MoveType = H)
Trigger2 = MoveHit = 1 && NumTarget(245)
Value = 246
Ctrl = 0
IgnoreHitPause = 1
Persistent     = 0

[State 240, TargetBind]
Type = TargetBind
Trigger1 = (NumTarget) && (Target,StateNo = [245,246]) && (Target,MoveType = H)
Trigger1 = (AnimElemTime(14) = 0)
Pos = -20, -15

[State 240, TargetLifeAdd]
Type = TargetLifeAdd
Trigger1 = (NumTarget) && (Target,StateNo = [245,246]) && (Target,MoveType = H)
Trigger1 = (AnimElemTime(14) = 0)
Value = -((Target,LifeMax*0.075)*Fvar(8))*FVar(10)
Absolute = 1
Kill = 1

[State 240, Power]
Type = VarAdd
Trigger1 = AnimElemTime(1) = 0
var(52) = (75-(10*(MoveGuarded=1))) * Fvar(13)
IgnoreHitPause = 1
Persistent     = 0

[State 240, Power]
Type = VarAdd
Trigger1 = MoveHit = 1
Trigger2 = MoveGuarded = 1
var(52) = (75-(10*(MoveGuarded=1))) * Fvar(13)
IgnoreHitPause = 1
Persistent     = 0

[State 240, NP];
Type = VarAdd
TriggerAll = Fvar(3) > 0
Trigger1 = MoveHit = 1
FV = 2
Value = ((75*Fvar(8))*Fvar(10))*FVar(3)
IgnoreHitPause = 1
Persistent     = 0

[State 240, NP];
Type = VarAdd
TriggerAll = Fvar(3) > 0
Trigger1 = (NumTarget) && (Target,StateNo = [245,246]) && (Target,MoveType = H)
Trigger1 = (AnimElemTime(14) = 0)
Trigger2 = MoveHit = 1
Trigger2 = (AnimElemTime(14) >= 0)
FV = 2
Value = ((75*Fvar(8))*Fvar(10))*FVar(3)
IgnoreHitPause = 1
Persistent     = 0

[State 240, Rate計算]
Type = VarSet
Trigger1 = MoveHit = 1
fvar(8) = fvar(8)*0.8
IgnoreHitPause = 1
Persistent     = 0

[State 240, 5]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;===========================================================================
;-| 抓住 - 對手狀態列 |-----------------------------------------------------
[Statedef 245]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0

[State 245]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 245

[State 245]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 2

[State 245]
Type = SelfState
Trigger1 = Time >= 50
Value = 5050

;===========================================================================
;-| 扔飛 - 對手狀態列 |-----------------------------------------------------
[Statedef 246]
Type    = A
MoveType= H
Physics = N
VelSet = -12.7,-7

[State 246, PlayerPush]
Type = PlayerPush
Trigger1 = 1
Value = 0     ;    0----?碰撞

[State 246, TargetVeladd]
Type = Veladd
Trigger1 = 1
Y = 0.4

[State 246, ChangeAnim2]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 246

[State 246, ]
Type = LifeSet
Trigger1 = Life < 10
Value = 0

[State 246, 3]
Type = ChangeState
Trigger1 = Time > 5
Trigger1 = (BackEdgedist < 20) || (FrontEdgeBodyDist < 10)
Value = 4917
Ignorehitpause=1

[State 246, SelfState]
Type = SelfState
Trigger1 = Vel Y >  0
Trigger1 = Pos Y >= 0
Value = 5100

[State 246, SelfState]
Type = SelfState
Trigger1 = Time  >= 60
Value = 5050

;===========================================================================
;-| 2A - 蹲下 - 下踢 |------------------------------------------------------
[Statedef 400]
Type    = C
MoveType= A
Physics = C
Juggle  = 1
PowerAdd= 50*FVar(13)
Ctrl = 0
SprPriority = 1

[State 400];動作確認
Type = ChangeAnim
Trigger1 = Anim != 400
Value = 400

[State 400, Turn]
Type = Turn
;Trigger1 = var(59) > 0
Trigger1 =  Time = 0
Trigger1 =  ((Enemynear,Pos x - Pos x)*Facing)<0
IgnoreHitPause = 1
Persistent = 0

[State 400, NotHitBy]
Type = NotHitBy
TriggerAll = (!IsHelper) && (Var(48) > 0)
Trigger1 = Prevstateno != 4830
Trigger1 = (AnimElemTime(1) = 0)
Value = SCA
Time = 1+(5*Var(48))+(3*(Var(40)>2))
IgnoreHitPause =  1

[State 400, AttackDist];某些射程很近的技能  AttackDist 修正
Type = AttackDist
Trigger1 = 1
Value = 120

;--------------------速度
[State 400, 0]
Type = VelMul
Trigger1 = AnimElemTime(1) = 0
x = 0.8;0.5

[State 400, 1]
Type = VelSet
Trigger1 = AnimElemTime(1) = 0
y = 0

[State 400, 2]
Type = VelAdd
Trigger1 = AnimElemTime(1) = 0
x = 0.3

[State 400, 3]
Type = VelSet
Trigger1 = AnimElemTime(4) = 0
x = 0

[State 400, 1]
Type = PlaySnd
Trigger1 = AnimElemTime(2) = 0
Value = 310, 0

[State 400, HitDef]
Type = HitDef
TriggerAll = Time
Trigger1 = AnimElemTime(3) = 0 || AnimElemTime(4) = 0
Trigger1 = MoveContact = 0 && MoveReversed = 0
Attr      = C, NA
Damage    = ((30*Fvar(8))*Fvar(10))*FVar(10),3*FVar(10)
Priority  = 3, Hit
AnimType  = Light
HitFlag   = MAF
GuardFlag = LA
GetPower  = 50*FVar(13),50*FVar(13)
GivePower = 0,0
PauseTime = 6, 6
Sparkno = S6000
Sparkxy = -15+(Random%10),-10+(Random%10)
Hitsound   = S410,0
Guard.Sparkno = S6021
Guardsound = S120,0
Ground.Type = Low
Ground.SlideTime = 15
Ground.HitTime  =  15
Guard.HitTime = 11
Guard.SlideTime = 11
Ground.Velocity = -5
Air.Velocity = -1.4,-3.8
AirGuard.Velocity = -1.2,-2.8
Fall.Recover = 1
Fall.RecoverTime = 25
ID = 400
YAccel = 0.45

[State 400, Power]
Type = VarAdd
Trigger1 = AnimElemTime(1) = 0
var(52) = 50 * Fvar(13)
IgnoreHitPause = 1
Persistent     = 0

[State 400, Power]
Type = VarAdd
Trigger1 = MoveHit = 1
Trigger2 = MoveGuarded = 1
var(52) = 50 * Fvar(13)
IgnoreHitPause = 1
Persistent     = 0

[State 400, NP];
Type = VarAdd
TriggerAll = Fvar(3) > 0
Trigger1 = MoveHit = 1
FV = 2
Value = (30*Fvar(10))*FVar(3)
IgnoreHitPause = 1
Persistent     = 0

[State 400] 
Type = TargetState
Trigger1 = Enemynear,StateType = A
Trigger1 = MoveHit && NumTarget(400)
Value = 4820
Ctrl = 0
IgnoreHitPause = 1         ;防止?住?方  所以?不?
Persistent     = 0

[State 400, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 11
Ctrl = 1

;===========================================================================
;-| 蹲下 - 下刺 |-----------------------------------------------------------
[Statedef 410]
Type    = C
MoveType= A
Physics = C
Juggle  = 1
PowerAdd= 80*Fvar(13)
Ctrl = 0

[State 410];動作確認
Type = ChangeAnim
Trigger1 = Anim != 410
Value = 410

[State 410, NotHitBy]
Type = NotHitBy
TriggerAll = (!IsHelper) && (Var(48) > 0)
Trigger1 = Prevstateno != 4830
Trigger1 = (AnimElemTime(1) = 0)
Value = SCA
Time = 2+(8*Var(48))
IgnoreHitPause =  1

;--------------------速度
[State 410, 0]
Type = VelMul
Trigger1 = AnimElemTime(1) = 0
x = 0.5

[State 410, 1]
Type = VelSet
Trigger1 = AnimElemTime(1) = 0
y = 0

[State 410, 2]
Type = VelAdd
Trigger1 = AnimElemTime(2) = 0
x = 2

[State 410, 3]
Type = VelSet
Trigger1 = AnimElemTime(4) = 0
x = 0

[State 410, 4];
Type = PlaySnd
Trigger1 = AnimElemTime(4) = 0
Value = 340, 0

[State 410]
Type = Explod
Trigger1 = AnimElemTime(3) = 0
Anim = 6761
ID = 6761
Pos = 37,-5
Scale = 0.9,0.9
PosType = P1
;Facing = -1
OwnPal = 1
BindTime = -1
SprPriority = 4
RemoveOnGetHit = 1
IgnoreHitPause = 1
Persistent = 0

[State 410, 5]
Type = HitDef
TriggerAll = Time
Trigger1 = AnimElemTime(4) = 0 || AnimElemTime(5) = 0
Trigger1 = MoveContact = 0 && MoveReversed = 0
Attr = C, NA
AnimType  = Medium
Damage    = ((65*Fvar(8))*Fvar(10))*(IfElse(Enemy,Const(Data.Defence)>200,Enemy,Const(Data.Defence)/200,1)),4
Priority = 4, Hit
GetPower  = 80*Fvar(13), 80*Fvar(13)
GivePower = 0,0
GuardFlag = LA
PauseTime = 8,8
Sparkno = S6009 + (Random%12)
Sparkxy = -30 + (Random%12),-25 + (Random%12)
Hitsound   = S420,1
Guardsound = S121,0
Guard.Sparkno = S6021
Ground.Type = Low
Ground.SlideTime = 22
Ground.HitTime  = 22
Guard.HitTime = 16
Guard.SlideTime = 16
Ground.Velocity = - 6.2
Air.Velocity = -4.8,-4.4
Guard.Velocity = - 7
AirGuard.Velocity = -4.1,-2
ID = 410
Fall = 0
Air.Fall = 1
Fall.Recover =1
Fall.RecoverTime = 30
Ground.CornerPush.VelOff   = -7
Air.CornerPush.VelOff      = -7
Down.CornerPush.VelOff     = -7
Guard.CornerPush.VelOff    = -7
YAccel = 0.45

[State 410, Power]
Type = VarAdd
Trigger1 = AnimElemTime(1) = 0
var(52) = 80 * Fvar(13)
IgnoreHitPause = 1
Persistent     = 0

[State 410, Power]
Type = VarAdd
Trigger1 = MoveHit = 1
Trigger2 = MoveGuarded = 1
var(52) = 80 * Fvar(13)
IgnoreHitPause = 1
Persistent     = 0

[State 410, NP];
Type = VarAdd
TriggerAll = Fvar(3) > 0
Trigger1 = MoveHit = 1
FV = 2
Value = ((65*Fvar(8))*Fvar(10))*FVar(3)
IgnoreHitPause = 1
Persistent     = 0

[State 410, Rate計算]
Type = VarSet
Trigger1 = MoveHit = 1
fvar(8) = fvar(8)*0.95
IgnoreHitPause = 1
Persistent     = 0

[State 410, 6]
Type = TargetState
Trigger1 = fvar(19)>0
Trigger1 = Enemynear,StateType = A
Trigger1 = MoveHit && NumTarget(410)
Value = 3266
Ctrl = 0
IgnoreHitPause = 1
Persistent     = 0

[State 410, 7]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 11
Ctrl = 1

;===========================================================================
;-| 蹲下 - 上踢 |-----------------------------------------------------------
[Statedef 420]
Type    = C
MoveType= A
Physics = C
Juggle  = 1
PowerAdd= 60*Fvar(13)
Ctrl = 0

[State 420];動作確認
Type = ChangeAnim
Trigger1 = Anim != 420
Value = 420

[State 420, 5];voice
Type = PlaySnd
Trigger1 = AnimelemTime(6) = 0
Value = S10200,11
Voulme = 440
Channel = 9
Lowpriority = 1

[State 420, NotHitBy]
Type = NotHitBy
TriggerAll = (!IsHelper)
Trigger1 = Prevstateno != 4830
Trigger1 = (AnimElemTime(1) = 0)
Value = SCA
Time = 4+(11*Var(48))
IgnoreHitPause =  1

;--------------------速度
[State 420]
Type = VelMul
Trigger1 = AnimElemTime(1) = 0
X = 0.5

[State 420]
Type = VelSet
Trigger1 = AnimElemTime(1) = 0
Y = 0

[State 420]
Type = VelSet
Trigger1 = AnimElemTime(3) = 0
X = 11  ;+1* ((Enemynear,Pos x - Pos x)*Facing   > 65)

[State 420]
Type = VelSet
Trigger1 = AnimElemTime(6) = 0
X = 1

[State 420]
Type = VelMul
Trigger1 = Vel X != [-0.5,0.5]
X = 0.9

[State 420, 1];
Type = PlaySnd
Trigger1 = AnimElemTime(4) = 0
Value = 320,0

[State 420, 2]                   ; ???? 17f
Type = HitDef
Trigger1 = Time
Trigger1 = AnimElemTime(6) = 0
Attr = C, NA
AnimType  = Hard
Damage    =  ((60*Fvar(8))*Fvar(10))*(IfElse(Enemy,Const(Data.Defence)>150,Enemy,Const(Data.Defence)/150,1)),6
Priority  = 7, Hit
GetPower  = 90*Fvar(13), 80*Fvar(13)
GivePower = 0,0
GuardFlag  = M
PauseTime  = 10,9
Sparkno    = S6000
Sparkxy    = -10,-70
Hitsound   = S410,2
Guardsound = S124,1
Guard.Sparkno = S6022
Ground.Type = Low
Ground.SlideTime = 17
Ground.HitTime  = 17
Guard.HitTime = 14
Guard.SlideTime = 14
Ground.Velocity = -0.9,-9.5 + 1.5*(Pos Y < -25)  + 1.5*(Pos Y < -50)    +1 ;浮空力
Air.Velocity = -0.9,-9.5 + 1.5*(Pos Y < -25)  + 1.5*(Pos Y < -50)    +1 ;浮空力
Guard.Velocity = - 6
AirGuard.Velocity = -1.2,-5
ID = 420
Fall = 1
Air.Fall = 1
Fall.Recover =1
Fall.RecoverTime = 30
YAccel = 0.45
Ground.CornerPush.VelOff   = -11
Air.CornerPush.VelOff      = -11
Down.CornerPush.VelOff     = -11
Guard.CornerPush.VelOff    = -11
Envshake.Time = 10
Envshake.Ampl = 5
Envshake.Freq = 50

[State 420]
Type = TargetState
Trigger1 = MoveHit && NumTarget(420)
Value = 4821
Ctrl = 0
IgnoreHitPause = 1         ;防止?住?方  所以?不?
Persistent     = 0

[State 420, StateTypeSet]
Type = StateTypeSet
Trigger1 =  Animelem = 5
StateType = S
MoveType = A        ;I,A,H
Physics = S

[State 420, Power]
Type = VarAdd
Trigger1 = AnimElemTime(1) = 0
var(52) = (60) * (Fvar(13))
IgnoreHitPause = 1
Persistent     = 0

[State 420, Power]
Type = VarAdd
Trigger1 = MoveHit = 1
Trigger2 = MoveGuarded = 1
var(52) = (80+(10*(MoveHit=1))) * (Fvar(13))
IgnoreHitPause = 1
Persistent     = 0

[State 420, NP];
Type = VarAdd
TriggerAll = Fvar(3) > 0
Trigger1 = MoveHit = 1
FV = 2
Value = ((60*Fvar(8))*Fvar(10))*FVar(3)
IgnoreHitPause = 1
Persistent     = 0

[State 420, Rate計算]
Type = VarSet
Trigger1 = MoveHit = 1
fvar(8) = fvar(8)*0.85
IgnoreHitPause = 1
Persistent     = 0

[State 420, 5]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;===========================================================================
;-| 空中A - 輕攻擊 |--------------------------------------------------------
[Statedef 600]
Type    = A
MoveType= A
Physics = A
Juggle  = 1
PowerAdd= 40*Fvar(13)
Ctrl = 0
SprPriority = 1

[State 600, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 600
Value = 600

[State 600, NotHitBy]         ;?【投技】??       添加性能
Type = NotHitBy
Trigger1 = AnimElemTime(4)<2
Value = ,AT
Time = 2

[State 600, NotHitBy]
Type = NotHitBy
TriggerAll = (!IsHelper) && (Var(48) > 0)
Trigger1 = Prevstateno != 4830
Trigger1 = (AnimElemTime(1) = 0)
Value = SCA
Time = 2+(5*Var(48))
IgnoreHitPause =  1

;--------------------速度
[State 600, 0]
Type = VelAdd
Trigger1 = AnimElemTime(1) = 0
Y = -0.5

[State 600, 1]
Type = VelAdd
Trigger1 = AnimElemTime(8) > 2
Y = 0.3

[State 600, 1]
Type = VelAdd
Trigger1 = MoveHit
Trigger1 = (Var(16) = 1)
Y = 1

[State 600, 2]
Type = VelMul
Trigger1 = Vel X != [-5.5,5.5]
X = 0.95

[State 600, 3]
Type = PlaySnd
Trigger1 = AnimElemTime(3) = 0
Value = 310,0

[State 600, 4]              ;???? 7
Type = HitDef
TriggerAll = Time
Trigger1 = AnimElemTime(3) = 0 || AnimElemTime(4) = 0
Attr          = A, NA
AnimType      = Light
Damage        = ((42*Fvar(8))*Fvar(10))*(IfElse(Enemy,Const(Data.Defence)>100,Enemy,Const(Data.Defence)/100,1)),3*Fvar(10)
Priority      = 3, Hit
GetPower      = 40*Fvar(13), 30*Fvar(13)
GivePower     = 0,0
HitFlag       = MAF
GuardFlag     = HA
PauseTime     = 10,9
Sparkno       = S6000
Guard.Sparkno = S6021
Sparkxy       = -10,-60
Hitsound      = S400,1
Guardsound    = S121,0
Ground.Type   = High
Ground.SlideTime  = 20+(3*(Var(16)=1))
Ground.HitTime    = 20+(3*(Var(16)=1))
Ground.Velocity   = -2.7
Air.Velocity      = -1.6,-4.1
AirGuard.Velocity = -1,-1
YAccel = 0.45
ID = 600
NochainID = 600
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = 25

[State 600, Power]
Type = VarAdd
Trigger1 = AnimElemTime(1) = 0
var(52) = (40) * (Fvar(13))
IgnoreHitPause = 1
Persistent     = 0

[State 600, Power]
Type = VarAdd
Trigger1 = MoveHit = 1
Trigger2 = MoveGuarded = 1
var(52) = (40-(10*(MoveGuarded=1))) * (Fvar(13))
IgnoreHitPause = 1
Persistent     = 0

[State 600, NP];
Type = VarAdd
TriggerAll = Fvar(3) > 0
Trigger1 = MoveHit = 1
FV = 2
Value = ((42*Fvar(8))*Fvar(10))*FVar(3)
IgnoreHitPause = 1
Persistent     = 0

[State 600, Rate計算]
Type = VarSet
Trigger1 = MoveHit = 1
fvar(8) = fvar(8)*0.95
IgnoreHitPause = 1
Persistent     = 0

[State 600, VarSet]
Type       = VarSet
TriggerAll = (!IsHelper)
Trigger1   = MoveHit = 1
var(8) = 1
IgnoreHitPause = 1

[State 600]
Type = TargetState
Trigger1 = Enemynear,StateType = A
Trigger1 = MoveHit && NumTarget(600)
Value = 4820
Ctrl = 0
IgnoreHitPause = 1
Persistent     = 0

;===========================================================================
;-| 空中B - 中攻擊 |--------------------------------------------------------
[Statedef 610]
Type     = A
MoveType = A
Physics  = A
PowerAdd = 50*Fvar(13)
Ctrl = 0
SprPriority = 1

[State 610, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 610
Value = 610

[State 610, NotHitBy]
Type = NotHitBy
TriggerAll = (!IsHelper)
Trigger1 = Prevstateno != 4830
Trigger1 = (AnimElemTime(1) = 0)
Value = SCA
Time = 4+(8*Var(48))
IgnoreHitPause =  1

[State 610, 0]
Type = PlaySnd
Trigger1 = AnimElem = 4
Value = 340,0

[State 610, 1];voice
Type = PlaySnd
Trigger1 = Animelem = 2
Value = 10200,3+(Random%3)
Voulme = 440
Channel = 9
LowPriority = 1

[State 610, 2]
Type = VelSet
Trigger1 = MoveHit = 1
Trigger1 = Vel Y < 0
Y = Vel Y *1.1

[State 610, 3]
Type = VelMul
Trigger1 = Vel x != [-5.5,5.5]
X = 0.9

[State 610]
Type = Explod
Trigger1 = AnimelemTime(3) = 0
Anim = 6909
ID = 6909
Pos = 25,-80
Scale = 0.5,0.5
PosType = P1
;Facing = -1
OwnPal = 1
BindTime = -1;4
SprPriority = 4
RemoveOnGetHit = 1
IgnoreHitPause = 1
Persistent = 0

[State 610, 4]
Type = HitDef
TriggerAll = Time
Trigger1 = AnimElemTime(4) = 0
Attr = A, NA
AnimType      = Medium
Damage        = ((105*Fvar(8))*Fvar(10))*(IfElse(Enemy,Const(Data.Defence)>200,Enemy,Const(Data.Defence)/200,1)),11*Fvar(10)
Priority      = 5, Hit
GetPower      = 100*Fvar(13), 80*Fvar(13)
GivePower     = 0,0
HitFlag       = MAF
GuardFlag     = HA
PauseTime     = 10,9
SparkNo       = S6009+Random%12
Guard.SparkNo = S6021
SparkXY       = -40+Random%40,-74+Random%50
Hitsound      = S420,1
Guardsound    = S121,0
Ground.Type   = Low
Ground.SlideTime = 23
Ground.HitTime  = 23
Ground.Velocity = -.7
Air.Velocity    = -3,-6.2
AirGuard.Velocity = -3.5,-4.5
ID = 610
Fall = 0
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = 30
YAccel = 0.45
Ground.CornerPush.VelOff   = -5
Air.CornerPush.VelOff      = -5
Down.CornerPush.VelOff     = -5
Guard.CornerPush.VelOff    = -5

[State 600, Power]
Type = VarAdd
Trigger1 = AnimElemTime(1) = 0
var(52) = (50) * (Fvar(13))
IgnoreHitPause = 1
Persistent     = 0

[State 600, Power]
Type = VarAdd
Trigger1 = MoveHit = 1
Trigger2 = MoveGuarded = 1
var(52) = (80+(20*(MoveHit=1))) * (Fvar(13))
IgnoreHitPause = 1
Persistent     = 0

[State 600, NP];
Type = VarAdd
TriggerAll = Fvar(3) > 0
Trigger1 = MoveHit = 1
FV = 2
Value = ((105*Fvar(8))*Fvar(10))*FVar(3)
IgnoreHitPause = 1
Persistent     = 0

[State 600, Rate計算]
Type = VarSet
Trigger1 = MoveHit = 1
fvar(8) = fvar(8)*0.75
IgnoreHitPause = 1
Persistent     = 0

[State 610, 5]
Type = TargetState
Trigger1 = Enemynear,StateType = A
Trigger1 = MoveHit && NumTarget(610)
Value = 4820
Ctrl = 0
IgnoreHitPause = 1
Persistent     = 0

;===========================================================================
;-| 空中C - 重攻擊 |--------------------------------------------------------
[Statedef 620]
Type    = A
MoveType= A
Physics = A
PowerAdd= 50*FVar(13)
Ctrl = 0
SprPriority = 1

[State 620, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 620
Value = 620

[State 620, NotHitBy]
Type = NotHitBy
TriggerAll = (!IsHelper)
Trigger1 = Prevstateno != 4830
Trigger1 = (AnimElemTime(1) = 0)
Value = SCA
Time = 5+(11*Var(48))
IgnoreHitPause =  1

[State 620, 0]
Type = PlaySnd
Trigger1 = AnimElemTime(3) = 0
Value = 340,0

[State 620, 1];voice
Type = PlaySnd
Trigger1 = AnimElemTime(2) = 0
Value = 10200,6+(Random%3)
Voulme = 440
Channel = 9
LowPriority = 1

[State 620, VelAdd]
Type = VelAdd
Trigger1 = AnimElemTime(1) = 0
Y = -2

[State 620, VelMul]
Type = VelMul
Trigger1 = Vel X != [-5.5,5.5]
X = 0.9


[State 610]
Type = Explod
Trigger1 = AnimelemTime(4) = 0
Anim = 6907
ID = 6908
Pos = 35,-82
Scale = 0.22,0.65
PosType = P1
;Facing = -1
OwnPal = 1
BindTime = -1;4
SprPriority = 4
RemoveOnGetHit = 1
IgnoreHitPause = 1
Persistent = 0


[State 620, HitDef]
Type = HitDef
TriggerAll = Time
Trigger1 = AnimElemTime(5) = 0 || AnimElemTime(6) = 0
Attr           = A, NA
AnimType       = Hard
Damage         = ((140*Fvar(8))*Fvar(10))*(IfElse(Enemy,Const(Data.Defence)>100,Enemy,Const(Data.Defence)/100,1)),14*Fvar(10)
Priority       = 7, Hit
HitFlag        = MAF
GuardFlag      = HA
PauseTime      = 10,9
GetPower       = 100*Fvar(13), 80*Fvar(13)
GivePower      = 0,0
SparkNo        = S6009+Random%12
Guard.SparkNo  = S6021
SparkXY        = -40+Random%40,-74+Random%50
Hitsound       = S420,2
Guardsound     = S122,0
Ground.Type    = High
Ground.SlideTime  = 29
Air.SlideTime     = 29
Ground.HitTime    = 20
Air.HitTime       = 20
Ground.Velocity   = -8.2;+12.2*(Vel x < 0)  ;,-2.9
Air.Velocity      = -4,12
AirGuard.Velocity = -3,-3
ID = 620
NochainID = 620
Fall             = 0
Air.Fall         = 1
Fall.Recover     = 1
Fall.RecoverTime = 35
YAccel = 0.45
Ground.CornerPush.VelOff   = -5
Air.CornerPush.VelOff      = -5
Down.CornerPush.VelOff     = -5
Guard.CornerPush.VelOff    = -5

[State 620, Power]
Type = VarAdd
Trigger1 = AnimElemTime(1) = 0
var(52) = (50) * (Fvar(13))
IgnoreHitPause = 1
Persistent     = 0

[State 620, Power]
Type = VarAdd
Trigger1 = MoveHit = 1
Trigger2 = MoveGuarded = 1
var(52) = (80+(20*(MoveHit=1))) * (Fvar(13))
IgnoreHitPause = 1
Persistent     = 0

[State 620, NP];
Type = VarAdd
TriggerAll = Fvar(3) > 0
Trigger1 = MoveHit = 1
FV = 2
Value = ((140*Fvar(8))*Fvar(10))*FVar(3)
IgnoreHitPause = 1
Persistent     = 0

[State 620, Rate計算]
Type = VarSet
Trigger1 = MoveHit = 1
fvar(8) = fvar(8)*0.75
IgnoreHitPause = 1
Persistent     = 0

[State 620]
Type = TargetState
Trigger1 = Enemynear,StateType = A
Trigger1 = MoveHit && NumTarget(620)
Value = 3261
Ctrl = 0
IgnoreHitPause = 1
Persistent     = 0

;===========================================================================
;-| 空中2B - 擊落攻擊 |-----------------------------------------------------
[Statedef 630]
Type     = A
MoveType = A
Physics  = A
PowerAdd = 50*FVar(13)
Ctrl = 0
SprPriority = 1

[State 630, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 630
Value = 630

[State 630, NotHitBy]
Type = NotHitBy
TriggerAll = (!IsHelper)
Trigger1 = Prevstateno != 4830
Trigger1 = (AnimElemTime(1) = 0)
Value = SCA
Time = 11+(5*Var(48))
IgnoreHitPause = 1

[State 630, NotHitBy]
Type = NotHitBy
TriggerAll = (!IsHelper)
Trigger1 = 1
Value2 = ,AT,AP
Time = 2
IgnoreHitPause = 1

[State 630, 0]
Type = PlaySnd
Trigger1 = AnimElemTime(3) = 0
Value = 360,0

[State 630, 1];voice
Type = PlaySnd
Trigger1 = AnimElemTime(2) = 0
Value = 10200,6+(Random%3)
Voulme = 440
Channel = 9
LowPriority = 1

[State 630, VelMul]
Type = VelMul
Trigger1 = PrevStateNo != 50
Trigger1 = AnimElemTime(1) = 0
X = 0.8

[State 630, VelAdd]
Type = VelAdd
Trigger1 = AnimElemTime(1) = 0
Y = -2.5

[State 630, VelAdd]
Type = VelSet
Trigger1 = PrevStateNo = 50
Trigger1 = AnimElemTime(1) = 0
X = 10
Y = -6.5

[State 630, VelAdd]
Type = VelAdd
Trigger1 = AnimElemTime(7) > 0
Y = 0.1

[State 630, VelMul]
Type = VelMul
Trigger1 = Vel x != [-5.5,5.5]
X = 0.9

[State 630, VelMul]
Type = VelMul
Trigger1 =  AnimElemTime(7) < 0
Y = 0.95

[State 630, VelMul]
Type = VelMul
Trigger1 = ((Enemynear,Pos X - Pos X)*Facing) <  0
Trigger1 = Movecontact
Trigger2 = ((Enemynear,Pos X - Pos X)*Facing) <  -10
X = 0.98  -0.02* (Movecontact)

[State 610]
Type = Explod
Trigger1 = AnimelemTime(4) = 0
Anim = 6907
ID = 6907
Pos = 30,-55
Scale = 0.5,0.5
PosType = P1
;Facing = -1
OwnPal = 1
BindTime = -1;4
SprPriority = 4
RemoveOnGetHit = 1
IgnoreHitPause = 1
Persistent = 0




[State 630, 2]
Type = HitDef
TriggerAll = Time
Trigger1 = AnimElemTime(5) = 0
Attr          = A, NA
AnimType      = Medium
Damage        = (80*Fvar(10))*(IfElse(Enemy,Const(Data.Defence)>150,Enemy,Const(Data.Defence)/150,1)),8*Fvar(10)
Priority      = 7, Hit
GetPower      = 100*Fvar(13), 80*Fvar(13)
GivePower     = 0,0
HitFlag       = MAF
GuardFlag     = HA
PauseTime     = 10,9
SparkNo       = S6009+Random%12
Guard.SparkNo = S6021
SparkXY       = -40+Random%40,-74+Random%50
Hitsound      = S420,3
Guardsound    = S122,0
Ground.Type   = High
Ground.SlideTime = 25
Ground.HitTime   = 25
Ground.Velocity  = -3,20
Air.Velocity     = -2,22
ID = 630
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = 90
YAccel = 0.45
Ground.CornerPush.VelOff   = -5
Air.CornerPush.VelOff      = -5
Down.CornerPush.VelOff     = -5
Guard.CornerPush.VelOff    = -5

[State 630, Power]
Type = VarAdd
Trigger1 = AnimElemTime(1) = 0
var(52) = (50) * (Fvar(13))
IgnoreHitPause = 1
Persistent     = 0

[State 630, Power]
Type = VarAdd
Trigger1 = MoveHit = 1
Trigger2 = MoveGuarded = 1
var(52) = (80+(20*(MoveHit=1))) * (Fvar(13))
IgnoreHitPause = 1
Persistent     = 0

[State 630, NP];
Type = VarAdd
TriggerAll = Fvar(3) > 0
Trigger1 = MoveHit = 1
FV = 2
Value = ((80*Fvar(8))*Fvar(10))*FVar(3)
IgnoreHitPause = 1
Persistent     = 0

[State 630, Rate計算]
Type = VarSet
Trigger1 = MoveHit = 1
fvar(8) = fvar(8)*0.8
IgnoreHitPause = 1
Persistent     = 0

[State 630]
Type = TargetState
Trigger1 = MoveHit && NumTarget(630)
Value = 3261
Ctrl = 0
IgnoreHitPause = 1
Persistent     = 0

;===========================================================================
;-| 空中2C - 召喚長槍攻擊 |-------------------------------------------------
[Statedef 650]
Type    = A
MoveType= A
Physics = A
Juggle  = 1
PowerAdd= 50*Fvar(13)
Ctrl = 0
SprPriority = 1

[State 650, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 650
Value = 650

[State 650, NotHitBy]
Type = NotHitBy
TriggerAll = (!IsHelper)
Trigger1 = Prevstateno != 4830
Trigger1 = (AnimElemTime(1) = 0)
Value = SCA
Time = 8+(8*Var(48))
IgnoreHitPause =  1

[State 1250, 1];
Type = PlaySnd
Trigger1 = AnimElemTime(4) = 0
Value = 1250, 0
Channel = 5

[State 650, VelMul]
Type = VelMul
Trigger1 = AnimElemTime(1) = 0
X = 0.4
Y = 0.4

[State 650, VelAdd]
Type = VelAdd
Trigger1 =  AnimElemTime(1) = 0
Y = -2.5

[State 650, VelAdd]
Type = VelSet
Trigger1 =  AnimElemTime(6) = 0
X = -3
Y = -6

[State 650, VelAdd]
Type = VelAdd
Trigger1 = AnimElemTime(8) > 0
Y = 0.1

[State 650, VelMul]
Type = VelMul
Trigger1 = Vel x != [-5.5,5.5]
X = 0.9

[State 650, VelMul]
Type = VelMul
Trigger1 =  AnimElemTime(8) < 0
Y = 0.9

[State 650]
Type = Explod
Trigger1 = AnimElemTime(5) = 0
Anim = 6755
ID = 6755
Pos = 10,35
Scale = 1.5,1.5
PosType = P1
;Facing = -1
OwnPal = 1
BindTime = 4
SprPriority = 4
RemoveOnGetHit = 1
IgnoreHitPause = 1
Persistent = 0


[State 650]
Type = Explod
Trigger1 = AnimElemTime(4) = 0
Anim = 7001
Pos = 55,-55
Scale = 0.5,0.5
PosType = P1
OwnPal = 1
BindTime = 1
SprPriority = 5

[State 650]
Type = Explod
Trigger1 = AnimElemTime(4) = 4
Anim = 7001
Pos = -30,-65
Scale = 0.5,0.5
PosType = P1
OwnPal = 1
BindTime = 1
SprPriority = 5

[State 650]
Type = Explod
Trigger1 = AnimElemTime(4) = 8
Anim = 7001
Pos = 40,-75
Scale = 0.5,0.5
PosType = P1
OwnPal = 1
BindTime = 1
SprPriority = 5

[State 650]
Type = Explod
Trigger1 = AnimElemTime(4) = 12
Anim = 7001
Pos = -55,-45
Scale = 0.5,0.5
PosType = P1
OwnPal = 1
BindTime = 1
SprPriority = 5


[State 650]
Type = Helper
Trigger1 = NumHelper(655) = 0
Trigger1 = AnimElemTime(4) = 0
HelperType = Player
Name = "Spear"
PosType = P1
Pos = 55,-55
OwnPal = 1
PausemoveTime = 1
SupermoveTime = 1
Stateno = 655
ID = 655
IgnoreHitPause = 1

[State 650]
Type = Helper
Trigger1 = NumHelper(656) = 0
Trigger1 = AnimElemTime(4) = 8
HelperType = Player
Name = "Spear"
PosType = P1
Pos = 40,-75
OwnPal = 1
PausemoveTime = 1
SupermoveTime = 1
Stateno = 655
ID = 656
IgnoreHitPause = 1

[State 650]
Type = Helper
Trigger1 = NumHelper(657) = 0
Trigger1 = AnimElemTime(4) = 4
HelperType = Player
Name = "Spear"
PosType = P1
Pos = -30,-65
OwnPal = 1
PausemoveTime = 1
SupermoveTime = 1
Stateno = 655
ID = 657
IgnoreHitPause = 1

[State 650]
Type = Helper
Trigger1 = NumHelper(658) = 0
Trigger1 = AnimElemTime(4) = 12
HelperType = Player
Name = "Spear"
PosType = P1
Pos = -55,-45
OwnPal = 1
PausemoveTime = 1
SupermoveTime = 1
Stateno = 655
ID = 658
IgnoreHitPause = 1

[State 650, Power]
Type = VarAdd
Trigger1 = AnimElemTime(1) = 0
var(52) = 50 * (Fvar(13))
IgnoreHitPause = 0

[State 650, Proj]
Type = Projectile
Trigger1 = AnimElemTime(5) = 0
ProjID = 653
ProjAnim = 653
ProjHitAnim = 9998
ProjremAnim = 9998
ProjcancelAnim = 9998
Projscale = 0.5,0.5
ProjRemove = 1
ProjRemoveTime = 4
ProjHits = 1
ProjPriority = 1
ProjSprPriority = 3
OffSet = 0,0
Velocity = Vel X*0.9,Vel Y*0.9
PosType = P1
Attr = A,NT
HitFlag = MAF
GuardFlag = MAF
AnimType = Medium
Damage = (55*FVar(8))*FVar(10),4*FVar(10)
PauseTime = 0,0
GetPower         = 50*Fvar(13), 50*Fvar(13)
GivePower		 = 0,0
SparkNo          = S6009+Random%12
Guard.SparkNo    = S6021
SparkXY          = -40+Random%40,-74+Random%50
Hitsound         = S420,1
Guardsound       = S121,0
Air.AnimType = Back
Fall.AnimType = Back
Ground.Type = High
Air.Type = High
Ground.SlideTime = 20
Ground.HitTime = 20
Air.HitTime = 20
Guard.HitTime = 20
Guard.CtrlTime = 20
AirGuard.CtrlTime = 20
Ground.Velocity = -5
Guard.Velocity = -6
Air.Velocity = -1.5,-5.5
AirGuard.Velocity = -3,-5
Fall.Recover = 1
Fall.RecoverTime = 30
Fall = 1
Air.Fall = 1
YAccel = 0.4

;===============================================================================================
;-| 槍 - 召喚Helper |---------------------------------------------------------------------------
[StateDef 655]
Type = A
MoveType = A
Physics  = N
Ctrl = 0
SprPriority = 3
Movehitpersist = Ishelper
Hitdefpersist = Ishelper

[State 655]
Type = SelfState
Trigger1 = !Ishelper
Value = 0
Ignorehitpause = 1
PausemoveTime = 9999999
SupermoveTime = 9999999

[State 655]
Type = ChangeAnim
Trigger1 = Anim != 655+IsHelper(656)+(2*IsHelper(657))+(3*IsHelper(658))
Value = 655+IsHelper(656)+(2*IsHelper(657))+(3*IsHelper(658))

[State 655];AttackDist
Type           = AttackDist
Trigger1       = 1
Value          = 50
Persistent     = 1
IgnoreHitPause = 1

[State 655]
Type = Assertspecial
Trigger1 = Root,Var(40) > 2
Flag = UnGuardable
IgnoreHitPause = 1
Persistent = 1

[State 655, 時間]
Type = VarAdd
Trigger1 = 1
fvar(39) = 1

[State 655]
Type = VelSet
Trigger1 = IsHelper(655)
X = 6.6
Y = 20
Ignorehitpause=1

[State 655]
Type = VelSet
Trigger1 = IsHelper(656)
X = 5
Y = 22
Ignorehitpause=1

[State 655]
Type = VelSet
Trigger1 = IsHelper(657)
X = 8
Y = 18
Ignorehitpause=1

[State 655]
Type = VelSet
Trigger1 = IsHelper(658)
X = 11
Y = 17
Ignorehitpause=1

[State 655, AngleDraw]
Type = AngleDraw
Trigger1 = IsHelper(655)
Value = 289

[State 655, AngleDraw]
Type = AngleDraw
Trigger1 = IsHelper(656)
Value = 282

[State 655, AngleDraw]
Type = AngleDraw
Trigger1 = IsHelper(657)
Value = 299

[State 655, AngleDraw]
Type = AngleDraw
Trigger1 = IsHelper(658)
Value = 307

[State 655];SE
Type = PlaySnd
Trigger1 = Fvar(39) = 1
Value = 1250,1

[State 655, ScreenBound]
Type = ScreenBound
Trigger1 = Ishelper
Value = 0

[State 655, NoShadow]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 655]
Type = VarSet
Trigger1 = (MoveContact)
Trigger1 = fvar(1) = 0
Trigger2 = fvar(1) < 0
fvar(1) = 6

[State 655]
Type = VarAdd
Trigger1 = fvar(1) > 0
fvar(1) = -1

[State 655]
Type = VarAdd
Trigger1 = 1
fvar(3) = Random

[State 655, Hitdef]
Type = HitDef
Trigger1 = (IsHelper) && (RoundState = 2)
Trigger1 = (fvar(1)=0) && (fvar(3)<500)
Attr						= A,HA
Hitflag						= MAF
GuardFlag					= MAF
AnimType					= Medium
Damage						= ((45+Random%11)*Root,FVar(8))*(Root,FVar(10)),10*(Root,FVar(10))
PauseTime					= 0,2
Guard.PauseTime 			= 0,2
SparkNo						= S6009+(Random%4)	
Guard.SparkNo				= S6022
SparkXY						= -20+(Random%15),-40+(Random%60)
HitSound					= S420,0
GuardSound					= S124,1
Ground.Type					= Low
Air.Type					= Low
Ground.SlideTime			= 16
Ground.HitTime				= 34
Guard.SlideTime				= 21
Guard.HitTime				= 27
Air.HitTime					= 45
Guard.CtrlTime				= 27
AirGuard.CtrlTime			= 18
YAccel						= 0.4
Ground.Velocity				= -4
Guard.Velocity				= -4
Air.Velocity				= -4.5,-1.25
AirGuard.Velocity			= -3,-2
Ground.CornerPush.VelOff	= 0
Guard.CornerPush.VelOff		= 0
Fall						= 0
Fall.Recover				= 1
Fall.RecoverTime			= 60
Air.Fall					= 1
ID							= 210
Guard.Kill					= 0
GetPower					= 0,0
GivePower					= 0,0

[State 655, Hitdef]
Type = HitDef
Trigger1 = (IsHelper) && (RoundState = 2)
Trigger1 = (fvar(1)=0) && (fvar(3)>=500)
Attr						= A,HP
Hitflag						= MAF
GuardFlag					= MAF
AnimType					= Medium
Damage						= ((45+Random%11)*Root,FVar(8))*(Root,FVar(10)),10*(Root,FVar(10))
PauseTime					= 0,2
Guard.PauseTime 			= 0,2
SparkNo						= S6009+(Random%4)	
Guard.SparkNo				= S6022
SparkXY						= -20+(Random%15),-40+(Random%60)
HitSound					= S420,0
GuardSound					= S124,1
Ground.Type					= Low
Air.Type					= Low
Ground.SlideTime			= 16
Ground.HitTime				= 34
Guard.SlideTime				= 21
Guard.HitTime				= 27
Air.HitTime					= 45
Guard.CtrlTime				= 27
AirGuard.CtrlTime			= 18
YAccel						= 0.4
Ground.Velocity				= -4
Guard.Velocity				= -4
Air.Velocity				= -4.5,-1.25
AirGuard.Velocity			= -3,-2
Ground.CornerPush.VelOff	= 0
Guard.CornerPush.VelOff		= 0
Fall						= 0
Fall.Recover				= 1
Fall.RecoverTime			= 60
Air.Fall					= 1
ID							= 210
Guard.Kill					= 0
GetPower					= 0,0
GivePower					= 0,0

[State 655, ParentVarAdd];?具???取得
Type = ParentVarAdd
Trigger1 = Root,Fvar(3) > 0
Trigger1 = MoveHit = 1
FV = 2
Value = ((50*Root,FVar(8))*Root,FVar(10))*Root,FVar(3)
IgnoreHitPause = 0

[State 655, VarSet]
Type = ParentVarSet
Trigger1 = MoveHit = 1
FV = 8
Value = Root,Fvar(8)*0.9
IgnoreHitPause = 0

[State 655, RemoveExplod]
Type = RemoveExplod
Trigger1 = Fvar(39) != [1,149]
Trigger2 = Pos Y >= 0
Ignorehitpause = 1

[State 655, Helper];
Type = Helper
Trigger1 = Fvar(39) > 1
Trigger1 = Pos Y >= 0
HelperType = Player
OwnPal = 1
PosType = P1
Pos = 0, 0
ID = 659+IsHelper(656)+(2*IsHelper(657))+(3*IsHelper(658))
StateNo = 659
Ctrl = 0
OwnPal = 1
PauseMoveTime = 0
SuperMoveTime = 0
Ignorehitpause = 1

[State 655, 消滅]
Type = DestroySelf
Trigger1 = Fvar(39) > 149
Trigger2 = Pos Y >= 0
Ignorehitpause = 1

[State 655]
Type = ChangeState
Trigger1 = 1
Value = 5150
Ignorehitpause = 1

;===============================================================================================
;-| 槍 - 召喚Helper |---------------------------------------------------------------------------
[StateDef 659]
Type = L
MoveType = I
Physics  = N
Ctrl = 0
SprPriority = 3
Movehitpersist = Ishelper
Hitdefpersist = Ishelper

[State 659]
Type = SelfState
Trigger1 = !Ishelper
Value = 0
Ignorehitpause = 1
PausemoveTime = 9999999
SupermoveTime = 9999999

[State 659]
Type = ChangeAnim
Trigger1 = Anim != 659
Value = 659

[State 659, 時間]
Type = VarAdd
Trigger1 = 1
fvar(39) = 1

[State 659]
Type = PosSet
Trigger1 = 1
Y = 0
Ignorehitpause=1

[State 659]
Type = VelSet
Trigger1 = 1
X = 0
Y = 0
Ignorehitpause=1

[State 659, AngleDraw]
Type = AngleDraw
Trigger1 = IsHelper(659)
Value = 289

[State 659, AngleDraw]
Type = AngleDraw
Trigger1 = IsHelper(660)
Value = 282

[State 659, AngleDraw]
Type = AngleDraw
Trigger1 = IsHelper(661)
Value = 299

[State 659, AngleDraw]
Type = AngleDraw
Trigger1 = IsHelper(662)
Value = 307

[State 659]
Type = Explod
Trigger1 = Fvar(39) = 1
Anim = 6009+Random%12
Pos = 0,0
Scale = 0.5,0.5
PosType = P1
OwnPal = 1
BindTime = 1
SprPriority = 5

[State 659];SE
Type = PlaySnd
Trigger1 = Fvar(39) = 1
Value = 430,0

[State 659, ScreenBound]
Type = ScreenBound
Trigger1 = Ishelper
Value = 0

[State 659, NoShadow]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 659, Trans]
Type = Trans
Trigger1 = 1
Trans = AddAlpha
Alpha = 250-Fvar(39)*2.7,Fvar(39)*2.7
Time = 1

[State 659, 消滅]
Type = DestroySelf
Trigger1 = Fvar(39) > 90
Ignorehitpause=1

[State 659]
Type = ChangeState
Trigger1 = 1
Value = 5150
Ignorehitpause = 1

;===========================================================================
;-| 站立22Y - 當身 |--------------------------------------------------------
[Statedef 700]
Type     = S
MoveType = I
Physics  = N
Ctrl     = 0
Velset   = 0,0

[State 700, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 700
Value = 700

[State 700, NotHitBy]
Type = NotHitBy
TriggerAll = (!IsHelper) && (Var(48) > 0)
Trigger1 = Prevstateno != 4830
Trigger1 = (AnimElemTime(1) = 0)
Value = SCA
Time = 6+(9*Var(48))
IgnoreHitPause =  1

[State 700, NotHitBy]
Type = NotHitBy
TriggerAll = (!IsHelper)
Trigger1 = 1
Value2 = ,AA,AT
Time = 1
IgnoreHitPause =  1

[State 700]
Type = Posset
Trigger1 = 1
y = 0

[State 700, ReversalDef]
Type = ReversalDef
Trigger1 = 1
Reversal.Attr = SCA, AA,AT
PauseTime     = 0,0
NumHits       = 0
Sparkno       = -1
Sparkxy       = 35,-30
Hitsound      = -1
P1StateNo     = 701
P2StateNo     = 710

[State 700, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;===========================================================================
;-| 站立22Y - 翻滾 |--------------------------------------------------------
[Statedef 701]
Type = S
Physics = N
MoveType = I
Ctrl = 0
VelSet = 0,0
Sprpriority = 3

[State 701, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 701
Value = 701

[State 701, 巆憸]                      ; 幻影拖尾
Type = Afterimage
Trigger1 = AnimElemTime(1) = 0
Time = 62
Length = 8
Trans = AddAlpha
Alpha = 0,133
PalMul = 256,256,180
PalAdd = 50,-110,0
PalBright =  8,8,8
PalContrast = 128,128,200
Ignorehitpause = 1

[State 701]
Type = PosAdd
Trigger1 = BackEdgeBodyDist < 40
Trigger1 = AnimElemTime(1) = 0
X = -BackEdgeBodyDist + 40
Ignorehitpause=1

[State 3201]
Type = TargetFacing
TriggerAll = NumTarget
Trigger1 = AnimElemTime(1) = 1
Value = -1

[State 701, TargetBind]
Type = TargetBind
Trigger1 = NumTarget
Trigger1 = AnimElemTime(1) = 1
Trigger1 = Target,FrontEdgeBodyDist <= 120
Pos = 120,0
Ignorehitpause = 1

[State 701, TargetBind]
Type = TargetBind
Trigger1 = NumTarget
Trigger1 = AnimElemTime(8) = 1
Pos = 50,0
Ignorehitpause = 1

[State 701, 2]
Type = PosSet
Trigger1 = AnimElemTime(1) = 0
Y = 0
IgnoreHitPause = 1

[State 701, 2]
Type = PlaySnd
Trigger1 = AnimElemTime(1) = 0
Value = S105,0

[State 701, 2]
Type = PlaySnd
Trigger1 = AnimElemTime(5) = 0
Value = S320,0

[State 701, 3]
Type = PlaySnd
Trigger1 = AnimElemTime(10) = 0
Trigger2 = AnimElemTime(11) = 0
Value = S40, 0


;---------------------位移
[State 701, 4]
Type = Velset
Trigger1 = AnimElemTime(1) = 0
x = -5

[State 701, 4]
Type = Velset
Trigger1 = AnimElemTime(3) = 0
x = 3

;---------------------位移
[State 701, 4]
Type = Velset
Trigger1 = AnimElemTime(4) = 0
x = 6

[State 701, 4]
Type = Velmul
Trigger1 = AnimElemTime(1) >= 8
Trigger1 = vel x != [-0.5,0.5]
x = 0.95

[State 701, 4]
Type = Velset
Trigger1 = AnimElemTime(13) = 0
x = 0

[State 701, 5];voice
Type = PlaySnd
Trigger1 = Random < 700
Trigger1 = AnimElemTime(6) = 0
Value = 10200,26+(Random%2)
Voulme = 440
Channel = 9
LowPriority = 1

[State 701]
Type = Projectile
Trigger1 = AnimElemTime(8) = 0
Projscale = 1,1
ProjAnim = 715
ProjremAnim = -1
ProjRemoveTime = 12
ProjPriority = 9999
ProjHits = 1
Offset = 0,0
Velocity = 0, 0
Attr						= S,HA
HitFlag						= MAF
GuardFlag					= N
AnimType					= Hard
Damage						= Floor((62*Fvar(10))+63*(IfElse(Enemy,Const(Data.Defence)>100,Enemy,Const(Data.Defence)/100,1)))
PauseTime					= 0
Guard.PauseTime 			= 0
SparkNo 					= S6000
Guard.SparkNo 				= -1
SparkXY						= 52,-75
HitSound					= S410,2
GuardSound					= -1;s211, 0
Ground.Type					= High
Air.Type					= High
Ground.SlIDeTime			= 30
Ground.HitTime				= 30
Guard.SlIDeTime				= 27
Guard.HitTime				= 27
Air.HitTime					= 60
Guard.CtrlTime				= 27
AirGuard.CtrlTime			= 18
YAccel						= 0.4
Ground.Velocity				= -5
Guard.Velocity				= -4
Air.Velocity				= -12,-4
AirGuard.Velocity			= -4,0
Ground.CornerPush.VelOff	= -4
Guard.CornerPush.VelOff		= -4
Fall						= 0
Fall.Recover				= 1
Fall.RecoverTime			= 0
Air.Fall					= 1
ID							= 715
Guard.Kill					= 0
GetPower					= 100*Fvar(13),100*Fvar(13)
GivePower					= 0,0
Envshake.Time = 6
Envshake.ampl = 12
Envshake.freq = 60

[State 701]
Type = Projectile
TriggerAll = !NumTarget
Trigger1 = AnimElemTime(8) = 1
Trigger2 = AnimElemTime(9) = 0
Trigger3 = AnimElemTime(10) = 0
Projscale = 1,1
ProjAnim = 3221
ProjremAnim = -1
ProjRemoveTime = 12
ProjPriority = 9999
ProjHits = 1
Offset = 0,0
Velocity = 0, 0
Attr						= S,HA
HitFlag						= MAF
GuardFlag					= N
AnimType					= Hard
Damage						= Floor((31*Fvar(10))+31*(IfElse(Enemy,Const(Data.Defence)>100,Enemy,Const(Data.Defence)/100,1)))
PauseTime					= 0
Guard.PauseTime 			= 0
SparkNo 					= -1
Guard.SparkNo 				= -1
SparkXY						= 52,-75
HitSound					= -1
GuardSound					= -1;s211, 0
Ground.Type					= High
Air.Type					= High
Ground.SlIDeTime			= 30
Ground.HitTime				= 30
Guard.SlIDeTime				= 27
Guard.HitTime				= 27
Air.HitTime					= 60
Guard.CtrlTime				= 27
AirGuard.CtrlTime			= 18
YAccel						= 0.4
Ground.Velocity				= -5
Guard.Velocity				= -4
Air.Velocity				= -12,-4
AirGuard.Velocity			= -4,0
Ground.CornerPush.VelOff	= -4
Guard.CornerPush.VelOff		= -4
Fall						= 0
Fall.Recover				= 1
Fall.RecoverTime			= 0
Air.Fall					= 1
ID							= 715
Guard.Kill					= 0
GetPower					= 0,0
GivePower					= 0,0
Envshake.Time = 6
Envshake.ampl = 12
Envshake.freq = 60

[State 701, 4]
Type = PlaySnd
TriggerAll = (NumTarget) && (Target,StateNo = 710)
Trigger1 = AnimElemTime(8) = 1
Value = 410,2

[State 701]
Type = TargetLifeAdd
TriggerAll = (NumTarget) && (Target,StateNo = 710)
Trigger1 = AnimElemTime(8) = 1
Value = -Floor(0.125*IfElse(Target,Const(Data.Life)>1000,Target,Const(Data.Life),1000))*FVar(10)
Absolute = 1
Ignorehitpause = 1

[State 701]
Type = TargetState
TriggerAll = (NumTarget) && (Target,StateNo = 710)
Trigger1 = AnimElemTime(8) = 6
Value = 711
Ignorehitpause = 1

[State 701]
Type = HitAdd
TriggerAll = (NumTarget) && (Target,StateNo = 710)
Trigger1 = AnimElemTime(8) = 1
Value = 1

[State 701, Power]
Type = VarAdd
Trigger1 = AnimElemTime(8) = 1
var(52) = 100 * (Fvar(13))
IgnoreHitPause = 0

[State 701, NP];
Type = VarAdd
TriggerAll = Fvar(3) > 0
Trigger1 = AnimElemTime(8) = 1
FV = 2
Value = (62*Fvar(10))*FVar(3)
IgnoreHitPause = 0

[State 701, Rate計算]
Type = VarSet
Trigger1 = AnimElemTime(8) = 1
fvar(8) = fvar(8)*0.75
IgnoreHitPause = 1
Persistent     = 0

[State 701, NotHitBy]
Type = NotHitBy
TriggerAll = (!IsHelper)
Trigger1 = 1
Value = SCA
Time = 2
IgnoreHitPause =  1

[State 701, ChangeState]
Type = ChangeState
Trigger1 = Var(59) > 0
Trigger1 = !AnimTime
Value = 400
IgnoreHitPause = 1

[State 701, ChangeState]
Type = ChangeState
Trigger1 = !AnimTime
Value = 0
Ctrl = 1
IgnoreHitPause = 1

;-| 相手用狀態列 |----------------------------------
[Statedef 710]
Type     = S
MoveType = H
Physics  = S
Ctrl     = 0

[State 710, 無敵解消]
Type = NotHitBy
Trigger1 = Time = 0
Value = SCA
Time = 23

[State 710, 軸位置]
Type = Posset
Trigger1 = 1
Y = 0

[State 710, 移動速度]
Type = Velset
Trigger1 = Time = 0
X = (GetHitVar(XVel)/2)*(Facing)
Y = 0

[State 710]
Type = LifeAdd
Trigger1 = Name != "Scathacha"
Trigger1 = (Time = 52) && (Alive)
Value = -300
Absolute = 1

[State 710, ChangeAnim2]
Type = ChangeAnim2
Trigger1 = Anim != 710
Trigger1 = AnimTime = 0
Trigger2 = Time > 23
Value = 710
IgnoreHitPause = 1

[State 710, HitFallset]
Type = HitFallset
Trigger1 = 1
Value = 0

[State 710, SelfState]
Type = SelfState
Triggerall = (HitShakeOver)
Trigger1 = (Time > 10) && (!Alive)
Value = 5030

[State 710, 相手???????]
Type = SelfState
Triggerall = (HitShakeOver)
Trigger1 = (Time > 52) && (Alive)
Value = 0
Ctrl = 1

;-| 相手用狀態列 |----------------------------------
[Statedef 711]
Type     = S
MoveType = H
Physics  = S
Ctrl     = 0

[State 711, 無敵解消]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 0

[State 711, 軸位置]
Type = Posset
Trigger1 = 1
Y = 0

[State 711, 移動速度]
Type = Velset
Trigger1 = Time = 0
X = -5
Y = 0

[State 711, 相手?????更]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 711
IgnoreHitPause = 1

[State 711, ???判定]
Type = HitFallset
Trigger1 = 1
Value = 0

[State 711, 相手???????]
Type = SelfState
Triggerall = (HitShakeOver)
Trigger1 = (!Alive)
Value = 5030

[State 711, 相手???????]
Type = SelfState
Triggerall = (HitShakeOver)
Trigger1 = (Time > 30) && (Alive)
Value = 0
Ctrl = 1

;===========================================================================
;-| 站立22Y - 影之境界 |----------------------------------------------------
[Statedef 720]
Type        = S
Physics     = N
MoveType    = I
VelSet      = 0,0
Ctrl        = 0
Sprpriority = -1
Facep2      = 1

[State 720, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 720
Value = 720
IgnoreHitPause = 1

[State 720, AfterImage]
Type     = AfterImage
Trigger1 = AnimElemTime(3) = 0
Time     = 2
Timegap  = 1
Framegap = 6
Length   = 12
Palbright= 0,0,0
Paladd   = 0,0,0
Palmul   = .9,.9,.9
Palcontrast = 160,160,160
Palpostbright = 0,0,0
Trans    = AddAlpha
Alpha = 80,80

[State 720, AfterImageTime]
Type = AfterImageTime
Trigger1 = 1
Time = 2

[State 720, Vel]
Type=VelAdd
Trigger1= AnimElemTime(4) > 0 && AnimElemTime(6) < 0
X = 0.8

[State 720, Vel]
Type=VelSet
Trigger1= AnimElemTime(6) = 0
X = 22

[State 720, Vel]
Type=VelMul
Trigger1= AnimElemTime(7) > 0
X = .80

[State 720, 5];voice
Type = PlaySnd
Trigger1 = Random < 100
Trigger1 = AnimElemTime(1) = 0
Value = 10200,29
Voulme = 440
Channel = 9
LowPriority = 1

[State 720, Snd]
Type       = PlaySnd
Trigger1   = AnimElemTime(1) = 0
Value      = S500,1
Persistent = 0

[State 720, Snd]
Type       = PlaySnd
Trigger1   = AnimElemTime(6) = 0
Value      = S105,1
Persistent = 0

[State 720, Snd]
Type       = PlaySnd
Trigger1   = AnimElemTime(11) = 0
Value      = S8000,1
Persistent = 0

[State 720, Playerpush]
Type     = Playerpush
Trigger1 = AnimElemTime(3)>=0
Value    = 0
Ignorehitpause=1

[State 720, NotHitBy]
Type     = NotHitBy
Trigger1 = 1
Value    = SCA
Time     = 2
Ignorehitpause=1

[State 720, Turn]
Type = Turn
Trigger1 = AnimElemTime(10) > 0 && P2dist X < 0

[State 720, End]
Type  = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl  = 1

;===========================================================================
;-| 站立22Y - 影之境界 - 短 |-----------------------------------------------
[Statedef 721]
Type        = S
Physics     = N
MoveType    = I
VelSet      = 0,0
Ctrl        = 0
Sprpriority = -1
Facep2      = 1

[State 721, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 720
Value = 720
IgnoreHitPause = 1

[State 721, AfterImage]
Type     = AfterImage
Trigger1 = AnimElemTime(3) = 0
Time     = 2
Timegap  = 1
Framegap = 6
Length   = 12
Palbright= 0,0,0
Paladd   = 0,0,0
Palmul   = .9,.9,.9
Palcontrast = 160,160,160
Palpostbright = 0,0,0
Trans    = AddAlpha
Alpha = 80,80

[State 721, AfterImageTime]
Type = AfterImageTime
Trigger1 = 1
Time = 2

[State 721, Vel]
Type=VelAdd
Trigger1= AnimElemTime(4) > 0 && AnimElemTime(6) < 0
X = 0.8

[State 721, Vel]
Type=VelSet
Trigger1= AnimElemTime(6) = 0
X = 8

[State 721, Vel]
Type=VelMul
Trigger1= AnimElemTime(7) > 0
X = .80

[State 721, Snd]
Type       = PlaySnd
Trigger1   = AnimElemTime(1) = 0
Value      = S500,1
Persistent = 0

[State 721, Snd]
Type       = PlaySnd
Trigger1   = AnimElemTime(6) = 0
Value      = S105,1
Persistent = 0

[State 721, Snd]
Type       = PlaySnd
Trigger1   = AnimElemTime(11) = 0
Value      = S8000,1
Persistent = 0

[State 721, Playerpush]
Type     = Playerpush
Trigger1 = AnimElemTime(3)>=0
Value    = 0
Ignorehitpause=1

[State 721, NotHitBy]
Type     = NotHitBy
Trigger1 = 1
Value    = SCA
Time     = 2
Ignorehitpause=1

[State 721, Turn]
Type = Turn
Trigger1 = AnimElemTime(10) > 0 && P2dist X < 0

[State 721, End]
Type  = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl  = 1

;===========================================================================
;-| 防御2Y - 防御脫離 |-----------------------------------------------------
[Statedef 750]
Type = U
MoveType = I
Physics = N
Ctrl = 0
VelSet = 0,0
Sprpriority = 3

[State 750, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 750
Value = 750

[State 750 ,PowerAdd]
Type = PowerAdd
TriggerAll = !Ishelper
Trigger1 = Var(40) = [0,1]
Trigger1 = AnimElemTime(1) = 0
Value = -1000

[State 750, 變量]
Type = VarAdd
TriggerAll = !Ishelper
Trigger1 = Var(40) = [0,1]
Trigger1 = AnimElemTime(1) = 0
var(52) = -1000
IgnoreHitPause = 0

[State 750, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 2
IgnoreHitPause =  1

[State 750, 砂埃]
Type = Explod
Trigger1 = AnimElemTime(1) = 0
Anim = 6321
PosType = P1
Pos = 0, 0
Vel = -1,0
Sprpriority = 3
OwnPal = 1

[State 750, 砂埃]
Type = Explod
Trigger1 = AnimElemTime(1) = 0
Anim = 7017
PosType = P1
Pos = -10, -50
Vel = -1,0
Sprpriority = 10
OwnPal = 1

[State 750, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElemTime(1) = 0
Value = S6911, 0

[State 750, 2]
Type = PosSet
Trigger1 = Pos Y > 0
Y = 0
IgnoreHitPause = 1

[State 750, 前進]
Type = VelSet
Trigger1 = AnimElemTime(1) = 0
X = 7

[State 750, 前進]
Type = VelSet
Trigger1 = AnimElemTime(1) = 0
Trigger1 = (StateType = A)
Y = -3

[State 750, 落下]
Type = VelAdd
Trigger1 = (StateType = A)
X = 0.4

[State 750, 1]
Type = VelMul
Trigger1 = AnimElemTime(2) > 2
X = 0.97

[State 750]
Type = ChangeState
Trigger1 = (StateType != A)
Trigger1 = AnimTime = 0
Value = 755
Ctrl = 0
IgnoreHitPause = 1

[State 750]
Type = ChangeState
Trigger1 = (StateType = A)
Trigger1 = AnimTime = 0
Value = 756
Ctrl = 0
IgnoreHitPause = 1

;===========================================================================
;-| 防御6Y - 防御脫離 - 地上 |----------------------------------------------
[Statedef 755]
Type    = S
Physics = S
Ctrl = 0

[State 755, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 755
Value = 755

[State 755, 1]
Type = VelMul
Trigger1 = AnimElemTime(1) = 0
X = 0.7

[State 755, 2]
Type = PosSet
Trigger1 = 1
Y = 0
IgnoreHitPause = 1

[State 755, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 1
Ignorehitpause =  1

[State 755, 4]                           ;由于基本?? ??其他技能
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1
IgnoreHitPause = 1

;===========================================================================
;-| 防御6Y - 防御脫離 - 空中 |----------------------------------------------
[Statedef 756]
Type    = A
Physics = A
Ctrl = 0

[State 756, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 756
Value = 756

[State 756, 1]
Type = VelMul
Trigger1 = AnimElemTime(1) = 0
X = 0.9

[State 756, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 1
Ignorehitpause =  1

[State 756, 4]
Type = ChangeState
Trigger1 = AnimElemTime(5) >= 0
Trigger2 = Time > 12
Value = 51
Ctrl = 1
IgnoreHitPause = 1

;===========================================================================
;-| 防御2Y - 防御反射 |-----------------------------------------------------
[Statedef 760]
Type = U
MoveType = I
Physics = N
Ctrl = 0
VelSet = 0,0
Sprpriority = 3

[State 760, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 760
Value = 760

[State 760 ,PowerAdd]
Type = PowerAdd
TriggerAll = !Ishelper
Trigger1 = Var(40) = [0,1]
Trigger1 = AnimElemTime(1) = 0
Value = -1000

[State 760, 變量]
Type = VarAdd
TriggerAll = !Ishelper
Trigger1 = Var(40) = [0,1]
Trigger1 = AnimElemTime(1) = 0
var(52) = -1000
IgnoreHitPause = 0

[State 760, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 2
IgnoreHitPause =  1

[State 760, Projectile]               ;
Type = Projectile
Trigger1 = AnimElemTime(1) = 0
ProjID         = 765
ProjAnim       = 765
ProjHitAnim    = -1
ProjremAnim    = -1
ProjcancelAnim = -1
Projscale      = 1,1
ProjRemove     = 1
ProjRemoveTime = 8
ProjHits       = 1
ProjPriority   = 9999
ProjSprPriority= 9
ProjStageBound = 120
ProjEdgeBound  = 120
ProjHeightBound =-600,120
OffSet         = 0,-60
Velocity       = 24, 0
PosType       = P1
Attr          = A, HA
Damage        = ((35+Random%11)*FVar(10))*(IfElse(Enemy,Const(Data.Defence)>200,Enemy,Const(Data.Defence)/200,1)),40*FVar(10)
Priority      = 7, Hit
AnimType      = Hard
HitFlag       = MAF
GuardFlag     = N
GetPower      = 0,0
GivePower     = 0,0
PauseTime     = 0,0
Sparkno       = -1;S6000
Guard.SparkNo = -1;S6021
SparkXY       = -Random%40,-74+Random%40
Hitsound      = S420,2
Guardsound    = S124,0
Ground.Type   = High
Ground.SlideTime = 25
Ground.HitTime   = 25
Ground.Velocity  = -1.7,0
Air.Velocity     = -1.7,-3
Guard.HitTime    = 21
Guard.SlideTime  = 21
Guard.Velocity   = -2
Fall = 0
Air.Fall = 1
Fall.RecoverTime = 30
YAccel = .40
P2StateNo = 761

[State 760]
Type = Explod
Trigger1 = ProjHit765=1
Anim = 6000
ID = 6000
Pos = -20+(Random%40),-80+(Random%60)
PosType = P2
Scale = 0.5,0.5 ;縮尺
SprPriority = 5
OwnPal = 1
IgnoreHitPause = 1
Persistent = 1

[State 760]
Type = Explod
Trigger1 = AnimElemTime(6) = 0
Anim = 7660
ID = 7660   
Pos = 17,-68
Scale = 1,1
PosType = P1
OwnPal = 1
BindTime = 1
SprPriority = 4
IgnoreHitPause = 1
Persistent = 0

[State 760, 砂埃]
Type = Explod
Trigger1 = AnimElemTime(1) = 0
Anim = 6321
PosType = P1
Pos = 0, 0
Vel = -1,0
Sprpriority = 3
OwnPal = 1

[State 760, 砂埃]
Type = Explod
Trigger1 = AnimElemTime(1) = 0
Anim = 7010
Scale = 0.5,2
PosType = P1
Pos = 15, -50
Vel = -1,0
Sprpriority = 10
OwnPal = 1

[State 760, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElemTime(1) = 0
Value = S6911, 0

[State 760, 5]
Type = PlaySnd
Trigger1 = AnimElemTime(1) = 0
Value = 500, 3

[State 760, 2]
Type = PosSet
Trigger1 = Pos Y > 0
Y = 0
IgnoreHitPause = 1

[State 760]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1
IgnoreHitPause = 1

;-| 對手的狀態 |----------------------------------
[Statedef 761]
Type     = S
MoveType = H
Physics  = S
Ctrl     = 0

[State 761, 根性?解消]
Type = DefenceMulSet
Trigger1 = 1
Value = 1
IgnoreHitPause = 1

[State 761, 位置]
Type = PosSet
Trigger1 = 1
y = 0

[State 761, 移動速度]
Type = VelSet
Trigger1 = 1
y = 0

[State 761, 移動速度]
Type = VelSet
Trigger1 = Time = [1,9]
x = -3

[State 761, 移動速度]
Type = VelSet
Trigger1 = Time = 10
x = 0

[State 761, 5]
Type = PosAdd
Trigger1 = GameTime%3
x = Ifelse(GameTime%2=0,1,-1)

[State 761, ???判定]
Type = HitFallSet
Trigger1 = 1
Value = 0

[State 761, 相手?????更]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 761
IgnoreHitPause = 1
Persistent = 0

[State 761, 相手???????]
Type = SelfState
Triggerall = (HitShakeOver)
Trigger1 = (Time > 5) && (!Alive)
Value = 5000

[State 761, 相手???????]
Type = SelfState
Triggerall = (HitShakeOver)
Trigger1 = (Time > 90) && (Alive)
Value = 5000
Ctrl = 0

;===========================================================================
;-| 受擊2Y - 受擊脫離 |-----------------------------------------------------
[Statedef 790]
Type = A
MoveType = A
Physics = N
Ctrl = 0
PowerAdd = 0
SprPriority = 2

[State 790, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 790
Value = 790

[State 790 ,PowerAdd]
Type = PowerAdd
TriggerAll = !Ishelper
Trigger1 = AnimElemTime(1) = 0
Trigger1 = Var(50) = 0
Trigger1 = (FVar(39)=(1024*PalNo))
Value = -1000

[State 790, 變量]
Type = VarAdd
TriggerAll = !Ishelper
Trigger1 = AnimElemTime(1) = 0
Trigger1 = Var(50) = 0
Trigger1 = (FVar(39)=(1024*PalNo))
var(52) = -1000
IgnoreHitPause = 0

[State 790]
Type = VarSet
TriggerAll = !Ishelper
Trigger1 = AnimElemTime(1) = 0
Trigger1 = Var(50) = 0
var(50) = StateNo

[State 790]
Type = VarSet
TriggerAll = !Ishelper
Trigger1 = AnimElemTime(6) = 0
Trigger2 = (Vel Y > 0) && (Pos Y >= 0)
var(50) = 0

;-----------------------ADD       
[State 790];白圈
Type = Explod
Trigger1 = AnimElemTime(1) = 0
Anim = 8234   ;
ID = 8234        ;
Pos = 0,-75
scale = 1.1,1.1
PosType = P1
OwnPal = 1
BindTime = 1
SprPriority = -4
ontop = 1
;PauseMoveTime = 999999
;SuperMoveTime = 999999
IgnoreHitPause = 1
Persistent = 0

[State 790];黑圈
Type = Explod
Trigger1 = AnimElemTime(1) = 0
Anim = 8233
ID = 8233
Pos = 2,-76
scale = 1.3,1.3
PosType = P1
OwnPal = 1
BindTime = 1
SprPriority = -5
SuperMoveTime = 99999
PauseMoveTime = 99999
RemoveongetHit = 1
IgnoreHitPause = 1
Persistent = 0


[State 790];爆豆? ?光    step 1
Type = Explod
Trigger1 = AnimElemTime(1) = 0
Anim = 13170     ;
ID = 13170  
Pos = 0,-75
scale = 0.5,0.5
PosType = P1
OwnPal = 1
BindTime = 1
SprPriority = 4
ontop = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
IgnoreHitPause = 1
Persistent = 0

[State 790];爆豆? ?光    step 3
Type = Explod
Trigger1 = AnimElemTime(1) = 0
Anim = 7002     ;
ID = 7002        ;
Pos = 0,-75
scale = 0.5,0.5
PosType = P1
OwnPal = 1
BindTime = 1
SprPriority = -4
ontop = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
IgnoreHitPause = 1
Persistent = 0

[State 790];brust
Type = Explod
Trigger1 = AnimElemTime(1) = 0
Anim = 8790     ;
ID = 8790
Pos = 0,-75
scale = 0.5,0.5
PosType = P1
OwnPal = 1
BindTime = 1
SprPriority = 4
Velocity = 0,0
PauseMoveTime = 999999999
SuperMoveTime = 999999999
IgnoreHitPause = 1
Persistent = 0

[State 790];brust
Type = Explod
Trigger1 = AnimElemTime(4) = 0
Anim = 797     ;
ID = 797
Pos = 0,-75
scale = 2,2
Vel = 1,1
PosType = P1
OwnPal = 1
BindTime = 1
SprPriority = 10
Velocity = 0,0
PauseMoveTime = 999999999
SuperMoveTime = 999999999
IgnoreHitPause = 1
Persistent = 0

[State 790];
Type = Explod
Trigger1 = AnimElemTime(4) = 0
Anim = 797     ;
ID = 797
Pos = 0,-75
scale = 1,1
PosType = P1
Facing = -1
OwnPal = 1
BindTime = 1
SprPriority = 10
Velocity = 0,0
PauseMoveTime = 999999999
SuperMoveTime = 999999999
IgnoreHitPause = 1
Persistent = 0
  
[State 790];黑圈
Type = Explod
Trigger1 = AnimElemTime(1) = 0
Anim = 8233
ID = 8233
Pos = 0,-60
PosType = P1
OwnPal = 1
BindTime = 1
SprPriority = -5
Velocity = 0,0
PauseMoveTime = 999999999
SuperMoveTime = 999999999
IgnoreHitPause = 1
Persistent = 0

[State 790, 1]
Type = Turn
Trigger1 = Time = 0
Trigger1 = Facing =  EnemyNear,Facing
Trigger1 = (  (Enemynear,Pos x - Pos x)*Facing  )     < 0

[State 790, Projectile]               ;
Type = Projectile
Trigger1 =  AnimElemTime(4) = 0 || AnimElemTime(5) = 0 || AnimElemTime(6) = 0
ProjID = 793
ProjAnim = 793
ProjHitAnim = 9998
ProjremAnim = 9998
ProjcancelAnim = 9998
Projscale = 1,1
ProjRemove = 1
ProjRemoveTime = 7
ProjHits = 1
ProjPriority = 7
ProjSprPriority = 3
OffSet = 0,0
PosType = P1
Attr = A, NA
Damage        = ((25+Random%11)*Fvar(10))*(IfElse(Enemy,Const(Data.Defence)>100,Enemy,Const(Data.Defence)/100,1)),1+10*Fvar(10)
Priority      = 7, Hit
AnimType      = Hard
HitFlag       = MAF
GuardFlag     = MA
GetPower      = 30*Fvar(13), 30*Fvar(13)
GivePower     = 0,0
PauseTime     = 0,6
Sparkno       = S6009+Random%12
Guard.SparkNo = S6021
SparkXY       = -Random%40,-74+Random%40
Hitsound      = S420,0
Guardsound    = S124,0
Ground.Type   = High
Ground.SlideTime = 29
Ground.HitTime   = 29
Ground.Velocity  = -1.7,0
Air.Velocity     = -1.7,-3
Fall = 0
Air.Fall = 1
Fall.RecoverTime = 80
ID = 793
Guard.HitTime = 21
Guard.SlideTime = 21
Guard.Velocity = -5
YAccel = .40
;P2StateNo = 795

[State 790, AfterImage]
Type = AfterImage
Trigger1 = AnimElemTime(1) = 0
Time = 60
Trans = Add1
Length = 10
Palbright = 8,8,8
Palcontrast = 100,100,100
PalPostbright = 0,0,0
PalAdd = 0,0,0
PalMul = 1,1,1

[State 790, Envshake]
Type = Envshake
Trigger1 = AnimElemTime(1) = 0
Time = 10
freq = 60
ampl = -4

[State Vel]
Type = PosAdd                       ;Pos
Trigger1 = AnimElemTime(1) = 0
Y = -5

[State Vel]                        ;?向
Type = VelSet
Trigger1 = AnimElemTime(1) = 0
X = 0
Y = 0

[State Vel]                        ;?向
Type = VelSet
Trigger1 = AnimElemTime(4) = 0
X = -2.2
Y = -2.7

[State VelAdd]                    ;?向Add
Type = VelAdd
Trigger1 = AnimElemTime(5) >= 0
Y = 0.5

[State 790]                   ;?流
Type = PlaySnd
Trigger1 = AnimElemTime(4) = 0
Value = S500,3

[State 790]                   ;?流
Type = PlaySnd
Trigger1 = AnimElemTime(4) = 0
Value = S1300,2

[State 790]                   ;爆?
Type = PlaySnd
Trigger1 = AnimElemTime(1) = 0
Value = S9790,10

[State 790, 5];voice
Type = PlaySnd
Trigger1 = AnimElemTime(2) = 0
Trigger1 = Random < 600
Value = S15300,1+Random%2
Channel = 9
LowPriority = 1

;---------------------[??]
[State 790, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 2
IgnoreHitPause = 1

[State 790]
Type = ChangeState
Trigger1 = (Vel Y > 0) && (Pos Y >= 0)
Trigger2 = Time > 180
Value = 3111
Ctrl = 0
IgnoreHitPause = 1

[State 790]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 51
Ctrl = 1
IgnoreHitPause = 1

;===========================================================================
;-| 6X - 站立 - 投技 |------------------------------------------------------
[Statedef 800]
Type    = S
MoveType= A
Physics = S
Juggle  = 0
VelSet = 1,0
Ctrl = 0
SprPriority = 1

[State 800, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 800
Value = 800

[State 800, Turn]
Type = Turn
Trigger1 = Var(59) > 0
Trigger1 = AnimElemTime(1) = 0
Trigger1 = ((Enemynear,Pos X - Pos X)*Facing) < -5
IgnoreHitPause = 1
Persistent = 0

[State 800, ]
Type = AttackDist
Trigger1 = 1
Value = 0

[State 800, NotHitBy]
Type = NotHitBy
TriggerAll = (!IsHelper)
Trigger1 = (AnimElemTime(1) = 0)
Value = SCA
Time = 1+(9*Var(48))
IgnoreHitPause =  1

[State 800, Proj]
Type = Projectile
Trigger1 = AnimElemTime(2) = 0 || AnimElemTime(3) = 0 || AnimElemTime(3) = 1
Trigger2 = AnimElemTime(4) = 0 || AnimElemTime(4) = 1
ProjID = 803
ProjAnim = 803+(Var(40)>2)
ProjHitAnim = 9998
ProjremAnim = 9998
ProjcancelAnim = 9998
Projscale = 0.5,0.5
ProjRemove = 1
ProjRemoveTime = 1
Velocity = 0,0 ; 12,0
RemVelocity = 0,0
ProjHits = 1
ProjPriority = 1
ProjSprPriority = 3
OffSet = 0,0
PosType = P1
IgnoreHitPause = 1
Attr = S,NT
HitFlag = M-
GuardFlag = N
AnimType = Medium
Air.AnimType = back
Fall.AnimType = back
Ground.Type = High
Air.Type = High
Damage = 0,0
PauseTime = 0,0
GetPower      = 50*Fvar(13), 50*Fvar(13)
GivePower     = 0,0
Guard.PauseTime = 0,0
Hitsound = s-1;S800,0
Guardsound = s-1
Sparkno = s-1
Guard.Sparkno = s-1
Sparkxy = -10+random%20,-54+random%20
Ground.SlideTime = 15
Ground.HitTime = 15
Air.HitTime = 15
Guard.HitTime = 13
Guard.CtrlTime = 13
AirGuard.CtrlTime = 13
Ground.Velocity = -5
Guard.Velocity = -6
Air.Velocity = -1.5,-5.5
AirGuard.Velocity = -3,-5
Fall.Recover = 0
;Fall.RecoverTime = Ceil(fvar(6))
Fall = 0
Air.Fall = 1
ID = 803
YAccel = 0.4
Hitonce = 1

[State 800]
Type = PlaySnd
Trigger1 = Random < 500
Trigger1 = AnimElemTime(4) = 0
Value = 10200, 10
Channel = 9

[State 800, 2]
Type = ChangeState
TriggerAll = NumTarget
TriggerAll = MoveType != H           || (Stateno = [150,159])
Trigger1 = ProjHit803 = 1  ,<5
Trigger1 = NumTarget(803)
Trigger1 = Enemynear,MoveType = H
ID = 803
Value = 806
Ctrl = 0
IgnoreHitPause = 1
Persistent     = 0

[State 800, 2]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;=======================[投技]====================================

[Statedef 806]
Type     = S
MoveType = A
Physics  = S
Ctrl = 0
VelSet = 0,0
PowerAdd = 200*FVar(13)
SprPriority = 3

[State 806, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 806
Value = 806

[State 806, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 2
IgnoreHitPause =  1

[State 806]
Type = TargetState
TriggerAll = (NumTarget(803)) && (AnimElemTime(1) = 0)
Trigger1 = ProjHit803 = 1
ID = 803
Value = 811
Ctrl = 0
IgnoreHitPause = 1

[State 806]
Type = PosSet
Trigger1 = (AnimElemTime(1) = 0)
y = 0

[State 806]
Type = PlaySnd          ;抓取音效
Trigger1 = (AnimElemTime(1) = 0)
Value = S800,0
IgnoreHitPause = 1
Persistent = 0

[State 806]
Type = PlaySnd          ;抓取音效
Trigger1 = (AnimElemTime(4) = 0)
Value = S420,4
IgnoreHitPause = 1
Persistent = 0

;---------------------[懍?]
[State 806, VelSet]
Type = VelSet
Trigger1 = (AnimElemTime(3) = 0)
x = -2.2

[State 806, Width]
Type = Width
Trigger1 = 1
Edge = 50,17

[State 806]
Type = TargetBind
Trigger1 = (NumTarget) && (Target,MoveType = H)
Trigger1 = (AnimElemTime(1) = 0)
Pos = 40,0

[State 806]
Type = TargetBind
Trigger1 = (NumTarget) && (Target,MoveType = H)
Trigger1 = (AnimElemTime(2) = 0)
Pos = 38,0

[State 806]
Type = TargetBind
Trigger1 = (NumTarget) && (Target,MoveType = H)
Trigger1 = (AnimElemTime(3) = 0)
Pos = -20,-12

[State 806]
Type = TargetBind
Trigger1 = (NumTarget) && (Target,MoveType = H)
Trigger1 = (AnimElemTime(3) = 1)
Pos = -40,-17

[State 806, TargetFacing]
Type = TargetFacing
Trigger1 = (NumTarget) && (Target,MoveType = H)
Trigger1 = (AnimElemTime(4) = 0)
Value = 1

[State 806, TargetLifeAdd]
Type = TargetLifeAdd
Trigger1 = (NumTarget) && (Target,MoveType = H)
Trigger1 = (AnimElemTime(4) = 0)
Value = -(Target,LifeMax*0.05)*FVar(10)
Absolute = 1
Kill = 0

[State 806, TargetState]
Type = TargetState
Trigger1 = (NumTarget) && (Target,MoveType = H)
Trigger1 = (AnimElemTime(4) = 0)
Value = 812
Ctrl = 0
IgnoreHitPause = 1
Persistent     = 0

[State 806, Power]
Type = VarAdd
Trigger1 = AnimElemTime(1) = 0
var(52) = 100 * (Fvar(13))
IgnoreHitPause = 0

[State 806, NP];
Type = VarAdd
TriggerAll = Fvar(3) > 0
Trigger1 = AnimElemTime(4) = 0
FV = 2
Value = (50*Fvar(10))*FVar(3)
IgnoreHitPause = 0

[State 806, Rate計算]
Type = VarSet
Trigger1 = AnimElemTime(4) = 0
fvar(8) = fvar(8)*0.80
IgnoreHitPause = 1
Persistent     = 0

[State 806, Turn]
Type = Turn
Trigger1 = AnimElemTime(8) = 0
IgnoreHitPause = 1
Persistent = 0

[State 806, 2]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;===========================================================================
;-| 站立 - 投技 - 敵人狀態列1 |---------------------------------------------
;800后 ?人的??811
[Statedef 811]
Type    = S
MoveType= H
Physics = S;N
VelSet = 0,0
Sprpriority = 6

[State 811,anim]
Type = ChangeAnim2
Trigger1 = Time < 120
Trigger1 = anim !=811
Value = 811
Ignorehitpause = 1

[State 811,anim]
Type = ChangeAnim
Trigger1 = Time >= 120
Trigger1 = anim !=5000
Value = 5000
Ignorehitpause = 1

[State 811, Turn]
Type = Turn
TriggerAll = EnemyNear,Facing = Facing
Trigger1 = Time = [0,1]
Ignorehitpause = 1

[State 811, 2];被抓取的?象 ?入?? ，以防被?友打中 ?而化解投技
Type = NotHitBy
Trigger1 = 1
Value = SCA

[State 811, 2]
Type = PosSet
Trigger1 = Time = 0
y = 0
Ignorehitpause = 1

[State 811, 1]
Type = SelfState
Trigger1 = Time >= 124
Value = 5050
Ignorehitpause=1

;===========================================================================
;-| 扔飛 - 對手狀態列 |-----------------------------------------------------
[Statedef 812]
Type    = A
MoveType= H
Physics = N
VelSet = -14.7,-9

[State 812, PlayerPush]
Type = PlayerPush
Trigger1 = 1
Value = 0     ;    0----?碰撞

[State 812, TargetVeladd]
Type = Veladd
Trigger1 = 1
Y = 0.4

[State 812, ChangeAnim2]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 812

[State 812, ]
Type = LifeSet
Trigger1 = Life < 10
Value = 0

[State 812, 3]
Type = ChangeState
Trigger1 = Time > 5
Trigger1 = (BackEdgedist < 10) || (FrontEdgeBodyDist < 10)
Value = 4917
Ignorehitpause=1

[State 812, SelfState]
Type = SelfState
Trigger1 = Vel Y >  0
Trigger1 = Pos Y >= 0
Value = 5100

[State 812, SelfState]
Type = SelfState
Trigger1 = Time  >= 60
Value = 5050

;===========================================================================
;-| 扔飛 - 強烈撞擊 |-------------------------------------------------------
[Statedef 813]
Type    = A
MoveType= H
Physics = N
Sprpriority = 1
VelSet = 0,0

[State 813]
Type = LifeAdd
Trigger1 = Time = 0
Value = -0.01*LifeMax
Kill = 1
Absolute = 1
Ignorehitpause = 1
Persistent = 0

[State 813, 4]
Type = EnvShake
Trigger1 =  Time = 2
Time = 15
Ampl = 10
Freq = 60
;phase = 95

[State 0, PosSet]          ;防止 站在空中
Type = PosSet
Trigger1 = Time = 0
Trigger1 = Pos Y > -5
y = -5
Ignorehitpause = 1
Persistent = 0

[State 813, 2];??
Type = NotHitBy
Trigger1 = 1
Value = SCA

[State 813, 1]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 813

[State 813, 3]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 4918
Ignorehitpause = 1

;===========================================================================
;-| 站立 - 強力刺擊 |-------------------------------------------------------
[Statedef 1100]
Type    = S
MoveType= A
Physics = S
Juggle  = 1
PowerAdd= 50*FVar(13)
Ctrl = 0

[State 1100];動作確認
Type = ChangeAnim
Trigger1 = Anim != 1100
Value = 1100

[State 1100, StateTypeSet]
Type = StateTypeSet
Trigger1 =  Animelem = 11
StateType = S
MoveType = I
Physics = S

[State 1100]
Type = Turn
Trigger1 = Time = 0
Trigger1 = FVar(4) < 0
Trigger1 = EnemyNear,Facing = Facing
Ignorehitpause = 1

[State 1100, AttackDist]
Type = AttackDist
Trigger1 = AnimElemTime(4)>0
Value = 220

[State 1100, NotHitBy]
Type = NotHitBy
TriggerAll = (!IsHelper) && (Var(48) > 0)
Trigger1 = Prevstateno != 4830
Trigger1 = (AnimElemTime(1) = 0)
Value = SCA
Time = 10+(9*Var(48))
IgnoreHitPause =  1

;--------------------速度
[State 1100, 0]
Type = VelMul
Trigger1 = AnimElemTime(1) = 0
x = 0.2

[State 1100, 1]
Type = VelSet
Trigger1 = AnimElemTime(1) = 0
y = 0

[State 1100, 2]
Type = VelAdd
Trigger1 = AnimElemTime(5) = 0
x = 18

[State 1100, 3]
Type = VelMul
Trigger1 = AnimElemTime(4) > 0
Trigger1 = Vel x != [-0.5,0.5]
x = 0.9

[State 1100]
Type = Explod
Trigger1 = AnimElemTime(6) = 0
Anim = 7660
ID = 7660   
Pos = -47,-68
Scale = 1,0.5
PosType = P1
OwnPal = 1
BindTime = 1
SprPriority = 4
IgnoreHitPause = 1
Persistent = 0

[State 1100]
Type = Explod
Trigger1 = AnimElemTime(6) = 0
Anim = 8210
ID = 8210   
Pos = 90,-68
Scale = 1,1
PosType = P1
OwnPal = 1
BindTime = -1
SprPriority = 3
IgnoreHitPause = 1
Persistent = 0

[State 1100, Width]
Type = Width
Trigger1 = AnimElemTime(5) < 0
Edge = 50,20

[State 1100, PlaySnd1];                 ?流
Type = PlaySnd
Trigger1 = AnimElemTime(6) = 0
Value = 500, 3

[State 1100, PlaySnd2];                wind
Type = PlaySnd
Trigger1 = AnimElemTime(5) = 0
Value = 340, 0


[State 1100, HitDef]             ;???? 19F
Type = HitDef
TriggerAll = Time
Trigger1 = AnimElemTime(6) = 0 || AnimElemTime(7) = 0
Trigger1 = MoveContact = 0 && MoveReversed = 0
Attr = S, NA
AnimType  = Medium
Damage    = ((150*Fvar(8))*Fvar(10))*(IfElse(Enemy,Const(Data.Defence)>200,Enemy,Const(Data.Defence)/200,1)),15*FVar(10)
Priority = 4, Hit
GetPower  = 100*FVar(13),80*FVar(13)
GivePower = 0,0
HitFlag = MAF
GuardFlag = MA
PauseTime = 10,10
Sparkno = S6009+Random%12
Sparkxy = 0,-75
Hitsound   = s420,2
Guardsound = s121,0
Guard.Sparkno = S6021
Ground.Type = High
Ground.SlideTime = 25
Ground.HitTime  =  25
Guard.HitTime = 17
Guard.SlideTime = 17
Ground.Velocity = - 7.5
Air.Velocity = -2.5,-4.1
Guard.Velocity = - 9.5
AirGuard.Velocity = -3.2,-2.4
ID = 1100
Air.Fall = 1
Fall.Recover =1
Fall.RecoverTime = 40
Ground.CornerPush.VelOff   = -11
Air.CornerPush.VelOff      = -11
Down.CornerPush.VelOff     = -11
Guard.CornerPush.VelOff    = -11
YAccel = 0.45
;---------------------------
Envshake.Time = 6
Envshake.ampl = 12
Envshake.freq = 60
;-----------Color change-------------
Palfx.Time = 24
Palfx.Add = 122,11,66
Palfx.SinAdd = 122,33,66,12
Palfx.Color = 0
Palfx.Invertall = 1

[State 1100, Power]
Type = VarAdd
Trigger1 = AnimElemTime(1) = 0
var(52) = (100-(20*(MoveGuarded=1))) * (Fvar(13))
IgnoreHitPause = 1
Persistent     = 0

[State 1100, Power]
Type = VarAdd
Trigger1 = MoveHit = 1
Trigger2 = MoveGuarded = 1
var(52) = (100-(20*(MoveGuarded=1))) * (Fvar(13))
IgnoreHitPause = 1
Persistent     = 0

[State 1100, NP];
Type = VarAdd
TriggerAll = Fvar(3) > 0
Trigger1 = MoveHit = 1
FV = 2
Value = ((150*Fvar(8))*Fvar(10))*FVar(3)
IgnoreHitPause = 1
Persistent     = 0

[State 1100, Rate計算]
Type = VarSet
Trigger1 = MoveHit = 1
fvar(8) = fvar(8)*0.7
IgnoreHitPause = 1
Persistent     = 0

[State 1100 ,5]
Type = TargetState
Trigger1 = MoveHit = 1 && NumTarget(1100)
Trigger1 = Target,PrevStateNo != [4915,4918]
Trigger1 = Target,PrevStateNo != 4823
Value = 4915
Ctrl = 0
IgnoreHitPause = 1
Persistent     = 0

[State 1100, 6]                                ;f 1100
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;===========================================================================
;-| 236B - 站立 - 連續刺擊 |------------------------------------------------
[Statedef 1110]
Type    = S
MoveType= A
Physics = S
Juggle  = 1
PowerAdd= 100*FVar(13)
Ctrl = 0
;VelSet = 0,0

[State 1110];動作確認
Type = ChangeAnim
Trigger1 = Anim != 1110
Value = 1110

[State 1110, NotHitBy]
Type = NotHitBy
TriggerAll = (!IsHelper) && (Prevstateno != 4830)
Trigger1 = AnimElemTime(1) = 0
Value = SCA
Time = 9+(10*Var(48))
IgnoreHitPause =  1

[State 1110, NotHitBy]
Type = NotHitBy
TriggerAll = (!IsHelper) && (Prevstateno != 4830)
Trigger1 = AnimElemTime(6) = 0 || AnimElemTime(7) = 0 || AnimElemTime(8) = 0
Trigger2 = AnimElemTime(9) = 0 || AnimElemTime(10) = 0 || AnimElemTime(11) = 0 || AnimElemTime(13) = 0
Value = SCA
Time = 1+(2*Var(48))
IgnoreHitPause =  1

[State 1110, Width]
Type = Width
Trigger1 = AnimElemTime(5) > 0
Trigger1 = AnimElemTime(12) < 0
Edge = 70,17

[State 1110, Width]
Type = Width
Trigger1 = Animelem = 12
Edge = 20,20

[State 1110, StateTypeSet]
Type = StateTypeSet
Trigger1 =  Animelem = 17
StateType = S
MoveType = I
Physics = S

[State 1110, AttackDist];某些射程改?很大的技能  AttackDist 修正
Type = AttackDist
Trigger1 = AnimElemTime(5) > 0
Value = 220

;--------------------速度
[State 1110, 0]
Type = VelMul
Trigger1 = PrevStateno != 100
Trigger1 = AnimElemTime(1) = 0
x = 0.2

[State 1110, 1]
Type = VelSet
Trigger1 = PrevStateno = 100
Trigger1 = AnimElemTime(2) < 3
X = 7.4 - (Time*0.4)

[State 1110, 1]
Type = VelSet
Trigger1 = AnimElemTime(1) = 0
y = 0

[State 1110, 2]
Type = VelAdd
Trigger1 = AnimElemTime(5) = 0
x = 3

[State 1110, 3]
Type = VelAdd
Trigger1 = AnimElemTime(13) = 0
x = 10

[State 1110, 2]
Type = PosAdd
Trigger1 = AnimElemTime(6) = 0 || AnimElemTime(6) = 1 || AnimElemTime(6) = 2
Trigger2 = AnimElemTime(6) = 3 || AnimElemTime(6) = 4 || AnimElemTime(6) = 5
X = 6.5

;[State 1110, 2]
;Type = PosAdd
;Trigger1 = AnimElemTime(13) = 0
;X = -33

[State 1110, 4];voice
Type = PlaySnd
Trigger1 = Random > 399
Trigger1 = AnimElemTime(13) = 0
Value = 10200,15
Voulme = 440
Channel = 9
LowPriority = 1

[State 1110, 5]
Type = PlaySnd
Trigger1 = AnimElemTime(5) = 0 || AnimElemTime(12) = 0
Value = 500, 3

[State 1110, 6]
Type = PlaySnd
Trigger1 = AnimElemTime(6) = 0 || AnimElemTime(7) = 0 || AnimElemTime(8) = 0 || AnimElemTime(9) = 0
Trigger2 = AnimElemTime(10) = 0 || AnimElemTime(11) = 0 || AnimElemTime(13) = 0
Value = 300, 0


[State 1110, Explod]
Type = Explod
Trigger1 = AnimElemTime(6) = 0
Anim = 1116
ID = 1116
PosType = P1
Pos = 38,-72
Vel = 3,0
Accel = -0.6,0
Scale = 0.5,0.3
BindTime = 1
Ownpal = 1
SprPriority = 10

[State 1110, Explod]
Type = Explod
Trigger1 = AnimElemTime(7) = 0
Anim = 1116
ID = 1116
PosType = P1
Pos = 7,-35
Vel = 3,0
Accel = -0.6,0
Scale = 0.5,0.3
BindTime = 1
Ownpal = 1
SprPriority = 10

[State 1110, Explod]
Type = Explod
Trigger1 = AnimElemTime(8) = 0
Anim = 1116
ID = 1116
PosType = P1
Pos = 20,-50
Vel = 3,0
Accel = -0.6,0
Scale = 0.5,0.3
BindTime = 1
Ownpal = 1
SprPriority = 10

[State 1110, Explod]
Type = Explod
Trigger1 = AnimElemTime(9) = 0
Anim = 1116
ID = 1116
PosType = P1
Pos = 18,-25
Vel = 3,0
Accel = -0.6,0
Scale = 0.5,0.3
BindTime = 1
Ownpal = 1
SprPriority = 10

[State 1110, Explod]
Type = Explod
Trigger1 = AnimElemTime(10) = 0
Anim = 1116
ID = 1116
PosType = P1
Pos = 22,-62
Vel = 3,0
Accel = -0.6,0
Scale = 0.5,0.3
BindTime = 1
Ownpal = 1
SprPriority = 10

[State 1110, Explod]
Type = Explod
Trigger1 = AnimElemTime(11) = 0
Anim = 1116
ID = 1116
PosType = P1
Pos = 12,-40
Vel = 3,0
Accel = -0.6,0
Scale = 0.5,0.3
BindTime = 1
Ownpal = 1
SprPriority = 10


[State 1110, HitDef]
Type             = HitDef
TriggerAll       = (!IsHelper) && (RoundState >= 2)
TriggerAll       = Time
Trigger1         = (AnimElemTime(6) = 0) || (AnimElemTime(7) = 0) || (AnimElemTime(8) = 0)
Trigger2         = (AnimElemTime(9) = 0) || (AnimElemTime(10) = 0) || (AnimElemTime(11) = 0)
ID = 1111
Attr             = S, NA
Damage           = Floor(((5+Random%16)*Fvar(8))*Fvar(10))*IfElse(Enemy,Const(Data.Defence)>200,Enemy,Const(Data.Defence)/200,1), 2*Fvar(10)
GuardFlag        = M
HitFlag          = MAF
AnimType         = Medium
Priority         = 9, Hit
PauseTime        = 0,3+(AnimElemTime(7)=0)+(AnimElemTime(9)=0)+(AnimElemTime(11)=0)
GetPower         = 25*Fvar(13), 25*Fvar(13)
GivePower		 = 0,0
SparkNo          = S6009+Random%12
Guard.SparkNo    = S6021
SparkXY          = -40+Random%40,-74+Random%50
Hitsound         = S420,2
Guardsound       = S120,0
Ground.Type	     = High
Air.Type         = High
Ground.HitTime    = 15
Guard.HitTime     = 15
Air.HitTime       = 15
Guard.CtrlTime    = 13
AirGuard.CtrlTime = 15
;Guard.Dist        = 80
Ground.Velocity   = -1.5
Guard.Velocity    = -5
Air.Velocity      = -1.2, -3
;AirGuard.Velocity = -1.9, -0.8
Ground.CornerPush.VelOff	= 0
Guard.CornerPush.VelOff		= 0

[State 1100]
Type = Explod
Trigger1 = AnimElemTime(13) = 0
Anim = 8210
ID = 8210   
Pos = 90,-68
Scale = 1,1
PosType = P1
OwnPal = 1
BindTime = -1
SprPriority = 3
IgnoreHitPause = 1
Persistent = 0

[State 1110, HitDef2]
Type = HitDef
TriggerAll = (!IsHelper) && (RoundState >= 2)
TriggerAll = Time
Trigger1   = (AnimElemTime(13) = 0)
Attr       = S, SA
AnimType   = Medium
Priority       = 7, Hit
Damage         = Floor((80*Fvar(8))*Fvar(10))*IfElse(Enemy,Const(Data.Defence)>150,Enemy,Const(Data.Defence)/150,1), 8*Fvar(10)
GetPower       = 75*Fvar(13), 75*Fvar(13)
GivePower      = 0,0
GuardFlag      = MA
PauseTime      = 9,9
Sparkno = S6009
Sparkxy = -10,-70
Hitsound   = S420,2
Guardsound = S121,0
Guard.Sparkno = s-1
Ground.Type = High
Ground.SlideTime = 30
Ground.HitTime  = 30
Guard.HitTime = 15
Guard.SlideTime = 15
Ground.Velocity = - 5.5
Air.Velocity = -4.5,-4.1
Guard.Velocity = - 6.5
AirGuard.Velocity = -3.2,-3.4
;forcestand = 1
ID = 1110
Air.Fall = 1
Fall.Recover =1
Fall.RecoverTime = 25     +5
Ground.CornerPush.VelOff   = -11
Air.CornerPush.VelOff      = -11
Down.CornerPush.VelOff     = -11
Guard.CornerPush.VelOff    = -11
YAccel = 0.45
;---------------------------
Envshake.Time = 6
Envshake.ampl = 12
Envshake.freq = 60
;-----------Color change-------------
Palfx.Time = 24
Palfx.Add = 122,11,66
Palfx.SinAdd = 122,33,66,12
Palfx.Color = 0
Palfx.Invertall = 1

[State 1110, Power]
Type = VarAdd
Trigger1 = AnimElemTime(1) = 0
Trigger2 = (AnimElemTime(13) < 0) && (MoveHit = 1)
Trigger3 = (AnimElemTime(13) < 0) && (MoveGuarded = 1)
var(52) = (25+(50*(AnimElemTime(13)=0))+(75*(AnimElemTime(1)=0))) * (Fvar(13))
IgnoreHitPause = 0

[State 1110, Power]
Type = VarAdd
Trigger1 = AnimElemTime(13) >= 0
Trigger1 = MoveHit = 1
var(52) = 75 * (Fvar(13))
IgnoreHitPause = 1
Persistent     = 0

[State 1110, NP];
Type = VarAdd
TriggerAll = Fvar(3) > 0
Trigger1 = (AnimElemTime(13) < 0) && (MoveHit = 1)
FV = 2
Value = ((12*Fvar(8))*Fvar(10))*FVar(3)
IgnoreHitPause = 0

[State 1110, NP];
Type = VarAdd
TriggerAll = Fvar(3) > 0
Trigger1 = (AnimElemTime(13) >= 0) && (MoveHit = 1)
FV = 2
Value = ((80*Fvar(8))*Fvar(10))*FVar(3)
IgnoreHitPause = 1
Persistent     = 0

[State 1110, Rate計算]
Type = VarSet
Trigger1 = (AnimElemTime(13) < 0) && (MoveHit = 1)
fvar(8) = fvar(8)*0.98
IgnoreHitPause = 1
Persistent     = 0

[State 1110, Rate計算]
Type = VarSet
Trigger1 = (AnimElemTime(13) >= 0) && (MoveHit = 1)
fvar(8) = fvar(8)*0.8
IgnoreHitPause = 1
Persistent     = 0

[State 1110 ,7]
Type = TargetState
Trigger1 = MoveHit = 1 && NumTarget(1110)
Value = 4915
Ctrl = 0
IgnoreHitPause = 1
Persistent     = 0

[State 1110, 8]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;===========================================================================
;-| 214A - 站立 - 長矛投擲 |------------------------------------------------
[Statedef 1200]
Type    = S
MoveType= A
Physics = S
Juggle  = 1
PowerAdd= 50*Fvar(13)
Ctrl = 0
SprPriority = 1

[State 1200, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 1200
Value = 1200

[State 1200, Turn]
Type = Turn
Trigger1 = AnimElemTime(1) = 0
Trigger1 = ((EnemyNear(Var(55)),Pos X - Pos X)*Facing) < -5
IgnoreHitPause = 1
Persistent = 0

[State 1200, NotHitBy]
Type = NotHitBy
TriggerAll = (!IsHelper)
Trigger1 = Prevstateno != 4830
Trigger1 = (AnimElemTime(1) = 0)
Value = SCA
Time = 5+(15*Var(48))
IgnoreHitPause =  1

[State 1200, PlaySnd];voice
Type = PlaySnd
Trigger1 = AnimElemTime(2) = 0
Value = 10200,8
Voulme = 440
Channel = 9
LowPriority = 1

[State 1200, PlaySnd];
Type = PlaySnd
Trigger1 = AnimElemTime(6) = 0
Value = 500, 4

[State 1200, Explod]
Type = Explod
TriggerAll = (!IsHelper)
Trigger1 = AnimElemTime(8) = 0
Anim = 13220
ID = 13220
Pos = 150,-90
PosType = P1
Scale = 0.6,0.6;0.66,1 ;縮尺
SprPriority = 5
Ownpal = 1
IgnoreHitPause = 0

[State 1200, Explod]
Type = Explod
TriggerAll = (!IsHelper)
Trigger1 = AnimElemTime(9) = 0
Anim = 13220
ID = 13220
Pos = 220,-90
PosType = P1
Scale = 0.6,0.6;0.66,1 ;縮尺
SprPriority = 5
Ownpal = 1
IgnoreHitPause = 0

[State 1200, Explod]
Type = Explod
TriggerAll = (!IsHelper)
Trigger1 = AnimElemTime(10) = 0
Anim = 13220
ID = 13220
Pos = 290,-90
PosType = P1
Scale = 0.6,0.6;0.66,1 ;縮尺
SprPriority = 5
Ownpal = 1
IgnoreHitPause = 0


[State 1200, Explod]
Type = Explod
TriggerAll = (!IsHelper)
Trigger1 = AnimElemTime(8) = 0
Anim = 13221
ID = 13221
Pos = 150,-90
PosType = P1
Scale = 0.6,0.6;0.66,1 ;縮尺
SprPriority = 4
Ownpal = 1
IgnoreHitPause = 0

[State 1200, Explod]
Type = Explod
TriggerAll = (!IsHelper)
Trigger1 = AnimElemTime(9) = 0
Anim = 13221
ID = 13221
Pos = 220,-90
PosType = P1
Scale = 0.6,0.6;0.66,1 ;縮尺
SprPriority = 4
Ownpal = 1
IgnoreHitPause = 0

[State 1200, Explod]
Type = Explod
TriggerAll = (!IsHelper)
Trigger1 = AnimElemTime(10) = 0
Anim = 13221
ID = 13221
Pos = 290,-90
PosType = P1
Scale = 0.6,0.6;0.66,1 ;縮尺
SprPriority = 4
Ownpal = 1
IgnoreHitPause = 0

[State 1200, MakeDust];?地時?埃
Type = MakeDust
Trigger1 = Time%3 = 0
Trigger1 = Vel X != 0
Pos = 32,2
Spacing = 1

;--------------------速度
[State 1200, 0]
Type = VelMul
Trigger1 = AnimElemTime(1) = 0
X = 0.5

[State 1200, 1]
Type = VelSet
Trigger1 = AnimElemTime(8) = 0
X = 4

[State 1200, Power]
Type = VarAdd
Trigger1 = AnimElemTime(1) = 0
var(52) = 50 * Fvar(13)
IgnoreHitPause = 0

;----------- 【添加Helper】 --------
[State 1200]
Type = Helper
Trigger1 = NumHelper(1205) = 0
Trigger1 = AnimElemTime(8) = 0
HelperType = Player
Name = "Spear"
PosType = P1
Pos = 40,-82
OwnPal = 1
PausemoveTime = 1
SupermoveTime = 1
Stateno = 1205
ID = 1205
IgnoreHitPause = 1


[State 1200, StateTypeSet]
Type = StateTypeSet
Trigger1 = AnimElemTime(9) = 0
StateType = S
MoveType = I
Physics = S

[State 1200, 7]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;===============================================================================================
;-| 槍 - 召喚Helper |---------------------------------------------------------------------------
[StateDef 1205]
Type = A
MoveType = A
Physics  = N
Ctrl = 0
SprPriority = 4
Movehitpersist = Ishelper
Hitdefpersist = Ishelper

[State 1205]
Type = SelfState
Trigger1 = !Ishelper
Value = 0
Ignorehitpause = 1
PausemoveTime = 9999999
SupermoveTime = 9999999

[State 1205]
Type = ChangeAnim
Trigger1 = Anim != 1205+IsHelper(1206)
Value = 1205+IsHelper(1206)

[State 1205];AttackDist
Type           = AttackDist
Trigger1       = 1
Value          = 100
Persistent     = 1
IgnoreHitPause = 1

[State 1205]
Type = Assertspecial
Trigger1 = Root,Var(40) > 2
Flag = UnGuardable
IgnoreHitPause = 1
Persistent = 1

[State 1205, 時間]
Type = VarAdd
Trigger1 = 1
fvar(39) = 1

[State 1205]
Type = VelSet
Trigger1 = IsHelper(1205)
X = 28
Y = 0
Ignorehitpause=1

[State 1205]
Type = VelSet
Trigger1 = IsHelper(1206)
X = 26
Y = -7.5
Ignorehitpause=1

[State 1205, AngleDraw]
Type = AngleDraw
Trigger1 = IsHelper(1205)
Value = 343

[State 1205];SE
Type = PlaySnd
Trigger1 = Fvar(39) = 1
Value = 1250,1

[State 1205, ScreenBound]
Type = ScreenBound
Trigger1 = Ishelper
Value = 0

[State 1205, NoShadow]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 1205, Explod]
Type = Explod
Trigger1 = IsHelper(1205)
Trigger1 = !NumExplod(6532)
Anim = 6532
ID = 6532
PosType = P1
Pos = -150,1
Scale = 1,0.33
Facing = 1
BindTime = -1
OwnPal = 1
SupermoveTime = 99999
PausemoveTime = 99999
SprPriority = 10

[State 1205]
Type = VarSet
Trigger1 = (MoveContact)
Trigger1 = fvar(1) = 0
Trigger2 = fvar(1) < 0
fvar(1) = 15

[State 1205]
Type = VarAdd
Trigger1 = fvar(1) > 0
fvar(1) = -1

[State 1205]
Type = VarAdd
Trigger1 = 1
fvar(3) = Random

[State 1205, Hitdef]
Type = HitDef
Trigger1 = (IsHelper) && (RoundState = 2)
Trigger1 = (fvar(1)=0) && (fvar(3)<500)
Attr						= A,HA
Hitflag						= MAF
GuardFlag					= MAF
AnimType					= Medium
Damage						= (130+Random%11)*(Root,FVar(8))*(Root,FVar(10)),10*(Root,FVar(10))
PauseTime					= 0,2
Guard.PauseTime 			= 0,2
SparkNo						= S6009+(Random%4)	
Guard.SparkNo				= S6022
SparkXY						= -20+(Random%15),-40+(Random%60)
HitSound					= S420,0
GuardSound					= S124,1
Ground.Type					= Low
Air.Type					= Low
Ground.SlideTime			= 16
Ground.HitTime				= 34
Guard.SlideTime				= 21
Guard.HitTime				= 27
Air.HitTime					= 45
Guard.CtrlTime				= 27
AirGuard.CtrlTime			= 18
YAccel						= 0.4
Ground.Velocity				= -12.5,-7
Guard.Velocity				= -9.5
Air.Velocity				= -12.5,-7
AirGuard.Velocity			= -9,-5
Ground.CornerPush.VelOff	= 0
Guard.CornerPush.VelOff		= 0
Fall						= 1
Fall.Recover				= 0
Fall.RecoverTime			= 0
Air.Fall					= 1
ID							= 1205
Guard.Kill					= 0
GetPower					= 100*(Root,Fvar(13)), 80*(Root,Fvar(13))
GivePower					= 0,0
Palfx.Time = 48
Palfx.Add = 122,11,66
Palfx.SinAdd = 122,33,66,12
Palfx.Color = 0
Palfx.Invertall = 1

[State 1205, Hitdef]
Type = HitDef
Trigger1 = (IsHelper) && (RoundState = 2)
Trigger1 = (fvar(1)=0) && (fvar(3)>=500)
Attr						= A,HP
Hitflag						= MAF
GuardFlag					= MAF
AnimType					= Medium
Damage						= (130+Random%11)*(Root,FVar(8))*(Root,FVar(10)),10*(Root,FVar(10))
PauseTime					= 0,2
Guard.PauseTime 			= 0,2
SparkNo						= S6009+(Random%4)	
Guard.SparkNo				= S6022
SparkXY						= -20+(Random%15),-40+(Random%60)
HitSound					= S420,0
GuardSound					= S124,1
Ground.Type					= Low
Air.Type					= Low
Ground.SlideTime			= 16
Ground.HitTime				= 34
Guard.SlideTime				= 21
Guard.HitTime				= 27
Air.HitTime					= 45
Guard.CtrlTime				= 27
AirGuard.CtrlTime			= 18
YAccel						= 0.4
Ground.Velocity				= -12.5,-7
Guard.Velocity				= -9.5
Air.Velocity				= -12.5,-7
AirGuard.Velocity			= -9,-5
Ground.CornerPush.VelOff	= 0
Guard.CornerPush.VelOff		= 0
Fall						= 1
Fall.Recover				= 0
Fall.RecoverTime			= 0
Air.Fall					= 1
ID							= 1205
Guard.Kill					= 0
GetPower					= 100*(Root,Fvar(13)), 80*(Root,Fvar(13))
GivePower					= 0,0
Palfx.Time = 48
Palfx.Add = 122,11,66
Palfx.SinAdd = 122,33,66,12
Palfx.Color = 0
Palfx.Invertall = 1

[State 1205 ,7]
Type = TargetState
Trigger1 = (NumTarget) && (Target,MoveType = H)
Trigger1 = (MoveHit = 1) && (NumTarget(1205))
Value = 277
Ctrl = 0
IgnoreHitPause = 1

[State 1205, ParentVarAdd]
Type = ParentVarAdd
Trigger1 = Root,Fvar(3) > 0
Trigger1 = MoveHit = 1
FV = 2
Value = ((135*Root,Fvar(8))*Root,Fvar(10))*Root,FVar(3)
IgnoreHitPause = 0

[State 1205, ParentPowerAdd]
Type = ParentVarAdd
Trigger1 = Root,Fvar(13) > 0
Trigger1 = MoveHit = 1
V = 52
Value = (100-(20*(MoveGuarded=1)))*Root,Fvar(13)
IgnoreHitPause = 0

[State 1205, VarSet]
Type = ParentVarSet
Trigger1 = MoveHit = 1
FV = 8
Value = Root,Fvar(8)*0.7
IgnoreHitPause = 0

[State 1205, RemoveExplod]
Type = RemoveExplod
Trigger1 = Fvar(39) != [1,149]
Trigger2 = Frontedgedist < -100

[State 1205, 消滅?]
Type = DestroySelf
Trigger1 = fvar(39)> 150
Trigger2 = Frontedgedist < -100
Ignorehitpause=1

[State 1205]
Type = ChangeState
Trigger1 = 1
Value = 5150
Ignorehitpause = 1

;===========================================================================
;-| 214B - 站立 - 對空長矛投擲 |--------------------------------------------
[Statedef 1210]
Type    = S
MoveType= A
Physics = S
Juggle  = 1
PowerAdd= 50*Fvar(13)
Ctrl = 0
SprPriority = 1

[State 1210, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 1210
Value = 1210

[State 1210, Turn]
Type = Turn
Trigger1 = AnimElemTime(1) = 0
Trigger1 = ((EnemyNear(Var(55)),Pos X - Pos X)*Facing) < -5
IgnoreHitPause = 1
Persistent = 0

[State 1210, NotHitBy]
Type = NotHitBy
TriggerAll = (!IsHelper)
Trigger1 = Prevstateno != 4830
Trigger1 = (AnimElemTime(1) = 0)
Value = SCA
Time = 5+(15*Var(48))
IgnoreHitPause =  1

[State 1210, PlaySnd];voice
Type = PlaySnd
Trigger1 = AnimElemTime(2) = 0
Value = 10200,8
Voulme = 440
Channel = 9
LowPriority = 1

[State 1210, PlaySnd];
Type = PlaySnd
Trigger1 = AnimElemTime(6) = 0
Value = 500, 4

[State 1210, Explod]
Type = Explod
TriggerAll = (!IsHelper)
Trigger1 = AnimElemTime(8) = 0
Anim = 13210
ID = 13210
Pos = 105,-20
PosType = P1
Scale = 0.6,0.6;0.66,1 ;縮尺
SprPriority = 5
Ownpal = 1
IgnoreHitPause = 0

[State 1210, Explod]
Type = Explod
TriggerAll = (!IsHelper)
Trigger1 = AnimElemTime(9) = 0
Anim = 13210
ID = 13210
Pos = 175,-50
PosType = P1
Scale = 0.6,0.6;0.66,1 ;縮尺
SprPriority = 5
Ownpal = 1
IgnoreHitPause = 0

[State 1210, Explod]
Type = Explod
TriggerAll = (!IsHelper)
Trigger1 = AnimElemTime(10) = 0
Anim = 13210
ID = 13210
Pos = 245,-80
PosType = P1
Scale = 0.6,0.6;0.66,1 ;縮尺
SprPriority = 5
Ownpal = 1
IgnoreHitPause = 0



[State 1210, Explod]
Type = Explod
TriggerAll = (!IsHelper)
Trigger1 = AnimElemTime(8) = 0
Anim = 13212
ID = 13212
Pos = 105,-20
PosType = P1
Scale = 0.6,0.6;0.66,1 ;縮尺
SprPriority = 4
Ownpal = 1
IgnoreHitPause = 0

[State 1210, Explod]
Type = Explod
TriggerAll = (!IsHelper)
Trigger1 = AnimElemTime(9) = 0
Anim = 13212
ID = 13212
Pos = 175,-50
PosType = P1
Scale = 0.6,0.6;0.66,1 ;縮尺
SprPriority = 4
Ownpal = 1
IgnoreHitPause = 0

[State 1210, Explod]
Type = Explod
TriggerAll = (!IsHelper)
Trigger1 = AnimElemTime(10) = 0
Anim = 13212
ID = 13212
Pos = 245,-80
PosType = P1
Scale = 0.6,0.6;0.66,1 ;縮尺
SprPriority = 4
Ownpal = 1
IgnoreHitPause = 0



[State 1210, MakeDust];?地時?埃
Type = MakeDust
Trigger1 = Time%3 = 0
Trigger1 = Vel X != 0
Pos = 32,2
Spacing = 1

;--------------------速度
[State 1210, 0]
Type = VelMul
Trigger1 = AnimElemTime(1) = 0
X = 0.5

[State 1210, 1]
Type = VelSet
Trigger1 = AnimElemTime(8) = 0
X = 4

[State 1210, Power]
Type = VarAdd
Trigger1 = AnimElemTime(1) = 0
var(52) = 50 * Fvar(13)
IgnoreHitPause = 0

;----------- 【添加Helper】 --------
[State 1210]
Type = Helper
Trigger1 = NumHelper(1206) = 0
Trigger1 = AnimElemTime(8) = 0
HelperType = Player
Name = "Spear"
PosType = P1
Pos = 40,-110
OwnPal = 1
PausemoveTime = 1
SupermoveTime = 1
Stateno = 1205
ID = 1206
IgnoreHitPause = 1


[State 1210, StateTypeSet]
Type = StateTypeSet
Trigger1 = AnimElemTime(9) = 0
StateType = S
MoveType = I
Physics = S

[State 1210, 7]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;===========================================================================
;-| 槍召喚 |----------------------------------------------------------------
[Statedef 1250]
Type     = S
MoveType = A
Physics  = S
Ctrl     = 0
PowerAdd = 200*Fvar(13)
SprPriority = 2

[State 1250];???確認
Type = ChangeAnim
Trigger1 = Anim != 1250
Value = 1250

[State 1250, NotHitBy]
Type = NotHitBy
TriggerAll = (!IsHelper) && (Var(40) <= 2)
Trigger1 = (AnimElemTime(1) = 0)
Trigger1 = Var(48) = [0,1]
Value = SCA
Time = 3+(20*Var(48))
IgnoreHitPause =  1

[State 1250, NotHitBy]
Type = NotHitBy
TriggerAll = (!IsHelper)
Trigger1 = Var(48) > 1
Trigger2 = Var(40) > 2
Value = SCA
Time = 2
IgnoreHitPause =  1

[State 1250]
Type = VelMul
Trigger1 = AnimElemTime(1) = 0
x = 0.5

[State 1250, 1];
Type = PlaySnd
Trigger1 = AnimElemTime(3) = 12;0 || AnimElemTime(3) = 12 || AnimElemTime(3) = 18 || AnimElemTime(3) = 22 || AnimElemTime(3) = 28
Value = 1250, 0
Channel = 5

[State 1210, Power]
Type = VarAdd
Trigger1 = AnimElemTime(1) = 0
var(52) = 200 * Fvar(13)
IgnoreHitPause = 0

[State 1250];攻?????
Type = Helper
Trigger1 = NumHelper(1260) = 0
Trigger1 = AnimElemTime(3) = 0
HelperType = Player
Name = "Spear"
PosType = P1
Pos = 0,-65
OwnPal = 1
PausemoveTime = 1
SupermoveTime = 1
Stateno = 1260
ID = 1260
IgnoreHitPause = 1

[State 1250];攻?????
Type = Helper
Trigger1 = NumHelper(1261) = 0
Trigger1 = AnimElemTime(3) = 12
HelperType = Player
Name = "Spear"
PosType = P1
Pos = 0,-65
OwnPal = 1
PausemoveTime = 1
SupermoveTime = 1
Stateno = 1261
ID = 1261
IgnoreHitPause = 1

[State 1250];攻?????
Type = Helper
Trigger1 = NumHelper(1262) = 0
Trigger1 = AnimElemTime(3) = 18
HelperType = Player
Name = "Spear"
PosType = P1
Pos = 0,-65
OwnPal = 1
PausemoveTime = 1
SupermoveTime = 1
Stateno = 1262
ID = 1262
IgnoreHitPause = 1

[State 1250];攻?????
Type = Helper
Trigger1 = NumHelper(1263) = 0
Trigger1 = AnimElemTime(3) = 22
HelperType = Player
Name = "Spear"
PosType = P1
Pos = 0,-65
OwnPal = 1
PausemoveTime = 1
SupermoveTime = 1
Stateno = 1263
ID = 1263
IgnoreHitPause = 1

[State 1250];攻?????
Type = Helper
Trigger1 = NumHelper(1264) = 0
Trigger1 = AnimElemTime(3) = 28
HelperType = Player
Name = "Spear"
PosType = P1
Pos = 0,-65
OwnPal = 1
PausemoveTime = 1
SupermoveTime = 1
Stateno = 1264
ID = 1264
IgnoreHitPause = 1

;-------------------------------------------------- ?????更
;[State 1250, ChangeState]
;Type     = ChangeState
;Trigger1 = NumHelper(1260) < 1
;Trigger1 = Time = 10
;Trigger2 = NumHelper(1260) < 2
;Trigger2 = Time = 14
;Trigger3 = NumHelper(1260) < 3
;Trigger3 = Time = 18
;Trigger4 = NumHelper(1260) < 4
;Trigger4 = Time = 22
;Trigger5 = NumHelper(1260) < 5
;Trigger5 = Time = 26
;Value    = 3350
;Ctrl     = 0

;-------------------------------------------------- ?????更
[State 1250, ChangeState]
Type     = ChangeState
Trigger1 = AnimTime = 0
Value    = 0
Ctrl     = 1

;===============================================================================================
;-| 槍 - 召喚Helper |---------------------------------------------------------------------------
[StateDef 1260]
Type = A
MoveType = A
Physics  = N
Ctrl = 0
SprPriority = (-4*IsHelper(1260)) + (4*IsHelper(1261)) + (5*IsHelper(1262)) + (6*IsHelper(1263)) + (-3*IsHelper(1264))
Movehitpersist = Ishelper
Hitdefpersist = Ishelper

[State 1260]
Type = SelfState
Trigger1 = !Ishelper
Value = 0
Ignorehitpause = 1
PausemoveTime = 9999999
SupermoveTime = 9999999

[State 1260]
Type = ChangeAnim
Trigger1 = Anim != 1260
Value = 1260

[State 1260];AttackDist
Type           = AttackDist
Trigger1       = 1
Value          = 50
Persistent     = 1
IgnoreHitPause = 1

[State 1260]
Type = Assertspecial
Trigger1 = Root,Var(40) > 2
Flag = UnGuardable
IgnoreHitPause = 1
Persistent = 1

[State 1260, 時間]
Type = VarAdd
Trigger1 = 1
fvar(39) = 1

[State 1260]
Type = VelSet
Trigger1 = IsHelper(1260)
Trigger1 = Fvar(39) = 1
Y = -4
X = -3.4

[State 1260]
Type = VelSet
Trigger1 = IsHelper(1261)
Trigger1 = Fvar(39) = 1
Y = -2.5
X = -6.5

[State 1260]
Type = VelSet
Trigger1 = IsHelper(1262)
Trigger1 = Fvar(39) = 1
Y = 1.5
X = -8.5

[State 1260]
Type = VelSet
Trigger1 = IsHelper(1263)
Trigger1 = Fvar(39) = 1
Y = 4
X = -5.5

[State 1260]
Type = VelSet
Trigger1 = IsHelper(1264)
Trigger1 = Fvar(39) = 1
Y = 5.7
X = -2

[State 1250]
Type = VelMul
Trigger1 = 1
X = 0.9
Y = 0.88

[State 1260]
Type = VelSet
Trigger1 = Ishelper
Trigger1 = Fvar(39) >= 60
X = 28
Y = 0
Ignorehitpause=1

[State 1260, AngleDraw]
Type = AngleDraw
Trigger1 = Fvar(39) < 16
Value = (24.2*Fvar(39))

[State 1260, AngleDraw]
Type = AngleDraw
Trigger1 = Fvar(39) = [16,29]
Value = (12.1*Fvar(39))

[State 1260, AngleDraw]
Type = AngleDraw
Trigger1 = Fvar(39) >= 30
Value = 343

[State 1260];SE
Type = PlaySnd
Trigger1 = Fvar(39) = 60
Value = 1250,1

[State 1260, ScreenBound]
Type = ScreenBound
Trigger1 = Ishelper
Value = 0

[State 1260, NoShadow]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 1260, Explod]
Type = Explod
Trigger1 = !NumExplod(6532)
Trigger1 = Fvar(39) = [60,120]
Anim = 6532
ID = 6532
PosType = P1
Pos = -150,1
Scale = 1,0.25
Facing = 1
BindTime = -1
OwnPal = 1
SupermoveTime = 99999
PausemoveTime = 99999
SprPriority = 10

[State 1260]
Type = VarSet
Trigger1 = fvar(39) = 1
fvar(1) = 60

[State 1260]
Type = VarSet
Trigger1 = (MoveContact)
Trigger1 = fvar(1) = 0
Trigger2 = fvar(1) < 0
fvar(1) = 6

[State 1260]
Type = VarAdd
Trigger1 = fvar(1) > 0
fvar(1) = -1

[State 1260]
Type = VarSet
Trigger1 = 1
fvar(3) = Random

[State 1260, Hitdef]
Type = HitDef
Trigger1 = (IsHelper) && (RoundState = 2)
Trigger1 = (fvar(1)=0) && (fvar(3)<500)
Attr						= A,HA
Hitflag						= MAF
GuardFlag					= MAF
AnimType					= Medium
Damage						= (((45+Random%11)*Root,Fvar(8))*Root,Fvar(10)),10*(Root,FVar(10))
PauseTime					= 0,2
Guard.PauseTime 			= 0,2
SparkNo						= S6009+(Random%4)	
Guard.SparkNo				= S6022
SparkXY						= -20+(Random%15),-40+(Random%60)
HitSound					= S420,0
GuardSound					= S124,1
Ground.Type					= Low
Air.Type					= Low
Ground.SlideTime			= 16
Ground.HitTime				= 34
Guard.SlideTime				= 21
Guard.HitTime				= 27
Air.HitTime					= 45
Guard.CtrlTime				= 27
AirGuard.CtrlTime			= 18
YAccel						= 0.4
Ground.Velocity				= -4
Guard.Velocity				= -4
Air.Velocity				= -4.5,-1.25
AirGuard.Velocity			= -3,-2
Ground.CornerPush.VelOff	= 0
Guard.CornerPush.VelOff		= 0
Fall						= 0
Fall.Recover				= 1
Fall.RecoverTime			= 60
Air.Fall					= 1
ID							= 210
Guard.Kill					= 0
GetPower					= 0,0
GivePower					= 0,0

[State 1260, Hitdef]
Type = HitDef
Trigger1 = (IsHelper) && (RoundState = 2)
Trigger1 = (fvar(1)=0) && (fvar(3)>=500)
Attr						= A,HP
Hitflag						= MAF
GuardFlag					= MAF
AnimType					= Medium
Damage						= (((45+Random%11)*Root,Fvar(8))*Root,Fvar(10)),10*(Root,FVar(10))
PauseTime					= 0,2
Guard.PauseTime 			= 0,2
SparkNo						= S6009+(Random%4)	
Guard.SparkNo				= S6022
SparkXY						= -20+(Random%15),-40+(Random%60)
HitSound					= S420,0
GuardSound					= S124,1
Ground.Type					= Low
Air.Type					= Low
Ground.SlideTime			= 16
Ground.HitTime				= 34
Guard.SlideTime				= 21
Guard.HitTime				= 27
Air.HitTime					= 45
Guard.CtrlTime				= 27
AirGuard.CtrlTime			= 18
YAccel						= 0.4
Ground.Velocity				= -4
Guard.Velocity				= -4
Air.Velocity				= -4.5,-1.25
AirGuard.Velocity			= -3,-2
Ground.CornerPush.VelOff	= 0
Guard.CornerPush.VelOff		= 0
Fall						= 0
Fall.Recover				= 1
Fall.RecoverTime			= 60
Air.Fall					= 1
ID							= 210
Guard.Kill					= 0
GetPower					= 0,0
GivePower					= 0,0

[State 1205, ParentVarAdd]
Type = ParentVarAdd
Trigger1 = Root,Fvar(3) > 0
Trigger1 = MoveHit = 1
FV = 2
Value = ((50*Root,Fvar(8))*Root,Fvar(10))*Root,FVar(3)
IgnoreHitPause = 0

[State 1205, VarSet]
Type = ParentVarSet
Trigger1 = MoveHit = 1
FV = 8
Value = Root,Fvar(8)*0.95
IgnoreHitPause = 0

[State 1260, RemoveExplod]
Type = RemoveExplod
Trigger1 = Fvar(39) != [59,299]
Trigger2 = Frontedgedist < -100

[State 1260, 消滅?]
Type = DestroySelf
Trigger1 = fvar(39)> 300
Trigger2 = Frontedgedist < -100
Ignorehitpause=1

[State 1260]
Type = ChangeState
Trigger1 = 1
Value = 5150
Ignorehitpause = 1

;===========================================================================
;-| 蹲下C - 扎地 |----------------------------------------------------------
[Statedef 1300]
Type    = S
MoveType= A
Physics = S
PowerAdd= 50*Fvar(13)
Ctrl = 0
SprPriority = 1

[State 1300, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 1300
Value = 1300

;--------------------速度
[State 1300, 0]
Type = VelMul
Trigger1 = AnimElemTime(1) = 0
x = 0.5

[State 1300, 1]
Type = VelSet
Trigger1 = AnimElemTime(1) = 0
x = 4

[State 1300, 2];
Type = PlaySnd
Trigger1 = AnimElemTime(2) = 0
Value = 1300, 2

[State 1300, 2];
Type = PlaySnd
Trigger1 = AnimElemTime(4) = 0
Value = 1300, 1

[State 1300, 2];
Type = PlaySnd
Trigger1 = AnimElemTime(5) = 0
Value = 360, 0

[State 1300, 5];voice
Type = PlaySnd
Trigger1 = Random < 700
Trigger1 = AnimElemTime(4) = 0
Value = 10200,28
Voulme = 440
Channel = 9
LowPriority = 1

;--------------------------------【?????】
[State 1300]
Type = Explod
Trigger1 = AnimElemTime(2) = 0
Anim = 8801
ID = 8801   
Pos = 18,-137
Scale = 1.2,0.5
Facing = -1
PosType = P1
OwnPal = 1
BindTime = -1
RemoveTime = 12
SprPriority = 3
RemoveOnGethit             = 1
IgnoreHitPause = 1
Persistent = 0

[State ,ModifyExplod]
Type                       = ModifyExplod
Trigger1                   = AnimElemTime(4) = 0
ID                         = 8801
Pos                        = 22,-132
PosType                    = P1
Trans                      = Add
IgnoreHitPause             = 1

[State 1300]
Type = Explod
Trigger1 = 1
Trigger1 = NumExplod(10051) = 0
Trigger1 = AnimElemTime(6) = 0
Anim = 10051
ID = 10051
PosType = P1
Pos = 47,3
Scale = 1,0.5
BindTime = 1
Under = 0
Ownpal = 1
Sprpriority = 6
IgnorehitPause = 0

[State 1300]
Type = Explod
Trigger1 = NumExplod(10052) = 0
Trigger1 = AnimElemTime(6) = 0
Anim = 10052
ID = 10052
PosType = P1
Pos = 47,3
Scale = 0.5,0.5
BindTime = 1
Under = 0
Ownpal = 1
Sprpriority = 5
IgnorehitPause = 0

[State 1300, Projectile]               ;   ???? 27
Type = Projectile
Trigger1 = AnimElemTime(6) = 0
ProjID = 1305
ProjAnim = 1305
ProjHitAnim = 9998
ProjremAnim = 9998
ProjcancelAnim = 9998
Projscale = 1,1
ProjRemove = 1
ProjRemoveTime = 8
ProjHits = 1
ProjPriority = 7
OffSet = 0,0
PosType = P1
Attr          = C, SP
Damage        = ((112*Fvar(8))*Fvar(10))*(IfElse(Enemy,Const(Data.Defence)>100,Enemy,Const(Data.Defence)/100,1)),12*Fvar(10)
AnimType      = Hard
HitFlag       = MAF
GuardFlag     = MA
GetPower      = 80*Fvar(13), 80*Fvar(13)
GivePower     = 0,0
PauseTime     = 0,0
SparkNo       = S6000
Guard.SparkNo = S6022
SparkXY       = 40+Random%40,-50+Random%20
Hitsound      = S420,2
Guardsound    = S124,1
Ground.Type = High
Ground.SlideTime = 30
Ground.HitTime  = 30
Guard.HitTime = 20
Guard.SlideTime = 20
Ground.Velocity = -2.2,-7.2
Air.Velocity = -2.2,-7.2
Guard.Velocity = -6;-3.5
Air.Fall = 1
Fall = 1
Fall.RecoverTime = 35
ID = 1390
NochainID = 9999
YAccel = .40
P2StateNo = 1310
;-----------Color change-------------
Palfx.Time = 48
Palfx.Add = 122,11,66
Palfx.SinAdd = 122,33,66,12
Palfx.Color = 0
Palfx.Invertall = 1
;-----------------;-----------------Proj

[State 210, Power]
Type = VarAdd
Trigger1 = AnimElemTime(1) = 0
var(52) = 50* (Fvar(13))
IgnoreHitPause = 0

[State 1300, StateTypeSet]
Type = StateTypeSet
Trigger1 =  AnimElemTime(9) = 0
StateType = C
MoveType = I
Physics = C

[State 1300, 7]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 11
Ctrl = 1

;===========================================================================
;-| 蹲下2C - 敵人浮空用 |---------------------------------------------------
[Statedef 1310]
Type    = A
MoveType= H
Physics = N
Sprpriority = 1

[State 1310, 速度有?]
Type = HitVelSet
Trigger1 = Time = 0
X = 1
Y = 1

[State 1310, CA-2]
Type = ChangeAnim
Trigger1 = Time = 0
Value = 5030
Ignorehitpause=1

[State 1310]
Type = VelAdd
Trigger1 = 1
Y = 0.4
Ignorehitpause = 1

[State 1310, 1]            ;防止卡住
Type = SelfState
Trigger1 = Time > 120
Value = 5210
Ignorehitpause = 1

[State 1310, 1]
Type = SelfState
Trigger1 = (Pos Y > 0) && (Vel Y > 0)
Value = 5100
Ignorehitpause = 1
