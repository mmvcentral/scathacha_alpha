[Statedef -3]
;===========================================================================
;-| AI起動設定 |------------------------------------------------------------
[State -3, VarSet AI起動コマンド]
Type       = VarSet
TriggerAll = (RoundState = [0,2])
TriggerAll = (!IsHelper) && (Ctrl)
Trigger1   = (Command = "AI_00") || (Command = "AI_01") || (Command = "AI_02") || (Command = "AI_03")
Trigger2   = (Command = "AI_04") || (Command = "AI_05") || (Command = "AI_06") || (Command = "AI_07")
Trigger3   = (Command = "AI_08") || (Command = "AI_09") || (Command = "AI_10") || (Command = "AI_11")
Trigger4   = (Command = "AI_12") || (Command = "AI_13") || (Command = "AI_14") || (Command = "AI_15")
Trigger5   = (Command = "AI_16") || (Command = "AI_17") || (Command = "AI_18") || (Command = "AI_19")
Trigger6   = (Command = "AI_20") || (Command = "AI_21") || (Command = "AI_22") || (Command = "AI_23")
Trigger7   = (Command = "AI_24") || (Command = "AI_25") || (Command = "AI_26") || (Command = "AI_27")
Trigger8   = (Command = "AI_28") || (Command = "AI_29") || (Command = "AI_30") || (Command = "AI_31")
Trigger9   = (Command = "AI_32") || (Command = "AI_33") || (Command = "AI_34") || (Command = "AI_35")
Trigger10  = (Command = "AI_36") || (Command = "AI_37") || (Command = "AI_38") || (Command = "AI_39")
Trigger11  = (Command = "AI_40") || (Command = "AI_41") || (Command = "AI_42") || (Command = "AI_43")
Trigger12  = (Command = "AI_44") || (Command = "AI_45") || (Command = "AI_46") || (Command = "AI_47")
Trigger13  = (Command = "AI_48") || (Command = "AI_49")
;-| AI常時起動フラグ |------------------------------------------------------
Trigger14  = 1 ;この行の先頭にある「;」を消すとAIが常時起動になります
var(59) = 1
IgnoreHitPause = 1

;AIレベル
;0.AI OFF
;1.AI - 

;===========================================================================
;-| AIゲージ喰らい抜け使用 |------------------------------------------------
[State -3]
Type       = VarSet
Trigger1 = (!IsHelper)
var(58) = 1    ;0 = 禁止 1 = 許可 2 = ダメージカット可能
IgnoreHitPause = 1
;----------------------------------------------------------------------
;----------------------------------------------------------------------
[State -3,设定对方是几号敌人]
Type = VarSet
TriggerAll = RoundState = 2
Trigger1 = NumEnemy = 1
Trigger2 = NumEnemy = 2
Trigger2 = EnemyNear(0),Life > 0
var(55) = 0
ignorehitpause = 1

[State -3, 设定对方是几号敌人]
Type = VarSet
TriggerAll = RoundState = 2
TriggerAll = NumEnemy = 2
Trigger1 = EnemyNear(0),Life <= 0
Trigger2 = EnemyNear(0),alive = 0
var(55) = 1
ignorehitpause = 1

[State ,AssertSpecial]
Type                       = AssertSpecial
Trigger1                   = (RoundState=2)
Trigger1                   = var(40) > 2
Flag                       = NoStandGuard
Flag2                      = NoCrouchGuard
Flag3                      = NoAirGuard
IgnoreHitPause             = 1

;===============;===============;===============
;--------【简化距离公式】--------------
;===============;===============;===============
[State 0, Null]
Type = Null
Trigger1 =  1 || fvar(4) :=  (EnemyNear(var(55)),pos x - pos x)*facing         ;简化  P2Dist x  和 p2bodydist x
Trigger1 =  1 || fvar(5) :=  (EnemyNear(var(55)),pos x - pos x)*facing - const(size.ground.front)- EnemyNear(var(55)),const(size.ground.front)
ignorehitpause = 1
;persistent =

[State -3, 乱数]
Type=VarSet
Trigger1 = !Ishelper
var(0) = Random
Ignorehitpause=1

[State -3, 時間]
Type=VarSet
Trigger1 = !Ishelper
fvar(30) = (GameTime*pi)+Var(0)
Ignorehitpause=1

[State -1];Black Hole
Type = ChangeState
Value = 4100
TriggerAll = (Var(59) > 0) && (Alive) && (RoundState = 2)  && (!IsHelper) && (Ctrl)
TriggerAll = (Var(40) > 3) && (!NumExplod(4119)) && (!NumHelper(4110))
TriggerAll = (Power >= 5000) || (Var(52) >= 5000)
TriggerAll = (P2StateType != L) && (StateType != A)
TriggerAll = (Enemynear(Var(55)),MoveType != H) || (P2MoveType != H)
Trigger1   = Random > 250 + (Life/LifeMax)*750
Trigger2   = (Life < LifeMax*0.33)

[State -1];死星
Type = ChangeState
Value = 4000
TriggerAll = (Var(59) > 0) && (Alive) && (RoundState = 2)  && (!IsHelper) && (StateType != A)
TriggerAll = (FVar(2)>=1000) && (NumTarget)
Trigger1 = (Enemynear(Var(55)),Life > 250*FVar(10))
Trigger1 = Stateno = [200,420]
Trigger1 = Stateno !=  240
Trigger1 = MoveContact

[State -1];槍雨
Type = ChangeState
Value = 3300
TriggerAll = (Var(59) > 0) && (Alive) && (RoundState = 2) && (!IsHelper) && (Ctrl)
TriggerAll = (P2StateType != L) && (StateType != A)
TriggerAll = (Power >= 4500) || (Var(52) >= 4500)
TriggerAll = (!NumExplod(3345)) && (!NumHelper(3310))
Trigger1 = (Enemynear(Var(55)),MoveType != H) || (P2MoveType != H)
Trigger1 = Random < 149

[State -1];超新星
Type = ChangeState
Value = 3100
TriggerAll = (Var(59) > 0) && (Alive) && (RoundState = 2)  && (!IsHelper) && (StateType = A)
TriggerAll = (Fvar(4) = [150,240]) && (P2BodyDist Y = [-60,0])
TriggerAll = Stateno != 3100
TriggerAll = (Power >= 2000) || (Var(52) >= 2000)
Trigger1 = Ctrl
Trigger1 = (Enemynear(Var(55)),MoveType = A) && (Enemynear(Var(55)),StateNo = [2000,4999])

[State -1];從地上超新星
Type = ChangeState
Value = 3115
TriggerAll = (Var(59) > 0) && (Alive) && (RoundState = 2) && (!IsHelper)
TriggerAll = (P2StateType != L) && (StateType != A)
TriggerAll = (Enemynear(Var(55)),MoveType = H); && (Enemynear(Var(55)),StateNo = [4917,4918])
TriggerAll = (Power >= 1000) || (Var(52) >= 1000)
Trigger1 = Stateno = [1200,1210]
Trigger1 = Animelemtime(12) > 0

[State -1];貫心
Type = ChangeState
Value = 3400
TriggerAll = (Var(59) > 0) && (Alive) && (RoundState = 2) && (!IsHelper)
TriggerAll = (Var(40) > 1)
TriggerAll = (P2StateType != L) && (StateType != A)
TriggerAll = (Power >= 1000) || (Var(52) >= 1000)
TriggerAll = (Var(6) != P2StateNo)
TriggerAll = (!NumExplod(3419))
Trigger1 = EnemyNear(Var(55)),Stateno = [200,1999]
Trigger1 = (Enemynear(Var(55)),MoveType = A) && (Enemynear(Var(55)),StateType != A) && (Enemynear(Var(55)),Vel X >= 0)
Trigger1 = (Enemynear(Var(55)),Life) < ((Enemynear(Var(55)),LifeMax*0.25)*FVar(11))
Trigger1 = (Fvar(4) = [0,165]) && (P2BodyDist Y = [-90,0])
Trigger1 = (Ctrl) && (Random < 249)
Trigger2 = (Stateno = 260) && (MoveContact)
Trigger2 = (Target,Life) < ((Target,LifeMax*0.25)*FVar(11))
Trigger3 = EnemyNear(Var(55)),MoveType = H
Trigger3 = (EnemyNear(Var(55)),Stateno = 812) || (EnemyNear(Var(55)),Stateno = [4917,4918]) || (Var(8) = 4)
Trigger3 = (Target,Life) < ((Target,LifeMax*0.25)*FVar(11))
Trigger3 = (Ctrl) && (Random < 249) && (Var(40) > 2)
Trigger3 = NumTarget

[State -1];大迴旋
Type = ChangeState
Value = 3500
TriggerAll = (Var(59) > 0) && (Alive) && (RoundState = 2) && (!IsHelper)
TriggerAll = (Var(40) > 2)
TriggerAll = (P2StateType != L) && (StateType != A)
TriggerAll = (Power >= 1000) || (Var(52) >= 1000)
TriggerAll = (Fvar(4) = [0,200]) && (P2BodyDist Y = [-140,0])
TriggerAll = (!NumExplod(3519))
Trigger1 = EnemyNear(Var(55)),Stateno = [200,1999]
Trigger1 = (Enemynear(Var(55)),MoveType = A) && (Enemynear(Var(55)),StateType != A) && (Enemynear(Var(55)),Vel X >= 0)
Trigger1 = (Ctrl) && (Random < 249)
Trigger2 = EnemyNear(Var(55)),Stateno = [0,1999]
Trigger2 = (Enemynear(Var(55)),MoveType = I) && (Enemynear(Var(55)),StateType != A) && (Enemynear(Var(55)),Vel X >= 0)
Trigger2 = (Ctrl) && (Random < 49)

;---------------------------------------------------------------------------
; 無双乱舞
[State -1]
Type = ChangeState
Value = 3200
TriggerAll = (Var(59) > 0) && (Alive) && (RoundState = 2) && (!IsHelper)
TriggerAll = (P2StateType != L) && (StateType != A)
TriggerAll = (Power >= 1500) && (Var(40) > 1) || (Var(52) >= 1500) && (Var(40) > 1) || (Power >= 2000) || (Var(52) >= 2000)
Trigger1   = (Enemynear,HitDefAttr = SCA,AA,AT,AP)
Trigger1   = P2bodydist X - Enemynear,Vel X * 6 = [-100,75]
Trigger1   = Enemynear,Vel Y <= 0
Trigger1   = Random > 750 + (Life/LifeMax)*150
Trigger1   = ((Ctrl || StateNo = [21,22]))
Trigger2   = (P2BodyDist Y = [-60,0]) && (NumTarget)
Trigger2   = (Enemynear(Var(55)),StateNo != [4915,4916]) || (P2StateNo != [4915,4916])
Trigger2   = (Stateno = 1100 && FrontEdgeBodyDist < 80)
Trigger2   = MoveContact

;---------------------------------------------------------------------------
[State -1];大劈落
Type = ChangeState
Value = 270
TriggerAll = (Var(59) > 0) && (Alive) && (RoundState = 2)  && (!IsHelper) && (StateType != A)
TriggerAll = (Stateno != 100) && (Stateno != 270)
TriggerAll = (Power >= 1000) || (Var(52) >= 1000)
Trigger1 = (Ctrl || StateNo = [21,22])
Trigger1 = (Var(48) > 1) || (Random < 150 && Var(48) = [0,1])
Trigger1 = (Enemynear(Var(55)),MoveType = A) || (P2MoveType = A)
Trigger1 = (P2BodyDist X = [160,320]) && (P2BodyDist Y = [-10,10])
Trigger1 = (Power >= 4000) || (Var(52) >= 4000)
Trigger2 = (Stateno = 1100 && MoveContact)
Trigger2 = FrontEdgeBodyDist > 100
Trigger3 = Var(8) = 3
Trigger3 = EnemyNear(Var(55)),MoveType = A

;---------------------------------------------------------------------------
[State -1];槍投射
Type = ChangeState
Value = 1250
TriggerAll = (Var(59) > 0) && (Alive) && (RoundState = 2) && (!IsHelper) && ((Ctrl || StateNo = [21,22]))
TriggerAll = (StateType != A)
TriggerAll = (Stateno != 100) && (Stateno != 1250)
TriggerAll = !NumHelper(1260) && !NumHelper(1264)
Trigger1 = (Fvar(4) = [200,250])
Trigger1 = Random < 50+(20*Var(59))
Trigger1 = (Enemynear(Var(55)),MoveType = I)
Trigger2 = (Fvar(4) = [150,250])
Trigger2 = ((P2StateType = L) && (P2StateNo = [5100,5110]))
Trigger3 = Var(8) = 3
Trigger3 = EnemyNear(Var(55)),MoveType = A

[State -1, 1110];連續突刺
Type = ChangeState
Value = 1110
TriggerAll = (Var(59) > 0) && (Alive) && (RoundState = 2) && (!IsHelper)
TriggerAll = (P2StateType != L) && (StateType != A)
TriggerAll = (Stateno != 1110) && (P2BodyDist Y = [-30,10])
Trigger1 = (Fvar(4) = [240,280])
Trigger1 = NumHelper(1260) || Random > 949
Trigger1 = Stateno = 100
Trigger2 = (EnemyNear,MoveType = H) || (P2MoveType = H)
Trigger2 = (Fvar(4) = [0,280])
Trigger2 = NumHelper(3310)
Trigger2 = Ctrl

;---------------------------------------------------------------------------
[State -1];雙槍突刺+甩開
Type = ChangeState
Value = 240
TriggerAll = (Var(59) > 0) && (Alive) && (RoundState = 2) && (!IsHelper)
TriggerAll = (P2StateType != L) && (StateType != A) && (Stateno != 240)
Trigger1 = Stateno = 1110
Trigger1 = MoveContact
Trigger1 = AnimElemTime(11) >= 1

;---------------------------------------------------------------------------
[State -1, 1200];投槍較下方（直投）
Type = ChangeState
Value = 1200
TriggerAll = (Var(59) > 0) && (Alive) && (RoundState = 2) && (!IsHelper)
TriggerAll = (P2StateType != L) && (StateType != A)
TriggerAll = P2StateNo != [5070,5140]
TriggerAll = (Stateno != 100) && (Stateno != 1200)
TriggerAll = !NumHelper(1205)
Trigger1 = Stateno =  240
Trigger1 = Animelemtime(15) > 0
;Trigger2 = (P2BodyDist Y = [-100,0])

;---------------------------------------------------------------------------
[State -1, 200];站立A
Type = ChangeState
Value = 200
TriggerAll = (Var(59) > 0) && (Alive) && (RoundState = 2) && (!IsHelper) && ((Ctrl || StateNo = [21,22]))
TriggerAll = (P2StateType != L) && (StateType != A)
TriggerAll = P2StateNo != [5070,5140]
TriggerAll = (Stateno != 100) && (Stateno != 200)
TriggerAll = (Fvar(4) = [0,60]) && (P2BodyDist Y = [-50,10])
Trigger1   = (Enemynear(Var(55)),MoveType = A)
Trigger1   = (Enemynear(Var(55)),StateTime < 6) || (Enemynear(Var(55)),AnimTime = [-10,-6])
Trigger2   = (Enemynear(Var(55)),MoveType = I)
Trigger2   = Random < 250
Trigger3   = Var(8) = 1 || Var(8) = 5
Trigger4   = NumTarget(600)
Trigger5   = (Enemynear(Var(55)),MoveType = H) && (Enemynear(Var(55)),StateNo != [120,159])
Trigger5   = (Enemynear(Var(55)),StateType != A)

;---------------------------------------------------------------------------
[State -1, 400];下脚
Type = ChangeState
Value = 400
TriggerAll = (Var(59) > 0) && (Alive) && (RoundState = 2) && (!IsHelper) && ((Ctrl || StateNo = [21,22]))
TriggerAll = (P2StateType != L) && (StateType != A)
TriggerAll = P2StateNo != [5070,5140]
TriggerAll = (Stateno != 100) && (Stateno != 400)
TriggerAll = (Fvar(4) = [0,100]) && (P2BodyDist Y = [-30,10])
Trigger1   = (Enemynear(Var(55)),MoveType = A)
Trigger1   = (Enemynear(Var(55)),StateTime < 6) || (Enemynear(Var(55)),AnimTime = [-10,-6])
Trigger2   = (Enemynear(Var(55)),MoveType = I)
Trigger2   = (Enemynear(Var(55)),AnimTime = [-10,-6])
Trigger2   = Random < 49
Trigger3   = (PrevStateNo = 701) && (Enemynear(Var(55)),MoveType = H);(Enemynear(Var(55)),PrevStateNo = 710) && (Enemynear(Var(55)),MoveType = H)
Trigger4   = (P2StateNo = 130) 

[State -1, Jump Cancel - in Ground];小跳輕攻擊
Type = ChangeState
TriggerAll = (Var(59) > 0) && (Alive) && !IsHelper
TriggerAll = (RoundState = 2) && (StateType != A)
TriggerAll = ((Ctrl || StateNo = [21,22]) || Stateno=100) 
TriggerAll = (Fvar(4) = [50,130])
Trigger1   = (EnemyNear(Var(55)),StateType = C) && (EnemyNear(Var(55)),MoveType = A)
Trigger2   = P2Stateno = 131 || EnemyNear(Var(55)),Stateno = 131
Trigger3   = Stateno = 400
Trigger3   = (MoveGuarded = 1)
Value = 38

[State -1, Jump Cancel - in Ground];小跳輕攻擊
Type = ChangeState
TriggerAll = (Var(59) > 0) && (Alive) && !IsHelper
TriggerAll = (RoundState = 2) && (StateType != A)
TriggerAll = (Fvar(4) = [0,130])
Trigger1   = Stateno = 400
Trigger1   = (MoveGuarded = 1)
Value = 38

;---------------------------------------------------------------------------
[State -1, 210];橫踢
Type = ChangeState
Value = 210
TriggerAll = (Var(59) > 0) && (Alive) && (RoundState = 2) && (!IsHelper)
TriggerAll = (P2StateType != L) && (StateType != A)
TriggerAll = (P2StateNo != [5070,5140]) && (Stateno != 210)
Trigger1 = (Stateno = 100)
Trigger1 = (Fvar(4) = [0,125]) && (P2BodyDist Y = [-40,10])
Trigger2 = Stateno = 200
Trigger2 = MoveContact

[State -1, 420];上踢
Type = ChangeState
Value = 420
TriggerAll = (Var(59) > 0) && (Alive) && (RoundState = 2) && (!IsHelper)
TriggerAll = (P2StateType != L) && (StateType != A)
TriggerAll = (P2StateNo != [5070,5140])
TriggerAll = (Stateno != 100) && (Stateno != 420)
Trigger1 = (Stateno = 210) && (AnimElemTime(5) >= 1)
Trigger1 = MoveContact

;---------------------------------------------------------------------------
[State -1, 230];橫棍
Type = ChangeState
Value = 230
TriggerAll = (Var(59) > 0) && (Alive) && (RoundState = 2) && (!IsHelper) && (Ctrl || StateNo = [21,22])
TriggerAll = (P2StateType != L) && (StateType != A) && (Enemynear(Var(55)),StateType != A)
TriggerAll = P2StateNo != [5070,5140]
TriggerAll = (Stateno != 100) && (Stateno != 230)
TriggerAll = (Fvar(4) = [50,135]) && (P2BodyDist Y = [-30,10])
Trigger1   = Random < 199
Trigger1   = (Enemynear(Var(55)),PrevStateNo != 710) && (Enemynear(Var(55)),MoveType = H)
Trigger1   = (Enemynear(Var(55)),StateNo != [120,155])
Trigger2   = (Enemynear(Var(55)),MoveType = I)
Trigger2   = (Enemynear(Var(55)),AnimTime = [-12,-9])
Trigger2   = Random < 199
Trigger2   = Var(48) > 2
;---------------------------------------------------------------------------
[State -1, 260];迴旋槍
Type = ChangeState
Value = 260
TriggerAll = (Var(59) > 0) && (Alive) && (RoundState = 2) && (!IsHelper)
TriggerAll = (P2StateNo != [5070,5140]) && (StateType != A)
TriggerAll = (Stateno != 100) && (Stateno != 260)
Trigger1 = Stateno = 230
Trigger1 = MoveContact
Trigger2 = (Ctrl || StateNo = [21,22])
Trigger2 = (Random < 50)
Trigger2 = (Fvar(4) = [160,190]) && (P2BodyDist Y = [-110,10])
Trigger3 = (Ctrl || StateNo = [21,22])
Trigger3 = (Enemynear(Var(55)),MoveType = H) && (Enemynear(Var(55)),StateNo = [4917,4918])
Trigger3 = (Fvar(4) = [100,190]) && (P2BodyDist Y = [-150,-20]) && (Enemynear(Var(55)),Vel Y >= 0)

[State -1, 1100];強力刺擊
Type = ChangeState
Value = 1100
TriggerAll = (Var(59) > 0) && (Alive) && (RoundState = 2) && (!IsHelper)
TriggerAll = (P2StateNo != [5070,5140]) && (StateType != A)
TriggerAll = (Stateno != 100) && (Stateno != 1100)
TriggerAll = (P2StateType != L)
Trigger1 = (Ctrl || StateNo = [21,22])
Trigger1 = (Enemynear(Var(55)),StateType = A) && (Enemynear(Var(55)),MoveType = H)
Trigger1 = (Fvar(4) = [75,220]) && (P2BodyDist Y = [-150,-70]) && (Enemynear(Var(55)),Vel Y > 0)
Trigger1 = (!NumHelper(3310))
Trigger2 = Stateno = 260
Trigger2 = MoveContact
Trigger3 = (PrevStateNo = 52) && (Var(8) = 2)
Trigger3 = (Fvar(4) = [75,220]) && (P2BodyDist Y = [-90,0])
Trigger3 = (Ctrl || StateNo = [21,22])

;---------------------------------------------------------------------------
[State -1, 410];蹲下 横斩
Type = ChangeState
Value = 410
TriggerAll = (Var(59) > 0) && (Alive) && (RoundState = 2) && (!IsHelper) && (StateType != A)
TriggerAll = (Stateno != 100) && (Stateno != 410)
Trigger1 = Stateno = 400
Trigger1 = MoveContact

;-------------------- ;-------------------- ;--------------------
[State -1, 1300];搓地
Type = ChangeState
Value = 1300
TriggerAll = (Var(59) > 0) && (Alive) && (RoundState = 2) && (!IsHelper) && (StateType != A)
TriggerAll = (Stateno != 100) && (Stateno != 1300)
Trigger1 = (Stateno = 410) || (Stateno = 1100 && FrontEdgeBodyDist < 100)
Trigger1 = MoveContact

;---------------------------------------------------------------------------
[State -1, 600];空中 A
Type = ChangeState
Value = 600
TriggerAll = (Var(59) > 0) && (Alive) && (!IsHelper);;;;;;;;;;;;;;;;;
TriggerAll = (RoundState = 2) && (StateType = A)
Trigger1 = (PrevStateNo = 38) && (StateNo = 50)

;---------------------------------------------------------------------------
[State -1, 610];空中 B
Type = ChangeState
Value = 610
TriggerAll = (Var(59) > 0) && (Alive) && (RoundState = 2)  && (!IsHelper) && (StateType = A)
Trigger1 = (P2StateType != L) && (Fvar(4) + (Vel X*10) = [0,116]) && (P2BodyDist Y = [-60,60])
Trigger1 = (Ctrl || (Stateno = 600 && MoveContact)) && (Var(16) > 0)
Trigger2 = Stateno != 600
Trigger2 = (P2StateType != L) && (Fvar(4) + (Vel X*10) = [0,116]) && (P2BodyDist Y = [-60,75])
Trigger2 = Ctrl
Trigger3 = (P2StateType != L) && (Fvar(4) = [-20,106]) && (P2MoveType = H)
Trigger3 = Ctrl
;Trigger3 = PrevStateNo = 37
;Trigger3 = Ctrl

;---------------------------------------------------------------------------
[State -1, 620];空中 C
Type = ChangeState
Value = 620
TriggerAll = (Var(59) > 0) && (Alive) && (RoundState = 2)  && (!IsHelper) && (StateType = A)
Trigger1 = (P2StateType != L) && (Fvar(4) + (Enemynear(Var(55)),Vel X*15) = [10,111]) && (P2BodyDist Y = [-60,90])
Trigger1 = (EnemyNear(Var(55)),StateType != A)
Trigger1 = (Ctrl || (Stateno = 600 && MoveContact)) && (Var(16) > 0)
Trigger2 = Stateno = 610
Trigger2 = MoveContact

[State -1, 650];空中 2c
Type = ChangeState
Value = 650
TriggerAll = (Var(59) > 0) && (Alive) && (RoundState = 2)  && (!IsHelper) && (StateType = A)
TriggerAll = !NumHelper(1205)
Trigger1 = Ctrl
Trigger1 = (P2StateType != L) && (Fvar(4) + (Enemynear(Var(55)),Vel X*15) = [10,111]) && (P2BodyDist Y = [100,150])
Trigger1 = (EnemyNear(Var(55)),StateType != A)
Trigger2 = Stateno = 620
Trigger2 = MoveContact

;----------------------------------------------------------------------
;-----------------------------------------通常投げ
[State -1, 800]
Type = ChangeState
Value = 800
TriggerAll = (Var(59) > 0) && (Alive) && !IsHelper
TriggerAll = (RoundState = 2) && (StateType != A)
TriggerAll = (P2StateType != A) && (P2MoveType != H)
TriggerAll = (P2StateType != L) && (Fvar(4) = [0,70]) && (P2BodyDist Y = [-50,0])
Trigger1   = ((Ctrl || StateNo = [21,22])) && !(Inguarddist)

[State -1, 700]
Type = ChangeState
TriggerAll = (Var(59) > 0) && (Alive) && !IsHelper
TriggerAll = Random<100 || Life<300 || EnemyNear,Stateno>=2000
TriggerAll = (RoundState = 2) && StateType != A && (Alive)
TriggerAll = (StateType != A) && ((Ctrl || StateNo = [21,22]) || Stateno=100)
TriggerAll = (Fvar(4) = [-75,135])
TriggerAll = EnemyNear,MoveType=A && (Inguarddist || Random<50)
TriggerAll = !(EnemyNear,AnimTime=[-2,0])
Trigger1   = EnemyNear,AnimTime > 0
Trigger1   = EnemyNear,HitDefAttr=SCA,AA,AT || (EnemyNear,Time>5 && !EnemyNear,HitDefAttr=SCA,AP && EnemyNear,numhelper<7 && EnemyNear,numproj<2)
Trigger1   = (EnemyNear,StateType=A && EnemyNear,Time>5) || (EnemyNear,StateType!=A && Abs(EnemyNear,vel X)+Abs(EnemyNear,vel Y)>5)
Trigger2   = EnemyNear,AnimTime<=0
Trigger2   = EnemyNear,HitDefAttr=SCA,AA,AT
Trigger2   = EnemyNear,Time < (0.45+0.15*((EnemyNear,Time-EnemyNear,AnimTime)<18))*(EnemyNear,Time-EnemyNear,AnimTime)
Value      = 700
IgnoreHitPause = 1

;-| ガードキャンセル |----------------------------------
[State -1, 750]
Type = ChangeState
TriggerAll = (Var(59) > 0) && (Alive) && (!IsHelper)
TriggerAll = (Var(18) >= 25) || (Life < 300)
TriggerAll = (Fvar(4) = [0,80])
TriggerAll = (Power >= 2000 || Var(52) >= 2000 || Var(40) > 1)
Trigger1   = StateNo = 151 || StateNo = 153 || StateNo = 155
Trigger2   = StateNo = 150 || StateNo = 152 || StateNo = 154
Trigger2   = Time > 0
Trigger3   = StateNo = [130, 132]
Trigger3   = PrevStateNo = [150, 155]
Trigger4   = StateNo = 140
Trigger4   = PrevStateNo = [150, 155]
Value = 750

[State -1, 760]
Type = ChangeState
TriggerAll = (Var(59) > 0) && (Alive) && (!IsHelper)
TriggerAll = (Power >= 1000 || Var(52) >= 1000 || Var(40) > 1)
TriggerAll = Var(8) = 3 || (Power >= 3500 || Var(52) >= 3500)
TriggerAll = EnemyNear(Var(55)),MoveType = A
TriggerAll = (Fvar(4) > 200)
Trigger1   = StateNo = 151 || StateNo = 153 || StateNo = 155
Trigger2   = StateNo = 150 || StateNo = 152 || StateNo = 154
Trigger2   = Time > 0
Trigger3   = StateNo = [130, 132]
Trigger3   = PrevStateNo = [150, 155]
Trigger4   = StateNo = 140
Trigger4   = PrevStateNo = [150, 155]
Value = 760

; 喰らい抜け
[State -1, 790]
Type = SelfState
Value = 790
TriggerAll = (Var(59) > 0) && (Alive) && (!IsHelper) && (RoundState = 2)
TriggerAll = (Var(58) > 0) && (StateNo = [5000,5099]) 
Trigger1   = NumExplod(795)
Trigger1   = (Power >= 2000) || (Var(52) >= 2000) || (Life < 100 && (Power >= 1000 || Var(52) >= 1000))
Trigger1   = (StateTime > 1) || (Var(58) > 1) || (GetHitVar(Damage) && Var(40) > 1 && Var(58) > 0)
Trigger2   = GetHitVar(Damage) > LifeMax*0.7
Trigger2   = (PrevStateNo = [120,155])
Trigger2   = (Power >= 1000) || (Var(52) >= 1000)

;-| ハイジャンプ |----------------------------------------------------------
[State -1, Run Fwd]
Type = ChangeState
Value = 720
TriggerAll = (Var(59) > 0) && (Alive)
TriggerAll = (Var(40) > 1)
TriggerAll = (RoundState = 2) && (StateType != A)
TriggerAll = (Stateno != [100,101]) && (Stateno != 105)
TriggerAll = (Ctrl || StateNo = [21,22])
Trigger1 = (Enemynear(Var(55)),MoveType = A) || (P2MoveType = A) || (Inguarddist)
Trigger1 = (P2BodyDist X = [160,320])
Trigger2 = Var(7) > 180
Trigger2 = EnemyNear(Var(55)),MoveType = A

[State -1, Jump Cancel - in Ground]      ;AI jump 测试用    大跳
Type = ChangeState
TriggerAll = (Var(59) > 0) && (Alive) && !IsHelper
TriggerAll = (RoundState = 2) && (StateType != A)
Trigger1 = Stateno = 420
Trigger1 = (MoveHit = 1) && (NumTarget)
Trigger2 = (Ctrl || StateNo = [21,22])
Trigger2 = EnemyNear(Var(55)),MoveType = H
Trigger2 = (EnemyNear(Var(55)),Stateno = 812) || (EnemyNear(Var(55)),Stateno = [4917,4918]) || (Var(8) = 4) || (NumHelper(3310))
Trigger2 = (Fvar(4) = [50,150]) || (FrontEdgeBodyDist < 125)
Trigger3 = Var(7) > 180
Trigger3 = EnemyNear(Var(55)),MoveType = A
Trigger3 = (Ctrl || StateNo = [21,22])
Value = 37

[State -1, Jump Cancel - in Ground]      ;AI jump 测试用   跳劈
Type = ChangeState
TriggerAll = (Var(59) > 0) && (Alive) && !IsHelper
TriggerAll = (RoundState = 2) && (StateType != A)
Trigger1 = (Stateno = 1300) && (AnimElemTime(7) >= 0)
Value = 34

;---------------------------------------------------------------------------
[State -1, 1210];投槍較上方
Type = ChangeState
Value = 1210
TriggerAll = (Var(59) > 0) && (Alive) && (RoundState = 2) && (!IsHelper) && (Ctrl || StateNo = [21,22])
TriggerAll = (P2StateType != L) && (StateType != A)
TriggerAll = P2StateNo != [5070,5140]
TriggerAll = !NumHelper(1206)
Trigger1   = (Enemynear(Var(55)),StateType = A) && (Enemynear(Var(55)),MoveType != H)
Trigger1   = (Enemynear(Var(55)),Time = [0,5]) && (Enemynear(Var(55)),Vel Y = [-1,1])
Trigger1   = (Fvar(4) = [150,240]) && (P2BodyDist Y = [-175,-75])
Trigger2   = EnemyNear(Var(55)),MoveType = H
Trigger2   = (EnemyNear(Var(55)),Stateno = 812) || (EnemyNear(Var(55)),Stateno = [4917,4918])
Trigger2   = (PrevStateNo = 806) || (Var(8) = 4)

;-| ダッシュ |------------------------------------
[State -3, Dash]; ダッシュ
Type       = ChangeState
Value      = 100
TriggerAll = (Var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType != A)
TriggerAll = (Stateno != [100,101]) && (Stateno != 105)
TriggerAll = (P2BodyDist X > 15)
Trigger1   = (P2MoveType = I)
Trigger1   = ((Ctrl || StateNo = [21,22])) && (Random < 169) && (P2BodyDist X = [160,280])
Trigger2   = Stateno = 1250
Trigger2   = AnimelemTime(12) > 0
Trigger3   = (EnemyNear, Anim = 5300)
Trigger3   = P2MoveType = H
Trigger3   = (P2BodyDist X >= 0)
Trigger3   = (Ctrl || StateNo = [21,22]) && (Random >= 500)
Trigger4   = P2bodydist X > 120 && ((Ctrl || StateNo = [21,22]))
Trigger4   = EnemyNear,MoveType!=H && EnemyNear,Stateno!=[5000,5210]
Trigger4   = EnemyNear,Stateno>=200 && EnemyNear,Ctrl=0 && !Inguarddist
Trigger4   = (EnemyNear,Stateno<2000 && EnemyNear,AnimTime<-10) || (EnemyNear,Stateno>=2000 && EnemyNear,Stateno%10)
Trigger5   = EnemyNear,Vel X*EnemyNear,Facing*Facing<0
Trigger5   = EnemyNear,P2Dist x>0 && P2Dist x>0
Trigger5   = EnemyNear,StateType=A
Trigger5   = P2bodydist x<50
Trigger5   = (Ctrl || StateNo = [21,22]) && (Random < 50)
Trigger6   = (FVar(4) > 180) || (P2BodyDist X > 150)
Trigger6   = (EnemyNear,StateType = L) || (P2StateType = L)
Trigger6   = Random < 100*Var(59)
Trigger6   = (Ctrl || StateNo = [21,22])
Trigger6   = (P2BodyDist X > 100)
Trigger7   = (EnemyNear,MoveType = H) || (P2MoveType = H)
Trigger7   = (EnemyNear,StateNo != [120,159]) || (P2StateNo != [120,159])
Trigger7   = (FVar(4) > 180) || (P2BodyDist X > 150)
Trigger7   = NumHelper(3310) || (EnemyNear,StateNo = 761) || (P2StateNo = 761)
Trigger7   = (Ctrl || StateNo = [21,22])

[State -3, Dash]; ダッシュ
Type       = ChangeState
Value      = 100
TriggerAll = (Var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType != A)
TriggerAll = (Stateno != [100,101]) && (Stateno != 105)
Trigger1   = Stateno = 260
Trigger1   = (AnimElemTime(6) >= 0) && (!NumTarget)
Trigger1   = (Fvar(4) < 0)
Trigger2   = Stateno = 420
Trigger2   = (AnimElemTime(8) >= 0) && (!NumTarget)
Trigger2   = (Fvar(4) < 0)

[State -3, Backstep]; バクステ
Type       = ChangeState
Value      = 105
TriggerAll = (Var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType != A)
TriggerAll = (Stateno != 105)
TriggerAll = ((Ctrl || StateNo = [21,22]) || Stateno=100) && (P2BodyDist X > 0)
TriggerAll = EnemyNear,Stateno >= 2000 || P2bodydist x<50
Trigger1   = (Random < 150)
Trigger1   = (P2MoveType = A)
Trigger1   = BackEdgeBodyDist >= 20
Trigger2   = (var(59) > 1)
Trigger2   = (Random < 150*(Var(59)-1))
Trigger2   = (P2MoveType = A)
Trigger2   = BackEdgeBodyDist >= 20
Trigger2   = (EnemyNear(0),Time > 45)
Trigger2   = (P2BodyDist X = [0,75])
Trigger3   = (var(59) > 1) && (Alive)
Trigger3   = (P2StateType = L) && (P2BodyDist X = [0,75]) && (P2BodyDist Y >= -10)
Trigger3   = BackEdgeBodyDist >= 50

[State -3, Backstep]; バクステ
Type       = ChangeState
Value      = 105
TriggerAll = (Var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType != A)
TriggerAll = (Stateno != 100) && (Stateno != 105)
Trigger1   = Stateno = 420
Trigger1   = (MoveGuarded = 1) || (AnimElemTime(8) >= 0) && (!NumTarget)
Trigger2   = Stateno = 230
Trigger2   = (EnemyNear,MoveType = A && EnemyNear,AnimTime<-14)
Trigger3   = Stateno = 260
Trigger3   = (AnimElemTime(6) >= 0) && (!NumTarget)
Trigger4   = (Stateno = 800 && AnimElemTime(6) >= 0)


[State -3, Dash(Air)]; 空中ダッシュ
Type       = ChangeState
Value      = 110
TriggerAll = (Var(59) > 0) && (Alive) && (RoundState = 2) && (!IsHelper)
TriggerAll = (StateType = A) && (Pos Y < -50) && (Ctrl)
TriggerAll = (Stateno != 110) && (Stateno != 115)
Trigger1   = (P2BodyDist X = [100,180])

[State -3, BackDash(Air)]; 空中バクステ
Type       = ChangeState
Value      = 115
TriggerAll = (Var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType = A)
TriggerAll = (Stateno != 110) && (Stateno != 115)
TriggerAll = (P2BodyDist X = [0,100])
Trigger1   = (Ctrl || Stateno=100) && (P2MoveType = A) 
Trigger1   = BackEdgeBodyDist >= 20

;-| ガード |----------------------------------------------------------------
[State -1, Run Fwd]
Type = ChangeState
Value = 721
TriggerAll = (Var(59) > 0) && (Alive)
TriggerAll = (Var(40) > 2)
TriggerAll = (RoundState = 2) && (StateType != A)
TriggerAll = (Stateno != [100,101]) && (Stateno != 105)
TriggerAll = (Ctrl || StateNo = [21,22])
Trigger1   = (InGuardDist)
Trigger2   = (P2MoveType = A)

[State -3, 4]; ガード
Type       = ChangeState
Value      = 120
TriggerAll = (Var(59) > 0) && (Alive)
TriggerAll = Var(40) = [0,2]
TriggerAll = (RoundState = 2); && (StateType != A)
TriggerAll = (Ctrl || StateNo = [21,22]) && (Stateno != [100,155])
Trigger1   = (Inguarddist) && (Random < 249)
Trigger2   = (P2MoveType = A) && (Random < 249)

[State -3,]
Type       = ChangeState
Value      = 21
Ctrl       = 1
TriggerAll = Var(59) > 0
TriggerAll = RoundState = 2 && Life > 0
TriggerAll = Ctrl || Stateno = 22
TriggerAll = StateNo != [100,116]
TriggerAll = !(StateType = A || StateType = L)
TriggerAll = EnemyNear(Var(55)),Stateno != [5120,5300)
TriggerAll = EnemyNear(Var(55)),StateType != L
TriggerAll = Abs(EnemyNear(Var(55)),Pos X - Pos X) > 100
TriggerAll = EnemyNear(Var(55)),MoveType = I || EnemyNear(Var(55)),MoveType = A && !Inguarddist
Trigger1   = Random <= Var(59) * 110

[State -3,]
Type       = ChangeState
Value      = 22
Ctrl       = 1
TriggerAll = Var(59) > 0
TriggerAll = RoundState = 2 && Life > 0
TriggerAll = Ctrl || Stateno = 21
TriggerAll = StateNo != [100,116]
TriggerAll = !(StateType = A || StateType = L)
TriggerAll = EnemyNear(Var(55)),Stateno != [5120,5300)
TriggerAll = EnemyNear(Var(55)),StateType != L
TriggerAll = Abs(EnemyNear(Var(55)),Pos X - Pos X) < 70
TriggerAll = EnemyNear(Var(55)),MoveType = I || EnemyNear(Var(55)),MoveType = A && !Inguarddist
Trigger1   = Random <= Var(59) * 110

