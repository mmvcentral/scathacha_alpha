[Statedef 0]
Type = S
Physics = S
Sprpriority = 0

[State 0, 消除帮助物体]
Type=changeState
Trigger1=ishelper ;+(name!="Oire_Type_A")
Value=6919
Ignorehitpause=1

[State -2]                ;开幕无敌，防止对方偷跑
Type = Nothitby
Trigger1 = Ctrl = 0 ; || 1
Value = SCA

[State 0, PosSet]          ;防止 站在空中
Type = PosSet
Trigger1 = Pos Y != 0
y = 0
;Ignorehitpause =
;Persistent =

[State 0, 1]
Type = ChangeAnim
Trigger1 = Anim != 0 && Anim != 5
Trigger2 = Anim = 5 && AnimTime = 0 ;Turn Anim over
Value = 0

[State 0, 2]
Type = VelSet
Trigger1 = Time = 0
y = 0

[State 0, 3] ;Stop moving if low Velocity or 4 ticks pass
Type = VelSet
Trigger1 = abs(Vel x) < 2
Trigger2 = Time = 4
x = 0

[State 0, 4] ;Are you dead?
Type = ChangeState
Trigger1 = !alive
Value = 5050

;---------------------------------------------------------------------------
; Stand to Crouch
[Statedef 10]
Type    = C
Physics = C
Anim = 10
;facep2 = 1


[State 10, 1]
Type = VelMul
Trigger1 = Time = 0
x = .75


[State 5201, 1] ;Turn if not facing opponent
Type = Turn
Trigger1 = Time = 0
Trigger1 = p2dist X < -5


[State 10, 2]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 11

;---------------------------------------------------------------------------
; Crouching
[Statedef 11]
Type    = C
Physics = C
;Anim = 11      ; +2*(Anim = 10)
Sprpriority = 0

[State a]
Type = angledraw
Trigger1 = 0;1
scale = 0.5,0.5


[State 11, 1] ;
Type = ChangeAnim
Trigger1 = Time = 0
Trigger1 = Anim != 11   &&  Anim != 13    &&  Anim != 6

Trigger1 = prevStateno = 10
;Trigger1 = Anim = 6 && AnimTime = 0
Value = 13                 ;头发落下动画


[State 11, 1] ;
Type = ChangeAnim
Trigger1 = Time = 0
Trigger1 = Anim != 11   &&  Anim != 13    &&  Anim != 6
;Trigger1 = Anim = 6 && AnimTime = 0
Value = 11



[State 11, 1] ;Change from turning Animation
Type = ChangeAnim
Trigger1 = Anim = 6 && AnimTime = 0
Value = 11

;---------------------------------------------------------------------------
; Crouch to Stand
[Statedef 12]
Type    = S
Physics = S
Anim = 12

[State 12, 1]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0

;---------------------------------------------------------------------------
; Walk
[Statedef 20]
Type    = S
Physics = S
Sprpriority = 0

[State 0, PosSet]          ;防止 站在空中
Type = PosSet
Trigger1 = Time = 0
Trigger1 = Pos Y != [-5,5]
y = 0
Ignorehitpause = 1
;Persistent =

[State 00]
Type = PlaySnd
Trigger1 = Anim = 20
Trigger1 = AnimElem = 4  || AnimElem = 9
Value = 8000, 0
;Loop = 1
Channel = 1

[State 00]
Type = PlaySnd
Trigger1 = Anim = 21
Trigger1 = AnimElem = 4  || AnimElem = 9
Value = 8000, 0
;Loop = 1
Channel = 1

[State 20, 1]
Type = VelSet
Trigger1 = !var(59)
Trigger1 = Command = "holdfwd"
Trigger2 = var(59) >= 1
Trigger2 = RoundState = 2
x = Const(Velocity.walk.fwd.x)

[State 20, 2]
Type = VelSet
Trigger1 = !var(59)
Trigger1 = Command = "holdback"
Trigger2 = var(59) >= 1
Trigger2 = RoundState = 2
x = Const(Velocity.walk.back.x)

[State 20, 3]
Type = ChangeAnim
TriggerAll = Vel x > 0
Trigger1 = Anim != 20 && Anim != 5
Trigger2 = Anim = 5 && AnimTime = 0
Value = 20

[State 20, 4]
Type = ChangeAnim
TriggerAll = Vel x < 0
Trigger1 = Anim != 21 && Anim != 5
Trigger2 = Anim = 5 && AnimTime = 0
Value = 21

;---------------------------------------------------------------------------
;walk(AI)
[Statedef 21]
Type    = S
Physics = N
Sprpriority = 0
Ctrl = 1
VelSet = 0,0

[State 0, PosSet]          ;防止 站在空中
Type = PosSet
Trigger1 = Time = 0
Trigger1 = Pos Y != [-5,5]
y = 0
Ignorehitpause = 1

[State 00]
Type = PlaySnd
Trigger1 = Anim = 20
Trigger1 = AnimElem = 8  || AnimElem = 24
Value = 8000, 0
;Loop = 1
Channel = 1

[State 00]
Type = PlaySnd
Trigger1 = Anim = 21
Trigger1 = AnimElem = 8  || AnimElem = 24
Value = 8000, 0
;Loop = 1
Channel = 1

;------------------------控制前进 或 后退
[State 21, VelSet];AIフラグ
Type = VelSet
;TriggerAll = (Var(59) >= 1) && (RoundState = 2)
Trigger1 = 1
X = const(velocity.walk.fwd.x)

[State 21, ChangeAnim]
Type = ChangeAnim
TriggerAll = Vel X > 0
Trigger1 = Anim != 20 && Anim != 5
Trigger2 = Anim = 5 && AnimTime = 0
Value = 20

[State 21, end]
Type = ChangeState
Trigger1 = RoundState != 2
Value = 0
Ctrl = 1

[State 21, end]
Type = ChangeState
Trigger1 = InguardDist || P2MoveType = A
Trigger2 = FrontEdgeBodyDist <= 5
Trigger3 = P2MoveType = H
Value = 0
Ctrl = 1

;---------------------------------------------------------------------------
;walk(AI)    ;特例 后行  之后招球
[Statedef 22]
Type    = S
Physics = N
Sprpriority = 0
Ctrl = 1
VelSet = 0,0

[State 0, PosSet]          ;防止 站在空中
Type = PosSet
Trigger1 = Time = 0
Trigger1 = Pos Y != [-5,5]
y = 0
Ignorehitpause = 1
;Persistent =

[State 00]
Type = PlaySnd
Trigger1 = Anim = 20
Trigger1 = AnimElem = 3
Value = 8000, 0
;Loop = 1
Channel = 1

[State 00]
Type = PlaySnd
Trigger1 = Anim = 21
Trigger1 = AnimElem = 7
Value = 8000, 1
;Loop = 1
Channel = 1

;------------------------控制前进 或 后退
[State 22, VelSet];AIフラグ
Type = VelSet
;TriggerAll = (Var(59) >= 1) && (RoundState = 2)
Trigger1 = 1
X = const(velocity.walk.back.x)

[State 20, turn]
Type = Turn
Trigger1 = P2Dist X < -10

[State 22, ChangeAnim]
Type = ChangeAnim
TriggerAll = Vel X < 0
Trigger1 = Anim != 21 && Anim != 5
Trigger2 = Anim = 5 && AnimTime = 0
Value = 21

[State 22, end]
Type = ChangeState
Trigger1 = roundstate != 2
Value = 0
ctrl = 1

[State 22, end]
Type = ChangeState
Trigger1 = inguarddist || p2moveType = A
Trigger2 = BackEdgeBodyDist <= 5
Trigger3 = P2MoveType = H
trigger3 = p2bodydist x>50
Value = 0
ctrl = 1


;---------------------------------------------------------------------------
; Jump Start AI      ;【AI用起跳】  起跳方向控制

;---------------------------------------------------------------------------
;AI  【向后  小跳】

[Statedef 36]
Type    = S
Physics = S
Anim = 40
Ctrl = 0
Sprpriority = 1



[State a];转身
Type = turn
;Trigger1 = var(59) > 0
Trigger1 =  1
Trigger1 = Time = 0
Trigger1 =  (  (EnemyNear,Pos x - Pos x)*facing  )     < 0



[State 0, VarSet]      ;此变量确定跳跃类型
Type = VarSet
Trigger1 = 1
v = 16
Value = 1
Ignorehitpause = 1
;Persistent =

[State 0, VarSet]      ;此变量确定跳跃类型
Type = VarSet
Trigger1 = 1
v = 15
Value = 20
Ignorehitpause = 1
;Persistent =


[State 36, 3]          ;设置【方向】变量
Type = VarSet
Trigger1 = Time =[0,1]
sysvar(1) = -1
Ignorehitpause = 1

[State 36, 4]
Type = VelSet
Trigger1 = AnimTime = 0
x = Const(Velocity.jump.back.x)
;x = ifelse(sysvar(1)=0, Const(Velocity.jump.neu.x), ifelse(sysvar(1)=1, Const(Velocity.jump.fwd.x), Const(Velocity.jump.back.x)))
y = Const(Velocity.jump.y)



[State 36, 6]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 50
Ctrl = 0


;---------------------------------------------------------------------------
;AI  【向前  大跳】
[Statedef 37]
Type    = S
Physics = S
Anim = 40
Ctrl = 0
Sprpriority = 1



[State 0, VarSet]      ;此变量确定跳跃类型
Type = VarSet
Trigger1 = 1
v = 15
Value = 20
Ignorehitpause = 1
;Persistent =


[State 0, VarSet]      ;此变量确定跳跃类型
Type = VarSet
Trigger1 = 1
v = 16
Value = 0
Ignorehitpause = 1
;Persistent =

[State a];转身
Type = turn
;Trigger1 = var(59) > 0
Trigger1 =  1
Trigger1 = Time = 0
Trigger1 =  (  (EnemyNear,Pos x - Pos x)*facing  )     < 0

[State 37, 2]                ;设置【方向】变量
Type = VarSet
Trigger1 = Time =[0,1]
sysvar(1) = 1
Ignorehitpause = 1

[State 37, 4]
Type = VelSet
Trigger1 = AnimTime = 0
x = ifelse(sysvar(1)=0, Const(Velocity.jump.neu.x), ifelse(sysvar(1)=1, Const(Velocity.jump.fwd.x), Const(Velocity.jump.back.x)))
y = Const(Velocity.jump.y)

[State 37, 5]
Type = VelSet
Trigger1 = AnimTime = 0
Trigger1 = prevStateno = 100 ;RUN_FWD
Trigger1 = sysvar(1) = 1
x = Const(Velocity.runjump.fwd.x)



[State 37, 6]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 50
Ctrl = 0



;---------------------------------------------------------------------------
;AI用 【向前  小跳】     ;轻     for [ai]  对抗投技
[Statedef 33]
Type    = S
Physics = S
Anim = 40
Ctrl = 0
Sprpriority = 1

[State 0, NotHitBy]         ;向上时 对【投技】无敌       添加性能
Type = NotHitBy
Trigger1 = 1
Value = ,AT
Time = 1

[State 0, VarSet]      ;此变量确定跳跃类型
Type = VarSet
Trigger1 = 1
v = 16
Value = 1
Ignorehitpause = 1
;Persistent =

[State 0, VarSet]      ;此变量确定跳跃类型
Type = VarSet
Trigger1 = 1
v = 15
Value = 0;20             ;轻
Ignorehitpause = 1
;Persistent =

[State a];转身
Type = turn
;Trigger1 = var(59) > 0
Trigger1 =  1
Trigger1 = Time = 0
Trigger1 =  (  (EnemyNear,Pos x - Pos x)*facing  )     < 0

[State 39, 2]          ;设置【方向】变量
Type = VarSet
Trigger1 = Time =[0,1]
sysvar(1) = 1
Ignorehitpause = 1

[State 39, 4]
Type = VelSet
Trigger1 = AnimTime = 0
x = Const(Velocity.jump.fwd.x)     *0.01
y = Const(Velocity.jump.y)         *0.8

[State 39, 6]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 50
Ctrl = 0


;---------------------------------------------------------------------------
;AI用 【向前  小跳】     ;轻     for [ai] 或者 快捷键         力度同 38
[Statedef 34]
Type    = S
Physics = S
Anim = 40
Ctrl = 0
Sprpriority = 1

[State 0, VarSet]      ;此变量确定跳跃类型
Type = VarSet
Trigger1 = 1
v = 16
Value = 1
Ignorehitpause = 1
;Persistent =

[State 0, VarSet]      ;此变量确定跳跃类型
Type = VarSet
Trigger1 = 1
v = 15
Value = 0;20             ;轻
Ignorehitpause = 1
;Persistent =

[State a];转身
Type = turn
;Trigger1 = var(59) > 0
Trigger1 =  1
Trigger1 = Time = 0
Trigger1 =  (  (EnemyNear,Pos x - Pos x)*facing  )     < 0

[State 39, 2]          ;设置【方向】变量
Type = VarSet
Trigger1 = Time =[0,1]
sysvar(1) = 1
Ignorehitpause = 1

[State 39, 4]
Type = VelSet
Trigger1 = AnimTime = 0
x = Const(Velocity.jump.fwd.x)
y = Const(Velocity.jump.y)

[State 39, 5]
Type = VelSet
Trigger1 = AnimTime = 0
Trigger1 = prevStateno = 100 ;RUN_FWD
Trigger1 = sysvar(1) = 1
x = Const(Velocity.runjump.fwd.x)

[State 39, 6]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 50
Ctrl = 0


;---------------------------------------------------------------------------
;AI用 【向前  小跳】     ;轻
[Statedef 38]
Type    = S
Physics = S
Anim = 40
Ctrl = 0
Sprpriority = 1



[State 0, VarSet]      ;此变量确定跳跃类型
Type = VarSet
Trigger1 = 1
v = 16
Value = 1
Ignorehitpause = 1
;Persistent =

[State 0, VarSet]      ;此变量确定跳跃类型
Type = VarSet
Trigger1 = 1
v = 15
Value = 0;20             ;轻
Ignorehitpause = 1
;Persistent =



[State a];转身
Type = turn
;Trigger1 = var(59) > 0
Trigger1 =  1
Trigger1 = Time = 0
Trigger1 =  (  (EnemyNear,Pos x - Pos x)*facing  )     < 0

[State 39, 2]          ;设置【方向】变量
Type = VarSet
Trigger1 = Time =[0,1]
sysvar(1) = 1
Ignorehitpause = 1

[State 39, 4]
Type = VelSet
Trigger1 = Var(59) > 0
Trigger1 = AnimTime = 0
x = Const(Velocity.jump.fwd.x)/1.4
;x = ifelse(sysvar(1)=0, Const(Velocity.jump.neu.x), ifelse(sysvar(1)=1, Const(Velocity.jump.fwd.x), Const(Velocity.jump.back.x)))
y = Const(Velocity.jump.y)/1.5

[State 39, 4]
Type = VelSet
Trigger1 = Var(59) = 0
Trigger1 = AnimTime = 0
x = Const(Velocity.jump.fwd.x)
;x = ifelse(sysvar(1)=0, Const(Velocity.jump.neu.x), ifelse(sysvar(1)=1, Const(Velocity.jump.fwd.x), Const(Velocity.jump.back.x)))
y = Const(Velocity.jump.y)

[State 39, 5]
Type = VelSet
Trigger1 = AnimTime = 0
Trigger1 = prevStateno = 100 ;RUN_FWD
Trigger1 = sysvar(1) = 1
x = Const(Velocity.runjump.fwd.x)


[State 39, 6]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 50
Ctrl = 0


;---------------------------------------------------------------------------
;AI用 【向前  小跳】
[Statedef 39]
Type    = S
Physics = S
Anim = 40
Ctrl = 0
Sprpriority = 1


[State 0, NotHitBy]         ;向上时 对【投技】无敌       添加性能
Type = NotHitBy
Trigger1 = 1
Value = ,AT
Time = 1


[State 0, VarSet]      ;此变量确定跳跃类型
Type = VarSet
Trigger1 = 1
v = 16
Value = 1
Ignorehitpause = 1
;Persistent =

[State 0, VarSet]      ;此变量确定跳跃类型
Type = VarSet
Trigger1 = 1
v = 15
Value = 20
Ignorehitpause = 1
;Persistent =



[State a];转身
Type = turn
;Trigger1 = var(59) > 0
Trigger1 =  1
Trigger1 = Time = 0
Trigger1 =  (  (EnemyNear,Pos x - Pos x)*facing  )     < 0

[State 39, 2]          ;设置【方向】变量
Type = VarSet
Trigger1 = Time =[0,1]
sysvar(1) = 1
Ignorehitpause = 1

[State 39, 4]
Type = VelSet
Trigger1 = AnimTime = 0
x = Const(Velocity.jump.fwd.x)
;x = ifelse(sysvar(1)=0, Const(Velocity.jump.neu.x), ifelse(sysvar(1)=1, Const(Velocity.jump.fwd.x), Const(Velocity.jump.back.x)))
y = Const(Velocity.jump.y)

[State 39, 5]
Type = VelSet
Trigger1 = AnimTime = 0
Trigger1 = prevStateno = 100 ;RUN_FWD
Trigger1 = sysvar(1) = 1
x = Const(Velocity.runjump.fwd.x)



[State 39, 6]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 50
Ctrl = 0



;---------------------------------------------------------------------------
; Jump Start
;---------------------------------------------------------------------------
; Jump
[Statedef 40]
Type    = S
Physics = S
Anim = 40
Ctrl = 0
Sprpriority = 1

[State 40, 6]                 ;AI控制时的   直接转入21
Type = ChangeState
Trigger1 = var(59) > 0
Trigger1 = Time = 0
Value = 0
Ctrl = 1
Ignorehitpause = 1



[State a];转身
Type = turn
;Trigger1 = var(59) > 0
Trigger1 =  1
Trigger1 = Time = 0
Trigger1 = p2dist x < 0


[State 40, 1]
Type = VarSet
Trigger1 = !Var(59)               ;玩家控制时
Trigger1 = Time = 0

;Trigger2 = var(59) >= 1         ;AI控制时的       原地   off
sysvar(1) = 0


[State 40, 2]
Type = VarSet
Trigger1 = !Var(59)
Trigger1 = Command = "holdfwd"

Trigger2 = var(59) >= 1               ;AI控制时的    前进  on
;Trigger2 = BackEdgeBodyDist > 30
sysvar(1) = 1


[State 40, 3]
Type = VarSet
Trigger1 = !Var(59)
Trigger1 = Command = "holdback"

;Trigger2 = var(59)                      ;AI控制时的    后退  off
;Trigger2 = var(56) = 0
;Trigger2 = EnemyNear,StateType != L
;Trigger2 = P2MoveType != H
;Trigger2 = Random <= 100
sysvar(1) = -1


[State 40, 4]
Type = VelSet
Trigger1 = AnimTime = 0
x = ifelse(sysvar(1)=0, Const(Velocity.jump.neu.x), ifelse(sysvar(1)=1, Const(Velocity.jump.fwd.x), Const(Velocity.jump.back.x)))
y = Const(Velocity.jump.y)

[State 40, 5]
Type = VelSet
Trigger1 = AnimTime = 0
Trigger1 = prevStateno = 100 ;RUN_FWD
Trigger1 = sysvar(1) = 1
x = Const(Velocity.runjump.fwd.x)

[State 40, 6]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 50
Ctrl = 0




;---------------------------------------------------------------------------
; AirJump Start
;===================================================

; AirJump Start
[Statedef 45]
Type    = A
Physics = N
Ctrl = 0
VelSet = 0,0

[State 115, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = s8000,2
Channel = 1

[State 45, VarAdd]
Type = VarAdd
Trigger1 = Time = 0
var(35) = 1                               ;2次跳跃次数限制

[State 45, 1]                         ;如果不存在Anim 44 则播放Anim 41
Type = ChangeAnim
Trigger1 = SelfAnimExist(44)
Value = 44

[State 45, 2]
Type = ChangeAnim                         ;如果不存在Anim 44 则播放Anim 41
Trigger1 = !SelfAnimExist(44)
Value = 41

[State 45, 3]                              ;AI时  一定向前
Type = VarSet
TriggerAll = Time = 0
Trigger1 = var(59) >= 1
sysvar(1) = 1


[State 45, 3]
Type = VarSet
TriggerAll = Time = 0
Trigger1 = var(59) = 0
;Trigger2 = var(59) > 0
;Trigger2 = P2BodyDist X = [-5,5]
sysvar(1) = 0

[State 45, 4]
Type = VarSet
Trigger1 = var(59) = 0
Trigger1 = Command = "holdfwd"
;Trigger2 = var(59) > 0
;Trigger2 = EnemyNear,StateType != L || P2BodyDist X <= 40
;Trigger2 = EnemyNear,MoveType = H || EnemyNear,StateType = L
sysvar(1) = 1

[State 45, 5]
Type = VarSet
Trigger1 = var(59) = 0
Trigger1 = Command = "holdback"
;Trigger2 = var(59) > 0
;Trigger2 = EnemyNear,StateType != L
;Trigger2 = EnemyNear,MoveType != H
;Trigger2 = BackEdgeBodyDist>60
;Trigger2 = Random <= 500
sysvar(1) = -1

[State 45, 6]
Type = VelSet
Trigger1 = Time = 2
x = ifelse(sysvar(1)=0, Const(Velocity.airjump.neu.x), ifelse(sysvar(1)=1, Const(Velocity.airjump.fwd.x), Const(Velocity.airjump.back.x)))
y = Const(Velocity.airjump.y)

[State 45, 7]
Type = ChangeState
Trigger1 = Time = 2
Value = 50
Ctrl = 0


;---------------------------------------------------------------------------
; Jump Up
[Statedef 50]
Type    = A
Physics = A


;--------------------------------------------------------------------------------------------------
[State 52, 4]                           ;for ai 或者快捷键
Type = ChangeState
Trigger1 = Time = 1
Trigger1 = PrevStateno = 34
Value = 630
Ctrl = 0
IgnoreHitPause = 1

[State 52, 4]                           ;for ai 或者快捷键
Type = ChangeState
Trigger1 = Var(59) > 0
Trigger1 = Time = 1
Trigger1 = PrevStateno = 38
Value = 600
Ctrl = 0
IgnoreHitPause = 1

[State 52, 4]                           ;for ai 或者快捷键
Type = ChangeState
Trigger1 = (Var(59) > 0) && (Var(8) = 0) && (Var(7) = 0)
Trigger1 = (PrevStateno = 37) && (Time = 1)
Value = 610
Ctrl = 0
IgnoreHitPause = 1

;------------------------------------------------------------------------------------------------

 [State 0, NotHitBy]
Type = NotHitBy
Trigger1 = Time = 0
Value2 = SCA
Time = 10*Var(48)

 [State 0, NotHitBy]         ;向上时 对投技无敌
Type = NotHitBy
Trigger1 = Vel y < 0
Value = ,AT
Time = 1

[State 0, CtrlSet]
Type = CtrlSet
Trigger1 = var(59)=0              ;人类
Trigger1 = Time = 4  ;12
Value = 1
Ignorehitpause = 1
;Persistent =

[State 50, 1]                  ;起跳之后 重置方向变量     ??
Type = VarSet
Trigger1 = Time = 1
sysvar(1) = 0
Ignorehitpause = 1

[State 50, 2]
Type = ChangeAnim
Trigger1 = Time = 0
Value = ifelse((Vel x)=0, 41, ifelse((Vel x)>0, 42, 43))           ;三层选择的正确写法

[State 50, 3]
Type = ChangeAnim
Trigger1 = Vel y > -2
Trigger1 = SelfAnimExist(Anim + 3)
Persistent = 0
Value = Anim + 3

;---------------------------------------------------------------------------
; Jump Down (empty State for compatibility)
[Statedef 51]
Type    = A
Physics = A

 [State 0, NotHitBy]         ;向上时 对投技无敌
Type = NotHitBy
Trigger1 = Vel y < 0
Value = ,AT
Time = 1


[State 51, 1]
Type = Null
Trigger1 = 1

;---------------------------------------------------------------------------
; Jump Land
[Statedef 52]
Type    = S
Physics = S
Ctrl = 0
Anim = 47

[State 800, NotHitBy]
Type = NotHitBy
TriggerAll = (!IsHelper)
Trigger1 = (AnimElemTime(1) = 0)
Trigger2 = Var(40) > 4
Value = SCA
Time = 1+(4*Var(48))
IgnoreHitPause =  1

[State 52, 4]                           ;由于基本规则 转为其他技能
Type = ChangeState
TriggerAll = (Var(59) > 0) && (Alive) && (RoundState = 2) && (!IsHelper)
TriggerAll = (Fvar(4) = [0,60]) && (P2BodyDist Y = [-50,10]) && (Time = 0)
TriggerAll = (P2StateType != L) && (StateType != A)
Trigger1 = PrevStateno = 600
Value = 200
Ctrl = 0
IgnoreHitPause = 1

[State 52, 4]                           ;由于基本规则 转为其他技能
Type = ChangeState
TriggerAll = (Var(59) > 0) && (Alive) && (RoundState = 2) && (!IsHelper)
TriggerAll = (Fvar(4) = [100,135]) && (P2BodyDist Y = [-50,10]) && (Time = 0)
TriggerAll = (P2StateType != L) && (StateType != A)
Trigger1 = PrevStateno = 600
Value = 230
Ctrl = 0
IgnoreHitPause = 1

[State 52, 4]                           ;由于基本规则 转为其他技能
Type = ChangeState
Trigger1 = Time = 0
Trigger1 = prevStateno = 3110
Value = 3111
Ctrl = 0
IgnoreHitPause = 1

;------------------------------------------------------------------

[State 52, 1]
Type = VelSet
Trigger1 = Time = 0
y = 0

[State 52, 2]
Type = PosSet
Trigger1 = Time = 0
y = 0

[State 350, VelMul]
Type = VelMul
Trigger1 = 1; Time % 2 = 0
x = 0.85

;------------------------------- Ctrl
[State 0, Turn]
Type = ChangeState
Trigger1 = var(59) >= 1
Trigger1 =  Time = 4    - 1*(fvar(22)>=3) - 1*(fvar(22)>=5)
Trigger1 =     (  (EnemyNear,Pos x - Pos x)*facing  )    < 0
Value = 0
Ctrl = 1

[State 52, 3]                   ;控制权
Type = CtrlSet
Trigger1 = Time = 4   - 1*(fvar(22)>=3) - 1*(fvar(22)>=5)
Value = 1

[State 52, 4]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;---------------------------------------------------------------------------
; DASH
[Statedef 100]
Type    = S
Physics = S
Anim = 100
Sprpriority = 1
Ctrl = 0

[State 100, PosSet]          ;防止 站在空中
Type = PosSet
Trigger1 = Pos Y != [-5,5]
y = 0

[State 100]
Type = Nothitby
Trigger1 = Time = 0
Trigger1 = Var(48) = [0,2]
Value = SCA
Time = 10*Var(48)

[State 100]
Type = Nothitby
Trigger1 = Time = 0
Trigger1 = Var(48) > 2
Value = SCA
Time = 6

[State 100]
Type = PlaySnd
;Trigger1 = Time= 2
Trigger1 = Animelem = 3 || Animelem = 7
Value = 40, 0
Channel = 11       ;可用

[State 100, 5];voice
Type = PlaySnd
Trigger1 = Time = 2
Value = 9100,0  +(Random%2)      ;有一个为空
;Channel = 0
;Voulme = 440
Channel = 0
Lowpriority = 1
Ignorehitpause =  1
Persistent = 0

;------------------------Vel  add--------------
[State 100]
Type = VelSet
Trigger1 = Time >= 0  && Time < 2
x = 0.5*Const(Velocity.run.fwd.x)

[State 100]
Type = VelSet
Trigger1 = Time >= 2  && Time < 4
x = 0.8*Const(Velocity.run.fwd.x)

[State 100]
Type = VelSet
Trigger1 = Time >= 4
x = 1.0*Const(Velocity.run.fwd.x)  ; +0.1*(fvar(19)>0)*Const(Velocity.run.fwd.x)

[State 100] ;Prevent run from canceling into walk
Type = AssertSpecial
Trigger1 = 1
Flag = NoWalk

[State 100] ;Prevent from turning
Type = AssertSpecial
Trigger1 = 1
Flag = NoAutoTurn

[State 100, 4]
Type = ChangeState
TriggerAll = Var(59) > 0
Trigger1 = P2BodyDist X < 1
Trigger2 = P2MoveType = A
Trigger3 = RoundState != 2
Value = 101 

[State 100, ChangeStateAI];AIフラグ
Type = ChangeState
TriggerAll = (var(59) <= 0)
Trigger1 = Time >= 10
Trigger1 = Time >= 240 || Command != "holdfwd"
Value = 101

[State 100, ChangeStateAI];AIフラグ
Type = ChangeState
TriggerAll = (var(59) >= 1) && (RoundState = 2)
TriggerAll = Time >= 10
Trigger1 = Time >= 240
Trigger2 = !InGuardDist
Trigger2 = P2BodyDist X <= 50
Trigger3 = (EnemyNear,StateType = L) || (P2StateType = L)
Trigger3 = P2BodyDist X <= 100
Value = 101

;-------------------------------------------------------------
[Statedef 101]
Type    = S
MoveType= I
Physics = S
Ctrl = 0
Anim = 101
Sprpriority = 1

[State 101]
Type = PlaySnd
Trigger1 = Time = 2
Value = 40,0

[State 101, NotHitBy]
Type = NotHitBy
Trigger1 = Var(40) > 0
Value = SCA

[State 101, VelMul]
Type = VelMul
Trigger1 = Vel x != [-0.5,0.5]
x = 0.8

[State 101]
Type = MakeDust
Trigger1 = Time = 2
Pos = 5,-2
Spacing = 1

[State 101, 3]
Type = CtrlSet
Trigger1 = Time = 4-Var(40)
Value = 1

[State 101, 5]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;----------------------------------------------------------------------------------------------------------
; バックステップ
[Statedef 105]
Type    = S
MoveType= I
Physics = S
Ctrl = 0
Anim = 105
VelSet = 0,0

[State 105, Turn]                ;这里先转向，在替换为其他技能
Type = Turn
Trigger1 = Var(59) > 0
Trigger1 = Time = 0
Trigger1 = ((EnemyNear(Var(55)),Pos X - Pos X)*Facing) < 0
Ignorehitpause = 1
Persistent = 0

;[State 105, 3];
;Type = PlaySnd
;Trigger1 = Time = 1
;Value = 9105,0
;Channel = 0

[State 105]
Type = PosSet
Trigger1 = Time = 0
Y = 0

[State 105]
Type = Nothitby
Trigger1 = 1
Value = SCA
Time = 2

[State 105]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 106

;---------------------------------------------------------------------------
; 空中
[Statedef 106]
Type    = A
MoveType= I
Physics = A
Ctrl = 0
Anim = 106
Sprpriority = 1

[State 106, 幻影拖尾]
Type = Afterimage
Trigger1 = Time = 1
Time = 24
length = 9
Trans = AddAlpha
alpha = 0,133
palmul = 256,256,180
paladd = 50,-110,0
PalBright =  8,8,8
PalContrast = 128,128,200
Ignorehitpause = 1

[State 106]
Type = VelSet
Trigger1 = Time = 0
X = -10     ;-1.5
Y = -2.8   ;-4.8

[State 106, VelMul]
Type = VelMul
Trigger1 = 1
Trigger1 = Vel x != [-0.5,0.5]
X = 0.95

[State 106]
Type = Nothitby
Trigger1 = Time = 0
Trigger1 = Var(48) = [0,1]
Value = SCA
Time = 10+5*Var(48)

[State 106]
Type = Nothitby
Trigger1 = Var(48) > 1
Value = SCA
Time = 2

[State 106]
Type = Nothitby
Trigger1 = 1
Value2 = ,AT,AP
Time = 1

[State 106]
Type = ChangeState
Trigger1 = Time > 60
Value = 52

;---------------------------------------------------------------------------
;-------------空中的 急进 和 急退-----------------AIRAIR---------------
;---------------------------------------------------------------------------
; AIRDASH_FWD                空中 前前

[Statedef 110]
Type     = A
MoveType = I
Physics  = N
Ctrl     = 0
VelSet   = 0.1,-0.1
Anim     = 110
PowerAdd = 0

[State 110]
Type = Nothitby
Trigger1 = Time = 0
Trigger1 = Var(48) = [0,1]
Value = SCA
Time = 10+5*Var(48)

[State 110]
Type = Nothitby
Trigger1 = Var(48) > 1
Value = SCA
Time = 2

[State 110]
Type = Nothitby
Trigger1 = 1
Value2 = ,AT,AP
Time = 1

[State 110, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 1
Value = s105,0
Channel = 1
Ignorehitpause =  1
Persistent = 0

[State 110, VarAdd]             ;双跳次数归零
Type = VarAdd
Trigger1 = Time = 0
var(35) = 1

[State 110, VarAdd]             ;俯冲次数归零
Type = VarAdd
Trigger1 = Time = 0
var(36) = 1

[State 110, 1]
Type = VelSet
Trigger1 = Time = 5
x = 7.5            ;6.1
y = -3.8   ;1.1

[State 110, VelMul]
Type = VelMul
Trigger1 = Time % 2 = 0
Trigger1 = Time > 5 ;5
x = 0.95    - 0.1*(Time > 20)

[State 110, VelAdd]
Type = VelAdd
;Trigger1 = Time % 2 = 0
Trigger1 = Time > 5;11
y = 0.1  + 0.2*(Time > 10)  + 0.4*(Time > 20)  ;2.5


[State 110, 2] ;Prevent run from canceling into walk     防止取消为走路或防御
Type = AssertSpecial
Trigger1 = 1
Flag = NoWalk
Flag2 = NoAirGuard

[State 110, 3] ;Prevent from turning              防止 转身
Type = AssertSpecial
Trigger1 = 1
Flag = NoAutoTurn

[State 110, AfterImage]
Type = AfterImage
Trigger1 = Time = 0
Time = 40
PalBright = 0,0,0
PalContrast = 128,128,128
PalAdd = 0,0,0
PalMul = 1,1,1
TimeGap = 2
FrameGap = 1
Trans = Add1
length = 4

[State 110, 4]               ;结束  落地
Type = ChangeState
TriggerAll = Time > 7
Trigger1 = (Vel Y > 0) && (Pos Y > 0)
Value = 52
Ctrl = 0


;---------------------------------------------------------------------------
; AIRDASH_BACK          空中 后后

[Statedef 115]
Type     = A
MoveType = I
Physics  = N
Ctrl     = 0
VelSet   = 0,0
Anim     = 115
;facep2  = 1
PowerAdd = 0

[State 115]
Type = Nothitby
Trigger1 = Time = 0
Trigger1 = Var(48) = [0,1]
Value = SCA
Time = 10+5*Var(48)

[State 115]
Type = Nothitby
Trigger1 = Var(48) > 1
Trigger2 = Var(40) > 4
Value = SCA
Time = 2

[State 115]
Type = Nothitby
Trigger1 = 1
Value2 = ,AT,AP
Time = 1

[State 115]
Type = VarAdd
Trigger1 = !Ishelper
Trigger1 = Var(40) > 5
Trigger1 = Time = 0
var(51) = 5
IgnoreHitPause = 0

[State 115, Turn]
Type = Turn
Trigger1 = Var(59) > 0    ;for AI
Trigger1 = Time = 0
Trigger1 = ((EnemyNear,Pos X - Pos X)*Facing) < 0
Ignorehitpause = 1
Persistent = 0

[State 115, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 1
Value = s105,0
Channel = 1
Ignorehitpause =  1
Persistent = 0

[State 115, VarAdd]           ;双跳次数归零
Type = VarAdd
Trigger1 = Time = 0
var(35) = 1

[State 115, VarAdd]           ;俯冲次数归零
Type = VarAdd
Trigger1 = Time = 0
var(36) = 1

;===============速度==========
[State 115, 1]
Type = VelSet
Trigger1 = Time = 5
x = -7.5            ;6.1
y = -1.8   ;1.1

[State 115, VelMul]
Type = VelMul
Trigger1 = Time % 2 = 0
Trigger1 = Time > 5 ;5
x = 0.95       - 0.1*(Time > 22)

[State 115, VelAdd]
Type = VelAdd
;Trigger1 = Time % 2 = 0
Trigger1 = Time > 5;11
y = 0.1  + 0.2*(Time > 10)  + 0.4*(Time > 22)  ;2.5

[State 115, 2] ;Prevent run from canceling into walk
Type = AssertSpecial
Trigger1 = 1
Flag = NoWalk
Flag2 = NoAirGuard

[State 115, 3] ;Prevent from turning
Type = AssertSpecial
Trigger1 = 1
Flag = NoAutoTurn

[State 115, AfterImage]
Type = AfterImage
Trigger1 = Time = 0
Time = 40
PalBright = 0,0,0
PalContrast = 128,128,128
PalAdd = 0,0,0
PalMul = 1,1,1
TimeGap = 2
FrameGap = 1
Trans = Add1
length = 4

[State 110, 4]               ;结束  落地
Type = ChangeState
TriggerAll = Time > 7
Trigger1 = (Vel Y > 0) && (Pos Y > 0)
Value = 52
Ctrl = 0

; ==========================================================
; ------------------GUARD (start)------------------ 778899
; ==========================================================
; GUARD (start)
[Statedef 120]
Type = U    ;Leave State Type unchanged
Physics = U ;Leave Physics unchanged

[State 120];
Type = Explod
TriggerAll = (Alive)&&(!Ishelper)&&(Var(40)>4)&&(RoundState>2)&&(NumExplod(31120)=0)
Trigger1 = Life < Var(51)
Trigger2 = Life = 0
Anim = 31120
ID = 31120
ReMoveTime = 999999999999
IgnoreHitPause = 1

[State 120, 1]
Type = ChangeAnim
Trigger1 = Time = 0
Trigger1 = Anim !=  120 + (StateType = C) + (StateType = A)*2
Value = 120 + (StateType = C) + (StateType = A)*2

[State 120, 2]
Type = StateTypeSet
Trigger1 = Time = 0 && StateType = S
Physics = S

[State 120, 3]
Type = StateTypeSet
Trigger1 = Time = 0 && StateType = C
Physics = C

[State 120, 4]
Type = StateTypeSet
Trigger1 = Time = 0 && StateType = A
;Trigger1 = (var(16) != 1 && Stateno = 50)|| Stateno = 120
Trigger1 = Stateno = 120
Physics = A

[State 120, Hi to Lo]
Type = StateTypeSet
TriggerAll = StateType = S
Trigger1 = !var(59)
Trigger1 = Command = "holddown"
StateType = C
Physics = C

[State 120, Lo to Hi]
Type = StateTypeSet
TriggerAll = StateType = C
Trigger1 = !var(59)
Trigger1 = Command != "holddown"
StateType = S
Physics = S

[State 120, 5]
Type = ChangeState
Trigger1 = Time > 9;AnimTime = 0
Trigger2 = Time > 8  && Random%2=0
Value = 130 + (StateType = C) + (StateType = A)*2

[State 120]
Type = StateTypeSet
TriggerAll = Var(59) >= 1
TriggerAll = StateType != A
TriggerAll = EnemyNear,StateType != A
Trigger1 = EnemyNear,StateType = C
Trigger2 = EnemyNear,StateType = S
Trigger2 = EnemyNear,Time < 30
Trigger2 = !Enemy,Numproj
Trigger3 = EnemyNear,StateType = S
Trigger3 = Enemy,Numproj
StateType = C
Physics = C

[State 120]
Type = StateTypeSet
TriggerAll = Var(59) >= 1
TriggerAll = StateType != A
TriggerAll = EnemyNear,StateType != A
Trigger1 = EnemyNear,StateType = S
Trigger1 = EnemyNear,Time >= 30
Trigger1 = !Enemy,Numproj
StateType = S
Physics = S

[State 120]
Type = StateTypeSet
TriggerAll = Var(59) >= 1
TriggerAll = StateType != A
Trigger1 = EnemyNear,StateType = A
StateType = S
Physics = S

[State 120, Stop Guarding]
Type = ChangeState
TriggerAll = !var(59)
Trigger1 = Command != "holdback"
Trigger2 = !inguarddist
Value = 140

[State -1, AI]
Type = ChangeState
TriggerAll = Var(59) >= 1
Trigger1 = P2Dist X < 0
Trigger2 = !InGuardDist
Trigger3 = EnemyNear,HitDefAttr = SCA,NT,ST,HT
Value = 140

[State 120, 準ステート固定基準]
Type = Null
Trigger1 = 1
Ignorehitpause = 1


;劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒
;	棫偪僈乕僪乮僈乕僪拞乯
;劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒
; STAND GUARD (guarding)
[Statedef 130]
Type    = S
Physics = S

[State 0, PosSet]          ;防止 站在空中
Type = PosSet
Trigger1 = Pos Y != [-5,5]
y = 0
;Ignorehitpause =
;Persistent =
;-------------------------------------------------
[State 130, ChangeAnim];立ちガード継続
Type = ChangeAnim
Trigger1 = (RoundState<3)
Trigger1 = Anim != 130
Value = 130

;-| ステート変更 |--------------------------------
[State 130, ChangeState屈みへ]
Type = ChangeState
Trigger1 = var(59) = 0
Trigger1 = Command = "holddown"
Value = 131

[State 130]
Type = ChangeState
TriggerAll = Var(59) >= 1
TriggerAll = StateType != A
TriggerAll = EnemyNear,StateType != A
Trigger1 = EnemyNear,StateType = C
Trigger2 = EnemyNear,StateType = S
Trigger2 = EnemyNear,Time < 10
Trigger2 = !Enemy,Numproj
Trigger3 = EnemyNear,StateType = S
Trigger3 = Enemy,Numproj
Trigger4 = EnemyNear,StateType = S
Trigger4 = Time > 5
Value = 131

[State 130, ChangeAnimガード終了]
Type = ChangeState
Trigger1 = var(59) = 0
Trigger1 = Command != "holdback"
Trigger2 = !InGuardDist
Value = 140

[State 130]
Type = ChangeState
TriggerAll = Var(59) >= 1
Trigger1 = !InGuardDist
Trigger2 = EnemyNear,HitDefAttr = SCA,NT,ST,HT
Value = 140


;劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒
;	偟傖偑傒僈乕僪乮僈乕僪拞乯
;劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒
; CROUCH GUARD (guarding)
[Statedef 131]
Type    = C
Physics = C

[State 0, PosSet]          ;防止 站在空中
Type = PosSet
Trigger1 = Pos Y != [-5,5]
y = 0
;Ignorehitpause =
;Persistent =

[State 131, ChangeAnim];屈みガード継続
Type = ChangeAnim
Trigger1 = Anim != 131
Value = 131
[State 131, ChangeAnim立ちへ]
Type = ChangeState
Trigger1 = var(59) = 0
Trigger1 = Command != "holddown"
Value = 130

[State 131]
Type = ChangeState
TriggerAll = Var(59) >= 1
TriggerAll = StateType != A
TriggerAll = EnemyNear,StateType != A
Trigger1 = EnemyNear,StateType = S
Trigger1 = EnemyNear,Time >= 30
Trigger1 = !Enemy,Numproj
Value = 130

[State 131]
Type = ChangeState
TriggerAll = Var(59) >= 1
TriggerAll = StateType != A
Trigger1 = EnemyNear,StateType = A
Value = 130

[State 131, Stop Guarding]
Type = ChangeState
Trigger1 = Var(59) <= 0
Trigger1 = command != "holdback"
Trigger2 = !InGuardDist
Value = 140

[State -1, AI]
Type = ChangeState
TriggerAll = Var(59) >= 1
Trigger1 = !InGuardDist
Trigger2 = EnemyNear(Var(57)),HitDefAttr = SCA,NT,ST,HT
Value = 140

;劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒
;	嬻拞僈乕僪乮僈乕僪拞乯
;劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒
; AIR GUARD (guarding)
[Statedef 132]
Type    = A
Physics = N

[State 132, ChangeAnim];空中ガード継続
Type = ChangeAnim
Trigger1 = Anim != 132
Value = 132

[State 132, VelAdd]
Type = VelAdd
Trigger1 = 1
Y = Const(Movement.YAccel)

[State 132, VarSet]
Type = VarSet
Trigger1 = 1
sysvar(0) = (Pos Y >= 0) && (Vel Y > 0)

[State 132, VelSet]
Type = VelSet
Trigger1 = sysvar(0)
Y = 0

[State 132, PosSet]
Type = PosSet
Trigger1 = sysvar(0)
Y = 0

[State 132, ChangeStateガード中]
Type = ChangeState
Trigger1 = sysvar(0)
Trigger1 = Command = "holdback"
Trigger1 = InGuardDist
Value = 130

[State 132, ChangeState着地]
Type = ChangeState
Trigger1 = sysvar(0)
Value = 52

[State 132, Stop Guarding]
Type = ChangeState
Trigger1 = Var(59) <= 0
Trigger1 = command != "holdback"
Trigger2 = !InGuardDist
Value = 140

[State 132, AI]
Type = ChangeState
TriggerAll = Var(59) >= 1
Trigger1 = !InGuardDist
Value = 140


;劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒
;	僈乕僪廔椆
;劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒
; GUARD (end)
[Statedef 140]
Type = U    ;Leave State Type unchanged
Physics = U ;Leave Physics unchanged
Ctrl = 1

[State 140];
Type = Explod
TriggerAll = (Alive)&&(!Ishelper)&&(Var(40)>4)&&(RoundState>2)&&(NumExplod(31120)=0)
Trigger1 = Life < Var(51)
Trigger2 = Life = 0
Anim = 31120
ID = 31120
ReMoveTime = 999999999999
IgnoreHitPause = 1

;-------------------------------------------------
[State 140, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Value = 140 + (StateType = C) + (StateType = A)*2

[State 140, StateTypeSet立ち]
Type = StateTypeSet
Trigger1 = (Time = 0) && (StateType = S)
Physics = S

[State 140, StateTypeSet屈み]
Type = StateTypeSet
Trigger1 = (Time = 0) && (StateType = C)
Physics = C

[State 140, StateTypeSet空中]
Type = StateTypeSet
Trigger1 = (Time = 0) && (StateType = A)
Physics = A

[State 140, StateTypeSet];しゃがみ→立ち
Type = StateTypeSet
Trigger1 = var(59) = 0
Trigger1 = (StateType = S) && (Command = "holddown")
StateType = C
Physics = C

[State 140, StateTypeSet];立ち→しゃがみ
Type = StateTypeSet
Trigger1 = var(59) = 0
Trigger1 = (StateType = C) && (Command != "holddown")
StateType = S
Physics = S

[State 140]
Type = StateTypeSet
TriggerAll = RoundState < 3
TriggerAll = Var(59) >= 1
TriggerAll = StateType != A
TriggerAll = EnemyNear,StateType != A
Trigger1 = EnemyNear,StateType = C
Trigger2 = EnemyNear,StateType = S
Trigger2 = EnemyNear,Time < 30
Trigger2 = !Enemy,Numproj
Trigger3 = EnemyNear,StateType = S
Trigger3 = Enemy,Numproj
StateType = C
Physics = C

[State 140]
Type = StateTypeSet
TriggerAll = RoundState < 3
TriggerAll = Var(59) >= 1
TriggerAll = StateType != A
TriggerAll = EnemyNear,StateType != A
Trigger1 = EnemyNear,StateType = S
Trigger1 = EnemyNear,Time >= 30
Trigger1 = !Enemy,Numproj
StateType = S
Physics = S

[State 140]
Type = StateTypeSet
TriggerAll = RoundState < 3
TriggerAll = Var(59) >= 1
TriggerAll = StateType != A
Trigger1 = EnemyNear,StateType = A
StateType = S
Physics = S

;劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒
;	棫偪僈乕僪乮僸僢僩峝捈拞乯
;劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒
; SGUARDHIT (shaking)
[Statedef 150]
Type    = S
MoveType= H
Physics = N
VelSet = 0,0

[State 150, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Value = 150

[State 150, ガード削り無効]
Type = StateTypeSet
Trigger1 = Var(40) >= 1
MoveType = I

[State 150, ChangeAnim]
Type = ChangeState
Trigger1 = HitShakeOver
Value = 151 + 2*(Command="holddown")

[State 150, StateTypeSet];立ち→しゃがみ
Type = StateTypeSet
Trigger1 = var(59) = 0
Trigger1 = (StateType = S) && (Command = "holddown")
StateType = C
Physics = C

[State 150, StateTypeSet];しゃがみ→立ち
Type = StateTypeSet
Trigger1 = var(59) = 0
Trigger1 = (StateType = C) && (Command != "holddown")
StateType = S
Physics = S

[State 150]
Type = StateTypeSet
TriggerAll = Var(59) >= 1
TriggerAll = StateType != A
TriggerAll = EnemyNear,StateType != A
Trigger1 = EnemyNear,StateType = C
Trigger2 = EnemyNear,StateType = S
Trigger2 = EnemyNear,Time < 30
Trigger2 = !Enemy,Numproj
Trigger3 = EnemyNear,StateType = S
Trigger3 = Enemy,Numproj
StateType = C
Physics = C

[State 150]
Type = StateTypeSet
TriggerAll = Var(59) >= 1
TriggerAll = StateType != A
TriggerAll = EnemyNear,StateType != A
Trigger1 = EnemyNear,StateType = S
Trigger1 = EnemyNear,Time >= 30
Trigger1 = !Enemy,Numproj
StateType = S
Physics = S

[State 150]
Type = StateTypeSet
TriggerAll = Var(59) >= 1
TriggerAll = StateType != A
Trigger1 = EnemyNear,StateType = A
StateType = S
Physics = S

[State 150, ForceFeedback]
Type = ForceFeedback
Trigger1 = Time = 0
WaveForm = Square
Time = 3

;劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒
;	棫偪僈乕僪乮僲僢僋僶僢僋乯
;劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒
; SGUARDHIT2 (knocked back)
[Statedef 151]
Type    = S
MoveType= H
Physics = S
Anim = 150

[State 151, ガード削り無効]
Type = StateTypeSet
Trigger1 = Var(40) >= 1
MoveType = I

[State 151, HitVelSet]
Type = HitVelSet
Trigger1 = Time = 0
X = 1

[State 151, VelSet]
Type = VelSet
Trigger1 = Time = GetHitVar(SlideTime)
Trigger2 = HitOver
X = 0

[State 151, CtrlSet]
Type = CtrlSet
Trigger1 = Time = GetHitVar(CtrlTime)
Value = 1

[State 151, StateTypeSet];立ち→しゃがみ
Type  = StateTypeSet
Trigger1 = var(59) = 0
Trigger1 = (StateType = S) && (Command = "holddown")
StateType = C
Physics = C

[State 151, StateTypeSet];しゃがみ→立ち
Type  = StateTypeSet
Trigger1 = var(59) = 0
Trigger1 = (StateType = C) && (Command != "holddown")
StateType = S
Physics = S

[State 151]
Type = StateTypeSet
TriggerAll = Var(59) >= 1
TriggerAll = StateType != A
TriggerAll = EnemyNear,StateType != A
Trigger1 = EnemyNear,StateType = C
Trigger2 = EnemyNear,StateType = S
Trigger2 = EnemyNear,Time < 30
Trigger2 = !Enemy,Numproj
Trigger3 = EnemyNear,StateType = S
Trigger3 = Enemy,Numproj
StateType = C
Physics = C

[State 151]
Type = StateTypeSet
TriggerAll = Var(59) >= 1
TriggerAll = StateType != A
TriggerAll = EnemyNear,StateType != A
Trigger1 = EnemyNear,StateType = S
Trigger1 = EnemyNear,Time >= 30
Trigger1 = !Enemy,Numproj
StateType = S
Physics = S

[State 151]
Type = StateTypeSet
TriggerAll = Var(59) >= 1
TriggerAll = StateType != A
Trigger1 = EnemyNear,StateType = A
StateType = S
Physics = S

[State 151, ChangeState立ちガード]
Type = ChangeState
Trigger1 = HitOver
Value = 130
Ctrl = 1

;劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒
;	偟傖偑傒僈乕僪乮僸僢僩峝捈拞乯
;劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒
; CGUARDHIT (shaking)
[Statedef 152]
Type    = C
MoveType= H
Physics = N
VelSet = 0,0

[State 152, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Value = 151

[State 152, ガード削り無効]
Type = StateTypeSet
Trigger1 = Var(40) >= 1
MoveType = I

[State 152, ChangeState]
Type = ChangeState
Trigger1 = HitShakeOver
Value = 151 + 2*(Command="holddown")

[State 152, StateTypeSet];立ち→しゃがみ
Type = StateTypeSet
Trigger1 = var(59) = 0
Trigger1 = (StateType = S) && (Command = "holddown")
StateType = C
Physics = C

[State 152, StateTypeSet];しゃがみ→立ち
Type = StateTypeSet
Trigger1 = var(59) = 0
Trigger1 = (StateType = C) && (Command != "holddown")
StateType = S
Physics = S

[State 152]
Type = StateTypeSet
TriggerAll = Var(59) >= 1
TriggerAll = StateType != A
TriggerAll = EnemyNear,StateType != A
Trigger1 = EnemyNear,StateType = C
Trigger2 = EnemyNear,StateType = S
Trigger2 = EnemyNear,Time < 30
Trigger2 = !Enemy,Numproj
Trigger3 = EnemyNear,StateType = S
Trigger3 = Enemy,Numproj
StateType = C
Physics = C

[State 152]
Type = StateTypeSet
TriggerAll = Var(59) >= 1
TriggerAll = StateType != A
TriggerAll = EnemyNear,StateType != A
Trigger1 = EnemyNear,StateType = S
Trigger1 = EnemyNear,Time >= 30
Trigger1 = !Enemy,Numproj
StateType = S
Physics = S

[State 152]
Type = StateTypeSet
TriggerAll = RoundState < 3
TriggerAll = Var(59) >= 1
TriggerAll = StateType != A
Trigger1 = EnemyNear,StateType = A
StateType = S
Physics = S

[State 152, ForceFeedback]
Type = ForceFeedback
Trigger1 = Time = 0
WaveForm = Square
Time = 4

;劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒
;	偟傖偑傒僈乕僪乮僲僢僋僶僢僋乯
;劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒
; CGUARDHIT2 (knocked back)
[Statedef 153]
Type    = C
MoveType= H
Physics = C
Anim = 151

[State 153, ガード削り無効]
Type = StateTypeSet
Trigger1 = Var(40) >= 1
MoveType = I

[State 153, HitVelSet]
Type = HitVelSet
Trigger1 = Time = 0
X = 1

[State 153, VelSet]
Type = VelSet
Trigger1 = Time = GetHitVar(SlideTime)
Trigger2 = HitOver
X = 0

[State 153, CtrlSet]
Type = CtrlSet
Trigger1 = Time = GetHitVar(CtrlTime)
Value = 1

[State 153, StateTypeSet];立ち→しゃがみ
Type = StateTypeSet
Trigger1 = var(59) = 0
Trigger1 = (StateType = S) && (Command = "holddown")
StateType = C
Physics = C

[State 153, StateTypeSet];しゃがみ→立ち
Type = StateTypeSet
Trigger1 = var(59) = 0
Trigger1 = (StateType = C) && (Command != "holddown")
StateType = S
Physics = S

[State 153]
Type = StateTypeSet
TriggerAll = RoundState < 3
TriggerAll = Var(59) >= 1
TriggerAll = StateType != A
TriggerAll = EnemyNear,StateType != A
Trigger1 = EnemyNear,StateType = C
Trigger2 = EnemyNear,StateType = S
Trigger2 = EnemyNear,Time < 30
Trigger2 = !Enemy,Numproj
Trigger3 = EnemyNear,StateType = S
Trigger3 = Enemy,Numproj
StateType = C
Physics = C

[State 153]
Type = StateTypeSet
TriggerAll = RoundState < 3
TriggerAll = Var(59) >= 1
TriggerAll = StateType != A
TriggerAll = EnemyNear,StateType != A
Trigger1 = EnemyNear,StateType = S
Trigger1 = EnemyNear,Time >= 30
Trigger1 = !Enemy,Numproj
StateType = S
Physics = S

[State 153]
Type = StateTypeSet
TriggerAll = Var(59) >= 1
TriggerAll = StateType != A
Trigger1 = EnemyNear,StateType = A
StateType = S
Physics = S

[State 153, ChangeState屈みガード]
Type = ChangeState
Trigger1 = HitOver
Value = 131
Ctrl = 1

;劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒
;	嬻拞僈乕僪乮僸僢僩峝捈拞乯
;劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒
; AGUARDHIT (shaking)
[Statedef 154]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0

[State 154, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Value = 152

[State 154, ガード削り無効]
Type = StateTypeSet
Trigger1 = Var(40) >= 1
MoveType = I

[State 154, ChangeState]
Type = ChangeState
Trigger1 = HitShakeOver
Value = 155 ;AGUARDHIT2

[State 154, ForceFeedback]
Type = ForceFeedback
Trigger1 = Time = 0
WaveForm = Square
Time = 4

;劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒
;	棫偪僈乕僪乮僲僢僋僶僢僋乯
;劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒劒
; AGUARDHIT2 (knocked away)
[Statedef 155]
Type    = A
MoveType= H
Physics = N
Anim = 152

[State 155, ガード削り無効]
Type = StateTypeSet
Trigger1 = Var(40) >= 1
MoveType = I

[State 155, HitVelSet]
Type = HitVelSet
Trigger1 = Time = 0
X = 1
Y = 1

[State 155, VelAdd]
Type = VelAdd
Trigger1 = 1
Y = Const(Movement.YAccel)

[State 155, CtrlSet]
Type = CtrlSet
Trigger1 = Time = GetHitVar(CtrlTime)
Value = 1

[State 155, VarSet]
Type = VarSet
Trigger1 = 1
sysvar(0) = (Pos Y >= 0) && (Vel Y > 0)

[State 155, VelSet]
Type = VelSet
Trigger1 = sysvar(0)
Y = 0

[State 155, PosSet]
Type = PosSet
Trigger1 = sysvar(0)
Y = 0

[State 155, ChangeState立ちガード]
Type = ChangeState
Trigger1 = sysvar(0)
Trigger1 = (Command = "holdback") || (var(59) >= 1)
Trigger1 = InGuardDist
Value = 130

[State 155, ChangeState着地]
Type = ChangeState
Trigger1 = sysvar(0)
Value = 52


 ;---------------------------------------------------------------------------
; LOSE (Time over)
;---------------------------------------------------------------------------
; LOSE (Time over)
[Statedef 170]
Type = S
Ctrl = 0
Anim = 170
VelSet = 0,0

[State 170, 1]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 1

;---------------------------------------------------------------------------
; DRAWGAME (Time over)
[Statedef 175]
Type = S
Ctrl = 0
VelSet = 0,0

[State 175, 1] ; If no Anim, use go to lose State.
Type = ChangeState
Trigger1 = Time = 0
Trigger1 = !SelfAnimExist(175)
Value = 170

[State 175, 2]
Type = ChangeAnim
Trigger1 = Time = 0
Value = 175

[State 175, 3]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 1

;---------------------------------------------------------------------------
; PREINTRO
[Statedef 190]
Type = S
Ctrl = 0
VelSet = 0,0

[State 190, 1]
Type = ChangeAnim
Trigger1 = SelfAnimExist(190)
Value = 190

[State 190, 2] ;Go straight to intro.
Type = ChangeState
Trigger1 = Time = 0
Value = 191

;---------------------------------------------------------------------------
; INTRO (over ride this State to give character an intro)
[Statedef 191]
Type = S
Ctrl = 0

[State 191, 1]
Type = ChangeState
Trigger1 = Time = 0
Value = 0

;---------------------------------------------------------------------------
; HITG_SHAKE
[Statedef 5000]
Type    = S
MoveType= H
Physics = N
VelSet = 0,0

[State 5000, 無効]
Type = StateTypeSet
TriggerAll = (Var(40) > 4)&&(Time = [0,1])
Trigger1   = (SysVar(3)>4)
MoveType = I

[State 5000,喰らい抜け]
Type = SelfState
TriggerAll = (Var(40) > 4)&&(Time = [0,1])
Trigger1   = (SysVar(3)>4)
Value = 115
IgnoreHitPause = 1

[State 5000, 1] ;Anim for HIT_LIGHT to HIT_HARD
Type = ChangeAnim
Trigger1 = Time = 0
Trigger1 = GetHitVar(AnimType) != [3,5]
Value = ifelse((GetHitVar(groundType) = 1),5000,5010) + GetHitVar(AnimType)

[State 5000, 2] ;Anim for HIT_BACK
Type = ChangeAnim
Trigger1 = Time = 0
Trigger1 = GetHitVar(AnimType) = [3,5]
Value = 5030

[State 5000, 3] ;Anim for HIT_UP/HIT_DIAGUP (only if it exists)
Type = ChangeAnim
Trigger1 = Time = 0
Trigger1 = (GetHitVar(AnimType) = [4,5]) && (SelfAnimExist(5047 + GetHitVar(AnimType)))
Value = 5047 + GetHitVar(AnimType) ;5051 - 4 + Type

[State 5000, 4] ;Freeze Anim
Type = ChangeAnim
Trigger1 = Time > 0
Value = Anim

[State 5000, 5] ;State Type gets set to aerial if getting hit up
Type = StateTypeSet
Trigger1 = Time = 0
Trigger1 = GetHitVar(yVel) != 0 || GetHitVar(fall)
Trigger2 = Pos Y != 0
StateType = a

[State 5000, 6]
Type = ChangeState
Trigger1 = HitShakeOver
Trigger1 = GetHitVar(yVel) = 0 && !GetHitVar(fall)
Value = 5001 ;HITG_SLIDE

[State 5000, 7]
Type = ChangeState
Trigger1 = HitShakeOver
Value = 5030

[State 5000, FFB Light]
Type = ForceFeedback
Trigger1 = Anim = 5000
Trigger2 = Anim = 5010
Persistent = 0
Time = 6
waveform = square

[State 5000, FFB Medium]
Type = ForceFeedback
Trigger1 = Anim = 5001
Trigger2 = Anim = 5011
Persistent = 0
Time = 8
waveform = sinesquare
ampl = 110,-1,-.3

[State 5000, FFB Hard]
Type = ForceFeedback
Trigger1 = Anim = 5012
Trigger2 = Anim = 5002
Trigger3 = Anim = 5030
Persistent = 0
Time = 15
waveform = sinesquare
ampl = 140

;---------------------------------------------------------------------------
; HITG_SLIDE
[Statedef 5001]
Type    = S
MoveType= H
Physics = S

[State 5001, 1]
Type = HitVelSet
Trigger1 = Time = 0
x = 1

[State 5001, 2]
Type = ChangeAnim
Trigger1 = AnimTime = 0
Value = 5005 + GetHitVar(AnimType) + (GetHitVar(groundType)=2)*10

[State 5001, 3] ;Stop sliding back
Type = VelMul
Trigger1 = Time >= GetHitVar(slideTime)
x = .6

[State 5001, 4]
Type = VelSet
Trigger1 = HitOver
x = 0

[State 5001, 5]
Type = DefenceMulSet
Trigger1 = HitOver
Value = 1

[State 5001, 6]
Type = ChangeState
Trigger1 = HitOver
Value = 0
Ctrl = 1

;---------------------------------------------------------------------------
; HITC_SHAKE
[Statedef 5010]
Type    = C
MoveType= H
Physics = N
VelSet = 0,0

[State 5010, 無効]
Type = StateTypeSet
TriggerAll = (Var(40) > 4)&&(Time = [0,1])
Trigger1   = (SysVar(3)>4)
MoveType = I

[State 5010,喰らい抜け]
Type = SelfState
TriggerAll = (Var(40) > 4)&&(Time = [0,1])
Trigger1   = (SysVar(3)>4)
Value = 115
IgnoreHitPause = 1

[State 5010, 1] ;Anim for HIT_LIGHT to HIT_HARD
Type = ChangeAnim
Trigger1 = Time = 0
Trigger1 = GetHitVar(AnimType) != [3,5]
Value = 5020 + GetHitVar(AnimType)

[State 5010, 2] ;Anim for HIT_BACK
Type = ChangeAnim
Trigger1 = Time = 0
Trigger1 = GetHitVar(AnimType) = [3,5]
Value = 5030

[State 5010, 3] ;Anim for HIT_UP/HIT_DIAGUP (only if it exists)
Type = ChangeAnim
Trigger1 = Time = 0
Trigger1 = (GetHitVar(AnimType) = [4,5]) && (SelfAnimExist(5047 + GetHitVar(AnimType)))
Value = 5047 + GetHitVar(AnimType) ;5051 - 4 + Type

[State 5010, 4] ;Freeze Anim
Type = ChangeAnim
Trigger1 = Time > 0
Value = Anim

[State 5010, 5] ;State Type gets set to aerial if getting hit up
Type = StateTypeSet
TriggerAll = Time = 0
Trigger1 = GetHitVar(yVel) != 0 || GetHitVar(fall)
Trigger2 = Pos Y != 0
StateType = a

[State 5010, 6]
Type = ChangeState
Trigger1 = HitShakeOver
Trigger1 = GetHitVar(yVel) = 0 && !GetHitVar(fall)
Value = 5011 ;HITC_SLIDE

[State 5010, 7]
Type = ChangeState
Trigger1 = HitShakeOver
Value = 5030

[State 5010, FFB Light]
Type = ForceFeedback
Trigger1 = Anim = 5020
Persistent = 0
Time = 6
waveform = square

[State 5010, FFB Medium]
Type = ForceFeedback
Trigger1 = Anim = 5021
Persistent = 0
Time = 8
waveform = sinesquare
ampl = 110,-1,-.3

[State 5010, FFB Hard]
Type = ForceFeedback
Trigger1 = Anim = 5022
Persistent = 0
Time = 15
waveform = sinesquare
ampl = 140

;---------------------------------------------------------------------------
; HITC_SLIDE
[Statedef 5011]
Type    = C
MoveType= H
Physics = C

[State 5011, 1]
Type = HitVelSet
Trigger1 = Time = 0
x = 1

[State 5011, 2]
Type = ChangeAnim
Trigger1 = AnimTime = 0
Value = 5025 + GetHitVar(AnimType)

[State 5011, 3] ;Stop sliding back
Type = VelMul
Trigger1 = Time >= GetHitVar(slideTime)
x = .6

[State 5011, 4]
Type = VelSet
Trigger1 = HitOver
x = 0

[State 5011, 5]
Type = DefenceMulSet
Trigger1 = HitOver
Value = 1

[State 5011, 6]
Type = ChangeState
Trigger1 = HitOver
Value = 11
Ctrl = 1


;---------------------------------------------------------------------------
; HITA_SHAKE
[Statedef 5020]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0

[State 5020, 無効]
Type = StateTypeSet
TriggerAll = (Var(40) > 4)&&(Time = [0,1])
Trigger1   = (SysVar(3)>4)
MoveType = I

[State 5020,喰らい抜け]
Type = SelfState
TriggerAll = (Var(40) > 4)&&(Time = [0,1])
Trigger1   = (SysVar(3)>4)
Value = 115
IgnoreHitPause = 1

[State 5020, 1] ;Anim for HIT_LIGHT to HIT_HARD
Type = ChangeAnim
Trigger1 = Time = 0
Trigger1 = GetHitVar(AnimType) != [3,5]
Value = ifelse((GetHitVar(airType) = 1),5000,5010) + GetHitVar(AnimType)

[State 5020, 2] ;Anim for HIT_BACK
Type = ChangeAnim
Trigger1 = Time = 0
Trigger1 = GetHitVar(AnimType) = [3,5]
Value = 5030

[State 5020, 3] ;Anim for HIT_UP/HIT_DIAGUP (only if it exists)
Type = ChangeAnim
Trigger1 = Time = 0
Trigger1 = (GetHitVar(AnimType) = [4,5]) && (SelfAnimExist(5047 + GetHitVar(AnimType)))
Value = 5047 + GetHitVar(AnimType) ;5051 - 4 + Type

[State 5020, 4] ;Freeze Anim
Type = ChangeAnim
Trigger1 = Time > 0
Value = Anim

[State 5020, 5]
Type = ChangeState
Trigger1 = HitShakeOver
Value = 5030

[State 5020, FFB Light]
Type = ForceFeedback
Trigger1 = Anim = 5000
Trigger2 = Anim = 5010
Persistent = 0
Time = 6
waveform = square

[State 5020, FFB Medium]
Type = ForceFeedback
Trigger1 = Anim = 5001
Trigger2 = Anim = 5011
Persistent = 0
Time = 8
waveform = sinesquare
ampl = 110,-1,-.3

[State 5020, FFB Hard]
Type = ForceFeedback
Trigger1 = Anim = 5012
Trigger2 = Anim = 5002
Trigger3 = Anim = 5030
Trigger4 = Anim = [5051,5059]
Persistent = 0
Time = 15
waveform = sinesquare
ampl = 140

;---------------------------------------------------------------------------
; HITA_UP (initial going up)
[Statedef 5030]
Type    = A
MoveType= H
Physics = N
Ctrl = 0

[State 5030, 1]
Type = VelAdd;Gravity
Trigger1 = 1
y = GetHitVar(yaccel)

[State 5030, 2]
Type = HitVelSet
Trigger1 = Time = 0
x = 1
y = 1

[State 5030, 3]
Type = ChangeState
TriggerAll = !HitFall
Trigger1 = HitOver
Trigger2 = Vel Y > 0    ;Hit ground
Trigger2 = Pos Y >= 10  ;.
Value = 5040 ;HITA_RECOV

[State 5030, 4]
Type = ChangeState
TriggerAll = HitFall
Trigger1 = HitOver
Trigger2 = Vel Y > 0    ;Hit ground
Trigger2 = Pos Y >= 10  ;.
Value = 5050 ;HITA_FALL

[State 5030, 5]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 5035 ;HITA_UP (transition)

;---------------------------------------------------------------------------
; HITA_UP_T (transition)
[Statedef 5035]
Type    = A
MoveType= H
Physics = N

[State 5035, 1]
Type = ChangeAnim
Trigger1 = Time = 0
Trigger1 = SelfAnimExist(5035)
Trigger1 = Anim != [5051,5059] ;Not if in hit up Anim
Trigger1 = Anim != 5090 ;Not if hit off ground Anim
Value = 5035

[State 5035, 2]
Type = VelAdd
Trigger1 = 1
y = GetHitVar(yaccel)

[State 5035, 3]
Type = ChangeState
TriggerAll = !HitFall
Trigger1 = HitOver  ;Hit is over
Trigger2 = AnimTime = 0 ;Animation over
Trigger3 = Vel Y > 0    ;Hit ground
Trigger3 = Pos Y >= 10  ;.
Trigger4 = Time = 0     ;No transition Anim
Trigger4 = Anim != 5035 ;.
Value = 5040 ;HITA_RECOV

[State 5035, 4]
Type = ChangeState
TriggerAll = HitFall
Trigger1 = HitOver  ;Hit is over
Trigger2 = AnimTime = 0 ;Anim is over
Trigger3 = Vel Y > 0    ;Hit ground
Trigger3 = Pos Y >= 10  ;.
Trigger4 = Time = 0     ;No transition Anim
Trigger4 = Anim != 5035 ;.
Value = 5050 ;HITA_FALL

;---------------------------------------------------------------------------
; HITA_RECOV (recovering in air, not falling)
[Statedef 5040]
Type    = A
MoveType= H
Physics = N

[State 5040, 1]
Type = ChangeState
Trigger1 = !Alive
Value = 5050

[State 5040, 2]
Type = ChangeAnim
Trigger1 = AnimTime = 0
Trigger1 = Anim != 5040
Trigger2 = Time = 0
Trigger2 = Anim != 5035
Value = 5040

[State 5040, 3]
Type = CtrlSet
Trigger1 = HitOver
Value = 1

[State 5040, 4]
Type = StateTypeSet
Trigger1 = HitOver
MoveType = I

[State 5040, 5]
Type = VelAdd
Trigger1 = 1
y = GetHitVar(yaccel)*(1+0.1*fvar(22))

[State 5040, 6]
Type = ChangeState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 52 ;JUMPLAND

;---------------------------------------------------------------------------
; HITA_FALL (knocked up, falling)
[Statedef 5050]
Type    = A
MoveType= H
Physics = N

[State 5050, 1] ;Change Anim when done with transition
Type = ChangeAnim
Trigger1 = AnimTime = 0
Trigger1 = Anim = 5035
Trigger2 = Time = 0     ;If no transition Anim
Trigger2 = Anim != 5035
Trigger2 = (Anim != [5051, 5059]) && (Anim != [5061, 5069])
Trigger2 = Anim != 5090 ;Not if hit off ground Anim
Value = 5050

[State 5050, 2] ;Coming down Anim
Type = ChangeAnim
Trigger1 = Anim = [5050,5059]
Trigger1 = Vel Y >= ifelse(Anim = 5050, 1, -2)
Trigger1 = SelfAnimExist(Anim+10)
Value = Anim+10
Persistent = 0

[State 5050, 3] ;Gravity
Type = VelAdd
Trigger1 = 1
y = GetHitVar(yaccel)

[State 5050, 4] ;Recover near ground
Type = ChangeState
TriggerAll = Vel Y > 0
TriggerAll = Pos Y >= -20
TriggerAll = alive
TriggerAll = CanRecover
Trigger1 = Command = "x"
Value = 5200 ;HITFALL_RECOVER

[State 5050, 5]; Recover in mid air
Type = ChangeState
TriggerAll = Vel Y > -1
TriggerAll = alive
TriggerAll = CanRecover
Trigger1 = Command = "x"
Value = 5210 ;HITFALL_AIRRECOVER

[State 5050, 6]
Type = ChangeState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= ifelse((Anim = [5051,5059]) || (Anim = [5061,5069]), 0, 25)
Value = 5100 ;HIT_BOUNCE

;---------------------------------------------------------------------------
; HIT_TRIP (shaking)
[Statedef 5070]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0

[State 5070, 1]
Type = ChangeAnim 
Trigger1 = 1
Value = 5070

[State 5070, 2]
Type = ChangeState
Trigger1 = HitShakeOver
Value = 5071

[State 5070, 3]
Type = ForceFeedback
Trigger1 = Time = 0
Time = 12
waveform = sinesquare
ampl = 140

;---------------------------------------------------------------------------
; HIT_TRIP2 (fall through air)
[Statedef 5071]
Type    = A
MoveType= H
Physics = N

[State 5071, 1]
Type = HitVelSet
Trigger1 = Time = 0
x = 1
y = 1

[State 5071, 2] ;Acceleration
Type = VelAdd
Trigger1 = 1
y = GetHitVar(yaccel)

[State 5071, 3] ;Hit ground
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 15
Type = ChangeState
Value = 5110

;---------------------------------------------------------------------------
; HITL_SHAKE
[Statedef 5080]
Type    = L
MoveType= H
Physics = N
VelSet = 0,0

[State 5080, 1] ;Set default Anim
Type = VarSet
Trigger1 = Time = 0
sysvar(2) = ifelse (GetHitVar(yVel) = 0, 5080, 5090)

[State 5080, 2]
Type = VarAdd
Trigger1 = Time = 0
Trigger1 = (Anim = [5081,5089]) || (Anim = [5111,5119])
Trigger1 = SelfAnimExist(sysvar(2) + (Anim % 10))
sysvar(2) = Anim % 10

[State 5080, 3]
Type = VarSet
Trigger1 = Time = 0
Trigger1 = sysvar(2) = 5090
Trigger1 = !SelfAnimExist(5090)
sysvar(2) = 5030

[State 5080, 3] ;Freeze
Type = ChangeAnim
Trigger1 = 1
Value = sysvar(2)

[State 5080, 4]
Type = ChangeState
Trigger1 = HitShakeOver
Trigger1 = GetHitVar(yVel) = 0
Value = 5081 ;HITL_SLIDE

[State 5080, 5]
Type = ChangeState
Trigger1 = HitShakeOver
Trigger1 = GetHitVar(yVel) != 0
Value = 5030 ;HITA_UP

;---------------------------------------------------------------------------
; HITL_SLIDE
[Statedef 5081]
Type    = L
MoveType= H
Physics = C

[State 5081, 1]
Type = HitVelSet
Trigger1 = Time = 0
x = 1

[State 5081, 2]
Type = VelSet
Trigger1 = HitOver
x = 0

[State 5081, 3]
Type = VarSet
Trigger1 = Time = 0
sysvar(0) = 1

[State 5081, 4]
Type = ChangeState
Trigger1 = HitOver
Value = 5110 ;HIT_LIEDOWN

;---------------------------------------------------------------------------
; HIT_BOUNCE (hit ground)
[Statedef 5100]
Type    = L
MoveType= H
Physics = N

[State 5100, 1]
Type = VelSet
Trigger1 = Time = 0
Trigger1 = GetHitVar(fall.yVel) = 0
Trigger1 = Vel x > 1
x = 1

[State 5100, EnvShake]
Type = FallEnvShake
Trigger1 = Time = 0

[State 5100, Var] ;Save fall Velocity
Type = VarSet
Trigger1 = Time = 0
sysvar(1) = floor(Vel y)

[State 5100, 2] ;Hit ground Anim (normal)
Type = ChangeAnim
TriggerAll = Time = 0
Trigger1 = (Anim != [5051,5059]) && (Anim != [5061,5069])
Trigger2 = !SelfAnimExist(5100 + (Anim % 10))
Value = 5100

[State 5100, 3] ;Hit ground Anim (for hit up)
Type = ChangeAnim
Trigger1 = Time = 0
Trigger1 = (Anim = [5051,5059]) || (Anim = [5061,5069])
Trigger1 = SelfAnimExist(5100 + (Anim % 10))
Value = 5100 + (Anim % 10)

[State 5100, 4]
Type = PosSet
Trigger1 = Time = 0
y = 0

[State 5100, 5]
Type = VelSet
Trigger1 = Time = 0
y = 0

[State 5100, 6] ;Reduce speed
Type = VelMul
Trigger1 = Time = 0
x = 0.75

[State 5100, 7]
Type = ChangeState
Trigger1 = Time = 0
Trigger1 = GetHitVar(fall.yVel) = 0
Value = 5110 ;HIT_LIEDOWN

[State 5100, 8]
Type = GameMakeAnim
Trigger1 = Time = 1
Value = 60 + (sysvar(1) > 5) + (sysvar(1) > 14)
Pos = 0, 0
under = sysvar(1) <= 14

[State 5100, 9]
Type = HitFallDamage
Trigger1 = Var(40) < 2
Trigger1 = Time = 3

[State 5100, 10]
Type = PlaySnd
Trigger1 = Time = 1
Value = F7, (sysvar(1) > 5) + (sysvar(1) > 14)

[State 5100, 11]
Type = PosFreeze
Trigger1 = 1

[State 5100, 12]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 5101

[State 5100, 13]
Type = ForceFeedback
Trigger1 = Time = 0
waveform = sinesquare
ampl = 128,-3,-.2,.005
Time = 20

;---------------------------------------------------------------------------
; HIT_BOUNCE (bounce into air)
[Statedef 5101]
Type    = L
MoveType= H
Physics = N

[State 5101, 1] ;Coming hit ground Anim (normal)
Type = ChangeAnim
TriggerAll = Time = 0
Trigger1 = Anim != [5101,5109]
Trigger2 = !SelfAnimExist(5160 + (Anim % 10))
Value = 5160

[State 5101, 2] ;Coming hit ground Anim (for hit up)
Type = ChangeAnim
TriggerAll = Time = 0
Trigger1 = Anim = [5101,5109]
Trigger1 = SelfAnimExist(5160 + (Anim % 10))
Value = 5160 + (Anim % 10)

[State 5101, 3]
Type = HitFallVel
Trigger1 = Time = 0

[State 5101, 4]
Type = PosSet
Trigger1 = Time = 0
y = 20

[State 5101, 5] ;Acceleration
Type = VelAdd
Trigger1 = 1
y = .4

[State 5101, 6] ;Hit ground
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 12
Type = ChangeState
Value = 5110

;---------------------------------------------------------------------------
; HIT_LIEDOWN
[Statedef 5110]
Type    = L
MoveType= H
Physics = N

[State 5110, EnvShake]
Type = FallEnvShake
Trigger1 = Time = 0

[State 5110, 1] ;For hit up/up-diag Type (from State 5081)
Type = ChangeAnim
Persistent = 0
Trigger1 = SelfAnimExist(5110 + (Anim % 10))
Trigger1 = Anim = [5081,5089]
Value = 5110 + (Anim % 10)

[State 5110, 2] ;Hit ground Anim (normal)
Type = ChangeAnim
TriggerAll = Time = 0
TriggerAll = Anim != [5110,5119] ;Not already changed Anim
Trigger1 = Anim != [5161,5169]
Trigger2 = !SelfAnimExist(5170 + (Anim % 10))
Value = 5170

[State 5110, 3] ;Hit ground Anim (for hit up)
Type = ChangeAnim
TriggerAll = Time = 0
TriggerAll = Anim != [5110,5119] ;Not already changed Anim
Trigger1 = Anim = [5161,5169]
Trigger1 = SelfAnimExist(5170 + (Anim % 10))
Value = 5170 + (Anim % 10)

[State 5110, 4]
Type = HitFallDamage
Trigger1 = Var(40) < 2
Trigger1 = Time = 0

[State 5110, 5]
Type = PosSet
Trigger1 = Time = 0
y = 0

[State 5110, Var] ;Get fall Velocity
Type = VarSet
Trigger1 = Time = 0
Trigger1 = GetHitVar(fall.yVel) != 0
sysvar(1) = floor(Vel y)

[State 5110, 6]
Type = PlaySnd
Trigger1 = Time = 0
Trigger1 = !SysVar(0)
Value = F7, (sysvar(1) > 5) + (sysvar(1) > 14)

[State 5110, 7]
Type = GameMakeAnim
Trigger1 = Time = 0
Trigger1 = !SysVar(0)
Value = 60 + (sysvar(1) > 5) + (sysvar(1) > 14)
Pos = 0, 0
under = sysvar(1) <= 14

[State 5110, 8]
Type = VelSet
Trigger1 = Time = 0
y = 0

[State 5110, 9] ;For hit up Type
Type = ChangeAnim
Persistent = 0
TriggerAll = Anim = [5171,5179]
TriggerAll = SelfAnimExist(5110 + (Anim % 10))
Trigger1 = AnimTime = 0
Trigger2 = SysVar(0) ;SysVar(0) = 1 avoids hit ground Anim
Value = 5110 + (Anim % 10)

[State 5110, 10] ;For normal
Type = ChangeAnim
Persistent = 0
TriggerAll = Anim != [5111,5119]
Trigger1 = AnimTime = 0
Trigger2 = SysVar(0) ;SysVar(0) = 1 avoids hit ground frame
Value = 5110

[State 5110, 11] ;If just died
Type = ChangeState
TriggerAll = !alive
Trigger1 = AnimTime = 0
Trigger2 = SysVar(0) ;SysVar(0) = 1 avoids hit ground frame
Trigger3 = Anim = [5110,5119]
Value = 5150

[State 5110, 12]
Type = VarSet
Trigger1 = SysVar(0)
Trigger1 = Time = 0
sysvar(0) = 0

[State 5110, 13] ;Friction
Type = VelMul
Trigger1 = 1
x = 0.85

[State 5110, 14]
Type = ForceFeedback
Trigger1 = alive
Trigger1 = Time = 0
Time = 8
ampl = 240
waveform = sine

[State 5110, 15]
Type = ForceFeedback
Trigger1 = !alive
Trigger1 = Time = 0
ampl = 200, 7, -.467
Time = 30
waveform = sine

;---------------------------------------------------------------------------
; HIT_GETUP
[Statedef 5120]
Type    = L
MoveType= I
Physics = N

[State 5120, 1a] ;Get up Anim (normal)
Type = ChangeAnim
TriggerAll = Time = 0
Trigger1 = Anim != [5111,5119]
Trigger2 = !SelfAnimExist(5120 + (Anim % 10))
Value = 5120

[State 5120, 1b] ;Get up Anim (for hit up/diag-up)
Type = ChangeAnim
TriggerAll = Time = 0
Trigger1 = Anim = [5111,5119]
Trigger1 = SelfAnimExist(5120 + (Anim % 10))
Value = 5120 + (Anim % 10)

[State 5120, 2]
Type = VelSet
Trigger1 = Time = 0
x = 0

[State 5120, 3]           ;778899
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 3

[State 5120, 4]
Type = HitFallSet
Trigger1 = AnimTime = 0
Value = 1

[State 5120, 7]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;---------------------------------------------------------------------------
; HIT_LIEDEAD
[Statedef 5150]
Movehitpersist = Ishelper
Hitdefpersist = Ishelper

[State 5150,StateTypeSet]
Type = StateTypeSet
Trigger1 = Ishelper(156) || Ishelper(275) || Ishelper(659)
Trigger2 = IsHelper(3240) || IsHelper(3241) || IsHelper(3242) || IsHelper(3310) || IsHelper(4110)
Trigger3 = IsHelper(16100) || IsHelper(35000) || IsHelper(35100)
StateType = L
MoveType = H
Physics = N

[State 5150,StateTypeSet]
Type = StateTypeSet
Trigger1 = Ishelper(655) || Ishelper(656) || Ishelper(657) || Ishelper(658) || Ishelper(1205) || Ishelper(1206)
Trigger2 = Ishelper(1260) || Ishelper(1261) || Ishelper(1262) || Ishelper(1263) || Ishelper(1264) || Ishelper(3510)
StateType = A
MoveType = A
Physics = N

;[State 5150,StateTypeSet]
;Type = StateTypeSet
;Trigger1 =  
;StateType = A
;MoveType = I
;Physics = N

[State 31000, Screenbound]
Type = ScreenBound
Trigger1 = Ishelper
Value = 0
Ignorehitpause=1

[State 5150,StateTypeSet]
Type = StateTypeSet
Trigger1 = !Ishelper
StateType = L
MoveType = H
Physics = N

;-| 特殊KO |--------------------------------------
[State 5150, AS相手]; サラスヴァティー?メルトアウトでKOした場合は相手を透明化
Type = AssertSpecial
TriggerAll = !IsHelper
Trigger1 = Name != "Scathacha"
Flag = Invisible
Flag2 = NoShadow
IgnoreHitPause = 1

[State 5150, CA2相手]; サラスヴァティー?メルトアウトでKOした場合は相手を透明化
Type = ChangeAnim2
TriggerAll = !IsHelper
Trigger1 = Name != "Scathacha"
Trigger1 = Time = 0
Value = 5150
IgnoreHitPause = 1

[State 5150, PS相手]; 速度停止
Type = VelSet
TriggerAll = !IsHelper
Trigger1 = Name != "Scathacha"
Trigger1 = Time = 0
X = 0
Y = 0
IgnoreHitPause = 1

[State 5150, PS相手]; 画面外へ移動
Type = PosSet
TriggerAll = !IsHelper
Trigger1 = Name != "Scathacha"
Trigger1 = Time = 0
X = 5
Y = 200
IgnoreHitPause = 1

[State 5150, VelMul] ;Friction
Type = VelMul
TriggerAll = !IsHelper
Trigger1 = 1
X = 0.85

[State 5150, VelSet] ;Friction
Type = VelSet
TriggerAll = !IsHelper
Trigger1 = Vel X < .05
Persistent = 0
X = 0

[State 5150, カメラ無視]
Type = ScreenBound
Trigger1 = 1
Value = 0
MoveCamera = 0,0

[State 5150, 1] ;Normal Anim
Type = ChangeAnim
TriggerAll = !IsHelper
TriggerAll = Name = "Scathacha"
TriggerAll = Time = 0
TriggerAll = SelfAnimExist(5140)
Trigger1 = (Anim != [5111,5119]) && (Anim != [5171,5179])
Trigger2 = !SelfAnimExist(5140 + (Anim % 10))
Value = 5140

[State 5150, 3] ;Hit up Type Anim
Type = ChangeAnim
TriggerAll = !IsHelper
TriggerAll = Name = "Scathacha"
Trigger1 = Time = 0
Trigger1 = (Anim = [5111,5119]) || (Anim = [5171,5179])
Trigger1 = SelfAnimExist(5140 + (Anim % 10))
Value = 5140 + (Anim % 10)

[State 5150, 4] ;Match over Anim
Type = ChangeAnim
Persistent = 0
TriggerAll = !IsHelper
TriggerAll = Name = "Scathacha"
;Trigger1 = Time = 0
Trigger1 = MatchOver = 1
Trigger1 = Anim = [5140,5149]
Trigger1 = SelfAnimExist(Anim+10)
Value = Anim+10

[State 5150, 5] ;Switch to 5110 if liedead Anim does not exist
Type = ChangeAnim
TriggerAll = !IsHelper
TriggerAll = Name = "Scathacha"
Trigger1 = Time = 0
Trigger1 = Anim != [5140,5159]
Trigger1 = Anim != [5110,5119]
Value = 5110

[State 5150, 6] ;Friction
Type = VelMul
TriggerAll = !Ishelper
Trigger1 = 1
x = 0.85

[State 5150, 7] ;Friction
Type = VelSet
TriggerAll = !Ishelper
Trigger1 = Vel x < .05
Persistent = 0
x = 0

[State 5150, 8]
Type = NotHitBy
Trigger1 = !IsHelper(35100)
Value = SCA
Time = 1

;---------------------------------------------------------------------------
; HIT_FALLRECOVER (still falling)
[Statedef 5200]
Type    = A
MoveType= H
Physics = N


[State 5200, 1] ;Change Anim if done with transition
Type = ChangeAnim
Trigger1 = Anim = 5035
Trigger1 = AnimTime = 0
Value = 5050

[State 5200, 2]
Type = VelAdd
Trigger1 = 1
y = GetHitVar(yaccel)*(1+0.1*fvar(22))

[State 5200, 3]
Type = SelfState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 10
Value = 5201

;---------------------------------------------------------------------------
; HIT_FALLRECOVER (on the ground)
[Statedef 5201]
Type    = A
MoveType= H
Physics = A
Anim = 5200

;---------------------------------------------------------------------------


[State 5201, 1] ;Turn if not facing opponent
Type = Turn
Trigger1 = Time = 0
Trigger1 = p2dist X < -5

[State 5201, 2]
Type = VelSet
Trigger1 = Time = 0
x = -.15
y = -3.5

[State 5201, 3]
Type = PosSet
Trigger1 = Time = 0
y = 0

[State 5201, 4]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 1

[State 5201, 5] ;Blink white
Type = PalFX
Trigger1 = Time = 0
Time = 3
add = 128,128,128 ;256,256,256

[State 5201, 6]
Type = GameMakeAnim
Trigger1 = Time = 1
Value = 60
Pos = 0, 0
under = 1

;---------------------------------------------------------------------------
; HIT_AIRFALLRECOVER
[Statedef 5210]
Type    = A
MoveType= I
Physics = N
Anim = 5210
Ctrl = 0

;---------------------------------------------------------------------------

[State 5210, 1] ;Blink white
Type = PalFX
Trigger1 = Time = 0
Time = 3
add = 128,128,128 ;256,256,256

[State 5210, 1]
Type = PosFreeze
Trigger1 = Time = 0
Value = 4

[State 5210, 2] ;Turn if not facing opponent
Type = Turn
Trigger1 = Time = 0
Trigger1 = p2dist X < -20

[State 5210, 1]
Type = VelMul
Trigger1 = Time = 4     ; = 4
x = .8
y = .8




[State 5210, 1]
Type = VelAdd
Trigger1 = Time = 4
y = -0.9

[State 5210, 1]
Type = VelMul
Trigger1 = Time = 4
Trigger1 = Vel Y > 0
y = .5



[State 5210, 1]
Type = VelAdd
Trigger1 = Time = 4
Trigger1 = Vel Y > -3
y = -1.5

[State 5210, 1]
Type = VelAdd
Trigger1 = Time = 4
Trigger1 = Vel Y > -2
y = -1.2

[State 5210, 2] ;Go up
Type = VelAdd
Trigger1 = Time = 4
Trigger1 = Command = "holdup"
y = -5

[State 5210, 2] ;Go down
Type = VelAdd
Trigger1 = Time = 4
Trigger1 = Command = "holddown"
y = 5

[State 5210, 2] ;Go fwd
Type = VelMul
Trigger1 = Time = 4
Trigger1 = Command = "holdfwd"
x = 5

[State 5210, 2] ;Go back
Type = VelAdd
Trigger1 = Time = 4
Trigger1 = Command = "holdback"
x = -5



[State 5210, 1]
Type = VelMul
Trigger1 = Time > 4     ; = 4
x = 0.95 -0.1*( Vel X !=[-5,5] )
;y = 1.1

[State 5210, 3]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 2

[State 5210, 4]           ;总共22帧
Type = CtrlSet
Trigger1 = var(59) = 0      ;人类玩家可以控制   AI则为不可控
Trigger1 = Time = 14
Value = 1

[State 5210, 5]
Type = VelAdd;Gravity
Trigger1 = Time >= 4
y = 0.35 +0.05*(life < 0.35*lifemax)  +0.05*(life < 0.15*lifemax) +0.1

[State 5210, 5] ;Land on ground
Type = ChangeState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 52 ;JUMP_LAND
Ctrl = 1


;---------------------------------------------------------------------------
; Continue?
[Statedef 5500]
Type = S
Ctrl = 0
Anim = 5300
VelSet = 0,0

[State 5500, 1] ;Use continue Animation if available
Type = ChangeAnim
Trigger1 = Time = 0
Trigger1 = SelfAnimExist(5500)
Value = 5500

;---------------------------------------------------------------------------
; Initialize (at the start of the round)
[Statedef 5900]
Type = S

[State 5900, 1] ;Clear all int variables
Type = VarRangeSet
Trigger1 = roundsexisted = 0
Value = 0

[State 5900, 2] ;Clear all float variables
Type = VarRangeSet
Trigger1 = roundsexisted = 0
fValue = 0

[State 5900, 4];乱数
Type = varset
Trigger1 = 1
v = 0
Value = Random

[State 181, 1]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 1

[State 5900, NP];
Type = VarSet
Trigger1 = Fvar(2) > 0
fvar(2) = FVar(2)*0.8 
IgnoreHitPause = 1
Persistent     = 0

[State 5900, 3] ;Intro for round 1                    仅第一回合 自我介绍
Type = ChangeState
Trigger1 = roundsexisted = 0
Value = 190

[State 5900, 3] ;Intro for round 1                    仅第一回合 自我介绍
Type = ChangeState
Trigger1 = roundsexisted != 0
Value = 0

;===========================================================================
;-| 脫離用 |----------------------------------------------------------------
[Statedef 4815]
Type = U
MoveType = I  
Physics = U
Movehitpersist = !IsHelper
Hitdefpersist = !IsHelper
Ctrl = 0

[State 4815, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoWalk
Flag2 = NoAutoTurn

[State 4815]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 1

[State 115]
Type = VarAdd
Trigger1 = !Ishelper
Trigger1 = Var(40) > 5
Trigger1 = Time = 0
var(51) = 5
IgnoreHitPause = 0

[State 4815];
Type = Explod
TriggerAll = (Alive)&&(!Ishelper)&&(Var(40)>4)&&(RoundState>2)&&(NumExplod(31120)=0)
Trigger1 = Life < Var(51)
Trigger2 = Life = 0
Anim = 31120
ID = 31120
ReMoveTime = 999999999999
IgnoreHitPause = 1

[State -1]
Type = Hitoverride
Trigger1 = (Var(40)>3)
Attr = ,AA,AT,AP
Stateno = 4815
Time = 1
IgnoreHitPause = 1

[State 4815]
Type = DefenceMulSet
Trigger1 = 1
Value = .1

[State 4815, HITSHAKE] ;Freeze anim
Type = ChangeAnim
Trigger1 = Time > 0
Value = Anim
Elem  = AnimElemNo(0)

[State 4815, End]
Type = ChangeState
TriggerAll = Alive
Trigger1   = Anim = 200 || Anim = 210 || Anim = 230 || Anim = 240
Trigger2   = Anim = 270 || Anim = 400 || Anim = 410 || Anim = 420
Trigger3   = Anim = 600 || Anim = 610 || Anim = 620
Trigger4   = Anim = 1100 || Anim = 1110 || Anim = 3100
Value = Anim
Ctrl = 0

[State 4815, End]
Type = ChangeState
Trigger1 = Alive
Value = 115
Ctrl = 0

[State 4815, VelSet]
Type = VelSet
Trigger1 = !Alive
X = GetHitVar(XVel)
Y = GetHitVar(YVel)

[State 4815, End]
Type = ChangeState
Trigger1 = !Alive
Value = 5050
