;===============================================================================================
;---| 奪取專用狀態列 |--------------------------------------------------------------------------
;===============================================================================================
;===========================================================================
;-| 普通浮空的带入 |--------------------------------------------------------
[Statedef 6911]
Type    = A
MoveType= H
Physics = N
Ctrl = 0
;VelSet = -3,10.5
VelSet = -0.5,-5
Sprpriority = 1

[State 6911, green]
Type = PalFX
Trigger1 = Time <= 10
Trigger1 = Time%2 = 0
Time = 1
Add = 12,222,12

[State 6911];
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 6;9
Ignorehitpause = 1

[State 6911, 1]
Type = ChangeAnim;2       ;带入自身动画 1   而不是 对方动画 2
Trigger1 = Time = 0
Value = Ifelse(SelfAnimExist(5040),5040,41)     ;5210 用原地跳跃代替受身 因为有些角色没有受身
Ignorehitpause = 1

[State 6911, 1]
Type = PosFreeze
Trigger1 = Time >= 0
Trigger1 = Time < 2
Value = 1
Ignorehitpause = 1

[State 6911]
Type = VelSet
Trigger1 = Time = 2  ;Animelem = 3
X = -1.5
Y = -3.5 + 0.5*(Pos Y < -25)  + 0.5*(Pos Y < -50)  ;+ 0.5*(Pos Y < -75)
Ignorehitpause = 1

[State 6911, 1]
Type = VelAdd
Trigger1 = Time > 2    ;AnimelemTime(3) > 0
Y = 0.45   +0.05*(Time > 10) +0.05*(Time > 20)   +0.05*(Time > 30)  +0.05*(Time > 40)  +0.05*(Time > 50)
Ignorehitpause = 1

[State 6911, 3]
Type = SelfState
TriggerAll = Time > 2
TriggerAll = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 52

[State 820, 1]            ;防止卡住
Type = SelfState
Trigger1 = Time > 180
Value = 5210
Ignorehitpause=1

;===========================================================================
;-| 流星 - 敵人狀態旋轉 |---------------------------------------------------
[Statedef 3120]
Type    = A
MoveType= H
Physics = N
Sprpriority = 1

[State 3120, 1]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 3120
Ignorehitpause = 1

[State 3120, PlayerPush]
Type = PlayerPush
Trigger1 = 1
Value = 1     ;    碰撞  =1   ,无碰撞 = 0

[State 3120];
Type = NotHitBy
Trigger1 = Time < 15
Trigger2 = Pos Y > -95
Value = SCA
Time =1
Ignorehitpause = 1

[State 3120]
Type = LifeAdd
Trigger1= Time = 0
Value = -0.02*LifeMax
Absolute = 1
Ignorehitpause = 1
Persistent = 0

[State 3120, AngleDraw]
Type = AngleDraw
Trigger1 =  Time > 2
Value = 30 * Time   - 60

[State 3120]
Type = VelSet
Trigger1 = Time = 0  ;Animelem = 3
X = -1
Y = -7.5 - 1.5*(Pos Y > -5)
Ignorehitpause = 1

[State 3120, 1] ;          重力
Type = VelAdd
Trigger1 = Time > 13
Y = 0.5   +0.1*(Time > 20)   +0.1*(Time > 30)  +0.1*(Time > 40)
Ignorehitpause = 1

[State 3120, 3]
Type = SelfState
TriggerAll = Time > 11
Trigger1 = (Vel Y > 0) && (Pos Y >= 0)
Value = 5100
;Ignorehitpause = 1

[State 3120, 1]            ;防止卡住
Type = SelfState
Trigger1 = Time > 180
Value = 5210
Ignorehitpause=1

;===========================================================================
;-| 横向击飞至墙边 - step 1 |-----------------------------------------------
[Statedef 4915]
Type    = A
MoveType= H
Physics = N
Sprpriority = 1
VelSet = 0,0

[State 4915, 消除帮助物体]
Type=ChangeState
Trigger1=Ishelper
Value=6919
Ignorehitpause=1

[State 4915]
Type = Turn
Trigger1 = Time = 0
Trigger1 = EnemyNear,Facing = Facing
Ignorehitpause = 1


[State 4915, 2];无敌
Type = NotHitBy
Trigger1 = 1
Value = SCA

[State 4915, 1]
Type = ChangeAnim
Trigger1 = 1
Value = 5050

[State 4915, 3]
Type = ChangeState
Trigger1 = GetHitVar(hitshakeTime) = 0
Value = 4916
Ignorehitpause=1

;===========================================================================
;-| 横向击飞至墙边 - step 2 |-----------------------------------------------
[Statedef 4916]
Type    = A
MoveType= H
Physics = N
Sprpriority = 1
VelSet = -19,-3

[State 4916, 2];无敌
Type = NotHitBy
Trigger1 = 1
Value = SCA

[State 4916, 1]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 4916

[State 4916, 1]
Type = VelAdd
Trigger1 = Time != 0
Y = 0.2

[State 4916, 3]
Type = ChangeState
Trigger1 = BackEdgedist < 20
Value = 4917
Ignorehitpause=1

[State 4916, 3]
Type = SelfState
TriggerAll = Vel Y > 0
Trigger1 = Pos Y >= 5
Value = 5110
Ignorehitpause=1

;===========================================================================
;-| 横向击飞至墙边 - step 3 |-----------------------------------------------
[Statedef 4917]
Type    = A
MoveType= H
Physics = N
Sprpriority = 1
VelSet = 0,0

[State 4917]
Type = LifeAdd
Trigger1= Time = 0
Value = -0.01*LifeMax
Kill = 0
Absolute = 1
Ignorehitpause = 1
Persistent = 0

[State 4917, 4]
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

[State 4917, 2];无敌
Type = NotHitBy
Trigger1 = 1
Value = SCA

[State 4917, 1]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 4917

[State 4917, 3]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 4918
Ignorehitpause = 1

;===========================================================================
;-| 横向击飞至墙边 - step 4 - 撞墙后 下落 |---------------------------------
[Statedef 4918]
Type    = A
MoveType= H
Physics = N
Sprpriority = 1
VelSet = 5.5,-4.4

;--------------------速度
[State 4918]
Type = VelMul
Trigger1 = Time > 0
Trigger1 = Vel X !=[-0.9,0.9]
X = 0.95 -0.05*(   (EnemyNear,Pos X - Pos X)*Facing  < 75)  -0.05*(   (EnemyNear,Pos X - Pos X)*Facing  < 35)

[State 4918]
Type = Turn
Trigger1 = Time = 0

[State 4918, 1]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 4918

[State 4918, 1]
Type = VelAdd
Trigger1 = Time >= 0
Y = 0.28 +0.05*(Time>10)+0.05*(Time>20)+0.05*(Time>30)+0.05*(Time>40)  ; 下落速度   .21

[State 4918, 3]
Type = SelfState
TriggerAll = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 5110
Ignorehitpause=1

;===========================================================================
;-| 空中專用奪取狀態 - 敵人狀態 |-------------------------------------------
[Statedef 4820]
Type    = A
MoveType= H
Physics = N
Sprpriority = 1

[State 4820, PlayerPush]
Type = PlayerPush
Trigger1 = 1
Value = 1     ;    碰撞  =1   ,无碰撞 = 0

[State 4820, 0];
Type = NotHitBy
Trigger1 = Time < 2
Value = SCA
Time = 1
Ignorehitpause = 1

[State 4820, 1]
Type = LifeAdd
Trigger1 = Time = 0
Value = -0.002*LifeMax
kill = 0
Absolute = 1
Ignorehitpause = 1
Persistent = 0

[State 15001, 速度有効]
Type = HitVelSet
Trigger1 = Time = 0
X = 1
Y = 1

[State 4820, 2]
Type = Turn
Trigger1 = Time = 0
Trigger1 = EnemyNear,Facing = Facing
Ignorehitpause = 1

[State 4820, Width]
Type = Width
Trigger1 = 1;Animelem = 1
Edge = 20,20

[State 4820, 3]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 4820
Ignorehitpause = 1

[State 4820, 4]
Type = PosFreeze
Trigger1 = Time < 11
Value = 1
Ignorehitpause = 1

[State 4820, 5]
Type = VelAdd
Trigger1 = Time > 11
y = 0.4   +0.1*(Time > 20)   +0.1*(Time > 30)  +0.1*(Time > 40)      - 0.02   ;最后为调节
Ignorehitpause = 1

[State 4820, 6]
Type = ChangeState
TriggerAll = Alive
Trigger1 = CanRecover
Trigger1 = Command = "recovery"
;Trigger1 = Time > 11 +6+ 3*(1)
Value = 6911
Ctrl = 0

[State 4820, 7]
Type = SelfState
TriggerAll = Time > 11
TriggerAll = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 5100
;Ignorehitpause = 1

[State 4820, 8]            ;防止卡住
Type = SelfState
Trigger1 = Time > 90
Value = 5210
Ignorehitpause=1

;===========================================================================
;-| 浮空專用奪取狀態 - 敵人狀態 - 自带受身 |--------------------------------
[Statedef 4821];6124
Type    = A
MoveType= H
Physics = N
Sprpriority = 1

[State 4821, PlayerPush]
Type = PlayerPush
Trigger1 = 1
Value = 1     ;    碰撞  =1   ,无碰撞 = 0

[State 4821];
Type = NotHitBy
Trigger1 = Time < 2
trigger2 = Pos Y > -15
Value = SCA
Time =1
Ignorehitpause = 1

[State 4821]
Type = LifeAdd
Trigger1= Time = 0
Value = -0.005*LifeMax
kill = 0
Absolute = 1
Ignorehitpause = 1
Persistent = 0

[State 4821]
Type = Turn
Trigger1 = EnemyNear,Facing = Facing
Trigger1 = Time = 0
Ignorehitpause = 1

[State 4821, Width];画面端の押し戻し判定
Type = Width
Trigger1 = 1;Animelem = 1
Edge = 12,12

[State 4821, 1]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 4821
Ignorehitpause = 1

[State 4821, 1]
Type = PosFreeze
Trigger1 = Time >= 0
Trigger1 = Time < 11
Value = 1
Ignorehitpause = 1

[State 4821]
Type = VelSet
Trigger1 = Time = 11  ;Animelem = 3
x = -0.9
y = -9.5 + 1.5*(Pos Y < -25)  + 1.5*(Pos Y < -50)    +1 ;浮空力
Ignorehitpause = 1

[State 4821, 1] ;          重力
Type = VelAdd
Trigger1 = Time > 13    ;AnimelemTime(3) > 0
y = 0.5   +0.1*(Time > 20)   +0.1*(Time > 30)  +0.1*(Time > 40)
Ignorehitpause = 1

[State 4821, 5]
Type = ChangeState
Trigger1 = Alive
Trigger1 = Time > 11 + 30       ;转为 受身时间
Value = 6911
Ctrl = 0

[State 4821, 3]
Type = SelfState
TriggerAll = Time > 11
TriggerAll = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 5100
;Ignorehitpause = 1

[State 4821, 1]            ;防止卡住
Type = SelfState
Trigger1 = Alive
Trigger1 = Time > 180
Value = 5210
Ignorehitpause=1

;===========================================================================
;-| 空中專用奪取狀態 - 敵人狀態 - 增加狀態號 - 防止一部攻擊無限連 |---------
[Statedef 4823]
Type    = A
MoveType= H
Physics = N
Sprpriority = 1

[State 4823, PlayerPush]
Type = PlayerPush
Trigger1 = 1
Value = 1     ;    碰撞  =1   ,无碰撞 = 0

[State 4823, 0];
Type = NotHitBy
Trigger1 = Time < 2
Value = SCA
Time = 1
Ignorehitpause = 1

[State 4823, 1]
Type = LifeAdd
Trigger1 = Time = 0
Value = -0.002*LifeMax
kill = 0
Absolute = 1
Ignorehitpause = 1
Persistent = 0

[State 4823, 速度有効]
Type = HitVelSet
Trigger1 = Time = 0
X = 1
Y = 1

[State 4823, 2]
Type = Turn
Trigger1 = Time = 0
Trigger1 = EnemyNear,Facing = Facing
Ignorehitpause = 1

[State 4823, Width]
Type = Width
Trigger1 = 1;Animelem = 1
Edge = 20,20

[State 4823, 3]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 4820
Ignorehitpause = 1

[State 4823, 4]
Type = PosFreeze
Trigger1 = Time < 11
Value = 1
Ignorehitpause = 1

[State 4823, 5]
Type = VelAdd
Trigger1 = Time > 11
y = 0.4   +0.1*(Time > 20)   +0.1*(Time > 30)  +0.1*(Time > 40)      - 0.02   ;最后为调节
Ignorehitpause = 1

[State 4823, 6]
Type = ChangeState
TriggerAll = Alive
Trigger1 = CanRecover
Trigger1 = Command = "recovery"
;Trigger1 = Time > 11 +6+ 3*(1)
Value = 6911
Ctrl = 0

[State 4823, 7]
Type = SelfState
TriggerAll = Time > 11
TriggerAll = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 5100
;Ignorehitpause = 1

[State 4823, 8]            ;防止卡住
Type = SelfState
Trigger1 = Time > 90
Value = 5210
Ignorehitpause=1

;===========================================================================
;-| 永タゲ - 超即死改ステート弄り |-----------------------------------------
[Statedef 4830]
Type = U
MoveType = U
Physics = N
Hitdefpersist = 1
Movehitpersist = 1

[State 4830,2]
Type = Gravity
Trigger1 = (StateType=A && Pos Y)
Ignorehitpause = 1

[State 4830,3]
Type = ChangeAnim2
Trigger1 = Anim!= 5000 + 30*(StateType=A)
Value = 5000 + 30*(StateType=A)
Elem = 1+!!HitpauseTime
Ignorehitpause = 1

[State 4830,4]
Type=HitBy
Trigger1=1
Value=SCA,AA,AP,AT
Time=-1
Ignorehitpause=1

[State 4830,5]
Type=HitBy
Trigger1=1
Value2=SCA,AA,AP,AT
Time=-1
Ignorehitpause=1

[State 4830,6]
Type=HitBy
Trigger1=!Time
Value=
Time=2
Ignorehitpause=1

[State 4830,7]
Type=HitBy
Trigger1=!Time
Value2=
Time=2
Ignorehitpause=1

[State 4830,8]
Type=HitOverRide
Trigger1=1
Time=-1
attr=
slot=0
Ignorehitpause=1

[State 4830,9]
Type=HitOverRide
Trigger1=1
Time=-1
attr=
slot=1
Ignorehitpause=1

[State 4830,10]
Type=HitOverRide
Trigger1=1
Time=-1
attr=
slot=2
Ignorehitpause=1

[State 4830,11]
Type=HitOverRide
Trigger1=1
Time=-1
attr=
slot=3
Ignorehitpause=1

[State 4830,12]
Type=HitOverRide
Trigger1=1
Time=-1
attr=
slot=4
Ignorehitpause=1

[State 4830,13]
Type=HitOverRide
Trigger1=1
Time=-1
attr=
slot=5
Ignorehitpause=1

[State 4830,14]
Type=HitOverRide
Trigger1=1
Time=-1
attr=
slot=6
Ignorehitpause=1

[State 4830,15]
Type=HitOverRide
Trigger1=1
Time=-1
attr=
slot=7
Ignorehitpause=1

[State 4830,16]
Type=Defencemulset
Trigger1=1
Value=1
Ignorehitpause=1

[State 4830,17]
Type=CtrlSet
Trigger1=1
Value=0
Ignorehitpause=1

[State 4830,18]
Type=VelSet
Trigger1=Pos Y>=0
x=0
y=0
Ignorehitpause=1

[State 4830]
Type = StateTypeSet
TriggerAll = !Ishelper&&NumEnemy&&Alive
Trigger1 = HitPauseTime <= 1
MoveType = A
IgnoreHitPause=1

[State 4830]
Type = HitDef
TriggerAll = !Ishelper&&NumEnemy&&Alive
Trigger1 = HitPauseTime <= 1
attr=,NA
damage=0
animtype=Light
guardflag=
numhits=0
hitflag=MAFD
priority=7,Hit
pausetime=8,0
sparkno=-1
sparkxy=-1
hitsound=-1
guard.sparkno=-1
guardsound=-1
ground.type=high
ground.slidetime=0
ground.hittime=0
ground.velocity=0,0
airguard.velocity=0,0
air.velocity=0,0
air.hittime=0
air.fall=0
fall.recover=1
down.hittime=0
down.bounce=1
fall=0
ground.cornerpush.veloff=0
air.cornerpush.veloff=0
down.cornerpush.veloff=0
guard.cornerpush.veloff=0
airguard.cornerpush.veloff=0
ignorehitpause=1

[State 4830]
Type = ChangeState
TriggerAll= (!Ishelper&&NumEnemy&&Alive&&Name!="Scathacha")
Trigger1 = (HitPauseTime > 1)
Value = 514240
Persistent = 256
Ignorehitpause = 1

[State 4830,20]
Type = ChangeState
Trigger1 = Time>15||!Alive
Value = 4030
Persistent = 256
Ignorehitpause = 1

;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
;==============================常用 【敌人】被带入状态 ==============
;倒地   弹地            极速下落
[Statedef 3261]
Type    = A
MoveType= H
Physics = N
VelSet = -3,20
Sprpriority = 1

[State 3261]
Type = LifeAdd
Trigger1= Time = 0
Value = -0.01*LifeMax      ;0.05
kill = 0
Absolute = 1
Ignorehitpause = 1
Persistent = 0

[State 3261, 2];无敌
Type = NotHitBy
Trigger1 = 1
Value = SCA
Ignorehitpause=1

[State 3261, CA-2]
Type = ChangeAnim
Trigger1 = Time = 0
Trigger1 = Anim != 5030
Value = 5030
Ignorehitpause=1

[State 3261, 1]
Type = PosFreeze
Trigger1 = Time >= 0
Trigger1 = Time < 12
Value = 1
Ignorehitpause=1

[State 3261]
Type = VelSet
Trigger1 = Time = 12
x = -5
y = 20
IgnoreHitPause = 1
Persistent = 0

[State 3261]
Type = velAdd
Trigger1 = Time > 12
;x = 0.1
y = 3
Ignorehitpause=1

[State 3261, 1]            ;防止卡住
Type = SelfState
Trigger1 = Time > 180
Value = 5210
Ignorehitpause = 1

[State 3261, 1]
Type = ChangeState
Trigger1 = Pos Y > 5
Trigger1 = Vel Y > 0
Value = 3262
;Ignorehitpause=1

;---------------------------------------------------------------------------
;倒地 可追加扫地           弹起
[Statedef 3262]
Type    = A
MoveType= H
Physics = N
VelSet = -2.5,-5
Sprpriority = 1

[State 3262];
Type = NotHitBy
Trigger1 = Time < 2
Value = SCA
Time =1
Ignorehitpause = 1

[State 3262, CA-2]
Type = ChangeAnim
Trigger1 = Time = 0
Trigger1 = Anim != 5100
Value = 5100
Ignorehitpause=1

[State 3262, 1]
Type = PosFreeze
Trigger1 = Time >= 0
Trigger1 = Time < 6
Value = 1
Ignorehitpause=1

[State 3262, CA-2]
Type = ChangeAnim
Trigger1 = Time = 6
Trigger1 = Anim != 5050
Value = 5050
Ignorehitpause=1

;[State 3262, 1]
;Type = ChangeAnim2
;Trigger1 = Time = 0
;Value = 252

[State 3262]
Type = Envshake
Trigger1 = Time = 0
Time = 10
freq = 60
ampl = -4
Ignorehitpause=1

[State 3262, 堏摦]
Type = VelAdd
Trigger1 = Time > 6
y = 0.35
Ignorehitpause=1

[State 820, 1]            ;防止卡住
Type = SelfState
Trigger1 = Time > 60
Value = 5210
Ignorehitpause=1

[State 820, 1]                   ;不受身倒地
Type = ChangeState
Trigger1 = Pos Y >= 0
Trigger1 = Vel Y > 0
Value = 3263
;Ignorehitpause=1

;---------------------------------------------------------------------------
;倒地
[Statedef 3263]
Type    = L
MoveType= H
Physics = S
VelSet = 0,0
Sprpriority = 1

[State 3263]
Type = PosSet
Trigger1 = Time = 0
Y = 0
Ignorehitpause = 1

[State 3263, 2];无敌
Type = NotHitBy
Trigger1 = 1
Value = SCA
Ignorehitpause=1

[State 3263, Width]; 挤出空间 为了逆向
Type = Width
Trigger1 = 1
Edge = (-1)*const(size.ground.back)-3,const(size.ground.front)+3
Ignorehitpause=1

[State 3263, 1]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 3263
Ignorehitpause=1

[State 3263, 1]            ;防止卡住
Type = SelfState
Trigger1 = Time > 180
Value = 5210
Ignorehitpause=1

[State 3263, 1]
Type = SelfState
Trigger1 = AnimTime = 0
Trigger1 = Alive
Value = 5120
;Ignorehitpause=1

[State 3263, 1]
Type = SelfState
Trigger1 = AnimTime = 0
Trigger1 = !Alive
Value = 5150
;Ignorehitpause=1

;===============================================================================================
;===============================================================================================

[Statedef 6919]        ;将对方被挡身的helper带入并消除explod
Type=U
MoveType=U
Physics=U
[State ]
Type=removeexplod
Trigger1=1
Ignorehitpause=1
[State ]
Type=SelfState
Trigger1=!Ishelper
Value=5210
Ignorehitpause=1
[State ]
Type=destroyself
Trigger1=1
Ignorehitpause=1
