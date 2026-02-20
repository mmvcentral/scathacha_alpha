;===============================================================================================
;---| 超必技用狀態列 |--------------------------------------------------------------------------
;===============================================================================================
;===========================================================================
;-| 空中 - 流星殞落 |-------------------------------------------------------
[Statedef 3100]
Type    = A
MoveType= A
Physics = N
Juggle  = 1
PowerAdd= 0
VelSet = 0,0
Ctrl = 0
SprPriority = 1

[State 3100, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 3100
Value = 3100

[State 3100]                             ;----闪光
Type = Explod
Trigger1 = AnimElemTime(1) = 0
Anim = 13170
ID = 13170
PosType = P1
Pos = 5,-75
Scale = 0.5,0.5
SprPriority = 5
SuperMoveTime = 9999
PauseMoveTime = 9999
BindTime = -1
OwnPal = 1
IgnoreHitPause = 1
Persistent = 0

[State 3100]                             ;----速度线  13180
Type = Explod
Trigger1 = AnimelemTime(1) = 0
Anim = 13180
ID = 13180
PosType = Back
Pos = 160,120
;ReMoveTime = 725
Scale = 0.5,0.5
SprPriority = -50
;SuperMoveTime = -1
SuperMoveTime = 9999
PauseMoveTime = 9999
BindTime = -1
OwnPal = 1
IgnoreHitPause = 1
Persistent = 0
;Persistent = 5

[State 3100 ,PowerAdd]
Type = PowerAdd
TriggerAll = !Ishelper
Trigger1 = AnimElemTime(1) = 0
Trigger1 = Var(50) = 0
Value = -1000

[State 3100, 變量]
Type = VarAdd
TriggerAll = !Ishelper
Trigger1 = AnimElemTime(1) = 0
Trigger1 = Var(50) = 0
var(52) = -1000
IgnoreHitPause = 0

[State 3100, SuperPause]
Type = SuperPause
Trigger1 = AnimelemTime(1) = 0
Time = 40
MoveTime = 0
Anim = -1
Sound = S8000, 30    ;闪耀
Darken = 190
Persistent = 0

[State 3100, PlayerPush]
Type = PlayerPush
Trigger1 = AnimelemTime(5) > 0
Value = 0
IgnoreHitPause =  1

[State 3100]
Type = ScreenBound
Trigger1 = AnimelemTime(4) >= 0
Value = 0
IgnoreHitPause = 1

[State 3100]
Type = Explod
Trigger1 = AnimelemTime(4) = 0
Anim = 12200
ID = 12200
PosType = F
Pos = 0,140
Scale = 1,1.2
Vel = -25,0
BindTime = 1
Under = 0
Ownpal = 1
SprPriority = 10
IgnoreHitPause = 1


[State 3100]
Type = Explod
Trigger1 = NumExplod(8211) = 0
Trigger1 = AnimelemTime(6) >= 0
Anim = 8211
ID = 8211   
Pos = 90,-68
Scale = 1,1
PosType = P1
OwnPal = 1
BindTime = -1
SprPriority = 3
ReMoveTime = 90
IgnoreHitPause = 1
Persistent = 0


[State 3100]
Type = Explod
Trigger1 = AnimelemTime(4) >= 0
Trigger1 = GameTime%4 = 0           ;change
Anim = 13230
ID = 13230
PosType = P1
Pos = 50,-50
Scale = 1.5,1.5
BindTime = 1
Under = 0
Ownpal = 1
SprPriority = 3
IgnoreHitPause = 1


[State 3100]                     ;add
Type = Explod
Trigger1 = AnimelemTime(4) >= 0
Trigger1 = GameTime%4 = 0
Anim = 13220
ID = 13220
PosType = P1
Pos = 50,-50
Scale = 0.7,0.7;1.5,1.5
BindTime = 1
Under = 0
Ownpal = 1
SprPriority = 3
IgnoreHitPause = 1

[State 3100]                     ;add
Type = Explod
Trigger1 = AnimelemTime(4) >= 0
Trigger1 = GameTime%4 = 0
Anim = 13221
ID = 13221
PosType = P1
Pos = 50,-50
Scale = 0.9,0.9;1.5,1.5
BindTime = 1
Under = 0
Ownpal = 1
SprPriority = 3
IgnoreHitPause = 1

[State 3100, VelAdd]
Type = VelSet
Trigger1 = AnimelemTime(2) = 0
x = 0
y = 0

[State 3100, VelAdd]
Type = VelSet
Trigger1 = AnimelemTime(4) >= 0
x = 22
y = 0

[State 3100, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 1
IgnoreHitPause =  1

[State 3100, 5]
Type = PlaySnd
Trigger1 = AnimelemTime(4) = 0
Value = 500,4

[State 3100, 2]                      ; 发动时间   57
Type = HitDef
Trigger1 = Time
Trigger1 = AnimelemTime(6) = 0
Attr = A, HA
AnimType      = Hard
Damage        = ((225*Fvar(8))*Fvar(11))*(IfElse(Enemy,Const(Data.Defence)>100,Enemy,Const(Data.Defence)/100,1)),25*Fvar(11)
Priority      = 7, Hit
GetPower      = 100*Fvar(13), 80*Fvar(13)
GivePower     = 0,0
HitFlag = MAF
GuardFlag = HA
PauseTime = 0,10
SparkNo          = S6009+Random%12
Guard.SparkNo    = S6021
SparkXY          = -40+Random%40,-74+Random%50
HitSound   = s420,3  ;s410,2
GuardSound = s122,0
Ground.Type = low;high
Ground.SlideTime = 25
Ground.HitTime  =  25
Ground.Velocity = -8.2
Air.Velocity = -4,-7.5       +1.5*(var(47)<-600) +1.5*(var(47)<-900) +1.5*(var(47)<-1200)
AirGuard.Velocity = -3,-3
ID = 3100
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = 60
Yaccel = 0.45
Ground.CornerPush.VelOff   = 0
Air.CornerPush.VelOff      = 0
Down.CornerPush.VelOff     = 0
Guard.CornerPush.VelOff    = 0

[State 3100, NP];
Type = VarAdd
TriggerAll = Fvar(3) > 0
Trigger1 = MoveHit = 1
FV = 2
Value = ((225*Fvar(8))*Fvar(11))*FVar(3)
IgnoreHitPause = 1
Persistent     = 0

[State 3100, NP];
Type = VarAdd
TriggerAll = Fvar(3) > 0
Trigger1 = MoveHit && NumTarget(3100)
Trigger1 = Target,StateNo != [120,159]
FV = 2
Value = (1*Fvar(11))*FVar(3)
IgnoreHitPause = 1

[State 3100, Rate計算]
Type = VarSet
Trigger1 = MoveHit = 1
fvar(8) = fvar(8)*0.7
IgnoreHitPause = 1
Persistent     = 0

[State 3100, Power]
Type = VarAdd
Trigger1 = MoveHit = 1
Trigger2 = MoveGuarded = 1
var(52) = (100-(20*(MoveGuarded=1))) * (Fvar(13))
IgnoreHitPause = 1
Persistent     = 0

[State 3100]
Type = TargetState
Trigger1 = MoveHit && NumTarget(3100)
Value = 3120
Ctrl = 0
IgnoreHitPause = 1         ;防止卡住对方  所以?不写
Persistent     = 0

[State 3100]
Type = TargetLifeAdd
Trigger1 = MoveHit && NumTarget(3100)
Trigger1 = Target,StateNo != [120,159]
Value = -(IfElse(Enemy,LifeMax>1000,Enemy,LifeMax*0.001,1))*Fvar(11)
Absolute = 1
Persistent = 1

[State 3100, 5]
Type = PlaySnd
Trigger1 = AnimelemTime(4) = 0
Value = 340,0

[State 3100, 5];voice
Type = PlaySnd
Trigger1 = AnimelemTime(3) = 0
Value = 10200,15
Voulme = 440
Channel = 9
Lowpriority = 1

[State 3100]
Type = VarSet
Trigger1 = 1
var(50) = 3100

[State 3100, VarAdd];出招時間計算
Type = VarSet
Trigger1 = Var(19) < 0
var(19) = 0

[State 3100, VarAdd];出招時間計算
Type = VarAdd
Trigger1 = 1
var(19) = 1

[State 3100]
Type = ChangeState
Trigger1 =var(19) >= 90
Value = 3110
IgnoreHitPause = 1

;===========================================================================
;-| 空中 - 降落 |-----------------------------------------------------------
[Statedef 3110]
Type    = A
MoveType= I
Physics = N
Ctrl = 0
SprPriority = 1
VelSet = 0,0

[State 3110, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 3110
Value = 3110

[State 3110]
Type = VarSet
Trigger1 = 1
var(50) = 0

[State 3110, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 1
IgnoreHitPause =  1

;--------------------速度
[State 3110]
Type = VelSet
Trigger1 = Animelem = 2
x = -4.3
y = 10

[State 3110]
Type = velAdd
Trigger1 = AnimElemTime(2) > 0
y = 0.4

[State 3110]
Type = ScreenBound
Trigger1 = AnimelemTime(4) <= 0
Value = 0
IgnoreHitPause = 1

;--------------------速度

[State 3110, 隠し]
Type = AssertSpecial
Trigger1 = AnimElemTime(2) <= 0
Flag = Invisible
IgnoreHitPause = 1

[State 3110]
Type = PosSet
Trigger1 = AnimElemTime(1) = 0
Y = -360
X = Ifelse(Pos X > 0,240,-240)

[State 3110]
Type = PosAdd
Trigger1 = AnimElemTime(2) = 0
X = -200

[State 3110, StateTypeSet]
Type = StateTypeSet
Trigger1 = AnimElemTime(2) = 0
StateType = A       ;S,A,C,L
MoveType = I        ;I,A,H
Physics = A         ;A,C,S,N

;===========================================================================
;-| 空中 - 著地 |-----------------------------------------------------------
[Statedef 3111]
Type    = S
Physics = S
Ctrl = 0

[State 3110]
Type = PosSet
Trigger1 = 1
Y = 0

[State 3110]
Type = VelSet
Trigger1 = 1
y = 0

[State 3111, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 1
IgnoreHitPause =  1

[State 3100, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 3111
Value = 3111

[State 3111, 4]                           ;由于基本规则 转为其他技能
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1
IgnoreHitPause = 1

;===========================================================================
;-| 地上 - 特殊發動 |-------------------------------------------------------
[Statedef 3115]
Type    = S
Physics = N
Ctrl = 0
SprPriority = 1

[State 3115, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 3115
Value = 3115

[State 3115, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 1
IgnoreHitPause =  1

[State 3115, StateTypeSet]
Type = StateTypeSet
Trigger1 = AnimElemTime(3) = 0
StateType = A       ;S,A,C,L
MoveType = I        ;I,A,H
Physics = A         ;A,C,S,N

[State 3115, 4]
Type = VelSet
Trigger1 = AnimElemTime(3) = 0
x = Const(Velocity.Jump.Back.x)
y = Const(Velocity.Jump.y)

[State 3115, 6]
Type = ChangeState
Trigger1 = AnimElemTime(8) = 0
Value = 3100
Ctrl = 0

;===========================================================================
;-| 迴天槍舞 - 發動 |-------------------------------------------------------
[Statedef 3200]
Type     = S
MoveType = A
Physics  = N
Ctrl     = 0
Velset   = 0,0

[State 3200, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 3200
Value = 3200

;--------------------超必殺効果
[State 3200]
Type = PosSet
Trigger1 = 1
Y = 0

[State 3200 ,PowerAdd]
Type = PowerAdd
TriggerAll = !Ishelper
Trigger1 = AnimElemTime(1) = 0
Trigger1 = Var(50) = 0
Value = -1000

[State 3200, 變量]
Type = VarAdd
TriggerAll = !Ishelper
Trigger1 = AnimElemTime(1) = 0
Trigger1 = Var(50) = 0
var(52) = -1000
IgnoreHitPause = 0

[State 3200, NotHitBy]
Type = NotHitBy
TriggerAll = (!IsHelper)
Trigger1 = Prevstateno != 4830
Trigger1 = (AnimElemTime(1) = 0)
Trigger2 = NumTarget
Trigger3 = (Var(40) > 2)
Value = SCA
Time = 5+(24*Var(48))
IgnoreHitPause =  1

[State 3200,NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value2 = ,AA, AT
Time = 2

[State 3200, PlayerPush]
Type = PlayerPush
Trigger1 = 1
Value = 0

[State 3050, 受け止め定義];立ち
Type = ReversalDef
Trigger1 = 1
Reversal.Attr = SCA, AA, AT
PauseTime     = 0,0
Numhits       = 0
Sparkno       = s31010
Sparkxy       = 35,-30
Hitsound      = s1000,2
P1StateNo     = 3201
P2StateNo     = 3230

[State 3201, 0]
Type = PlaySnd
Trigger1 = AnimElemTime(3) = 0
Value = 8000,5
Freqmul = 0.8

[State 3200]
Type = Projectile
Trigger1 = AnimElemTime(3) = 0
ProjID = 3220
ProjScale = 1,1
Attr = S, HT
HitFlag = MAF
GuardFlag = M
ProjAnim = 3220
ProjremAnim = -1
ProjReMoveTime = 15
ProjPriority = 7
ProjMissTime = 1
OffSet = 0,0
Velocity = 0, 0
Damage = 0
GetPower    = 0,0
GivePower   = 0,0
Guard.Dist = 0 
AnimType = Hard
PauseTime = 0,0
Sparkno = -1
Sparkxy = 0,0
Guard.Sparkno = -1
HitSound = -1
GuardSound = -1
Ground.Type = High
Ground.SlIDeTime = 30
Ground.HitTime = 30
Ground.Velocity = 0,-1
Guard.Velocity = -1
AirGuard.Velocity = 0,-0.6
Air.Type = Low
Air.Velocity = 0,-0.8
Fall = 1
Fall.Recover = 0
P2StateNo = 3230

;*************************************
[State 3200, ChangeState]
Type = ChangeState
Trigger1 = EnemyNear,Stateno = 3230
Trigger1 = EnemyNear,MoveType = H
Trigger2 = NumTarget
Trigger2 = (Target,Stateno = 3230) && (Target,MoveType = H)
Value = 3201

[State 3201, Explod]
Type = Explod
Trigger1 = AnimElemTime(3) = 0
Anim = 3205
ID = 3205
PosType = P1
Pos = 0,0
Scale = 0.5,0.5
Vel = 3,0
Accel = -0.166,0
Facing = 1
BindTime = 1
Ownpal = 1
SprPriority = 3

[State 3201, Explod]
Type = Explod
Trigger1 = AnimElemTime(3) = 0
Anim = 3205
ID = 3205
PosType = P1
Pos = 0,0
Scale = 0.5,0.5
Vel = -3,0
Accel = 0.166,0
Facing = 1
BindTime = 1
Ownpal = 1
SprPriority = 3

[State 3201];黑圈
Type = Explod
Trigger1 = AnimElemTime(3) = 0
Anim = 8233
ID = 8233
Pos = -2,-64
Scale = 1.3,1.3
PosType = P1
OwnPal = 1
BindTime = 1
SprPriority = -5
SuperMoveTime = 99999
PauseMoveTime = 99999
ReMoveongetHit = 1
IgnoreHitPause = 1
Persistent = 0

[State 3200, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;===========================================================================
;-| 迴天槍舞 - 演出 |-------------------------------------------------------
[Statedef 3201];
Type = S
MoveType = A
Physics = N
Ctrl = 0

[State 3201, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 3201
Value = 3201
Persistent = 0

[State 3201 ,PowerAdd]
Type = PowerAdd
TriggerAll = !Ishelper
Trigger1 = AnimElemTime(1) = 0
Trigger1 = Var(50) = 0
Value = -1000

[State 3201, 變量]
Type = VarAdd
TriggerAll = !Ishelper
Trigger1 = AnimElemTime(1) = 0
Trigger1 = Var(50) = 0
var(52) = -1000
IgnoreHitPause = 0

[State 3201, 狀態記憶]
Type = VarSet
Trigger1 = 1
var(50) = 3201

[State 3201, 記憶敵人血量]
Type = VarSet
Trigger1 = 1
var(23) = Enemy,Life
IgnoreHitPause = 1
Persistent = 0

[State 3201, 變量重置]
Type = VarSet
Trigger1 = AnimElemTime(17) <= 0
var(1) = 0
IgnoreHitPause = 1
Persistent = 0

[State 3201,NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 6

[State 3201]
Type = ScreenBound
Trigger1 = 1
Value = 0

[State 3201]
Type = AssertSpecial
Trigger1 = 1
Flag = TimerFreeze
IgnoreHitPause = 1

[State 3201,AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoBG
Flag2 = NoFG
Flag3 = Noshadow
IgnoreHitPause = 1

[State 3201]
Type = PosAdd
Trigger1 = AnimElemTime(1) = 0
X = -BackEdgeBodyDist + 60
IgnoreHitPause=1

[State 3201]                             ;----闪光
Type = Explod
Trigger1 = AnimElemTime(1) = 0
Anim = 13170
ID = 13170
PosType = p1
Pos = -25,-45
Scale = 0.5,0.5
SprPriority = 5
SuperMoveTime = 9999
PauseMoveTime = 9999
BindTime = -1
OwnPal = 1
IgnoreHitPause = 1
Persistent = 0

[State 3201, Explod]
Type = Explod
Trigger1 = AnimElemTime(1) = 0
Trigger2 = AnimElemTime(16) = 0
Trigger3 = AnimElemTime(16) = 25
Anim = 6110
PosType = P1
Pos = -10+(30*(AnimElemTime(16)=0)),10
Facing = 1
BindTime = 1
Ownpal = 0
SprPriority = 2

[State 3201, Explod]
Type = Explod
Trigger1 = AnimElemTime(1) = 0
Trigger2 = AnimElemTime(16) = 12
Trigger3 = AnimElemTime(16) = 41
Anim = 6110
PosType = P1
Pos = 60+(180*(AnimElemTime(16)=12)),10
Facing = -1
BindTime = 1
Ownpal = 0
SprPriority = 2

[State 3201, Envshake]
Type = Envshake
Trigger1 = AnimElemTime(1) = 0
Time = 15
Freq = 60
Ampl = -4

[State 3201]
Type = Helper
Trigger1 = NumHelper(3240) = 0
Trigger1 = AnimElemTime(1) = 3
HelperType = Player
Name = "Spear"
PosType = P1
Pos = 0,-65
Ownpal = 1
PauseMoveTime = 1
SuperMoveTime = 1
Stateno = 3240
ID = 3240
IgnoreHitPause = 1

[State 3201]
Type = Helper
Trigger1 = NumHelper(3241) = 0
Trigger1 = AnimElemTime(1) = 5
HelperType = Player
Name = "Spear"
PosType = P1
Pos = 0,-65
Ownpal = 1
PauseMoveTime = 1
SuperMoveTime = 1
Stateno = 3241
ID = 3241
IgnoreHitPause = 1

[State 3201]
Type = Helper
Trigger1 = NumHelper(3242) = 0
Trigger1 = AnimElemTime(1) = 7
HelperType = Player
Name = "Spear"
PosType = P1
Pos = 0,-65
Ownpal = 1
PauseMoveTime = 1
SuperMoveTime = 1
Stateno = 3242
ID = 3242
IgnoreHitPause = 1


[State 3201, Explod]
Type = Explod
Trigger1 = AnimElemTime(16) = 0
Anim = 3210
PosType = P1
Pos = 20,0
Scale = 0.5,0.5
Vel = 5,0
Accel = -0.25,0
Facing = 1
BindTime = 1
Ownpal = 1
SprPriority = 3

[State 3201, Explod]
Type = Explod
Trigger1 = AnimElemTime(16) = 6
Anim = 11181
PosType = P1
Pos = 95,-55
Scale = 0.5,0.5
Facing = -1
BindTime = 1
Ownpal = 1
SprPriority = 4

[State 3201, Explod]
Type = Explod
Trigger1 = AnimElemTime(16) = 12
Anim = 3211
PosType = P1
Pos = 220,0
Scale = 0.5,0.5
Vel = -10,0
Accel = 0.5,0
Facing = -1
BindTime = 1
Ownpal = 1
SprPriority = 3

[State 3201, Explod]
Type = Explod
Trigger1 = AnimElemTime(16) = 18
Anim = 11181
PosType = P1
Pos = 95,-55
Scale = 0.5,0.5
Facing = 1
BindTime = 1
Ownpal = 1
SprPriority = 4

[State 3201, Explod]
Type = Explod
Trigger1 = AnimElemTime(16) = 25
Anim = 3212
PosType = P1
Pos = 0,0
Scale = 0.5,0.5
Vel = 20,0
Accel = -1.2,0
Facing = 1
BindTime = 1
Ownpal = 1
SprPriority = 3

[State 3201, Explod]
Type = Explod
Trigger1 = AnimElemTime(16) = 34
Anim = 11181
PosType = P1
Pos = 180,-55
Scale = 0.5,0.5
Facing = -1
BindTime = 1
Ownpal = 1
SprPriority = 4

[State 3201, Explod]
Type = Explod
Trigger1 = AnimElemTime(16) = 41
Anim = 3213
PosType = P1
Pos = 130,0
Scale = 0.5,0.5
Vel = -1,0
Accel = -0.1,0
Facing = 1
BindTime = 1
Ownpal = 1
SprPriority = 3

[State 3201, Explod]
Type = Explod
Trigger1 = AnimElemTime(16) = 45
Anim = 11181
PosType = P1
Pos = 120,-55
Scale = 0.5,0.5
Facing = 1
BindTime = 1
Ownpal = 1
SprPriority = 4

[State 3201, Explod]
Type = Explod
Trigger1 = AnimElemTime(16) = 52
Anim = 3214
PosType = P1
Pos = 20,-40
Scale = 0.5,0.5
Vel = 2,-2
Accel = -0.1,0.1
Facing = 1
BindTime = 1
Ownpal = 1
SprPriority = 3

[State 3201, Explod]
Type = Explod
Trigger1 = AnimElemTime(16) = 56
Anim = 11181
PosType = P1
Pos = 45,-145
Scale = 0.5,0.5
Facing = -1
BindTime = 1
Ownpal = 1
SprPriority = 4

[State 3201, Explod]
Type = Explod
Trigger1 = AnimElemTime(16) = 64
Anim = 3215
PosType = P1
Pos = 120,-50
Scale = 0.5,0.5
Vel = -2,-1
Accel = 0.5,0
Facing = -1
BindTime = 1
Ownpal = 1
SprPriority = 3

[State 3201, Explod]
Type = Explod
Trigger1 = AnimElemTime(16) = 68
Anim = 11181
PosType = P1
Pos = 130,-140
Scale = 0.5,0.5
Facing = 1
BindTime = 1
Ownpal = 1
SprPriority = 4

;[State 3201, 1]
;Type = Explod
;Trigger1 = !NumExplod(16000)
;Anim = 16000
;ID = 16000
;PosType = Back
;Scale = 1.1,1.1
;BindTime = -1
;ReMoveTime = 300
;SprPriority = -5
;Ownpal = 0
;Persistent = 0
;SuperMoveTime = 999999999
;PauseMoveTime = 999999999

[State 3201, 1]
Type = Explod
Trigger1 = !NumExplod(7500)
Anim = 7500
ID = 7500
PosType = Back
Pos = 160,120
Scale = 0.5,0.5
BindTime = -1
SprPriority = 999
ReMoveTime = 600
Ownpal = 0
Persistent = 0
SuperMoveTime = 999999999
PauseMoveTime = 999999999

[State 3201, Explod]
Type = Explod
Trigger1 = AnimElemTime(16) = 0
Anim = 6110
PosType = P1
Pos = -55,10
Facing = 1
BindTime = 1
Ownpal = 0
SuperMoveTime = 11110
PauseMoveTime = 11110
SprPriority = 3

[State 3201, 0]
Type = PlaySnd
Trigger1 = AnimElemTime(1) = 0
Value = 8000,9

[State 3201, 0]
Type = PlaySnd
Trigger1 = AnimElemTime(1) = 0
Value = 8000,30

[State 3201, 1]
Type = PlaySnd
Trigger1 = AnimElemTime(1) = 2
Value = 1250,0

[State 3201, Voice]
Type = PlaySnd
Trigger1 = AnimElemTime(16) = 0
Value = 3000,0
Channel = 9

[State 3201, Voice]
Type = PlaySnd
Trigger1 = AnimElemTime(16) = 96
Value = 3000,1
Channel = 9

[State 3201, 2]
Type = PlaySnd
Trigger1 = AnimElemTime(16) = 0 || AnimElemTime(16) = 12
Value = 340,0

[State 3201, 3]
Type = PlaySnd
Trigger1 = AnimElemTime(16) = 25 || AnimElemTime(16) = 41 || AnimElemTime(16) = 57 || AnimElemTime(16) = 69
Value = 350,0

[State 3201, 4]
Type = PlaySnd
Trigger1 = AnimElemTime(16) = 2 || AnimElemTime(16) = 30
Value = 420,2
;Channel = 3

[State 3201, 5]
Type = PlaySnd
Trigger1 = AnimElemTime(16) = 16 || AnimElemTime(16) = 44 || AnimElemTime(16) = 57 || AnimElemTime(16) = 69
Value = 420,1

[State 3201]
Type = Projectile
Trigger1 = AnimElemTime(16) = 2 || AnimElemTime(16) = 16 || AnimElemTime(16) = 30 || AnimElemTime(16) = 44 || AnimElemTime(16) = 57 || AnimElemTime(16) = 69
Attr = A, SA
ProjAnim = 3221
ProjHitAnim = -1
ProjID = 3221
Projpriority = 7
ProjSprpriority = 2
Projedgebound = 220
ProjRemoveTime = 5
PosType = P1
OffSet = 0,0
Damage = ((25+Random%16)*(IfElse(Enemy,Const(Data.Defence)>100,Enemy,Const(Data.Defence)/100,1)))*Fvar(11),((25+Random%16)*(IfElse(Enemy,Const(Data.Defence)>100,Enemy,Const(Data.Defence)/100,1)))*Fvar(11)
GetPower = 0,0
GivePower = 0,0
AnimType = Hard
GuardFlag = N
PauseTime = 0,0
Sparkno = -1
Guard.Sparkno = -1
Sparkxy = 0,-50
HitSound = -1
GuardSound = -1
Ground.Type = High
Ground.SlideTime = 17
Ground.HitTime = 17
Ground.Velocity = -3
Air.Velocity = -3,-4
Fall = 0
Air.Fall = 1
Fall.Recover = 0
Ownpal = 1

[State 3201]
Type = Projectile
Trigger1 = AnimElemTime(16) = 84 || AnimElemTime(16) = 87 || AnimElemTime(16) = 90 || AnimElemTime(16) = 93
Trigger2 = AnimElemTime(16) = 96 || AnimElemTime(16) = 99 || AnimElemTime(16) = 102 || AnimElemTime(16) = 105
Trigger3 = AnimElemTime(16) = 108 || AnimElemTime(16) = 111 || AnimElemTime(16) = 114 || AnimElemTime(16) = 117
Attr = A, SA
ProjAnim = 3221
ProjHitAnim = -1
ProjID = 3221
Projpriority = 7
ProjSprpriority = 2
Projedgebound = 220
ProjRemoveTime = 5
PosType = P1
OffSet = 0,0
Damage = ((5+Random%6)*(IfElse(Enemy,Const(Data.Defence)>100,Enemy,Const(Data.Defence)/100,1)))*Fvar(11),5*Fvar(11)
GetPower = 0,0
GivePower = 0,0
AnimType = Hard
GuardFlag = N
PauseTime = 0,0
Sparkno = -1
Guard.Sparkno = -1
Sparkxy = 0,-50
HitSound = -1
GuardSound = -1
Ground.Type = High
Ground.SlideTime = 17
Ground.HitTime = 17
Ground.Velocity = -0.7,-6.5
Air.Velocity = -3,-3.5
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Ownpal = 1

[State 3201, 5]
Type = PlaySnd
Trigger1 = AnimElemTime(16) = 84 || AnimElemTime(16) = 87 || AnimElemTime(16) = 90 || AnimElemTime(16) = 93
Trigger2 = AnimElemTime(16) = 96 || AnimElemTime(16) = 99 || AnimElemTime(16) = 102 || AnimElemTime(16) = 105
Trigger3 = AnimElemTime(16) = 108 || AnimElemTime(16) = 111 || AnimElemTime(16) = 114 || AnimElemTime(16) = 117
Value = 420,0

[State 3201]
Type = HitAdd
Trigger1 = AnimElemTime(16) = 2 || AnimElemTime(16) = 16 || AnimElemTime(16) = 30 || AnimElemTime(16) = 44 || AnimElemTime(16) = 57 || AnimElemTime(16) = 69
Trigger2 = AnimElemTime(16) = 84 || AnimElemTime(16) = 87 || AnimElemTime(16) = 90 || AnimElemTime(16) = 93
Trigger3 = AnimElemTime(16) = 96 || AnimElemTime(16) = 99 || AnimElemTime(16) = 102 || AnimElemTime(16) = 105
Trigger4 = AnimElemTime(16) = 108 || AnimElemTime(16) = 111 || AnimElemTime(16) = 114 || AnimElemTime(16) = 117
Value = 1

[State 3201, Explod]
Type = Explod
Trigger1 = (NumExplod(6009)<=3)
Trigger1 = AnimElemTime(16) = 2 || AnimElemTime(16) = 16 || AnimElemTime(16) = 30 || AnimElemTime(16) = 44 || AnimElemTime(16) = 57 || AnimElemTime(16) = 69
Anim = 6009+Random%12
ID = 6009
PosType = P2
Scale = 1.5,1.5
Pos = -30+(Random%60),-80+(Random%50)
Facing = 1
Ownpal = 1
SuperMoveTime = 11110
PauseMoveTime = 11110
SprPriority = 5

[State 3201, Explod]
Type = Explod
Trigger1 = AnimElemTime(16) = 84 || AnimElemTime(16) = 87 || AnimElemTime(16) = 90 || AnimElemTime(16) = 93
Trigger2 = AnimElemTime(16) = 96 || AnimElemTime(16) = 99 || AnimElemTime(16) = 102 || AnimElemTime(16) = 105
Trigger3 = AnimElemTime(16) = 108 || AnimElemTime(16) = 111 || AnimElemTime(16) = 114 || AnimElemTime(16) = 117
Anim = 6009+Random%12
ID = 6009
PosType = P2
Scale = 1,1
Pos = -30+(Random%60),-80+(Random%50)
Facing = 1
Ownpal = 1
SuperMoveTime = 11110
PauseMoveTime = 11110
SprPriority = 5

[State 3201]
Type = TargetState
TriggerAll = NumTarget
Trigger1 = AnimElemTime(16) = 2 || AnimElemTime(16) = 16 || AnimElemTime(16) = 30
Value = 3231+(Random%2)
IgnoreHitPause = 1

[State 3201]
Type = TargetState
TriggerAll = NumTarget
Trigger1 = AnimElemTime(16) = 44 || AnimElemTime(16) = 57 || AnimElemTime(16) = 69
Trigger2 = AnimElemTime(16) = 84 || AnimElemTime(16) = 87 || AnimElemTime(16) = 90 || AnimElemTime(16) = 93
Trigger3 = AnimElemTime(16) = 96 || AnimElemTime(16) = 99 || AnimElemTime(16) = 102 || AnimElemTime(16) = 105
Trigger4 = AnimElemTime(16) = 108 || AnimElemTime(16) = 111 || AnimElemTime(16) = 114 || AnimElemTime(16) = 117
Value = 3235
IgnoreHitPause = 1

[State 3201]
Type = TargetFacing
TriggerAll = NumTarget
Trigger1 = AnimElemTime(16) = 2 || AnimElemTime(16) = 30 || AnimElemTime(16) = 57
Trigger2 = AnimElemTime(16) = 84 || AnimElemTime(16) = 90 || AnimElemTime(16) = 96 || AnimElemTime(16) = 102
Trigger3 = AnimElemTime(16) = 108 || AnimElemTime(16) = 114
Value = -1

[State 3201]
Type = TargetFacing
TriggerAll = NumTarget
Trigger1 = AnimElemTime(16) = 16 || AnimElemTime(16) = 44 || AnimElemTime(16) = 69
Trigger2 = AnimElemTime(16) = 87 || AnimElemTime(16) = 93 || AnimElemTime(16) = 99 || AnimElemTime(16) = 105
Trigger3 = AnimElemTime(16) = 111 || AnimElemTime(16) = 117
Value = 1

[State 3201, TargetBind]
Type = TargetBind
Trigger1 = NumTarget
Trigger1 = AnimElemTime(15) < 0
Pos = 80,0
IgnoreHitPause = 1

[State 3210, Helper]
Type = Helper
Trigger1 = AnimElemTime(16) = 84 || AnimElemTime(16) = 87 || AnimElemTime(16) = 90 || AnimElemTime(16) = 93
Trigger2 = AnimElemTime(16) = 96 || AnimElemTime(16) = 99 || AnimElemTime(16) = 102 || AnimElemTime(16) = 105
Trigger3 = AnimElemTime(16) = 108 || AnimElemTime(16) = 111 || AnimElemTime(16) = 114 || AnimElemTime(16) = 117
HelperType = Player
Stateno = 16100
ID = 16100
Name = ""
;PosType = P1
;Pos = (20+Random%40),(-20+Random%40);random%120
PosType = P2
Pos = -80+Random%160,-20;Random%120
Ownpal = 0
Size.XScale = 2
Size.YScale = 2
PauseMoveTime = 9999
SuperMoveTime = 9999
IgnoreHitPause = 1

[State 3201]
Type = TargetLifeAdd
TriggerAll = NumTarget
Trigger1 = AnimElemTime(16) = 2 || AnimElemTime(16) = 16 || AnimElemTime(16) = 30 || AnimElemTime(16) = 44 || AnimElemTime(16) = 57 || AnimElemTime(16) = 69
Value = -30*Fvar(11)
Absolute = 1
IgnoreHitPause = 1

[State 3201, NP];
Type = VarAdd
TriggerAll = Fvar(3) > 0
Trigger1 = AnimElemTime(16) = 2 || AnimElemTime(16) = 16 || AnimElemTime(16) = 30 || AnimElemTime(16) = 44 || AnimElemTime(16) = 57 || AnimElemTime(16) = 69
FV = 2
Value = (30*Fvar(11))*FVar(3)
IgnoreHitPause = 0

[State 3201, NP];
Type = VarAdd
TriggerAll = Fvar(3) > 0
Trigger1 = AnimElemTime(16) = 84 || AnimElemTime(16) = 87 || AnimElemTime(16) = 90 || AnimElemTime(16) = 93
Trigger2 = AnimElemTime(16) = 96 || AnimElemTime(16) = 99 || AnimElemTime(16) = 102 || AnimElemTime(16) = 105
Trigger3 = AnimElemTime(16) = 108 || AnimElemTime(16) = 111 || AnimElemTime(16) = 114 || AnimElemTime(16) = 117
FV = 2
Value = (5*Fvar(11))*FVar(3)
IgnoreHitPause = 0

[State 3201]
Type = TargetLifeAdd
TriggerAll = NumTarget
Trigger1 = AnimElemTime(16) = 84 || AnimElemTime(16) = 87 || AnimElemTime(16) = 90 || AnimElemTime(16) = 93
Trigger2 = AnimElemTime(16) = 96 || AnimElemTime(16) = 99 || AnimElemTime(16) = 102 || AnimElemTime(16) = 105
Trigger3 = AnimElemTime(16) = 108 || AnimElemTime(16) = 111 || AnimElemTime(16) = 114 || AnimElemTime(16) = 117
Value = -5*Fvar(11)
Absolute = 1
IgnoreHitPause = 1

[State 3201, VarAdd]
Type = VarAdd
Trigger1 = AnimElemTime(17) >= 0
var(1) = 1

[State 3202]
Type = PosSet
Trigger1 = AnimElemTime(17) = 0
X = 0
Y = -240
IgnoreHitPause=1

[State 3202]
Type = PosSet
Trigger1 = AnimElemTime(17) > 0
Trigger1 = Pos Y > 0
Y = 0
IgnoreHitPause=1

[State 3202]
Type = VelSet
Trigger1 = AnimElemTime(17) = 0
X = 0
Y = -1
IgnoreHitPause=1

[State 3202]
Type = VelSet
Trigger1 = AnimElemTime(19) = 0
X = 0
Y = 12
IgnoreHitPause=1

[State 3202]
Type = VelAdd
Trigger1 = AnimElemTime(19) >= 0
X = 0
Y = 0.4
IgnoreHitPause=1

[State 3201]
Type = Projectile
Trigger1 = AnimElemTime(22) = 1
Attr = A, SA
ProjAnim = 3221
ProjHitAnim = -1
ProjID = 3221
Projpriority = 7
ProjSprpriority = 2
Projedgebound = 220
ProjRemoveTime = 5
PosType = P1
OffSet = 0,0
Damage = 70*IfElse(Enemy,Const(Data.Defence)>100,Enemy,Const(Data.Defence)/100,1)*Fvar(11),70*Fvar(11)
GetPower = 0,0
GivePower = 0,0
AnimType = Hard
GuardFlag = N
PauseTime = 0,0
Sparkno = -1
Guard.Sparkno = -1
Sparkxy = 0,-50
HitSound = -1
GuardSound = -1
Ground.Type = High
Ground.SlideTime = 17
Ground.HitTime = 17
Ground.Velocity = -0.7,-6.5
Air.Velocity = -3,-3.5
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Ownpal = 1

[State 3201]
Type = TargetFacing
TriggerAll = NumTarget
Trigger1 = AnimElemTime(22) = 0
Value = -1

[State 3201]
Type = TargetState
TriggerAll = NumTarget
Trigger1 = AnimElemTime(22) = 0
Value = 3236
IgnoreHitPause = 1

[State 3201]
Type = TargetLifeAdd
TriggerAll = NumTarget
Trigger1 = AnimElemTime(22) >= 0
Value = -(IfElse(Enemy,LifeMax>1000,Enemy,LifeMax*0.001,1))*Fvar(11)
Absolute = 1
IgnoreHitPause = 1

[State 3201]
Type = TargetLifeAdd
TriggerAll = NumTarget
Trigger1 = AnimElemTime(22) = 0
Value = -(IfElse(Enemy,LifeMax>1000,Enemy,LifeMax*0.035,35))*Fvar(11)
Absolute = 1
IgnoreHitPause = 1

[State 3201, NP];
Type = VarAdd
TriggerAll = Fvar(3) > 0
Trigger1 = AnimElemTime(22) = 0
FV = 2
Value = (35*Fvar(11))*FVar(3)
IgnoreHitPause = 0

[State 3201, 5]
Type = PlaySnd
Trigger1 = AnimElemTime(22) = 0
Value = 420,2

[State 3201]
Type = HitAdd
Trigger1 = AnimElemTime(22) = 0
Value = 1

[State 3201, Explod]
Type = Explod
Trigger1 = (NumExplod(6009)<=3)
Trigger1 = AnimElemTime(22) = 0
Anim = 6009+Random%12
ID = 6009
PosType = P2
Scale = 1.5,1.5
Pos = -30+(Random%60),-80+(Random%50)
Facing = 1
Ownpal = 1
SuperMoveTime = 11110
PauseMoveTime = 11110
SprPriority = 7

[State 3201, Explod]
Type = Explod
Trigger1 = AnimElemTime(22) = 0
Anim = 7006
ID = 7006
PosType = P2
Scale = 1.5,1.5
Pos = 0,-30
Facing = 1
Ownpal = 1
SuperMoveTime = 11110
PauseMoveTime = 11110
SprPriority = 7

[State 3201, Explod]
Type = Explod
Trigger1 = AnimElemTime(22) > 0
Trigger1 = GameTime%4 = 0
Anim = 3206
ID = 3206
PosType = P2
Scale = 0.5,1
Pos = 0,-50
Facing = 1
Ownpal = 1
SuperMoveTime = 11110
PauseMoveTime = 11110
SprPriority = 6

[State 3201, Explod]
Type = Explod
Trigger1 = AnimElemTime(22) > 0
Trigger1 = GameTime%4 = 0
Anim = 3206
ID = 3206
PosType = P2
Scale = 0.5,1
Pos = 0,-50
Facing = -1
Ownpal = 1
SuperMoveTime = 11110
PauseMoveTime = 11110
SprPriority = 6

[State 3201, ステート変更]
Type = ChangeState
TriggerAll = AnimElemTime(22) >= 0
Trigger1 = (Vel Y > 0) && (Pos Y >= 0)
Trigger2 = Var(1) > 120
Value = 3202
Ctrl = 0

;[State 3201, ステート変更]
;Type = ChangeState
;Trigger1 = AnimElemTime(16) >= 117
;Value = 3202
;Ctrl = 0

;===========================================================================
;-| 迴天槍舞 - 結束 |-------------------------------------------------------
[Statedef 3202];
Type = A
MoveType = A
Physics = N
Ctrl = 0

[State 3202, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 3202
Value = 3202
Persistent = 0

[State 3202, 狀態記憶]
Type = VarSet
Trigger1 = AnimElemTime(1) = 0
var(50) = 3202

[State 3202, 狀態記憶]
Type = VarSet
Trigger1 = AnimElemTime(5) >= 0
var(50) = 0

[State 3202,NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 6

[State 3202]
Type = AssertSpecial
Trigger1 = AnimElemTime(3) <= 0
Flag = TimerFreeze
IgnoreHitPause = 1

[State 3202]
Type = PosSet
Trigger1 = AnimElemTime(1) = 0
Y = 0
IgnoreHitPause=1

[State 3202]
Type = VelSet
Trigger1 = AnimElemTime(1) = 0
X = 0
Y = 0
IgnoreHitPause=1

[State 3202]
Type = Projectile
Trigger1 = AnimElemTime(1) = 0
Attr = A, SA
ProjAnim = 3221
ProjHitAnim = -1
ProjID = 3221
Projpriority = 7
ProjSprpriority = 2
Projedgebound = 220
ProjRemoveTime = 5
PosType = P1
OffSet = 0,0
Damage = 100*IfElse(Enemy,Const(Data.Defence)>100,Enemy,Const(Data.Defence)/100,1)*Fvar(11),100*Fvar(11)
GetPower = 0,0
GivePower = 0,0
AnimType = Hard
GuardFlag = N
PauseTime = 0,0
Sparkno = -1
Guard.Sparkno = -1
Sparkxy = 0,-50
HitSound = -1
GuardSound = -1
Ground.Type = High
Ground.SlideTime = 17
Ground.HitTime = 17
Ground.Velocity = -0.7,-6.5
Air.Velocity = -3,-3.5
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Ownpal = 1

[State 3202]
Type = TargetState
TriggerAll = NumTarget
Trigger1 = AnimElemTime(1) = 0
Value = 3236
IgnoreHitPause = 1

[State 3202, TargetBind]
Type = TargetBind
Trigger1 = NumTarget
Trigger1 = AnimElemTime(1) = 0
Pos = 0,0
IgnoreHitPause = 1

[State 3202]
Type = TargetLifeAdd
TriggerAll = NumTarget
Trigger1 = AnimElemTime(1) = 0
Value = -(IfElse(Enemy,LifeMax>1000,Enemy,LifeMax*0.1,100))*Fvar(11)
Absolute = 1
IgnoreHitPause = 1

[State 3202, NP];
Type = VarAdd
TriggerAll = Fvar(3) > 0
Trigger1 = AnimElemTime(1) = 0
FV = 2
Value = (100*Fvar(11))*FVar(3)
IgnoreHitPause = 0

[State 3202, Explod]
Type = Explod
TriggerAll = (!IsHelper)
Trigger1 = AnimElemTime(1) = 0
Anim = 15402
ID = 15402
PosType = P1
Pos = 50,25
Facing = -1
BindTime = 1
Ownpal = 0
Scale = 0.5,0.5
SuperMoveTime = 0
PauseMoveTime = 0
SprPriority = -101

[State 3202, Explod]
Type = Explod
Trigger1 = AnimElemTime(1) = 0
Anim = 8790
PosType = P1
Pos = 0,-70
Scale = 1.5,1.5
BindTime = -1
Ownpal = 1
SprPriority = 10

[State 3202, 1]
Type = Explod
Trigger1 = !NumExplod(7501)
Anim = 7501
ID = 7501
PosType = Back
Pos = 160,120
Scale = 0.5,0.5
BindTime = -1
SprPriority = 999
Ownpal = 0
Persistent = 0
SuperMoveTime = 999999999
PauseMoveTime = 999999999

[State 3202, Envshake]
Type = Envshake
Trigger1 = AnimElemTime(1) = 0
Time = 15
Freq = 60
Ampl = -4

[State 3202, Explod]              ;-----add  effect
Type = Explod
Trigger1 = AnimElemTime(1) = 0
Anim = 3225
ID = 3225
PosType = P1
Scale = 0.55,0.55;0.7,1
Pos = 0,-5;-50,-70
Facing = 1
Ownpal = 1
SprPriority = 9

[State 3202, Explod]               ;-----add  effect
Type = Explod
Trigger1 = 1
Trigger1 = AnimElemTime(1) = 0
Anim = 3226
ID = 3226
PosType = P1
Scale = 0.55,0.45;0.7,1
Pos = 0,10;-50,-70
Facing = -1
Ownpal = 1
SprPriority = 8


[State 3202]
Type = Explod
Trigger1 = AnimElemTime(1) = 0
Anim = 8800
ID = 8800
PosType = P1
Pos = 47,3
Scale = 1,1
BindTime = 1
Under = 0
Ownpal = 1
SprPriority = 15
IgnoreHitPause = 0

[State 3202]
Type = Explod
Trigger1 = AnimElemTime(1) = 0
Anim = 8800
ID = 8800
PosType = P1
Pos = -47,3
Scale = 1,1
BindTime = 1
Facing = -1
Under = 0
Ownpal = 1
SprPriority = 15
IgnoreHitPause = 0

[State 3202, 5]
Type = PlaySnd
Trigger1 = AnimElemTime(1) = 0
Value = 8000,13

[State 3202, 5]
Type = PlaySnd
Trigger1 = AnimElemTime(1) = 0
Value = 8000,10

[State 3202]
Type = HitAdd
Trigger1 = AnimElemTime(1) = 0
Value = 1

[State 3202, ステート変更]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 3250
Ctrl = 0

;===============================================================================================
;-| 抓取成功 - 敵人狀態 |-----------------------------------------------------------------------
[Statedef 3230]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0
SprPriority = 1

[State 3230, 1]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 3230

[State 3230, 根性値解消]
Type = DefenceMulSet
Trigger1 = 1
Value = 1
IgnoreHitPause = 1

[State 3230];無敵の状態を作る
Type = NotHitBy 
Trigger1 = 1
Value = SCA
Time = 2

[State 3230]
Type = LifeSet
TriggerAll = Name != "Scathacha"
Trigger1 = (Time > 120)
Value = 0

[State 3230, 相手ステートに戻す]
Type = SelfState
TriggerAll = (HitShakeOver)
Trigger1 = (Time > 120) && (Alive)
Value = 5120
Ctrl = 1

[State 3230, 相手ステートに戻す]
Type = SelfState
TriggerAll = roundState > 2
Trigger1 = (Time > 120)
Value = 5120
Ctrl = 1

;===============================================================================================
;-| 上段傷害 - 敵人狀態 |-----------------------------------------------------------------------
[Statedef 3231]
Type    = S
MoveType= H
Physics = S
VelSet = 0,0
SprPriority = 1

[State 3231, 1]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 3231

[State 3231, 根性値解消]
Type = DefenceMulSet
Trigger1 = 1
Value = 1
IgnoreHitPause = 1

[State 3231];無敵の状態を作る
Type = NotHitBy 
Trigger1 = 1
Value = SCA
Time = 2

[State 3231, 5]
Type = VelAdd
Trigger1 = Time = 0
X = -2
IgnoreHitPause = 1

[State 3231, 相手ステートに戻す]
Type = SelfState
TriggerAll = (HitShakeOver)
Trigger1 = (Time > 45) && (Alive)
Value = 5120
Ctrl = 1

[State 3231, 相手ステートに戻す]
Type = SelfState
TriggerAll = roundState > 2
Trigger1 = (Time > 45)
Value = 5120
Ctrl = 1

;===============================================================================================
;-| 下段傷害 - 敵人狀態 |-----------------------------------------------------------------------
[Statedef 3232]
Type    = S
MoveType= H
Physics = S
VelSet = 0,0
SprPriority = 1

[State 3232, 1]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 3062

[State 3232, 根性値解消]
Type = DefenceMulSet
Trigger1 = 1
Value = 1
IgnoreHitPause = 1

[State 3232];無敵の状態を作る
Type = NotHitBy 
Trigger1 = 1
Value = SCA
Time = 2

[State 3232, 5]
Type = VelAdd
Trigger1 = Time = 0
X = -2
IgnoreHitPause = 1

[State 3232, 相手ステートに戻す]
Type = SelfState
TriggerAll = (HitShakeOver)
Trigger1 = Time > 45
Value = 5120
Ctrl = 1

[State 3232, 相手ステートに戻す]
Type = SelfState
TriggerAll = RoundState > 2
Trigger1 = (Time > 45)
Value = 5120
Ctrl = 1

;===========================================================================
;-| 擊飛 - 敵人狀態 |-------------------------------------------------------
[Statedef 3235]
Type    = A
MoveType= H
Physics = N
SprPriority = 1

[State 3235, 0];
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 1
IgnoreHitPause = 1

[State 3235, 3]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 3235
IgnoreHitPause = 1

[State 4821]
Type = VelSet
Trigger1 = Time = 0
x = -0.8
y = -9.5 + 2.5*(Pos Y < -25)  + 4.5*(Pos Y < -50)
IgnoreHitPause = 1

[State 3235, 5]
Type = VelAdd
Trigger1 = 1
y = 0.4
IgnoreHitPause = 1

[State 3235, 7]
Type = SelfState
TriggerAll = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 5100
;IgnoreHitPause = 1

[State 3235, 8]            ;防止卡住
Type = SelfState
Trigger1 = Time > 120
Value = 5210
IgnoreHitPause=1

;===========================================================================
;-| 壓下 - 敵人狀態 |-------------------------------------------------------
[Statedef 3236]
Type    = A
MoveType= H
Physics = N
SprPriority = 1

[State 3236, 0];
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 1
IgnoreHitPause = 1

[State 3236, 1]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 3236
IgnoreHitPause = 1

[State 3236]
Type = PosSet
Trigger1 = AnimElemTime(1) = 0
X = 0
IgnoreHitPause=1

[State 3236]
Type = PosAdd
Trigger1 = Pos Y < -10
Trigger1 = AnimElemTime(1) = 0
Y = -20
IgnoreHitPause=1

[State 3236]
Type = VelSet
Trigger1 = AnimElemTime(1) = 0
X = 0
Y = 12
IgnoreHitPause=1

[State 3236]
Type = VelSet
Trigger1 = Pos Y >= 0
Y = 0
IgnoreHitPause=1

[State 3236]
Type = PosSet
Trigger1 = Pos Y >= 0
Y = 0
IgnoreHitPause=1

[State 3236]
Type = VelAdd
Trigger1 = Pos Y < 0
Y = 0.4
IgnoreHitPause=1

[State 3236, 相手ステートに戻す]
Type = SelfState
Trigger1 = Pos Y >= 0
Trigger1 = (Time > 60)
Value = 5110
Ctrl = 0

[State 3236, 相手ステートに戻す]
Type = SelfState
Trigger1 = (Time > 300)
Value = 5050
Ctrl = 0

;===============================================================================================
;-| 槍 - 召喚Helper |---------------------------------------------------------------------------
[StateDef 3240]
Type = A
MoveType = I
Physics  = N
Ctrl = 0
MoveHitpersist = Ishelper
Hitdefpersist = Ishelper

[State 3240]
Type = SelfState
Trigger1 = !Ishelper
Value = 0
IgnoreHitPause = 1
PauseMoveTime = 9999999
SuperMoveTime = 9999999

[State 3240]
Type = ChangeAnim
Trigger1 = Anim != 3240
Value = 3240

[State 3240, 時間]
Type = VarAdd
Trigger1 = 1
fvar(39) = 1

[State 3240]
Type = VelSet
Trigger1 = IsHelper(3240)
Trigger1 = Fvar(39) = 1
Y = -7
X = -3.4

[State 3240]
Type = VelSet
Trigger1 = IsHelper(3241)
Trigger1 = Fvar(39) = 1
Y = -5.5
X = -6.5

[State 3240]
Type = VelSet
Trigger1 = IsHelper(3242)
Trigger1 = Fvar(39) = 1
Y = 3.5
X = -8.5

[State 3240, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = (24.2*Fvar(39))

[State 3240, ScreenBound]
Type = ScreenBound
Trigger1 = Ishelper
Value = 0

[State 3240, NoShadow]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 3240, 消滅?]
Type = DestroySelf
Trigger1 = fvar(39)> 150
IgnoreHitPause=1

[State 3240]
Type = ChangeState
Trigger1 = 1
Value = 5150
IgnoreHitPause = 1

;----------------------------------------------------------------------------------------------------------
; バックステップ
[Statedef 3250]
Type    = S
MoveType= I
Physics = S
Ctrl = 0
VelSet = 0,0

[State 3250, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 3250
Value = 3250

[State 191, 3];
Type = PlaySnd
Trigger1 = Time =1
Value = 9105,0
Channel = 0

[State 01]
Type = PosSet
Trigger1 = Time = 0
y = 0

[State -2]
Type = NotHitby
Trigger1 = 1
Value = SCA

[State 00]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 106

;---------------------------------------------------------------------------
; 空中
[Statedef 3251]
Type    = A
MoveType= I
Physics = A
Ctrl = 0
SprPriority = 1

[State 3251, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 3251
Value = 3251

[State 2000, 巆憸]                      ; 幻影拖尾
Type = Afterimage
;Trigger1 = Animelem = 1
Trigger1 = Time = 1
Time = 24
length = 9
;FrameGap = 2
;TimeGap = 3
Trans = AddAlpha
alpha = 0,133
palmul = 256,256,180
paladd = 50,-110,0
PalBright =  8,8,8
PalContrast = 128,128,200
;palcolor = 256
;palinvertall = 0
IgnoreHitPause = 1

[State 00]
Type = VelSet
Trigger1 = Time = 0
x = -10     ;-1.5
y = -2.8   ;-4.8

[State 110, VelMul]
Type = VelMul
Trigger1 = 1
Trigger1 = vel x != [-0.5,0.5]
x = 0.95   - 0.1*(((enemynear,Stateno = [150,153])  || (fvar(19)>0)) && (fvar(5)>50))

[State -2]
Type = NotHitby
Trigger1 = 1
Value = SCA
Time = 6

[State 01]
Type = ChangeState
Trigger1 =  0
Trigger1 =  AnimelemTime(4) > 0
Trigger1 = Vel Y > 0
Trigger1 = Pos Y > 0
Value = 52;107

;===========================================================================
;-| 氣條2 - 蹴り穿つ死翔の槍 - 開始 |---------------------------------------
[Statedef 3300]
Type    = S
Physics = N
Ctrl = 0
SprPriority = 1

[State 3300, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 3300
Value = 3300

[State 3300, Explod]
Type = Explod
Trigger1 = AnimElemTime(1) = 0
Anim = 18002
ID = 18002
PosType = Back
Pos = 0,0 
Facing = 1
Scale = 20,20
BindTime = -1
Ownpal = 1
SprPriority = -9999

[State 3300, SuperPause]
Type = SuperPause
Trigger1 = AnimelemTime(1) = 0
Time = 1
MoveTime = 0
Anim = -1
Sound = S8000, 30    ;闪耀
Persistent = 0

[State 3300 ,PowerAdd]
Type = PowerAdd
TriggerAll = !Ishelper
Trigger1 = AnimElemTime(1) = 0
Trigger1 = Var(50) = 0
Value = -3000

[State 3300, 變量]
Type = VarAdd
TriggerAll = !Ishelper
Trigger1 = AnimElemTime(1) = 0
Trigger1 = Var(50) = 0
var(52) = -3000
IgnoreHitPause = 0

[State 3300]
Type = VarSet
Trigger1 = 1
var(50) = 3301

[State 3300, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 1
IgnoreHitPause =  1

[State 3300]
Type = ScreenBound
Trigger1 = 1
Value = 0
MoveCamera = 0,0

[State 3300, StateTypeSet]
Type = StateTypeSet
Trigger1 = AnimElemTime(2) = 0
StateType = A       ;S,A,C,L
MoveType = I        ;I,A,H
Physics = N         ;A,C,S,N

[State 3300, 4]
Type = VelSet
Trigger1 = AnimElemTime(2) = 0
x = 1.6
y = -11.6

[State 3300, 3];
Type = PlaySnd
Trigger1 = AnimElemTime(2) = 0
Value = 40,2

[State 3300, 6]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 3301
Ctrl = 0

;===========================================================================
;-| 氣條2 - 蹴り穿つ死翔の槍 - 攻擊 |---------------------------------------
[Statedef 3301]
Type    = A
MoveType = A
Physics = N
Ctrl = 0
SprPriority = 1

[State 3301, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 3301
Value = 3301

[State 3301]
Type = VarSet
Trigger1 = 1
var(50) = StateNo

[State 3301]
Type = VelSet
Trigger1 = AnimElemTime(1) = 0
X = 0
Y = 0

[State 3301]
Type = PosSet
Trigger1 = AnimElemTime(1) = 0
X = -80
Y = 0

[State 3301, 3];
Type = PlaySnd
Trigger1 = AnimElemTime(2) = 0
Value = 420,5

[State 3301, 5]
Type = PlaySnd
Trigger1 = AnimElemTime(2) = 0
Value = S2500, 0

[State 3301, Explod]
Type = Explod
Trigger1 = AnimElemTime(2) = 0
Anim = 7006
ID = 7006
PosType = Back
Pos = 30,0 
Scale = 1.5,1.5
BindTime = -1
Ownpal = 1
SprPriority = 15

[State 3301, Explod]
Type = Explod
Trigger1 = AnimElemTime(2) = 0
Anim = 3320
ID = 3320
PosType = Back
Pos = 0,0 
Facing = 1
Scale = 20,20
BindTime = -1
Ownpal = 1
SprPriority = 9999

[State 3301]
Type = Helper
Trigger1 = NumHelper(3310) = 0
Trigger1 = AnimElemTime(2) = 60
HelperType = Player
Name = "Spear"
PosType = P1
Pos = 0,-65
Ownpal = 1
PausemoveTime = 1
SupermoveTime = 1
Stateno = 3310
ID = 3310
IgnoreHitPause = 1

[State 3301]
Type = Projectile
Trigger1 = Enemy,Const(Data.Life) >= 250000
Trigger1 = GameTime%20 = 0
Trigger1 = AnimElemTime(2) >= 60
Attr = A, HA
ProjAnim = 3221
ProjHitAnim = 3221
ProjID = 3160
Projpriority = 7
ProjSprpriority = 2
Projedgebound = 220
ProjRemoveTime = 2
PosType = P1
GetPower = 0,0
GivePower = 0,0
OffSet = 35,-45
Velocity = 0,0
Damage = 99999999
AnimType = Hard
GuardFlag = N
PauseTime = 0,0
Sparkno = -1
Guard.Sparkno = -1
Sparkxy = 0,-50
HitSound = -1
GuardSound = -1
Ground.Type = High
Ground.SlideTime = 17
Ground.HitTime = 17
Ground.Velocity = -3,-4
Air.Velocity = -3,-4
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Ownpal = 1

[State 3301]
Type = ScreenBound
Trigger1 = 1
Value = 0
MoveCamera = 0,0

[State 3301, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 1
IgnoreHitPause =  1

[State 3310,AssertSpecial]
Type     = AssertSpecial
Trigger1 = 1
Flag = TimerFreeze
Flag2 = Invisible
IgnoreHitPause = 1

[State 3301, 6]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 3302
Ctrl = 0

;===========================================================================
;-| 氣條2 - 蹴り穿つ死翔の槍 - 結束 |---------------------------------------
[Statedef 3302]
Type    = A
MoveType = I
Physics = A
SprPriority = 1
Ctrl = 0

[State 3302];アニメ確認
Type = ChangeAnim
Trigger1 = Anim != 41
Value = 41

[State 3302]
Type = PosAdd
Trigger1 = AnimElemTime(1) = 0
X = -BackEdgeBodyDist + 60
IgnoreHitPause=1

[State 3302]
Type = PosSet
Trigger1 = AnimElemTime(1) = 0
Y = -360

[State 3302]
Type = VelSet
Trigger1 = AnimElemTime(1) = 0
X = -0.5
Y = 8

[State 3302, Explod]
Type = Explod
Trigger1 = Var(59) > 0
Trigger1 = !NumExplod(3345)
Anim = 3345
ID = 3345
PosType = P1
Ownpal = 1

[State 3302]
Type = AngleDraw
Trigger1 = 1
Scale = 1,1
Value = 0

[State 3302]
Type = VarSet
Trigger1 = 1
var(50) = 0

[State 3302, 無敵]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;===============================================================================================
;-| 槍 - 召喚Helper |---------------------------------------------------------------------------
[StateDef 3310]
Type = A
MoveType = A
Physics  = N
Ctrl = 0
SprPriority = 1
Movehitpersist = Ishelper
Hitdefpersist = Ishelper

[State 3310]
Type = SelfState
Trigger1 = !Ishelper
Value = 0
Ignorehitpause = 1
PausemoveTime = 9999999
SupermoveTime = 9999999

[State 3310]
Type = ChangeAnim
Trigger1 = Anim != 3310
Value = 3310

[State 3310, PosSet]
Type = PosSet
Trigger1 = 1
X = -160*Facing
Y = -240
IgnoreHitPause = 1

[State 3310]
Type = Assertspecial
Trigger1 = Root,Var(40) > 2
Flag = UnGuardable
IgnoreHitPause = 1
Persistent = 1

[State 3310, 時間]
Type = VarAdd
Trigger1 = 1
fvar(39) = 1

[State 3310, ScreenBound]
Type = ScreenBound
Trigger1 = Ishelper
Value = 0

[State 3310, NoShadow]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 3310];SE
Type = PlaySnd
Trigger1 = GameTime%6 = 0
Value = 420,0

[State 3310]
Type = VarSet
Trigger1 = 1
fvar(3) = Random%3

[State 3310]
Type = VarSet
Trigger1 = 1
fvar(4) = Random%280

[State 3310]
Type = VarSet
Trigger1 = 1
fvar(5) = Random%30

[State 3310, Explod]
Type = Explod
Trigger1 = NumExplod(3340) < 15
Trigger1 = GameTime%12 = 0
Anim = 3340+Random%3
ID = 3340
PosType = P1
Pos = 20+(Fvar(4)),225+Fvar(5)
Scale = 0.5,0.5
Ownpal = 1
SupermoveTime = 99999
PausemoveTime = 99999
SprPriority = 10

[State 3310, Explod]
Type = Explod
Trigger1 = NumExplod(6009) < 15
Trigger1 = GameTime%12 = 0
Anim = 6009+Random%12
ID = 6009
PosType = P1
Pos = 20+(Fvar(4)),225+Fvar(5)
Scale = 1,1
Ownpal = 1
SupermoveTime = 99999
PausemoveTime = 99999
SprPriority = 11

[State 3310, AttackMulSet]
Type = AttackMulSet
Trigger1 = 1
Value = Root,Fvar(11)*Root,Fvar(8)

[State 3310, Projectile]               ;
Type = Projectile
Trigger1       = GameTime%5 = 0
ProjID         = 3310
ProjAnim       = 3330+Random%2
ProjHitAnim    = -1
ProjremAnim    = -1
ProjcancelAnim = -1
Projscale      = 0.5,0.5
ProjRemove     = 1
ProjRemoveTime = 60
ProjHits       = 3
ProjMissTime   = 6
ProjPriority   = 7
ProjSprPriority= 3
ProjStageBound = 120
ProjEdgeBound  = 120
ProjHeightBound =-600,120
OffSet         = 160-Random%210,-10+Random%20
Velocity       = 24, 28+(Random%60*0.1)
PosType       = P1
Attr          = A, HA
Damage        = (35+Random%11)*(IfElse(Enemy,Const(Data.Defence)>200,Enemy,Const(Data.Defence)/200,1)),4
Priority      = 7, Hit
AnimType      = Hard
HitFlag       = MAF
GuardFlag     = MA
GetPower      = 0,0
GivePower     = 0,0
PauseTime     = 0,0
Sparkno       = S6009+Random%12
Guard.SparkNo = S6021
SparkXY       = -20+Random%40,-10+Random%20
Hitsound      = S430,0
Guardsound    = S124,0
Ground.Type   = High
Ground.SlideTime = 25
Ground.HitTime   = 25
Ground.Velocity  = -1.7,0
Air.Velocity     = -1.7,-3
Fall = 0
Air.Fall = 1
Fall.RecoverTime = 30
Guard.HitTime = 21
Guard.SlideTime = 21
Guard.Velocity = -2
YAccel = .40

[State 3310, Projectile]               ;
Type = Projectile
Trigger1       = GameTime%15 = 0
ProjID         = 3310
ProjAnim       = 3330+Random%2
ProjHitAnim    = -1
ProjremAnim    = -1
ProjcancelAnim = -1
Projscale      = 0.5,0.5
ProjRemove     = 1
ProjRemoveTime = 60
ProjHits       = 3
ProjMissTime   = 6
ProjPriority   = 7
ProjSprPriority= 3
ProjStageBound = 120
ProjEdgeBound  = 120
ProjHeightBound =-600,120
OffSet         = -80,0
Velocity       = 24, 30
PosType       = P1
Attr          = A, HA
Damage        = (35+Random%11)*(IfElse(Enemy,Const(Data.Defence)>200,Enemy,Const(Data.Defence)/200,1)),1+10
Priority      = 7, Hit
AnimType      = Hard
HitFlag       = MAF
GuardFlag     = MA
GetPower      = 0,0
GivePower     = 0,0
PauseTime     = 0,0
Sparkno       = S6009+Random%12
Guard.SparkNo = S6021
SparkXY       = -Random%40,-74+Random%40
Hitsound      = S430,0
Guardsound    = S124,0
Ground.Type   = High
Ground.SlideTime = 25
Ground.HitTime   = 25
Ground.Velocity  = -1.7,0
Air.Velocity     = -1.7,-3
Fall = 0
Air.Fall = 1
Fall.RecoverTime = 30
Guard.HitTime = 21
Guard.SlideTime = 21
Guard.Velocity = -2
YAccel = .40

[State 3310, 消滅?]
Type = DestroySelf
Trigger1 = Var(40) <= 1
Trigger1 = Fvar(39) > 150
Trigger2 = Var(40) = 2
Trigger2 = Fvar(39) > 210
Trigger3 = Var(40) > 2
Trigger3 = Fvar(39) > 300
Ignorehitpause=1

[State 3310]
Type = ChangeState
Trigger1 = 1
Value = 5150
Ignorehitpause = 1

;===========================================================================
;-| 氣條 - ゲイ - ボルク |--------------------------------------------------
[Statedef 3400]
Type    = S
MoveType= A
Physics = S
Juggle  = 1
PowerAdd= 0
Ctrl = 0

[State 3400];動作確認
Type = ChangeAnim
Trigger1 = Anim != 3400
Value = 3400

[State 3400]
Type = Turn
Trigger1 = Time = 0
Trigger1 = FVar(4) < 0
Trigger1 = EnemyNear,Facing = Facing
Ignorehitpause = 1

[State 3400, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 2
IgnoreHitPause =  1

[State 3400 ,PowerAdd]
Type = PowerAdd
TriggerAll = !Ishelper
Trigger1 = AnimElemTime(1) = 0
Trigger1 = Var(50) = 0
Value = -1000

[State 3400, 變量]
Type = VarAdd
TriggerAll = !Ishelper
Trigger1 = AnimElemTime(1) = 0
Trigger1 = Var(50) = 0
var(52) = -1000
IgnoreHitPause = 0

;--------------------速度
[State 3400, 0]
Type = VelMul
Trigger1 = AnimElemTime(1) = 0
x = 0.2

[State 3400, 1]
Type = VelSet
Trigger1 = AnimElemTime(1) = 0
y = 0

[State 3400, 2]
Type = VelAdd
Trigger1 = AnimElemTime(5) = 0
x = 18

[State 3400, 3]
Type = VelMul
Trigger1 = AnimelemTime(4) > 0
Trigger1 = Vel x != [-0.5,0.5]
x = 0.9

[State 3400, 0]
Type = PlaySnd
Trigger1 = AnimElemTime(6) = 0
Value = 8000,5
Freqmul = 0.8

[State 3400]
Type = Explod
Trigger1 = AnimelemTime(6) = 0
Anim = 3415
ID = 3415
Pos = 0,0
Scale = 0.5,0.5
PosType = P1
OwnPal = 1
BindTime = -1
SprPriority = 3
IgnoreHitPause = 1
Persistent = 0

[State 3400]
Type = Explod
Trigger1 = AnimelemTime(6) = 0
Anim = 3416
ID = 3416 
Pos = 0,0
Scale = 0.5,0.5
PosType = P1
OwnPal = 1
BindTime = -1
SprPriority = 3
IgnoreHitPause = 1
Persistent = 0

[State 3310, Projectile]               ;
Type = Projectile
Trigger1 = AnimelemTime(8) = 0 || AnimelemTime(10) = 0 || AnimelemTime(12) = 0
ProjID         = 3400
ProjAnim       = 3405
ProjHitAnim    = -1
ProjremAnim    = -1
ProjcancelAnim = -1
Projscale      = 0.5,0.5
ProjRemove     = 1
ProjRemoveTime = 2
ProjHits       = 3
ProjMissTime   = 6
ProjPriority   = 9999
ProjSprPriority= 3
ProjStageBound = 120
ProjEdgeBound  = 120
ProjHeightBound =-600,120
OffSet         = 0,0
Velocity       = 0,0
PosType       = P1
Attr          = A, HA
Damage        = (50*FVar(11))*(IfElse(Enemy,Const(Data.Defence)>200,Enemy,Const(Data.Defence)/200,1)),15*FVar(11)
Priority      = 9999, Hit
AnimType      = Hard
HitFlag       = MAF
GuardFlag     = N
GetPower      = 0,0
GivePower     = 0,0
PauseTime     = 0,0
Sparkno       = -1
Guard.SparkNo = -1
SparkXY       = -20+Random%40,-10+Random%20
Hitsound      = -1
Guardsound    = -1
Ground.Type   = High
Ground.SlideTime = 25
Ground.HitTime   = 25
Ground.Velocity  = -1.7,0
Air.Velocity     = -1.7,-3
Fall = 0
Air.Fall = 1
Fall.RecoverTime = 30
Guard.HitTime = 21
Guard.SlideTime = 21
Guard.Velocity = -2
YAccel = .40
Kill = 0
P2StateNo     = 3410

[State 3310, Projectile]               ;
Type = Projectile
Trigger1 = AnimelemTime(7) = 0 || AnimelemTime(9) = 0 || AnimelemTime(11) = 0
ProjID         = 3400
ProjAnim       = 3405+(Var(40)>2)
ProjHitAnim    = -1
ProjremAnim    = -1
ProjcancelAnim = -1
Projscale      = 0.5,0.5
ProjRemove     = 1
ProjRemoveTime = 2
ProjHits       = 3
ProjMissTime   = 6
ProjPriority   = 9999
ProjSprPriority= 3
ProjStageBound = 120
ProjEdgeBound  = 120
ProjHeightBound =-600,120
OffSet         = 0,0
Velocity       = 0,0
PosType       = P1
Attr          = A, HT
Damage        = (50*FVar(11))*(IfElse(Enemy,Const(Data.Defence)>200,Enemy,Const(Data.Defence)/200,1)),15*FVar(11)
Priority      = 9999, Hit
AnimType      = Hard
HitFlag       = MAF
GuardFlag     = N
GetPower      = 0,0
GivePower     = 0,0
PauseTime     = 0,0
Sparkno       = -1
Guard.SparkNo = -1
SparkXY       = -20+Random%40,-10+Random%20
Hitsound      = -1
Guardsound    = -1
Ground.Type   = High
Ground.SlideTime = 25
Ground.HitTime   = 25
Ground.Velocity  = -1.7,0
Air.Velocity     = -1.7,-3
Fall = 0
Air.Fall = 1
Fall.RecoverTime = 30
Guard.HitTime = 21
Guard.SlideTime = 21
Guard.Velocity = -2
YAccel = .40
Kill = 0
P2StateNo     = 3410

[State 3400, ChangeState]
Type = TargetState
Trigger1 = NumTarget
Trigger1 = Target,StateNo != [5100,5999]
Trigger1 = AnimelemTime(6) = 0
Trigger1 = Var(40) > 2
Value = 3410

[State 3400, ChangeState]
Type = ChangeState
Trigger1 = EnemyNear,Stateno = 3410
Trigger1 = EnemyNear,MoveType = H
Trigger2 = NumTarget
Trigger2 = (Target,Stateno = 3410) && (Target,MoveType = H)
Value = 3401

[State 3400, Width]
Type = Width
Trigger1 = AnimelemTime(5) < 0
Edge = 50,20

[State 3400, Explod]
Type = Explod
Trigger1 = Var(59) > 0
Trigger1 = !NumExplod(3419)
Anim = 3419
ID = 3419
PosType = P1
Ownpal = 1

[State 3400, 6]                                ;f 1100
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 105
Ctrl = 0

;===========================================================================
;-| 氣條 - ゲイ - ボルク - 攻擊 |-------------------------------------------
[Statedef 3401]
Type    = S
MoveType= A
Physics = S
Juggle  = 1
PowerAdd= 0
SprPriority = 73
Ctrl = 0

[State 3401];動作確認
Type = ChangeAnim
Trigger1 = Anim != 3401
Value = 3401

[State 3401, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 2
IgnoreHitPause =  1

[State 3401]
Type = AngleDraw
Trigger1 = 1
Scale = 1.1,1.1
Value = 0

[State 3401]
Type = VelSet
Trigger1 = AnimElemTime(1) = 0
X = 0
Y = 0
IgnoreHitPause=1

[State 3401]
Type = PosAdd
Trigger1 = AnimElemTime(1) = 0
X = -BackEdgeBodyDist + 60
IgnoreHitPause=1

[State 3401, 0]
Type = PlaySnd
Trigger1 = AnimElemTime(1) = 0
Value = 370,0
Freqmul = 1.1

[State 3401, 0]
Type = PlaySnd
Trigger1 = AnimElemTime(3) = 0
Value = 420,2

[State 3401, 0]
Type = PlaySnd
Trigger1 = AnimElemTime(4) = 0
Value = 8000,23

[State 3401, Explod]
Type = Explod
Trigger1 = AnimElemTime(3) = 0
Anim = 6000
ID = 6000
PosType = P2
Pos = 0,-70
Facing = 1
Scale = 1,1
BindTime = 1
Ownpal = 1
SprPriority = 99
Trans = AddAlpha
Alpha = 0,0

[State 3401, Explod]
Type = Explod
Trigger1 = AnimElemTime(2) = 0
Anim = 18007
ID = 18007
PosType = Back
Pos = 0,0 
Facing = 1
Scale = 20,20
BindTime = -1
Ownpal = 1
SprPriority = 50

[State 3401, Explod]
Type = Explod
Trigger1 = AnimElemTime(6) = 0
Anim = 18009
ID = 18009
PosType = Back
Pos = 0,0 
Facing = 1
Scale = 20,20
BindTime = -1
Ownpal = 1
SprPriority = 101

[State 3401]
Type = Explod
Trigger1 = AnimelemTime(1) = 0
Anim = 16200
ID = 16200
Pos = 0,0
PosType = Back
Scale = 0.422,0.57
Ownpal = 1
BindTime = -1
SprPriority = 100

[State 3401, TargetBind]
Type = TargetBind
Trigger1 = (NumTarget) && (Target,MoveType = H)
Trigger1 = (AnimElemTime(4) < 0)
Pos = 104, -88

[State 3401]
Type = Explod
Trigger1 = AnimelemTime(4) = 0
Anim = 7100
ID = 7100   
Pos = 110,-158
Scale = 3,3
PosType = P1
OwnPal = 1
BindTime = -1
SprPriority = 210
IgnoreHitPause = 1
Persistent = 0
Trans = AddAlpha
Alpha = 0,0

[State 3401]
Type = Envshake
Trigger1 = (AnimelemTime(4) = 0)
Time  = 10
Ampl  = 10
Freq  = 75
Phase = 20

[State 3401,Trans]
Type                       = Trans
Trigger1                   = 1
Trans                      = AddAlpha
Alpha                      = 0, 0
Persistent                 = 1
IgnoreHitPause             = 1

[State 3401]
Type = TargetFacing
Trigger1 = NumTarget
Trigger1 = AnimElemTime(3) = 0
Value = -1

[State 3401, ChangeState]
Type = TargetState
Trigger1 = NumTarget
Trigger1 = AnimelemTime(3) = 0
Value = 3411

[State 3401, ChangeState]
Type = TargetState
Trigger1 = NumTarget
Trigger1 = AnimelemTime(4) = 0
Value = 3412+(Var(40)>3)

[State 3401]
Type = TargetLifeAdd
Trigger1 = NumTarget
Trigger1 = AnimelemTime(4) = 1
Value = -(IfElse(Enemy,LifeMax>1000,Enemy,LifeMax*0.200,200))*Fvar(11)
Absolute = 1
Persistent = 0

[State 3401, SuperPause]
Type = SuperPause
Trigger1 = AnimelemTime(4) = 1
Time = 2
MoveTime = 0
Anim = -1
Sound = -1
Persistent = 0

[State 3401, NP];
Type = VarAdd
Trigger1 = AnimelemTime(4) = 1
FV = 2
Value = (250*Fvar(11))*FVar(3)
IgnoreHitPause = 1
Persistent = 0

[State 3401, Projectile]
Type = Projectile
Trigger1 = AnimelemTime(4) = 1
ProjID         = 3400
ProjAnim       = 3407
ProjHitAnim    = -1
ProjremAnim    = -1
ProjcancelAnim = -1
Projscale      = 0.5,0.5
ProjRemove     = 1
ProjRemoveTime = 30
ProjHits       = 3
ProjMissTime   = 10
ProjPriority   = 9999
ProjSprPriority= 3
ProjStageBound = 120
ProjEdgeBound  = 120
ProjHeightBound =-600,120
OffSet         = 0,0
Velocity       = 0,0
PosType       = P1
Attr          = A, HA
Damage        = ((100+Random%100)*FVar(11))*(IfElse(Enemy,Const(Data.Defence)>100,Enemy,Const(Data.Defence)/100,1)),15*FVar(11)
Priority      = 9999, Hit
AnimType      = Hard
HitFlag       = MAF
GuardFlag     = N
GetPower      = 0,0
GivePower     = 0,0
PauseTime     = 0,0
Sparkno       = -1
Guard.SparkNo = -1
SparkXY       = -20+Random%40,-10+Random%20
Hitsound      = -1
Guardsound    = -1
Ground.Type   = High
Ground.SlideTime = 25
Ground.HitTime   = 25
Ground.Velocity  = -1.7,0
Air.Velocity     = -1.7,-3
Fall = 0
Air.Fall = 1
Fall.RecoverTime = 30
Guard.HitTime = 21
Guard.SlideTime = 21
Guard.Velocity = -2
YAccel = .40
Kill = 0

[State 3401,AssertSpecial]
Type                       = AssertSpecial
Trigger1                   = 1
Flag = TimerFreeze
Flag2 = NoShadow
Flag3 = NoKOSlow
IgnoreHitPause = 1

[State 3401, 6]                                ;f 1100
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 3402
Ctrl = 0

;===========================================================================
;-| 氣條 - ゲイ - ボルク - 結束 |-------------------------------------------
[Statedef 3402]
Type    = S
MoveType= A
Physics = S
Juggle  = 1
PowerAdd= 0
SprPriority = 1
Ctrl = 0

[State 3402];動作確認
Type = ChangeAnim
Trigger1 = Anim != 3402
Value = 3402

[State 3402, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 2
IgnoreHitPause =  1

[State 3402, 5]
Type = PlaySnd
Trigger1 = AnimElemTime(4) = 0
Value = 320, 0
Freqmul = 1.2

[State 3402]
Type = AngleDraw
Trigger1 = 1
Scale = 1,1
Value = 0

[State 3402, 6]                                ;f 1100
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;===============================================================================================
;-| 敵人狀態 - 初期捕捉 |-----------------------------------------------------------------------
[Statedef 3410]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0
SprPriority = 1

[State 3410, 1]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 4020

[State 3410, 根性値解消]
Type = DefenceMulSet
Trigger1 = 1
Value = 1
IgnoreHitPause = 1

[State 3410];無敵の状態を作る
Type = NotHitBy 
Trigger1 = 1
Value = SCA
Time = 2

[State 3410, 太久時回歸]
Type = SelfState
Trigger1 = (Time > 120)
Value = 5050
Ctrl = 0

;===============================================================================================
;-| 敵人狀態 - 敵人出現並且放大 |---------------------------------------------------------------
[Statedef 3411]
Type    = A
MoveType= H
Physics = N
SprPriority = 74

[State 3411, 1]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 3411

[State 3411]
Type = AngleDraw
Trigger1 = 1
Scale = 1.1,1.1
Value = 315

[State 3411]
Type = VelSet
Trigger1 = 1
X = 0
Y = 0

[State 3411,Trans]
Type                       = Trans
Trigger1                   = 1
Trans                      = AddAlpha
Alpha                      = 0, 0
Persistent                 = 1
IgnoreHitPause             = 1

[State 3411, 根性値解消]
Type = DefenceMulSet
Trigger1 = 1
Value = 1
IgnoreHitPause = 1

[State 3411];無敵の状態を作る
Type = NotHitBy 
Trigger1 = 1
Value = SCA
Time = 2

[State 3411, 太久時回歸]
Type = SelfState
Trigger1 = (Time > 120)
Value = 5050
Ctrl = 0

;===============================================================================================
;-| 敵人狀態 - 敵人狀態旋轉 |-------------------------------------------------------------------
[Statedef 3412]
Type    = A
MoveType= H
Physics = N
Sprpriority = 74

[State 3412, 1]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 3412
Ignorehitpause = 1

[State 3412, 根性値解消]
Type = DefenceMulSet
Trigger1 = 1
Value = 1
IgnoreHitPause = 1

[State 3412, PlayerPush]
Type = PlayerPush
Trigger1 = 1
Value = 1     ;    碰撞  =1   ,无碰撞 = 0

[State 3412];
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 1
Ignorehitpause = 1

[State 3412]
Type = PosAdd
Trigger1 = Time = 0
Y = -50

[State 3412,Trans]
Type                       = Trans
Trigger1                   = 1
Trans                      = AddAlpha
Alpha                      = 0, 0
Persistent                 = 1
IgnoreHitPause             = 1

[State 3412]
Type = LifeSet
TriggerAll = Name != "Scathacha"
Trigger1 = Time = 0
Trigger1 = LifeMax*0.25 >= Life
Trigger2 = LifeMax*0.01 >= Life
Value = 0
Ignorehitpause = 1

[State 3412, AngleDraw]
Type = AngleDraw
Trigger1 =  Time > 2
Value = 15 * Time   - 60
Scale = 1.1,1.1

[State 3412]
Type = VelSet
Trigger1 = Time = 0
X = -1.5
Y = -2.75
Ignorehitpause = 1

[State 3412, 1] ;          重力
Type = VelAdd
Trigger1 = Time > 13
Y = 0.25
Ignorehitpause = 1

[State 3412, 1]
Type = ChangeState
Trigger1 = Time > 35
Value = 3414
Ignorehitpause=1

;===============================================================================================
;-| 敵人狀態 - 敵人狀態旋轉 |-------------------------------------------------------------------
[Statedef 3413]
Type    = A
MoveType= H
Physics = N
Sprpriority = 74

[State 3413, 1]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 3413
Ignorehitpause = 1

[State 3413, 根性値解消]
Type = DefenceMulSet
Trigger1 = 1
Value = 1
IgnoreHitPause = 1

[State 3413, PlayerPush]
Type = PlayerPush
Trigger1 = 1
Value = 1     ;    碰撞  =1   ,无碰撞 = 0

[State 3413];
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 1
Ignorehitpause = 1

[State 3413]
Type = PosAdd
Trigger1 = Time = 0
Y = -50

[State 3413,Trans]
Type                       = Trans
Trigger1                   = 1
Trans                      = AddAlpha
Alpha                      = 0, 0
Persistent                 = 1
IgnoreHitPause             = 1

[State 3413]
Type = LifeSet
Trigger1 = Name != "Scathacha"
Value = 0
Ignorehitpause = 1

[State 3413, AngleDraw]
Type = AngleDraw
Trigger1 =  Time > 2
Value = 15 * Time   - 60
Scale = 1.1,1.1

[State 3413]
Type = VelSet
Trigger1 = Time = 0
X = -1.5
Y = -2.75
Ignorehitpause = 1

[State 3413, 1] ;          重力
Type = VelAdd
Trigger1 = Time > 13
Y = 0.25
Ignorehitpause = 1

[State 3413, 1]
Type = ChangeState
Trigger1 = Time > 35
Value = 3414
Ignorehitpause=1

;===============================================================================================
;-| 敵人狀態 - 敵人狀態旋轉 |-------------------------------------------------------------------
[Statedef 3414]
Type    = A
MoveType= H
Physics = N
Sprpriority = 1

[State 3414, 1]
Type = ChangeAnim2
Trigger1 = Anim != 3414
Value = 3414
Ignorehitpause = 1

[State 3414, PlayerPush]
Type = PlayerPush
Trigger1 = 1
Value = 1     ;    碰撞  =1   ,无碰撞 = 0

[State 3414, 根性値解消]
Type = DefenceMulSet
Trigger1 = 1
Value = 1
IgnoreHitPause = 1

[State 3414];
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 1
Ignorehitpause = 1

[State 3414, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 30 * Time   - 60
Scale = 1,1

[State 3414]
Type = VelAdd
Trigger1 = Time = 0
X = -1.5
Y = 4
Ignorehitpause = 1

[State 3414, 1] ;          重力
Type = VelAdd
Trigger1 = 1
Y = 0.5
Ignorehitpause = 1

[State 3414, 3]
Type = SelfState
Trigger1 = (Vel Y > 0) && (Pos Y >= 0)
Value = 5100
;Ignorehitpause = 1

[State 3414, 1]            ;防止卡住
Type = SelfState
Trigger1 = Time > 180
Value = 5210
Ignorehitpause=1

;===========================================================================
;-| 站立 - 大迴旋 |---------------------------------------------------------
[Statedef 3500]
Type    = S
MoveType= A
Physics = S
Juggle  = 1
PowerAdd= 0
Ctrl = 0

[State 3500];動作確認
Type = ChangeAnim
Trigger1 = Anim != 3500
Value = 3500

[State 3500]
Type = Turn
Trigger1 = Time = 0
Trigger1 = FVar(4) < 0
Trigger1 = EnemyNear,Facing = Facing
Ignorehitpause = 1

[State 3500, NotHitBy]
Type = NotHitBy
TriggerAll = (!IsHelper)
Trigger1 = 1
Value = SCA
Time = 2
IgnoreHitPause =  1

[State 3100]                             ;----闪光
Type = Explod
Trigger1 = AnimElemTime(1) = 0
Trigger1 = Var(50) = 0
Anim = 13170
ID = 13170
PosType = P1
Pos = 5,-65
Scale = 0.5,0.5
SprPriority = 5
SuperMoveTime = 9999
PauseMoveTime = 9999
BindTime = -1
OwnPal = 1
IgnoreHitPause = 1
Persistent = 0

[State 3500, Explod]
Type = Explod
Trigger1 = AnimElemTime(1) = 0
Trigger1 = Var(50) = 0
Anim = 18004                      ;change
ID = 18004                        ;change
PosType = Back
Pos = 0,0 
Facing = 1
Scale = 20,20
BindTime = -1
Ownpal = 1
SprPriority = -9999

[State 3500, SuperPause]
Type = SuperPause
Trigger1 = AnimelemTime(1) = 0
Time = 1
MoveTime = 0
Anim = -1
Sound = S8000, 30    ;闪耀
Persistent = 0

[State 3500 ,PowerAdd]
Type = PowerAdd
TriggerAll = !Ishelper
Trigger1 = AnimElemTime(1) = 0
Trigger1 = Var(50) = 0
Value = -1000

[State 3500, 變量]
Type = VarAdd
TriggerAll = !Ishelper
Trigger1 = AnimElemTime(1) = 0
Trigger1 = Var(50) = 0
var(52) = -1000
IgnoreHitPause = 0

[State 3500]
Type = VarSet
Trigger1 = AnimElemTime(1) = 0
var(50) = 3500

[State 3500]
Type = VarSet
Trigger1 = AnimElemTime(8) >= 0
var(50) = 0

;--------------------速度
[State 3500, 0]
Type = VelMul
Trigger1 = AnimElemTime(1) = 0
x = 0.2

[State 3500, 1]
Type = VelSet
Trigger1 = AnimElemTime(1) = 0
y = 0

[State 3500, 2]
Type = VelAdd
Trigger1 = AnimElemTime(5) = 0
x = 22

[State 3500, 2]
Type = VelAdd
Trigger1 = AnimElemTime(5) >= 0
x = 0.1

[State 3500, 3]
Type = VelMul
Trigger1 = AnimElemTime(4) > 0
Trigger1 = Vel x != [-0.5,0.5]
x = 0.9

[State 3500];攻?????
Type = Helper
Trigger1 = NumHelper(3510) = 0
Trigger1 = (AnimElemTime(6) >= 0 && AnimElemTime(8) < 0)
HelperType = Player
Name = "guruguru"
PosType = P1
Pos = 50,-95
OwnPal = 1
PausemoveTime = 1
SupermoveTime = 1
Stateno = 3510
ID = 3510
IgnoreHitPause = 1

[State 3500];Helper占有對策
Type = Projectile
Trigger1 = NumHelper(3510) = 0
Trigger1 = (AnimElemTime(7) >= 0 && AnimElemTime(8) < 0)
Trigger1 = GameTime%6 = 0
Attr = A, HA
ProjAnim = 3221
ProjHitAnim = 3515
ProjID = 3515
Projpriority = 7
ProjSprpriority = 2
Projedgebound = 220
ProjRemoveTime = 30
ProjHits = 9999
ProjMissTime = 8
PosType = P1
OffSet = 30,0
Velocity = 16,0
VelMul = 0.9,0
Damage = (35+Random%16)*IfElse(Enemy,Const(Data.Defence)>100,Enemy,Const(Data.Defence)/100,1)*Fvar(11),50*Fvar(11)
GetPower = 0,0
GivePower = 0,0
AnimType = Hard
GuardFlag = N
PauseTime = 0,0
Sparkno = -1
Guard.Sparkno = -1
Sparkxy = 0,-50
HitSound = -1
GuardSound = -1
Ground.Type = High
Ground.SlideTime = 17
Ground.HitTime = 17
Ground.Velocity = -11.7,-9.5
Air.Velocity = -11.7,-9.5
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Ownpal = 1

;[State 3500]                    ;-------ADD EFFECT
;Type = Explod
;Trigger1 = AnimElemTime(6) = 0
;Anim = 3511
;ID = 3511
;Pos = 50,-95
;Scale = 0.5,0.5
;PosType = P1
;OwnPal = 1
;BindTime = -1
;SprPriority = 5;2
;IgnoreHitPause = 1
;Persistent = 0

[State 3500]                    ;-------ADD EFFECT
Type = Explod
Trigger1 = (AnimElemTime(6) >= 0 && AnimElemTime(8) < 0)
Trigger1 = Gametime % 8 = 0
Anim = 3512
ID = 3512
Pos = 50,-95
Scale = 2,2
PosType = P1
OwnPal = 1
BindTime = -1
SprPriority = -5
IgnoreHitPause = 1
;Persistent = 0

[State 3500]
Type = Explod
Trigger1 = AnimElemTime(5) = 0
Anim = 6110
ID = 6110   
Pos = -30,5
Scale = 1,0.5
PosType = P1
OwnPal = 1
BindTime = 1
SprPriority = 4
IgnoreHitPause = 1
Persistent = 0

[State 3500]
Type = Explod
Trigger1 = (AnimElemTime(6) >= 0 && AnimElemTime(8) < 0)
Trigger1 = GameTime%10 = 0
Anim = 6110
ID = 6110   
Pos = 10,5
Scale = 1,0.5
PosType = P1
OwnPal = 1
BindTime = 1
SprPriority = 3
IgnoreHitPause = 1
Persistent = 0

[State 3500]
Type = Explod
Trigger1 = (AnimElemTime(6) >= 0 && AnimElemTime(8) < 0)
Trigger1 = GameTime%10 = 0
Anim = 6110
ID = 6110   
Pos = 110,5
Scale = 1,0.5
PosType = P1
OwnPal = 1
Facing = -1
BindTime = 1
SprPriority = 3
IgnoreHitPause = 1
Persistent = 0

[State 3500, Width]
Type = Width
Trigger1 = AnimElemTime(5) < 0
Edge = 50,20

[State 3500, PlaySnd1];                 ?流
Type = PlaySnd
Trigger1 = AnimElemTime(6) = 0
Value = 1300, 2

[State 3500, 5];voice
Type = PlaySnd
Trigger1 = Random < 600
Trigger1 = AnimElemTime(7) = 0
Value = S10200,30
Voulme = 440
Channel = 9
LowPriority = 1

[State 3500, PlaySnd2];                wind
Type = PlaySnd
Trigger1 = AnimElemTime(7) = 0 || AnimElemTime(7) = 10 || AnimElemTime(7) = 20
Trigger2 = AnimElemTime(7) = 30 || AnimElemTime(7) = 40 || AnimElemTime(7) = 50
Trigger3 = AnimElemTime(7) = 60 || AnimElemTime(7) = 70
Value = 1300, 1
Channel = 4

[State 3500, PlaySnd2];                wind
Type = PlaySnd
Trigger1 = AnimElemTime(7) = 10
Trigger2 = AnimElemTime(7) = 35
Value = 1250, 2
Channel = 3

[State 3500, 6]                                ;f 1100
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 3501
Ctrl = 0

;===========================================================================
;-| 站立 - 大迴旋2 |--------------------------------------------------------
[Statedef 3501]
Type    = S
MoveType= A
Physics = S
Juggle  = 1
PowerAdd= 0
Ctrl = 0

[State 3501];動作確認
Type = ChangeAnim
Trigger1 = Anim != 3501
Value = 3501

[State 3501]
Type = Turn
Trigger1 = Time = 0
Trigger1 = FVar(4) < 0
Trigger1 = EnemyNear,Facing = Facing
Ignorehitpause = 1

[State 3501, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 2
IgnoreHitPause =  1

[State 3501]
Type = Projectile
Trigger1 = AnimElemTime(2) = 0 
Attr = A, SA
ProjAnim = 3515
ProjHitAnim = 3515
ProjID = 3515
Projpriority = 7
ProjSprpriority = 2
Projedgebound = 220
ProjRemoveTime = 30
ProjHits = 9999
ProjMissTime = 8
PosType = P1
OffSet = 30,0
Velocity = 16,0
VelMul = 0.9,0
Damage = (70+Random%16)*IfElse(Enemy,Const(Data.Defence)>100,Enemy,Const(Data.Defence)/100,1)*Fvar(11),50*Fvar(11)
GetPower = 0,0
GivePower = 0,0
AnimType = Hard
GuardFlag = N
PauseTime = 0,0
Sparkno = S6000
Guard.Sparkno = -1
Sparkxy = 0,-50
HitSound = S420,2
GuardSound = -1
Ground.Type = High
Ground.SlideTime = 17
Ground.HitTime = 17
Ground.Velocity = -11.7,-9.5
Air.Velocity = -11.7,-9.5
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Ownpal = 1

;--------------------速度

[State 3501, 2]
Type = VelAdd
Trigger1 = AnimElemTime(1) = 0
x = 12

[State 3501, 3]
Type = VelMul
Trigger1 = AnimElemTime(2) > 0
Trigger1 = Vel x != [-0.5,0.5]
x = 0.9

[State 3501, Width]
Type = Width
Trigger1 = AnimElemTime(5) < 0
Edge = 50,20

[State 3501, PlaySnd2];                wind
Type = PlaySnd
Trigger1 = AnimElemTime(1) = 0
Value = 500, 4

[State 3501, Explod]
Type = Explod
Trigger1 = Var(59) > 0
Trigger1 = !NumExplod(3519)
Anim = 3519
ID = 3519
PosType = P1
Ownpal = 1

[State 3501, 6]                                ;f 1100
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;===========================================================================
;-| 大迴旋 - Helper |-------------------------------------------------------
[Statedef 3510]
Type = A
MoveType = A
Physics  = N
Ctrl = 0
SprPriority = 3
Movehitpersist = Ishelper
Hitdefpersist = Ishelper

[State 3510,SelfState]
Type = SelfState
Trigger1 = !IsHelper
Value = 4815
IgnoreHitPause = 1

[State 3510, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 3510
Value = 3510

[State 3510, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow
Flag2 = NoAutoTurn
;Flag3 = invisible     ; --------add  effect
IgnoreHitPause = 1



[State 3510, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
IgnoreHitPause = 1

[State 3510, Turn]
Type = Turn
Trigger1 =  Facing != Root,Facing
IgnoreHitPause = 1

[State 3510, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 3510, 時間]
Type = VarAdd
Trigger1 = 1
fvar(39) = 1

[State 3510, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 24*Fvar(39)

[State 3510, ScreenBound]
Type = ScreenBound
Trigger1 = Ishelper
Value = 0

[State 3510, PosSet]
Type = PosSet
Trigger1 = 1
X = Root,Pos X + 50*Root,Facing
Y = Root,Pos Y - 95
IgnoreHitPause = 1

[State 3110]
Type = VarSet
TriggerAll = Enemy(0),Alive
Trigger1 = Enemy(0),MoveType != H
fvar(8) = 1000

[State 3110]
Type = VarSet
TriggerAll = !Enemy(0),Alive
Trigger1 = Enemy(1),MoveType != H
fvar(8) = 1000

[State 3110]
Type = VarAdd
TriggerAll = Enemy(0),Alive
Trigger1 = Enemy(0),MoveType = H
Trigger1 = fvar(8) >= 75
fvar(8) = -25

[State 3110]
Type = VarAdd
TriggerAll = !Enemy(0),Alive
TriggerAll = Enemy(0),TeamMode = Simul
Trigger1 = Enemy(1),MoveType = H
Trigger1 = fvar(8) >= 75
fvar(8) = -25

[State 3110, 補正]
Type = VarSet
Trigger1 = 1
fvar(9) = fvar(8) / 1000
IgnoreHitPause = 1

[State 3510]
Type = VarSet
Trigger1 = (MoveContact)
Trigger1 = fvar(1) = 0
Trigger2 = fvar(1) < 0
fvar(1) = 6

[State 3510]
Type = VarAdd
Trigger1 = fvar(1) > 0
fvar(1) = -1

[State 3510]
Type = VarSet
Trigger1 = 1
fvar(3) = Random

[State 3510, Hitdef]
Type = HitDef
Trigger1 = (IsHelper) && (RoundState = 2)
Trigger1 = (fvar(1)=0) && (fvar(3)<500)
Attr						= A,HA
Hitflag						= MAF
GuardFlag					= N
AnimType					= Medium
Damage						= (((65+Random%16)*Fvar(9))*Root,Fvar(11)),10*(Root,FVar(11))
PauseTime					= 0,0
Guard.PauseTime 			= 0,0
SparkNo						= S6009+(Random%4)	
Guard.SparkNo				= S6022
SparkXY						= -20+(Random%15),-40+(Random%60)
HitSound					= S420,0
GuardSound					= S124,1
Ground.Type					= Low
Air.Type					= Low
Ground.SlideTime			= 20
Ground.HitTime				= 20
Guard.SlideTime				= 21
Guard.HitTime				= 27
Air.HitTime					= 45
Guard.CtrlTime				= 27
AirGuard.CtrlTime			= 18
YAccel						= 0.4
Ground.Velocity				= -1
Guard.Velocity				= -4
Air.Velocity				= -1,-1.25
AirGuard.Velocity			= -3,-2
Ground.CornerPush.VelOff	= 0
Guard.CornerPush.VelOff		= 0
Fall						= 0
Fall.Recover				= 1
Fall.RecoverTime			= 60
Air.Fall					= 1
ID							= 3510
Guard.Kill					= 0
GetPower					= 0,0
GivePower					= 0,0

[State 3510, Hitdef]
Type = HitDef
Trigger1 = (IsHelper) && (RoundState = 2)
Trigger1 = (fvar(1)=0) && (fvar(3)>=500)
Attr						= A,HT
Hitflag						= MAF
GuardFlag					= N
AnimType					= Medium
Damage						= (((65+Random%16)*Fvar(9))*Root,Fvar(11)),10*(Root,FVar(11))
PauseTime					= 0,0
Guard.PauseTime 			= 0,0
SparkNo						= S6009+(Random%4)	
Guard.SparkNo				= S6022
SparkXY						= -20+(Random%15),-40+(Random%60)
HitSound					= S420,0
GuardSound					= S124,1
Ground.Type					= Low
Air.Type					= Low
Ground.SlideTime			= 20
Ground.HitTime				= 20
Guard.SlideTime				= 21
Guard.HitTime				= 27
Air.HitTime					= 45
Guard.CtrlTime				= 27
AirGuard.CtrlTime			= 18
YAccel						= 0.4
Ground.Velocity				= -0.2
Guard.Velocity				= -4
Air.Velocity				= -0.2,-1.25
AirGuard.Velocity			= -3,-2
Ground.CornerPush.VelOff	= 0
Guard.CornerPush.VelOff		= 0
Fall						= 0
Fall.Recover				= 1
Fall.RecoverTime			= 60
Air.Fall					= 1
ID							= 3510
Guard.Kill					= 0
GetPower					= 0,0
GivePower					= 0,0

[State 3510, ParentVarAdd]
Type = ParentVarAdd
Trigger1 = Root,Fvar(3) > 0
Trigger1 = MoveHit = 1
FV = 2
Value = ((72*Fvar(9))*Root,Fvar(10))*Root,FVar(3)
IgnoreHitPause = 0

[State 3510, 消滅?]
Type = DestroySelf
Trigger1 = Root,Var(50) != 3500
Ignorehitpause=1

[State 3510]
Type = ChangeState
Trigger1 = 1
Value = 5150
Ignorehitpause = 1

;===========================================================================
;-| 寶具 - ゲイ - ボルク - オルタナティブ - 開始 |--------------------------
[Statedef 4000]
Type    = S
MoveType = I
Physics = N
SprPriority = 1
Ctrl = 0
VelSet = 0,0

[State 4000];アニメ確認
Type = ChangeAnim
Trigger1 = Anim != 4000
Value = 4000

[State 3150]
Type = AngleDraw
Trigger1 = 1
Scale = 1,1
Value = 0

[State 4000]
Type = VelSet
Trigger1 = AnimElemTime(1) = 0
Trigger1 = BackEdgeBodyDist > 50
X = -2.5

[State 4000]
Type = VelSet
Trigger1 = AnimElemTime(2) >= 0
Trigger1 = AnimElemTime(3) < 0
X = -(1+(BackEdgeBodyDist*0.2+(Time*0.0008)))

[State 4000]
Type = VelSet
Trigger1 = AnimElemTime(3) >= 0
Trigger1 = Vel X > -12
X = -12

[State 4000]
Type = ScreenBound
Trigger1 = 1
Value = 0
MoveCamera = 0,0

[State 4000,StopSnd]
Type                       = StopSnd
Trigger1                   = AnimElemTime(1) = 0
Channel = -1
Persistent                 = 1
IgnoreHitPause             = 1

[State 4000]
Type = PlaySnd
Trigger1 = AnimElemTime(1) = 0
Value = S8000, 31
Channel = 0

[State 4000, Explod]
Type = Explod
Trigger1 = AnimElemTime(1) = 0
Anim = 18001
ID = 18001
PosType = Back
Pos = 0,0 
Facing = 1
Scale = 20,20
BindTime = -1
Ownpal = 1
SprPriority = 99

[State 4000, 狀態記憶]
Type = VarSet
Trigger1 = 1
var(50) = 4001

[State 4000, 變量重置]
Type = VarSet
Trigger1 = 1
var(1) = 0
IgnoreHitPause = 1

[State 4000, 無敵]
Type = NotHitBy
Trigger1 = 1
Value = SCA

[State 4000]
Type = TargetState
TriggerAll = NumTarget
Trigger1 = AnimElemTime(1) = 0
Value = 4020
IgnoreHitPause = 1

[State 4000,AssertSpecial]
Type                       = AssertSpecial
Trigger1                   = 1
Flag = TimerFreeze
IgnoreHitPause             = 1

[State 4000, 4]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 4001
Ctrl = 0

;===========================================================================
;-| 寶具 - ゲイ - ボルク - オルタナティブ - 準備 |--------------------------
[Statedef 4001]
Type    = S
MoveType = I
Physics = N
SprPriority = 1
Ctrl = 0
VelSet = 0,0

[State 4001];アニメ確認
Type = ChangeAnim
Trigger1 = Anim != 4001
Value = 4001

[State 4001]
Type = PosAdd
Trigger1 = AnimElemTime(1) = 0
X = -BackEdgeBodyDist + 60
IgnoreHitPause=1

[State 4001]
Type = VelSet
Trigger1 = AnimElemTime(15) >= 0
Trigger1 = AnimElemTime(17) < 0
X = 80

[State 4001]
Type = ScreenBound
Trigger1 = AnimElemTime(15) >= 0
Trigger1 = AnimElemTime(17) < 20
Value = 0
MoveCamera = 0,0
IgnoreHitPause = 1

[State 4001]
Type = PosAdd
Trigger1 = AnimElemTime(16) = 0
X = -(BackEdgeBodyDist+70)
IgnoreHitPause = 1

[State 4001]
Type = VelSet
Trigger1 = AnimElemTime(17) >= 0
X = 2.2

[State 4000, 變量重置]
Type = VarAdd
Trigger1 = AnimElemTime(17) >= 0
var(1) = 1
IgnoreHitPause = 1

[State 4000, NP0];
Type = VarSet
Trigger1 = 1
FV = 2
Value = 0
IgnoreHitPause = 0

[State 4022]
Type = AngleDraw
Trigger1 = AnimElemTime(16) >= 0
Scale = 1.2,1.2
Value = 0

[State 4001]
Type = TargetFacing
TriggerAll = NumTarget
Trigger1 = AnimElemTime(17) = 0
Value = -1

[State 4001, TargetBind]
Type = TargetBind
Trigger1 = NumTarget
Trigger1 = AnimElemTime(17) = 0
Pos = 250,0
IgnoreHitPause = 1

[State 4001]
Type = TargetState
TriggerAll = NumTarget
Trigger1 = AnimElemTime(1) = 0
Value = 4021
IgnoreHitPause = 1

[State 4001]
Type = TargetState
TriggerAll = NumTarget
Trigger1 = AnimElemTime(17) = 0
Value = 4022
IgnoreHitPause = 1

[State 4001]
Type = PlaySnd
Trigger1 = AnimElemTime(1) = 0
Value = S4000, 0
Channel = 9

[State 4001]
Type = PlaySnd
Trigger1 = AnimElemTime(10) = 0
Value = S4000, 1
Channel = 9

[State 4001]
Type = PlaySnd
Trigger1 = AnimElemTime(11) = 0
Value = S4000, 2

[State 4001, Explod]
Type = Explod
Trigger1 = NumExplod(7646) = 0
Trigger1 = AnimElemTime(10) = 0
Anim = 7646
ID = 7646
PosType = P1
Pos = 0,-70
Scale = 1,1
BindTime = -1
Ownpal = 1
SprPriority = 1000
PauseMoveTime = 9999999
SuperMoveTime = 9999999

[State 4001]
Type = Explod
TriggerAll = (NumExplod(19001)=0)
Trigger1 = AnimelemTime(10) = 10
Anim = 19001
ID = 19001
Pos = 0,120
PosType = Back
Scale = 0.5,0.5
Ownpal = 1
BindTime = -1
SuperMoveTime = 99999
PauseMoveTime = 99999
SprPriority = -1

[State 4001]
Type = Explod
TriggerAll = (NumExplod(14600)=0)
Trigger1 = AnimelemTime(10) = 10
Anim = 14600
ID = 14600
Pos = 0,0
PosType = Back
Ownpal = 1
BindTime = -1
ReMoveTime = -1
SuperMoveTime = 99999
PauseMoveTime = 99999
SprPriority = -100

[State 4001]
Type = Explod
TriggerAll = (NumExplod(14610)=0)
Trigger1 = AnimelemTime(10) = 10
Anim = 14600
ID = 14610
Pos = -320,0
PosType = Back
Ownpal = 1
BindTime = -1
ReMoveTime = -1
SuperMoveTime = 99999
PauseMoveTime = 99999
SprPriority = -100

[State 4001, Explod]
Type = Explod
Trigger1 = NumExplod(18010) = 0
Trigger1 = AnimElemTime(1) >= 0
Anim = 18010
ID = 18010
PosType = Back
Pos = 0,0 
Facing = 1
Scale = 20,20
BindTime = -1
ReMoveTime = 180
Ownpal = 1
SprPriority = -999
PauseMoveTime = 9999999
SuperMoveTime = 9999999

[State 4001, Explod]
Type = Explod
Trigger1 = NumExplod(18003) = 0
Trigger1 = AnimElemTime(17) = 15
Anim = 18003
ID = 18003
PosType = Back
Pos = 0,0 
Facing = 1
Scale = 20,20
BindTime = -1
Ownpal = 1
SprPriority = 99
PauseMoveTime = 9999999
SuperMoveTime = 9999999

[State 4001, ステート記憶]
Type = VarSet
Trigger1 = 1
var(50) = 4001

[State 4001, 無敵]
Type = NotHitBy
Trigger1 = 1
Value = SCA

[State 4001,AssertSpecial]
Type                       = AssertSpecial
Trigger1                   = 1
Flag = TimerFreeze
IgnoreHitPause             = 1

[State 4001, 4]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 4002
Ctrl = 0

;===========================================================================
;-| 寶具 - ゲイ - ボルク - オルタナティブ - 準備 |--------------------------
[Statedef 4002]
Type    = A
MoveType = I
Physics = N
SprPriority = 70
Ctrl = 0

[State 4003]
Type = Explod
TriggerAll = (NumExplod(26531) = 0)
Trigger1 = AnimelemTime(2) = 0
Anim = 26531
ID = 26531
Pos = 0,0
PosType = P1
Scale =1,1
Ownpal = 1
BindTime = -1
ReMoveTime = -1
SuperMoveTime = 99999
PauseMoveTime = 99999
SprPriority = 97;100

[State 4002];アニメ確認
Type = ChangeAnim
Trigger1 = Anim != 4002
Value = 4002

[State 4002]
Type = PosAdd
Trigger1 = AnimElemTime(7) < 0
X = -BackEdgeBodyDist + 40
IgnoreHitPause=1

[State 4002]
Type = PosSet
Trigger1 = AnimElemTime(7) < 0
Y = -20

[State 4002]
Type = VelSet
Trigger1 = AnimElemTime(7) < 0
X = 0
Y = 0

[State 4002]
Type = VelSet
Trigger1 = AnimElemTime(7) = 0
X = 8.5
Y = -4

[State 4002]
Type = VelSet
Trigger1 = AnimElemTime(17) = 0
X = 4.5
Y = -3

[State 4002]
Type = VelSet
Trigger1 = AnimElemTime(27) >= 0
X = -1.5
Y = 2.5

[State 4002]
Type = Projectile
Trigger1 = AnimElemTime(2) = 0 || AnimElemTime(2) = 10 || AnimElemTime(2) = 20 || AnimElemTime(2) = 30 || AnimElemTime(2) = 40
Trigger2 = AnimElemTime(2) = 50 || AnimElemTime(2) = 60 || AnimElemTime(2) = 70 || AnimElemTime(2) = 80 || AnimElemTime(2) = 90
Trigger3 = AnimElemTime(37) = 0
Attr = A, SA
ProjAnim = 3221
ProjHitAnim = -1
ProjID = 3221
Projpriority = 7
ProjSprpriority = 2
Projedgebound = 220
ProjRemoveTime = 5
PosType = P1
OffSet = 0,0
Damage = 50*IfElse(Enemy,Const(Data.Defence)>100,Enemy,Const(Data.Defence)/100,1)*Fvar(11),50*Fvar(11)
GetPower = 0,0
GivePower = 0,0
AnimType = Hard
GuardFlag = N
PauseTime = 0,0
Sparkno = -1
Guard.Sparkno = -1
Sparkxy = 0,-50
HitSound = -1
GuardSound = -1
Ground.Type = High
Ground.SlideTime = 17
Ground.HitTime = 17
Ground.Velocity = -0.7,-6.5
Air.Velocity = -3,-3.5
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Ownpal = 1

[State 4002]
Type = Envshake
Trigger1 = (AnimelemTime(7) = 0)
Time  = 75
Ampl  = 10
Freq  = 75
Phase = 20

;[State 4002]
;Type = ScreenBound
;Trigger1 = AnimElemTime(3) >= 0
;Value = 0
;MoveCamera = 0,0
;IgnoreHitPause = 1

[State 4002]
Type = TargetFacing
TriggerAll = NumTarget
Trigger1 = AnimElemTime(2) = 0
Value = -1

[State 4002, TargetBind]
Type = TargetBind
Trigger1 = NumTarget
Pos = 10,50
IgnoreHitPause = 1

[State 4002]
Type = TargetState
TriggerAll = NumTarget
Trigger1 = AnimElemTime(1) = 0
Value = 4021
IgnoreHitPause = 1

[State 4002]
Type = TargetState
TriggerAll = NumTarget
Trigger1 = AnimElemTime(2) = 0
Value = 4020
IgnoreHitPause = 1

[State 4002]
Type = PlaySnd
Trigger1 = AnimElemTime(1) = 0
Value = S4000, 3
Channel = 9

[State 4002]
Type = PlaySnd
Trigger1 = AnimElemTime(1) = 0
Value = S4000, 4
Channel = 5

[State 4002]
Type = AngleDraw
Trigger1 = 1
Scale = 2,2
Value = 210

[State ,Trans]
Type                       = Trans
Trigger1                   = 1
Trans                      = Add
Persistent                 = 1
IgnoreHitPause             = 1

[State 4002]
Type = Explod
Trigger1 = AnimelemTime(2) = 0
Anim = 4030
ID = 4030
Pos = -10,70
PosType = P1
Scale = 0.5,0.5
Ownpal = 1
BindTime = 1
SprPriority = 1

[State 4002]
Type = Explod
Trigger1 = AnimelemTime(7) = 0
Anim = 4031
ID = 4031
Pos = -10,70
Vel = -4,0
PosType = P1
Scale = 0.5,0.5
Ownpal = 1
BindTime = 1
SprPriority = 1

[State 4002]
Type = Explod
Trigger1 = AnimelemTime(1) = 0
Anim = 16510
ID = 16510
Pos = 0,0
PosType = Back
Scale = 1,0.75
Ownpal = 1
BindTime = -1
SuperMoveTime = 99999
PauseMoveTime = 99999
SprPriority = 98

[State 4002]
Type = Explod
TriggerAll = (NumExplod(16562) = 0)
Trigger1 = AnimelemTime(2) >= 0
Anim = 16562
ID = 16562
Pos = 0,0
PosType = Back
Scale = 0.5,0.55
Ownpal = 1
BindTime = -1
ReMoveTime = -1
SuperMoveTime = 99999
PauseMoveTime = 99999
SprPriority = -99

[State 4002, Explod]
Type = Explod
Trigger1 = NumExplod(18011) = 0
Trigger1 = AnimElemTime(1) >= 0
Anim = 18010
ID = 18011
PosType = Back
Pos = 0,0 
Facing = 1
Scale = 20,20
BindTime = -1
Ownpal = 1
SprPriority = -999
PauseMoveTime = 9999999
SuperMoveTime = 9999999

[State 4002, Explod]
Type = Explod
Trigger1 = AnimElemTime(2) = 0
Anim = 16512
ID = 16512
PosType = Back
Pos = 0,0 
Facing = 1
Scale = 4,4
BindTime = -1
Ownpal = 1
SprPriority = 99
PauseMoveTime = 9999999
SuperMoveTime = 9999999

[State 4002, Explod]
Type = Explod
Trigger1 = AnimElemTime(35) = 0
Anim = 16513
ID = 16513
PosType = Back
Pos = 0,0 
Facing = 1
Scale = 4,4
BindTime = -1
Ownpal = 1
SprPriority = 99
PauseMoveTime = 9999999
SuperMoveTime = 9999999

[State 4002, ステート記憶]
Type = VarSet
Trigger1 = 1
var(50) = 4002

[State 4002, 無敵]
Type = NotHitBy
Trigger1 = 1
Value = SCA

[State 4002,AssertSpecial]
Type                       = AssertSpecial
Trigger1                   = 1
Flag = TimerFreeze
Flag2 = NoShadow
Flag3 = NoKOSlow
IgnoreHitPause = 1

[State 4002, 4]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 4003
Ctrl = 0

;===========================================================================
;-| 寶具 - ゲイ - ボルク - オルタナティブ - 麻痺 |--------------------------
[Statedef 4003]
Type    = A
MoveType = I
Physics = N
SprPriority = 70
Ctrl = 0

[State 4003];アニメ確認
Type = ChangeAnim
Trigger1 = Anim != 4003
Value = 4003

[State 4003]
Type = PosAdd
Trigger1 = 1
X = -BackEdgeBodyDist + 170
IgnoreHitPause=1

[State 4003]
Type = PosSet
Trigger1 = 1
Y = -120

[State 4003]
Type = VelSet
Trigger1 = 1
X = 0
Y = 0

[State 4002]
Type = Envshake
Trigger1 = (AnimelemTime(1) = 0)
Time  = 0
Ampl  = 10
Freq  = 75
Phase = 20

[State 4003, TargetBind]
Type = TargetBind
Trigger1 = NumTarget
Pos = 10,50
IgnoreHitPause = 1

[State 4003]
Type = TargetState
TriggerAll = NumTarget
Trigger1 = AnimElemTime(1) = 0
Value = 4023
IgnoreHitPause = 1

[State 4003]
Type = PlaySnd
Trigger1 = AnimElemTime(1) = 0
Value = S4000, 5

[State 4003]
Type = Explod
TriggerAll = (NumExplod(16530) = 0)
Trigger1 = AnimelemTime(1) = 0
Anim = 16530
ID = 16530
Pos = 0,0
PosType = P1
Scale = 1.5,1.5 ; 1,1
Ownpal = 1
BindTime = -1
ReMoveTime = -1
SuperMoveTime = 99999
PauseMoveTime = 99999
SprPriority = -2

[State 4003]
Type = Explod
TriggerAll = (NumExplod(16531) = 0)
Trigger1 = AnimelemTime(1) = 0
Anim = 16531
ID = 16531
Pos = 0,-30
PosType = P1
Scale =1.5,1.5; 1,1
Ownpal = 1
BindTime = -1
ReMoveTime = -1
SuperMoveTime = 99999
PauseMoveTime = 99999
SprPriority = 100

[State 4003, Explod]
Type = Explod
Trigger1 = NumExplod(18011) = 0
Trigger1 = AnimElemTime(1) >= 0
Anim = 18010
ID = 18011
PosType = Back
Pos = 0,-30 
Facing = 1
Scale = 20,20
BindTime = -1
Ownpal = 1
SprPriority = -999
PauseMoveTime = 9999999
SuperMoveTime = 9999999

[State 4003, Explod]
Type = Explod
Trigger1 = NumExplod(18005) = 0
Trigger1 = AnimElemTime(4) = 0
Anim = 18005
ID = 18005
PosType = Back
Pos = 0,0 
Facing = 1
Scale = 20,20
BindTime = -1
Ownpal = 1
SprPriority = 999
PauseMoveTime = 9999999
SuperMoveTime = 9999999

[State 4003, ReMoveExplod]
Type = ReMoveExplod
Trigger1 = 1
ID = 16562
IgnoreHitPause = 1

[State 4003, ステート記憶]
Type = VarSet
Trigger1 = 1
var(50) = 4003

[State 4003, 無敵]
Type = NotHitBy
Trigger1 = 1
Value = SCA

[State 4003,AssertSpecial]
Type                       = AssertSpecial
Trigger1                   = 1
Flag = TimerFreeze
Flag2 = Invisible
IgnoreHitPause = 1

[State 4003, 4]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 4004
Ctrl = 0

;===========================================================================
;-| 寶具 - ゲイ - ボルク - オルタナティブ - 投槍 |--------------------------
[Statedef 4004]
Type    = A
MoveType = I
Physics = N
SprPriority = 70
Ctrl = 0

[State 4004];アニメ確認
Type = ChangeAnim
Trigger1 = Anim != 4004
Value = 4004

[State 4004, WIDth]
Type = WIDth
Trigger1 = 1
Edge = 1,1

[State 4003]
Type = PosAdd
Trigger1 = AnimElemTime(27) < 0
X = -BackEdgeBodyDist + 320
IgnoreHitPause=1

[State 4004]
Type = PosSet
Trigger1 = AnimElemTime(27) < 0
Y = 0

[State 4004]
Type = VelSet
Trigger1 = AnimElemTime(27) < 0
Trigger2 = AnimElemTime(61) >= 0
Trigger2 = BackEdgeBodyDist <= 170
X = 0
Y = 0

[State 4004]
Type = VelSet
Trigger1 = AnimElemTime(27) = 0
X = -8.5
Y = 4

[State 4004]
Type = VelAdd
Trigger1 = AnimElemTime(27) > 0
Trigger1 = AnimElemTime(42) < 0
Trigger1 = Vel X < 0
X = 0.6
Y = -0.2

[State 4004]
Type = VelSet
Trigger1 = AnimElemTime(57) >= 0
X = 8.5
Y = -4

[State 4004]
Type = VelSet
Trigger1 = AnimElemTime(61) >= 0
Trigger1 = BackEdgeBodyDist > 170
X = -4

[State 4004]
Type = VelSet
Trigger1 = AnimElemTime(61) >= 0
Trigger1 = Pos Y < -50
Y = 1.5

[State 4004]
Type = VelSet
Trigger1 = AnimElemTime(61) >= 0
Trigger1 = Pos Y >= -50
Y = 0

[State 4004]
Type = VelSet
Trigger1 = AnimElemTime(61) >= 0
Trigger1 = BackEdgeBodyDist <= 170
X = 0
Y = 0

[State 4004]
Type = Projectile
Trigger1 = AnimElemTime(2) = 0 || AnimElemTime(7) = 0 || AnimElemTime(12) = 0 || AnimElemTime(17) = 0 || AnimElemTime(22) = 0
Trigger2 = AnimElemTime(52) = 0 || AnimElemTime(57) = 0 || AnimElemTime(62) = 0 || AnimElemTime(67) = 0 || AnimElemTime(72) = 0
Trigger3 = AnimElemTime(102) = 0 || AnimElemTime(107) = 0 || AnimElemTime(112) = 0 || AnimElemTime(117) = 0 || AnimElemTime(122) = 0
Trigger4 = AnimElemTime(152) = 0 || AnimElemTime(157) = 0 || AnimElemTime(162) = 0
Attr = A, HA
ProjAnim = 3221
ProjHitAnim = -1
ProjID = 4004
Projpriority = 7
ProjSprpriority = 2
Projedgebound = 220
ProjRemoveTime = 5
PosType = P1
OffSet = 0,0
Damage = (35+Random%16)*IfElse(Enemy,Const(Data.Defence)>100,Enemy,Const(Data.Defence)/100,1)*Fvar(11),50*Fvar(11)
GetPower = 0,0
GivePower = 0,0
AnimType = Hard
GuardFlag = N
PauseTime = 0,0
Sparkno = -1
Guard.Sparkno = -1
Sparkxy = 0,-50
HitSound = -1
GuardSound = -1
Ground.Type = High
Ground.SlideTime = 17
Ground.HitTime = 17
Ground.Velocity = -0.7,-6.5
Air.Velocity = -3,-3.5
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Ownpal = 1

[State 4004]
Type = Projectile
Trigger1 = AnimElemTime(27) = 0 || AnimElemTime(32) = 0 || AnimElemTime(37) = 0 || AnimElemTime(42) = 0 || AnimElemTime(47) = 0
Trigger2 = AnimElemTime(77) = 0 || AnimElemTime(82) = 0 || AnimElemTime(87) = 0 || AnimElemTime(92) = 0 || AnimElemTime(97) = 0
Trigger3 = AnimElemTime(127) = 0 || AnimElemTime(132) = 0 || AnimElemTime(137) = 0 || AnimElemTime(142) = 0 || AnimElemTime(147) = 0
Attr = A, HT
ProjAnim = 3221
ProjHitAnim = -1
ProjID = 4005
Projpriority = 7
ProjSprpriority = 2
Projedgebound = 220
ProjRemoveTime = 5
PosType = P1
OffSet = 0,0
Damage = (35+Random%16)*IfElse(Enemy,Const(Data.Defence)>100,Enemy,Const(Data.Defence)/100,1)*Fvar(11),50*Fvar(11)
GetPower = 0,0
GivePower = 0,0
AnimType = Hard
GuardFlag = N
PauseTime = 0,0
Sparkno = -1
Guard.Sparkno = -1
Sparkxy = 0,-50
HitSound = -1
GuardSound = -1
Ground.Type = High
Ground.SlideTime = 17
Ground.HitTime = 17
Ground.Velocity = -0.7,-6.5
Air.Velocity = -3,-3.5
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Ownpal = 1

[State 4004]
Type = ScreenBound
Trigger1 = 1
Value = 0
MoveCamera = 0,0
IgnoreHitPause = 1

[State 4004]
Type = Envshake
Trigger1 = (AnimelemTime(27) = 0)
Time  = 222    ;150+72
Ampl  = 10
Freq  = 75
Phase = 5

[State 4004]
Type = TargetFacing
TriggerAll = NumTarget
Trigger1 = AnimElemTime(61) = 0
Value = -1

[State 4004, TargetBind]
Type = TargetBind
Trigger1 = AnimElemTime(61) = 0
Pos = 100,-75
IgnoreHitPause = 1

[State 4004, TargetBind]
Type = TargetBind
Trigger1 = AnimElemTime(62) = 0
Pos = 80,-60
IgnoreHitPause = 1

[State 4004, TargetBind]
Type = TargetBind
Trigger1 = AnimElemTime(63) = 0
Pos = 60,-45
IgnoreHitPause = 1

[State 4004, TargetBind]
Type = TargetBind
Trigger1 = AnimElemTime(64) = 0
Pos = 40,-30
IgnoreHitPause = 1

[State 4004, TargetBind]
Type = TargetBind
Trigger1 = AnimElemTime(65) = 0
Pos = 20,-15
IgnoreHitPause = 1

[State 4004, TargetBind]
Type = TargetBind
Trigger1 = AnimElemTime(66) >= 0
Trigger1 = AnimElemTime(166) < 0  ;130  +36
Pos = 0,0
IgnoreHitPause = 1

[State 4004]
Type = TargetState
TriggerAll = NumTarget
Trigger1 = AnimElemTime(1) = 0
Trigger2 = AnimElemTime(16) = 0
Trigger3 = AnimElemTime(31) = 0
Trigger4 = AnimElemTime(46) = 0
Value = 4021
IgnoreHitPause = 1

[State 4004]
Type = TargetState
TriggerAll = NumTarget
Trigger1 = AnimElemTime(61) = 0
Value = 4024
IgnoreHitPause = 1

[State 4004]
Type = TargetState
TriggerAll = NumTarget
Trigger1 = AnimElemTime(66) = 0
Value = IfElse(Var(40)>3,4830,4025)
IgnoreHitPause = 1

[State 4004]
Type = TargetState
TriggerAll = NumTarget
Trigger1 = AnimElemTime(67) = 0      ;96+36
Trigger1 = Var(40) > 3
Trigger2 = AnimElemTime(132) = 0      ;96+36
Trigger3 = AnimElemTime(162) = 0    ;126+36
Value = 4025
IgnoreHitPause = 1

[State 4004]
Type = TargetState
TriggerAll = NumTarget
Trigger1 = AnimElemTime(166) = 0     ;130+36
Value = 4030
IgnoreHitPause = 1

[State 4004]
Type = PlaySnd
Trigger1 = AnimElemTime(3) = 0
Value = S4000, 7
Channel = 9
AbsPan = 0

[State 4004]
Type = PlaySnd
Trigger1 = AnimElemTime(66) = 0
Value = S4000, 8

[State 4004]
Type = AngleDraw
Trigger1 = 1
Scale = 2,2
Value = 22

[State 4004,Trans]
Type                       = Trans
Trigger1                   = 1
Trans                      = Add
Persistent                 = 1
IgnoreHitPause             = 1

[State 4004]
Type = Explod
Trigger1 = AnimelemTime(1) = 0
Anim = 4033
ID = 4033
Pos = -160,0
PosType = P1
Scale = 0.5,0.5
Ownpal = 1
BindTime = -1
SprPriority = 1

[State 4004]
Type = Explod
Trigger1 = AnimelemTime(27) = 0
Anim = 4034
ID = 4034
Pos = -160,0
Vel = -4,4
PosType = P1
Scale = 0.5,0.5
Ownpal = 1
BindTime = 1
SprPriority = 1

[State 1210, Explod]
Type = Explod
Trigger1 = AnimElemTime(27) = 0
Anim = 13211
ID = 13211
Pos = -150,-20;-210,-10
Vel = -4,4
PosType = P1
Scale = 0.7,0.7;0.66,1 ;縮尺
SprPriority = 90
Ownpal = 1


[State 4004]
Type = Explod
TriggerAll = (NumExplod(16562) = 0)
Trigger1 = AnimelemTime(1) >= 0
Anim = 16562
ID = 16562
Pos = 0,0
PosType = Back
Scale = 0.5,0.55
Ownpal = 1
BindTime = -1
ReMoveTime = -1
SuperMoveTime = 99999
PauseMoveTime = 99999
SprPriority = -99

[State 4004, Explod]
Type = Explod
Trigger1 = NumExplod(18011) = 0
Trigger1 = AnimElemTime(1) >= 0
Anim = 18010
ID = 18011
PosType = Back
Pos = 0,0 
Facing = 1
Scale = 20,20
BindTime = -1
Ownpal = 1
SprPriority = -999
PauseMoveTime = 9999999
SuperMoveTime = 9999999

[State 4004, Explod]
Type = Explod
Trigger1 = AnimElemTime(138) = 0    ;101+36 +1  ; 最后还显示了1-2F的斜向速度线  再+1为了挡住
Anim = 16514
ID = 16514
PosType = Back
Pos = 0,0 
Facing = 1
Scale = 4,4
BindTime = -1
Ownpal = 1
SprPriority = 999
PauseMoveTime = 9999999
SuperMoveTime = 9999999

[State 4003]
Type = Explod
TriggerAll = (NumExplod(16500) = 0)
Trigger1 = AnimelemTime(66) >= 0
Anim = 16500
ID = 16500
Pos = 0,-175
PosType = P1
Scale = 2,2
Ownpal = 1
BindTime = -1
ReMoveTime = -1
SuperMoveTime = 99999
PauseMoveTime = 99999
SprPriority = 100

[State 4004, ステート記憶]
Type = VarSet
Trigger1 = 1
var(50) = 4004

[State 4004, 無敵]
Type = NotHitBy
Trigger1 = 1
Value = SCA

[State 4004,AssertSpecial]
Type                       = AssertSpecial
Trigger1                   = 1
Flag = TimerFreeze
Flag2 = NoShadow
Flag3 = NoKOSlow
IgnoreHitPause = 1

[State 4004, 4]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 4005
Ctrl = 0

;===========================================================================
;-| 寶具 - ゲイ - ボルク - オルタナティブ - 結束 |--------------------------
[Statedef 4005]
Type    = A
MoveType = I
Physics = A
SprPriority = 1
Ctrl = 0

[State 4005];アニメ確認
Type = ChangeAnim
Trigger1 = Anim != 41
Value = 41

[State 4005]
Type = PosAdd
Trigger1 = AnimElemTime(1) = 0
X = -BackEdgeBodyDist + 60
IgnoreHitPause=1

[State 4005]
Type = PosSet
Trigger1 = AnimElemTime(1) = 0
Y = -360

[State 4005]
Type = VelSet
Trigger1 = AnimElemTime(1) = 0
X = -0.5
Y = 4

[State 4005]
Type = AngleDraw
Trigger1 = 1
Scale = 1,1
Value = 0

[State 4005]
Type = VarSet
Trigger1 = 1
var(50) = 0

[State 4004, 無敵]
Type = NotHitBy
Trigger1 = 1
Value = SCA


;===============================================================================================
;-| 寶具用敵人狀態 - 初期捕捉 |-----------------------------------------------------------------
[Statedef 4020]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0
SprPriority = 1

[State 4020, 1]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 4020

[State 4020, 根性値解消]
Type = DefenceMulSet
Trigger1 = 1
Value = 1
IgnoreHitPause = 1

[State 4020];無敵の状態を作る
Type = NotHitBy 
Trigger1 = 1
Value = SCA
Time = 2

[State 4020, 太久時回歸]
Type = SelfState
Trigger1 = (Time > 120)
Value = 5050
Ctrl = 0

;===============================================================================================
;-| 寶具用敵人狀態 - 將敵人的顯示消去 |---------------------------------------------------------
[Statedef 4021]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0
SprPriority = 1

[State 4021, 1]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 4021

[State 4021, 根性値解消]
Type = DefenceMulSet
Trigger1 = 1
Value = 1
IgnoreHitPause = 1

[State 4021];無敵の状態を作る
Type = NotHitBy 
Trigger1 = 1
Value = SCA
Time = 2

[State 4021, 太久時回歸]
Type = SelfState
Trigger1 = (Time > 180)
Value = 5050
Ctrl = 0

;===============================================================================================
;-| 寶具用敵人狀態 - 敵人出現並且放大 - 站立 |--------------------------------------------------
[Statedef 4022]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0
SprPriority = 1

[State 4022, 1]
Type = ChangeAnim
Trigger1 = Time = 0
Value = 0

[State 4022]
Type = AngleDraw
Trigger1 = 1
Scale = 1.2,1.2
Value = 0

[State 4022]
Type = VelSet
Trigger1 = 1
X = 1

[State 4022]
Type = ScreenBound
Trigger1 = 1
Value = 0
MoveCamera = 0,0
IgnoreHitPause = 1

[State 4022, 根性値解消]
Type = DefenceMulSet
Trigger1 = 1
Value = 1
IgnoreHitPause = 1

[State 4022];無敵の状態を作る
Type = NotHitBy 
Trigger1 = 1
Value = SCA
Time = 2

[State 4022, 太久時回歸]
Type = SelfState
Trigger1 = (Time > 120)
Value = 5050
Ctrl = 0

;===============================================================================================
;-| 寶具用敵人狀態 - 敵人出現並且放大 - 受擊 |--------------------------------------------------
[Statedef 4023]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0
SprPriority = 1

[State 4023, 1]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 4020

[State 4023]
Type = AngleDraw
Trigger1 = 1
Scale = 1.2,1.2
Value = 0

[State 4023]
Type = VelSet
Trigger1 = 1
X = 1

[State 4023]
Type = ScreenBound
Trigger1 = 1
Value = 0
MoveCamera = 0,0
IgnoreHitPause = 1

[State 4023, 根性値解消]
Type = DefenceMulSet
Trigger1 = 1
Value = 1
IgnoreHitPause = 1

[State 4023];無敵の状態を作る
Type = NotHitBy 
Trigger1 = 1
Value = SCA
Time = 2

[State 4023, 太久時回歸]
Type = SelfState
Trigger1 = (Time > 120)
Value = 5050
Ctrl = 0

;===============================================================================================
;-| 寶具用敵人狀態 - 敵人出現並且放大 - 受擊 |--------------------------------------------------
[Statedef 4024]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0
SprPriority = 1

[State 4024, 1]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 4024

[State 4024]
Type = AngleDraw
Trigger1 = 1
Scale = 1.2,1.2
Value = 0

[State 4024]
Type = ScreenBound
Trigger1 = 1
Value = 0
MoveCamera = 0,0
IgnoreHitPause = 1

[State 4024, 根性値解消]
Type = DefenceMulSet
Trigger1 = 1
Value = 1
IgnoreHitPause = 1

[State 4024];無敵の状態を作る
Type = NotHitBy 
Trigger1 = 1
Value = SCA
Time = 2

[State 4024, 太久時回歸]
Type = SelfState
Trigger1 = (Time > 120)
Value = 5050
Ctrl = 0

;===============================================================================================
;-| 寶具用敵人狀態 - 敵人出現並且放大 - 受擊 |--------------------------------------------------
[Statedef 4025]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0
SprPriority = 1

[State 4025, 1]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 4024

[State 4025]
Type = AngleDraw
Trigger1 = 1
Scale = 1.2,1.2
Value = 0

[State 4025]
Type = LifeSet
Trigger1 = Name != "Scathacha"
Value = 0

[State 4025]
Type = ScreenBound
Trigger1 = 1
Value = 0
MoveCamera = 0,0
IgnoreHitPause = 1

[State 4025, 根性値解消]
Type = DefenceMulSet
Trigger1 = 1
Value = 1
IgnoreHitPause = 1

[State 4025];無敵の状態を作る
Type = NotHitBy 
Trigger1 = 1
Value = SCA
Time = 2

[State 4025, 太久時回歸]
Type = SelfState
Trigger1 = (Time > 150)
Value = 5050
Ctrl = 0

;===============================================================================================
;-| 寶具用敵人狀態 - 結束 |---------------------------------------------------------------------
[Statedef 4030]
Type    = A
MoveType= H
Physics = N
SprPriority = 1

[State 4030, PlayerPush]
Type = PlayerPush
Trigger1 = 1
Value = 0     ;    碰撞  =1   ,无碰撞 = 0

[State 4025]
Type = ScreenBound
Trigger1 = 1
Value = 0
MoveCamera = 0,0
IgnoreHitPause = 1

[State 4030, 0];
Type = NotHitBy
Trigger1 = Time < 2
Value = SCA
Time = 1
IgnoreHitPause = 1

[State 4030, 2]
Type = Turn
Trigger1 = Time = 0
Trigger1 = EnemyNear,Facing = Facing
IgnoreHitPause = 1

[State 4030, WIDth]
Type = WIDth
Trigger1 = 1;Animelem = 1
Edge = 20,20

[State 4030, 3]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 4820
IgnoreHitPause = 1

[State 4030, 5]
Type = PosAdd
Trigger1 = Time = 0
X = -100
IgnoreHitPause = 1

[State 4030, 5]
Type = PosSet
Trigger1 = Time = 0
Y = -240
IgnoreHitPause = 1

[State 4030, 5]
Type = VelSet
Trigger1 = Time = 0
X = -1
Y = -1
IgnoreHitPause = 1

[State 4030, 5]
Type = VelAdd
Trigger1 = Time > 0
Y = 0.4
IgnoreHitPause = 1

[State 4030, 7]
Type = SelfState
TriggerAll = Time > 11
TriggerAll = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 5100
;IgnoreHitPause = 1

[State 4030, 8]            ;防止卡住
Type = SelfState
Trigger1 = Time > 120
Value = 5210
IgnoreHitPause=1

;===========================================================================
;-| Black Hole |------------------------------------------------------------
[Statedef 4100]
Type        = S
MoveType    = I
Physics     = N
Ctrl        = 0
FaceP2      = 1
Sprpriority = 2

[State 4100, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 4100
Value = 4100

[State 3100]                             ;----闪光
Type = Explod
Trigger1 = AnimElemTime(1) = 0
Anim = 13170
ID = 13170
PosType = P1
Pos = 5,-75
Scale = 0.5,0.5
SprPriority = 5
SuperMoveTime = 9999
PauseMoveTime = 9999
BindTime = -1
OwnPal = 1
IgnoreHitPause = 1
Persistent = 0

[State 3100]                             ;----速度线  13180
Type = Explod
Trigger1 = AnimelemTime(1) = 0
Anim = 13180
ID = 13180
PosType = Back
Pos = 160,120
;ReMoveTime = 725
Scale = 0.5,0.5
SprPriority = -50
;SuperMoveTime = -1
SuperMoveTime = 9999
PauseMoveTime = 9999
BindTime = -1
OwnPal = 1
IgnoreHitPause = 1
Persistent = 0
;Persistent = 5

[State 3100 ,PowerAdd]
Type = PowerAdd
TriggerAll = !Ishelper
Trigger1 = AnimElemTime(1) = 0
Trigger1 = Var(50) = 0
Value = -5000

[State 3100, 變量]
Type = VarAdd
TriggerAll = !Ishelper
Trigger1 = AnimElemTime(1) = 0
Trigger1 = Var(50) = 0
var(52) = -5000
IgnoreHitPause = 0

[State 3100, SuperPause]
Type = SuperPause
Trigger1 = AnimelemTime(1) = 0
Time = 40
MoveTime = 0
Anim = -1
Sound = S8000, 30    ;闪耀
Darken = 190
Persistent = 0

[State 4100, Explod]
Type = Explod
Trigger1 = AnimElemTime(1) = 0
Anim = 18000
ID = 18000
PosType = Back
Pos = 0,0 
Facing = 1
Scale = 20,20
BindTime = -1
Ownpal = 1
SprPriority = -99

[State 4100]
Type = Explod
Trigger1 = AnimElemTime(3) = 0
Anim = 3512
ID = 3512
Pos = 0,-60
Scale = 0.5,0.5
PosType = P1
OwnPal = 1
BindTime = -1
SprPriority = 51
IgnoreHitPause = 1

[State 4100]
Type = Explod
Trigger1 = AnimElemTime(5) = 0
Anim = 3512
ID = 3512
Pos = 0,-60
Scale = 0.75,0.75
PosType = P1
OwnPal = 1
BindTime = -1
SprPriority = 51
IgnoreHitPause = 1

[State 4100]
Type = Explod
Trigger1 = AnimElemTime(7) = 0
Anim = 3512
ID = 3512
Pos = 0,-60
Scale = 1,1
PosType = P1
OwnPal = 1
BindTime = -1
SprPriority = 51
IgnoreHitPause = 1

[State 4100]
Type = Explod
Trigger1 = AnimElemTime(9) = 0
Anim = 3512
ID = 3512
Pos = 0,-60
Scale = 1.25,1.25
PosType = P1
OwnPal = 1
BindTime = -1
SprPriority = 51
IgnoreHitPause = 1

[State 4100]
Type = Explod
Trigger1 = AnimElemTime(11) = 0
Anim = 3512
ID = 3512
Pos = 0,-60
Scale = 1.5,1.5
PosType = P1
OwnPal = 1
BindTime = -1
SprPriority = 51
IgnoreHitPause = 1

[State 4100, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElemTime(6) = 0
Value = S4100, 0

[State 4100, VelSet]
Type = VelSet
Trigger1 = AnimElemTime(1) = 0
X = 0
Y = 0
Persistent = 0

[State 4100, VarSet]
Type = VarSet
Trigger1 = AnimElemTime(1) = 0
var(50) = 4101

[State 4100, 4]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 4101
Ctrl = 0

;===========================================================================
;-| Black Hole - Attack |---------------------------------------------------
[Statedef 4101]
Type        = S
MoveType    = A
Physics     = N
Ctrl        = 0
FaceP2      = 1
Sprpriority = 2

[State 4101, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 4101
Value = 4101

[State 4101, VelSet]
Type = VelSet
Trigger1 = AnimElemTime(1) = 0
X = 0
Y = 0
Persistent = 0

[State 4101, VarSet]
Type = VarSet
Trigger1 = (AnimElemTime(2) <= 0)
var(50) = 4101

[State 4101, 5];voice
Type = PlaySnd
Trigger1 = AnimElemTime(2) = 0
Value = S10200,35
Voulme = 440
Channel = 9
LowPriority = 1

[State 4101, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElemTime(2) = 0
Value = S2500, 0

[State 4101, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElemTime(2) = 30
Value = S4100, 1

[State 4101, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElemTime(2) = 90
Value = S4100, 2

[State 4101]
Type = EnvShake
Trigger1 = AnimelemTime(1) = 0
Time = 200
Freq = 80
Ampl = -8

[State 4101, PosSet]
Type = PosSet
Trigger1 = 1
X = 0
Y = 0

[State 4101, Explod]
Type = Explod
Trigger1 = NumExplod(4121) = 0
Trigger1 = AnimElemTime(1) = 0
Anim = 4121
ID = 4121
PosType = P1
Pos = 0,-80
Facing = 1
Scale = 1.5,1.5
Bindtime = -1
Ownpal = 1
Sprpriority = 50

[State 4101]
Type = Explod
Trigger1 = (NumExplod(11310)=0)
Trigger1 = AnimelemTime(2)>=0
Trigger1 = AnimelemTime(3)<0
Anim = 11310
ID = 11310
PosType = P1
Pos = 0,-80
BindTime = -1
Scale = 0.5,0.5
ReMoveTime = 200
SprPriority = 255

[State 4101, Explod]
Type = Explod
Trigger1 = (NumExplod(4115)=0)
Anim = 4115
ID = 4115
PosType = Back
Pos = 0,0 
Facing = 1
Scale = 20,20
ReMoveTime = 210
BindTime = -1
Ownpal = 1
SprPriority = -99

[State 4101]
Type = Explod
Trigger1 = GameTime%15 = 0
Trigger1 = AnimelemTime(2) >= 0
Trigger1 = AnimelemTime(3) < 0
Anim = 4126
ID = 4126
Pos = 0,-80
Scale = 3,3
PosType = P1
OwnPal = 1
BindTime = -1
SprPriority = 51
RemoveOnGetHit = 1
IgnoreHitPause = 1

[State 4101, Helper]
Type = Helper
Trigger1 = (NumHelper(4110)=0)
Trigger1 = AnimelemTime(2) >= 0
HelperType = Player
Stateno = 4110
ID = 4110
Name = "Black Hole_3"
Pos = 0,-80
PosType = P1
Ownpal = 1
Keyctrl = 0
SprPriority = 99
IgnoreHitPause = 1

[State 4101]
Type = Projectile
Trigger1 = Enemy,Const(Data.Life) >= 250000
Trigger1 = GameTime%20 = 0
Trigger1 = (AnimElemTime(2)>=0) && (AnimElemTime(3)<0)
Attr = A, HA
ProjAnim = 3221
ProjHitAnim = 3221
ProjID = 3160
Projpriority = 7
ProjSprpriority = 2
Projedgebound = 220
ProjRemoveTime = 2
PosType = P1
GetPower = 0,0
GivePower = 0,0
OffSet = 35,-45
Velocity = 0,0
Damage = 99999999
AnimType = Hard
GuardFlag = N
PauseTime = 0,0
Sparkno = -1
Guard.Sparkno = -1
Sparkxy = 0,-50
HitSound = -1
GuardSound = -1
Ground.Type = High
Ground.SlideTime = 17
Ground.HitTime = 17
Ground.Velocity = -3,-4
Air.Velocity = -3,-4
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Ownpal = 1

[State 4101]
Type = Projectile
Trigger1 = (GameTime%2 = 0) && (Random > 499)
Trigger1 = (AnimElemTime(2)>=0) && (AnimElemTime(3)<0)
ProjAnim = 3221
ProjhitAnim = -1
ProjremAnim = -1
ProjRemoveTime = 1
Projhits = 1
GetPower  = 0
GivePower = 0,0
OffSet = 0,0
PosType = P1
Velocity = 0,0
Attr = S,HT
AnimType = Hard
Damage = (((IfElse(Enemy,Const(Data.Life)>1000,Enemy,Const(Data.Life),1000)*0.5)+Random%30)*IfElse(Enemy,Const(Data.Defence)>100,Enemy,Const(Data.Defence)/100,1) * Fvar(11))
Guardflag = N
HitSound = -1
GuardSound = -1
PauseTime = 0,0
Sparkno=-1
Guard.sparkno=-1
Ground.Type=Low
Ground.HitTime=23
Ground.SlIDeTime=23
Ground.Velocity=0,0
Air.Juggle=0
Air.Velocity=0,0
Fall=1
Fall.Recover=0
P2Stateno=4830

[State 4101]
Type = Projectile
Trigger1 = (GameTime%2 = 0) && (Random < 500)
Trigger1 = (AnimElemTime(2)>=0) && (AnimElemTime(3)<0)
ProjAnim = 3221
ProjhitAnim = -1
ProjremAnim = -1
ProjRemoveTime = 1
Projhits = 1
GetPower  = 0
GivePower = 0,0
OffSet = 0,0
PosType = P1
Velocity = 0,0
Attr = S,HA
AnimType = Hard
Damage = (((IfElse(Enemy,Const(Data.Life)>1000,Enemy,Const(Data.Life),1000)*0.5)+Random%30)*IfElse(Enemy,Const(Data.Defence)>100,Enemy,Const(Data.Defence)/100,1) * Fvar(11))
Guardflag = N
HitSound = -1
GuardSound = -1
PauseTime = 0,0
Sparkno=-1
Guard.sparkno=-1
Ground.Type=Low
Ground.HitTime=23
Ground.SlIDeTime=23
Ground.Velocity=0,0
Air.Juggle=0
Air.Velocity=0,0
Fall=1
Fall.Recover=0
P2Stateno=4830

[State 4101]
Type=TargetBind
TriggerAll = Enemy,Stateno=1210 && Enemy,MoveType = H
Trigger1 = (AnimElemTime(2)>=0) && (AnimElemTime(3)<0)
Pos = 0,-50

[State 4101]
Type     = TargetLifeAdd
Trigger1 = (NumTarget) && (Var(40)>0)
Trigger1 = (AnimElemTime(2)>=0) && (AnimElemTime(3)<0)
Value    = -1
Absolute = 1
Kill     = 1

[State 4101]
Type = AssertSpecial
Trigger1 = 1
Flag = TimerFreeze
IgnoreHitPause = 1

[State 4102, VarSet]
Type = VarSet
Trigger1 = (AnimElemTime(3)>=0)
var(50) = 0

;-------------------------------
[State 4101]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 4102
Ctrl = 0

;===========================================================================
;-| Black Hole - Over |-----------------------------------------------------
[Statedef 4102]
Type        = S
MoveType    = I
Physics     = N
Ctrl        = 0
FaceP2      = 1
Sprpriority = 2

[State 4102, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 4102
Value = 4102

[State 4102, PosSet]
Type = PosSet
Trigger1 = AnimElemTime(1) = 0
X = 0
Y = 0
Persistent = 0

[State 4102, PosSet]
Type = VelSet
Trigger1 = AnimElemTime(1) = 0
X = 0
Y = 0
Persistent = 0

[State 4102, VarSet]
Type = VarSet
Trigger1 = 1
var(50) = 0

[State 4102, Explod]
Type = Explod
Trigger1 = AnimElemTime(1) = 0
Trigger1 = (NumExplod(4116)=0)
Anim = 4116
ID = 4116
PosType = Back
Pos = 0,0 
Facing = 1
Scale = 20,20
BindTime = -1
Ownpal = 1
SprPriority = 99

[State 4102]
Type = Explod
TriggerAll = (!IsHelper)&&(Var(59)>0)&&(NumExplod(4119)=0)
Trigger1 = AnimElemTime(1) >= 0
Anim = 4119
ID = 4119
RemoveOnGetHit = 1
ReMoveTime = 1800
IgnoreHitPause = 1

[State 4102, 4]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;===========================================================================
;-| Black Hole - Helper |---------------------------------------------------
[StateDef 4110]
Type = A
MoveType = I
Physics  = N
SprPriority = 10

[State 4110, NoTargetAnim]
Type = ChangeAnim
TriggerAll = (RoundState = 2)
Trigger1 = (Fvar(39) = [30,219])
Trigger1 = !(NumTarget) && (Var(5) > 9)
Value = 4110

[State 4110, TargetAnim]
Type = ChangeAnim
Trigger1 = (NumTarget)
Trigger2 = (RoundState != 2)
Trigger3 = (Fvar(39) != [30,219])
Trigger4 = (Fvar(39) = 0)
Value = 4111

[State 4110]
Type = SelfState
Trigger1 = !Ishelper
Value = 0
Ignorehitpause = 1
Pausemovetime = 9999999
Supermovetime = 9999999

[State 4110];当身再取りの時間
Type=VarAdd
Trigger1 = Ishelper
var(5) = 1
Ignorehitpause = 0

[State 4110];当身再取りの時間リセット
Type=VarSet
TriggerAll = Ishelper
Trigger1 = (NumTarget)
var(5) = 0
Ignorehitpause = 0

[State 4110, 受け止め定義];立ち
Type = ReversalDef
Trigger1 = 1
Reversal.Attr = SCA, NA, SA, HA, NT , ST , HT
PauseTime     = 0,3
Numhits       = 0
Sparkno       = -1
Sparkxy       = 25,0
HitSound      = -1
P2StateNo     = 514240

[State 4110,TargetDrop]
Type=TargetDrop
Triggerall=NumTarget
Trigger1=NumTarget>1
Trigger2=Numenemy&&(Target,Ishelper || Target,Alive = 0)
Ignorehitpause=1

[State 4110]
Type = TargetLifeAdd
Trigger1 = NumTarget
Value = -199999999
Absolute = 1
Ignorehitpause=1

[State 4110, 本体に追従]
Type = BindToParent
Trigger1 = 1
Pos = 0,-80

[State 4110, 影なし]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 4110, 4];時間
Type = VarAdd
Trigger1 = 1
fvar(39) = 1

[State 4110, 透過]
Type = Trans
Trigger1 = 1
Trans = Add

[State 4110, 圏リセット]
Type = VarSet
Trigger1 = IsHelper(4110)
Trigger1 = !(NumExplod(11320))
fvar(11) = 0

[State 4110, Explod]; 圏
Type = Explod
Trigger1 = IsHelper(4110)
Trigger1 = !(NumExplod(11320))
Trigger1 = (Fvar(39) > 15)
Anim = 11320
ID = 11320
PosType = P1
Pos = 0,0
RemoveTime = 10
BindTime = -1
Scale = 1.0,1.0
OwnPal = 1
SprPriority = 101

[State 4110, 圏調整]
Type = ModifyExplod
Trigger1 = IsHelper(4110)
Trigger1 = NumExplod(11320)
ID = 11320
Scale = 1-Fvar(11),1-Fvar(11)
Trans = Sub
SprPriority = 101

[State 4110, 圏縮小]
Type = VarAdd
Trigger1 = IsHelper(4110)
Trigger1 = Fvar(11) < 1
fvar(11) = 0.1

[State 4110,圏消去]
Type     = RemoveExplod
Trigger1 = IsHelper(4110)
Trigger1 = Fvar(11)>=1
ID       = 11320
IgnoreHitPause = 1

[State 4110, 消滅へ]
Type = DestroySelf
Trigger1 = Root,Var(50) != 4101

[State 4110]
Type = ChangeState
Trigger1 = 1
Value = 5150

;---------------------------------------------------------------------------
; Hyper Slash

[Statedef 16100]
Type = A
MoveType = I
Physics = N
Ctrl = 0
SprPriority = 3

[State 16100, ]
Type = ChangeState
Trigger1 = !Ishelper
Value = 0
Persistent = 256
IgnoreHitPause = 1

[State 16100]
Type = ChangeAnim
Trigger1 = Anim != 16100
Value = 16100

[State 16100, Screenbound]
Type = ScreenBound
Trigger1 = 1
Value = 0

[State 16100, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = Noshadow
IgnoreHitPause = 1
SuperMoveTime = 9999
PauseMoveTime = 9999

[State 16100, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 20,0.5

[State 16100, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 16100, AngleSet]
Type = AngleSet
TriggerAll= Ishelper
Trigger1 = AnimelemTime(1)=0
Value = Random%360

[State 16100, ヘルパー消去]
Type = Destroyself
Trigger1 = AnimTime = 0
IgnoreHitPause = 1

[StaTe 16100]
Type = SelfState
Trigger1 = Ishelper
Value = 5150
IgnoreHitPause = 1
