;=====================================================================
;---------------【hide UI】---------------------------------------------
;=====================================================================

;===========================================================================
;-| 永駐Helper |------------------------------------------------------------
[Statedef 35000]
Ctrl = 0

[State 35000,SelfState]
Type = SelfState
Trigger1 = !IsHelper
Value = 0
IgnoreHitPause = 1

[State 35000, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 35000
Value = 35000

[State 35000, 時止め解除]
Type = Helper
TriggerAll = !NumHelper(156)
Trigger1 = (RoundState>2) && (Root,Var(40) > 4)
ID = 156
Name = "tokitome_kaijo"
PosType = P1
Pos = 0, 0
Stateno = 156
HelperType = Player
KeyCtrl = 0
Supermovetime = 9999999999999
Pausemovetime = 9999999999999
Ignorehitpause = 1

[State 35000, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow
Flag2 = Invisible
Flag3 = NoAutoTurn
IgnoreHitPause = 1

[State 35000, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
IgnoreHitPause = 1

[State 35000, Turn]
Type = Turn
Trigger1 =  Facing != Root,Facing
IgnoreHitPause = 1

[State 35000, PosSet]
Type = PosSet
Trigger1 = 1
X = Root,Pos X -5;+ 5*(Facing)*(-1)     ;相差3  在后?  可以防止坑AI
Y = Root,Pos Y
IgnoreHitPause = 1

[State 35000, 0]
Type = AngleDraw
Trigger1 = 1
Scale = 0.25,0.25
IgnoreHitPause = 1


;--------------------                        亮色
[State 35000, 1]
Type = Explod
Trigger1 = (RoundState = 2)
Trigger1 = (Root,Var(40) = [0,5])
Trigger1 = NumExplod(20040+root,Var(40)   ) = 0
Anim = 20040              +root,Var(40)
ID = 20040                +root,Var(40)
PosType = Left
Pos = 55+(Teamside-1)*215,47
Scale = 0.5,0.5
OwnPal = 1
RemoveTime = 9999999999
BindTime = -1
SupermoveTime = 99999999
PausemoveTime = 99999999
IgnoreHitPause = 1
Sprpriority = -4

;--------------------                      底色
[State 35000, 1]
Type = Explod
Trigger1 = (RoundState = 2)
Trigger1 = (Root,Var(40) = [0,5])
Trigger1 = NumExplod(20050+root,Var(40)   ) = 0
Anim = 20050              +root,Var(40)
ID = 20050                +root,Var(40)
PosType = Left
Pos = 55+(Teamside-1)*215,47
Scale = 0.5,0.5
OwnPal = 1
RemoveTime = 9999999999
BindTime = -1
SupermoveTime = 99999999
PausemoveTime = 99999999
IgnoreHitPause = 1
Sprpriority = -5


[State 35000, 1]
Type = Explod
Trigger1 = (RoundState <= 3)
Trigger1 = NumExplod(20032) = 0
;Trigger1 = (Root,FVar(2)<1000)
Anim = 20032
ID = 20032
PosType = Left
Pos = 15+(Teamside-1)*290,53
Scale = 0.5,0.5
OwnPal = 1
RemoveTime = 9999999999
BindTime = -1
SupermoveTime = 99999999
PausemoveTime = 99999999
IgnoreHitPause = 1
Sprpriority = -6

[State 35000, 1]
Type = Explod
Trigger1 = (RoundState <= 3)
Trigger1 = NumExplod(20030) = 0
Trigger1 = (Root,FVar(2)<1000)
Anim = 20030
ID = 20030
PosType = Left
Pos = 15+(Teamside-1)*290,53
Scale = 0.5,0.5
OwnPal = 1
RemoveTime = 9999999999
BindTime = -1
SupermoveTime = 99999999
PausemoveTime = 99999999
IgnoreHitPause = 1


[State 35000, 2]
Type = Explod
Trigger1 = (RoundState <= 3)
Trigger1 = NumExplod(20031) = 0
Trigger1 = (Root,FVar(2)>=1000)
Anim = 20031
ID = 20031
PosType = Left
Pos = 15+(Teamside-1)*290,53
Scale = 0.5,0.5
Sprpriority = 1
OwnPal = 1
RemoveTime = 9999999999
BindTime = -1
SupermoveTime = 99999999
PausemoveTime = 99999999
IgnoreHitPause = 1

[State 35000, 3]
Type = Explod
Trigger1 = (RoundState <= 3)
Trigger1 = NumExplod(20000) = 0
Anim = 20000
ID = 20000
Pos = 15+(Teamside-1)*197,55
PosType = Left
Sprpriority = 0
OwnPal = 1
Scale = 0.49,0.4
RemoveTime = 99999999
BindTime = -1
IgnoreHitPause = 1
SupermoveTime = 999999999
PausemoveTime = 999999999

[State 35000, 4]
Type = Explod
Trigger1 = (RoundState <= 3)
Trigger1 = TeamSide = 1
Trigger1 = NumExplod(20010) = 0
Anim = 20010
ID = 20010
Pos = 16,56
PosType = Left
Sprpriority = 1
OwnPal = 1
Scale = 0.5,0.5
RemoveTime = 99999999
BindTime = -1
IgnoreHitPause = 1
SupermoveTime = 999999999
PausemoveTime = 999999999

[State 35000, 5]
Type = Explod
Trigger1 = (RoundState <= 3)
Trigger1 = TeamSide = 1
Trigger1 = NumExplod(20020) = 0
Anim = 20020
ID = 20020
Pos = 16,56
PosType = Left
Sprpriority = 0
OwnPal = 1
Scale = 0.5,0.5
RemoveTime = 99999999
BindTime = -1
IgnoreHitPause = 1
SupermoveTime = 999999999
PausemoveTime = 999999999

[State 35000, 6]
Type = Explod
Trigger1 = (RoundState <= 3)
Trigger1 = TeamSide = 2
Trigger1 = NumExplod(20010) = 0
Anim = 20010
ID = 20010
Pos = -15,56
PosType = Right
Facing = -1
Sprpriority = 0
OwnPal = 1
Scale = 0.5,0.5
RemoveTime = 99999999
BindTime = -1
IgnoreHitPause = 1
SuperMoveTime = 999999999
PauseMoveTime = 999999999

[State 35000, 7]
Type = Explod
Trigger1 = (RoundState <= 3)
Trigger1 = TeamSide = 2
Trigger1 = NumExplod(20020) = 0
Anim = 20020
ID = 20020
Pos = -15,56
PosType = Right
Facing = -1
Sprpriority = 0
OwnPal = 1
Scale = 0.5,0.5
RemoveTime = 99999999
BindTime = -1
IgnoreHitPause = 1
SuperMoveTime = 999999999
PauseMoveTime = 999999999

[State 35000, 8]
Type = ModifyExplod
Trigger1 = Numexplod(20010)
ID = 20010
Scale = Ifelse(Root,FVar(2)>0,Ifelse(Root,FVar(2)>=1000,0.5,Root,FVar(2)*0.0005),0),0.5

[State 35000, 9]
Type = ModifyExplod
Trigger1 = Numexplod(20020)
ID = 20020
Scale = Ifelse(Root,FVar(2)>0,Ifelse(Root,FVar(2)>=1000,0.5,Root,FVar(2)*0.0005),0),0.5

[State 35000, 10];消去
Type = RemoveExplod
Trigger1 = NumExplod(20000) > 0
Trigger1 = (RoundState > 3)
ID = 20000

[State 35000, 11];消去
Type = RemoveExplod
Trigger1 = NumExplod(20010) > 0
Trigger1 = (RoundState > 3)
ID = 20010

[State 35000, 12];消去
Type = RemoveExplod
Trigger1 = NumExplod(20020) > 0
Trigger1 = (RoundState > 3)
ID = 20020

[State 35000, 13];消去
Type = RemoveExplod
Trigger1 = NumExplod(20030) > 0
Trigger1 = (Root,FVar(2)>=1000)
Trigger2 = (RoundState > 3)
ID = 20030

[State 35000, 14];消去
Type = RemoveExplod
Trigger1 = NumExplod(20031) > 0
Trigger1 = (Root,FVar(2)<1000)
Trigger2 = (RoundState > 3)
ID = 20031

[State 35000, 13];消去
Type = RemoveExplod
Trigger1 = (RoundState > 3)
ID = 20032


[State 35000, 13];消去
Type = RemoveExplod
Trigger1 = (RoundState > 3)
ID = 20040
[State 35000, 13];消去
Type = RemoveExplod
Trigger1 = (RoundState > 3)
ID = 20041
[State 35000, 13];消去
Type = RemoveExplod
Trigger1 = (RoundState > 3)
ID = 20042
[State 35000, 13];消去
Type = RemoveExplod
Trigger1 = (RoundState > 3)
ID = 20043
[State 35000, 13];消去
Type = RemoveExplod
Trigger1 = (RoundState > 3)
ID = 20044
[State 35000, 13];消去
Type = RemoveExplod
Trigger1 = (RoundState > 3)
ID = 20045



[State 35000, 13];消去
Type = RemoveExplod
Trigger1 = (RoundState > 3)
ID = 20050
[State 35000, 13];消去
Type = RemoveExplod
Trigger1 = (RoundState > 3)
ID = 20051
[State 35000, 13];消去
Type = RemoveExplod
Trigger1 = (RoundState > 3)
ID = 20052
[State 35000, 13];消去
Type = RemoveExplod
Trigger1 = (RoundState > 3)
ID = 20053
[State 35000, 13];消去
Type = RemoveExplod
Trigger1 = (RoundState > 3)
ID = 20054
[State 35000, 13];消去
Type = RemoveExplod
Trigger1 = (RoundState > 3)
ID = 20055


[State 35000, VarSet];ランウド結束の自ライフ記憶
Type = VarSet
Trigger1 = (RoundState = 3)
Trigger1 = Root,Var(51) > Var(40)
V = 40
Value = Root,Var(51)

[State 35000, VarSet];ランウド結束の自ライフ記憶
Type = VarSet
Trigger1 = (RoundState = 3)
Trigger1 = Root,Life > Var(40)
V = 40
Value = Root,Life

[State 35000, VarSet];時間
Type = VarAdd
TriggerAll = (RoundState = 2)
Trigger1 = (Root,StateNo != 0) || (Root,StateNo = 0) && (Ctrl != 0)
V = 41
Value = 1

[State 35000, VarSet];時間リセット
Type = VarSet
TriggerAll = (RoundState = 2)
Trigger1 = (Root,StateNo = [4100,4104])
V = 41
Value = 0

;-| タイムアップ便乗回復 |------
[State -3, VarSet]
Type = VarSet
TriggerAll = (Root,Alive) && (Numenemy)
Trigger1 = (Enemy(0),Life < Var(33)) && (RoundState > 1)
Trigger2 = RoundState < 2
V = 33
Value = Enemy(0),Life
IgnoreHitPause = 1

[State -3, VarSet]
Type = VarSet
TriggerAll = (Root,Alive) && (Numenemy) && (Enemy(0),TeamMode = Simul)
Trigger1 = (Enemy(1),Life < Var(34)) && (RoundState > 1)
Trigger2 = RoundState < 2
V = 34
Value = Enemy(1),Life
IgnoreHitPause = 1

[State -3, VarSet]
Type = VarAdd
TriggerAll = (Root,Alive) && (Numenemy) && (RoundState > 1)
Trigger1 = Enemy(0),Life > Var(33)
V = 35
Value = (Enemy(0),Life - Var(33))
IgnoreHitPause = 1

[State -3, VarSet]
Type = VarAdd
TriggerAll = (Root,Alive) && (Numenemy) && (RoundState > 1) && (Enemy(0),TeamMode = Simul)
Trigger1 = Enemy(1),Life > Var(34)
V = 35
Value = (Enemy(1),Life - Var(34))
IgnoreHitPause = 1

[State -3, VarSet];便乗回復
Type = ParentVarAdd
TriggerAll = (Root,Alive) && (Numenemy) && (RoundState > 2)
Trigger1 = Var(35) > 0
V = 4
Value = Var(35)
IgnoreHitPause = 1

[State -3, VarSet]
Type = VarSet
TriggerAll = (Root,Alive) && (Numenemy) && (RoundState > 1)
Trigger1 = Var(35) != 0
V = 35
Value = 0
IgnoreHitPause = 1

[State -3, VarSet]
Type = VarSet
TriggerAll = (Root,Alive) && (Numenemy)
Trigger1 = (Enemy(0),Life > Var(33)) && (RoundState > 1)
V = 33
Value = Enemy(0),Life
IgnoreHitPause = 1

[State -3, VarSet]
Type = VarSet
TriggerAll = (Root,Alive) && (Numenemy) && (Enemy(0),TeamMode = Simul)
Trigger1 = (Enemy(1),Life > Var(34)) && (RoundState > 1)
V = 34
Value = Enemy(1),Life
IgnoreHitPause = 1

[State 35000]
Type = ChangeState
Trigger1 = 1
Value = 5150
Ignorehitpause = 1

;===============================================================================================
; - 永タゲ - OTHK - ヘルパー
;===============================================================================================
[Statedef 35100]
Type = U
MoveType = U
Physics = N
Ctrl = 0

;===========================================================================
;-| 本体サポート用変数 |----------------------------------------------------
;Var(10)=ヘルパー取るの記憶
;FVar(0)=タゲのステ確認
;FVar(1)=タゲのステ時間

[State 35100,間違いで本体が来たら立ちへ移行]
Type = SelfState
Trigger1 = !Ishelper
Value = 0
IgnoreHitPause = 1

[State 35100];アニメ確認
Type = ChangeAnim
Trigger1 = 1;(NumTarget)
Value = 35100

[State 35100, 無敵]
Type = NotHitBy
Trigger1 = !(Root,StateNo = 4004) && !(Root,AnimElemTime(66) = [0,2]) 
Trigger1 = !(Enemy(Numenemy>1&&Enemy,Name!="Scathacha"),StateNo = 4830) && (Enemy(Numenemy>1&&Enemy,Name!="Scathacha"),MoveType = A)
Value = SCA
Time = 1

[State 35100]
Type = PosSet
Trigger1 = 1
X = Root,Pos X + (-5*Root,Facing)
Y = Enemy(Root,Var(55)),Pos Y
Ignorehitpause = 1

[State 35100, 隠し]
Type = AssertSpecial
Trigger1 = 1
Flag = Invisible
Ignorehitpause=1

[State 35100];カメラ無視
Type = ScreenBound
Trigger1 = Ishelper
Value = 0

[State 35100]
Type = ChangeState
Trigger1 = 1
Value = 5150
Ignorehitpause = 1

;---------------------------------------------------------------------------
; 
[Statedef 156]
type = U
movetype = U
physics = N
movehitpersist = 1
hitdefpersist = 1

[State 156, ]
type = Changestate
trigger1 = !ishelper
value = 0
persistent = 256
ignorehitpause = 1

[State 156, ]
type = Statetypeset
trigger1 = 1
statetype = S
movetype = I
physics = N
ignorehitpause = 1

[State 156, アニメ変更]
type = Changeanim
trigger1 = anim != 156
value = 156
ignorehitpause = 1

[State 156, コントロール不可]
type = Ctrlset
trigger1 = 1
value = 0
ignorehitpause = 1

[State 156, カメラ固定]
type = Screenbound
trigger1 = 1
value = 0
ignorehitpause = 1

[State 156, ガード不能化]
type = Assertspecial
trigger1 = 1
flag = nostandguard
flag2 = nocrouchguard
flag3 = noairguard
ignorehitpause = 1

[State 156, 振り向き＆歩き制御＆影消し]
type = Assertspecial
trigger1 = 1
flag = noautoturn
flag2 = nowalk
flag3 = noshadow
ignorehitpause = 1

[State 156, 透明化]
type = Assertspecial
trigger1 = 1
flag = invisible
flag2 = noshadow
ignorehitpause = 1

[State 156, 押し戻し判定解除]
type = Playerpush
trigger1 = 1
value = 0
ignorehitpause = 1

[State 156, 時止め解除]
type = Pause
trigger1 = 1
time = 0
movetime = 0
ignorehitpause = 1

[State 156, 時止め解除]
type = Superpause
trigger1 = 1
anim = -1
time = 0
movetime = 0
darken = 0
p2defmul = 1
unhittable = 1
ignorehitpause = 1

[State 156, アーマー処理]
type = Hitoverride
trigger1 = 1
time = -1
slot = 1
attr = SCA, AA, AT, AP
stateno = 156
ignorehitpause = 1

[State 156, 無敵]
type = Nothitby
trigger1 = 1
value = SCA
ignorehitpause = 1

[State 156, ヘルパー消去]
type = Destroyself
trigger1 = animelemtime(1) > 0
ignorehitpause = 1
