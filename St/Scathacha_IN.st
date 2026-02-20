;===============================================================================================
;---| 演出関係ステート |------------------------------------------------------------------------
;===============================================================================================
;イントロや演出関係など技以外のステート
;
;===============================================================================================
; - 敗北イントロ -
;===============================================================================================
;
; RoundState
;  0 - Pre-Intro : 試合前、画面がフェードインしている状態
;  1 - Intro	 : 登場モーション中
;  2 - Fight	 : バトル中
;  3 - Pre-over  : 決着がついた瞬間
;  4 - Over	 : 勝利モーション中
;
;===========================================================================
;-| タイムオーバー・敗北 |--------------------------------------------------
[Statedef 170]
Type = S
Anim = 170
VelSet = 0,0
Ctrl = 0

[State 170]
Type = PosSet
Trigger1 = Time = 0
Y = 0

[State 170, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;===========================================================================
;-| タイムオーバー・引き分け |----------------------------------------------
[Statedef 175]
Type = S
VelSet = 0,0
Ctrl = 0

[State 170]
Type = PosSet
Trigger1 = Time = 0
Y = 0

[State 175, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Value = 170

[State 175, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;===============================================================================================
; - 勝利イントロ -
;===============================================================================================
;
;===========================================================================
;-| 勝利イントロ・分岐 |----------------------------------------------------
;※common1.cnsには無いけど、これもコモンステート
[Statedef 180]
Type = S
Ctrl = 0

[State 180, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

[State 180, ChangeState次ラウンドへ]
Type = ChangeState
Trigger1 = MatchOver = 1
Trigger1 = Var(0) < 500
Trigger1 = Time = 0
Value = 181

[State 180, ChangeState次ラウンドへ]
Type = ChangeState
Trigger1 = MatchOver = 1
Trigger1 = Time = 0
Value = 185

[State 180, ChangeState次ラウンドへ]
Type = ChangeState
Trigger1 = MatchOver = 0
Trigger1 = Var(0) <= 500
Trigger1 = Time = 0
Value = 182

[State 180, ChangeState次ラウンドへ]
Type = ChangeState
Trigger1 = MatchOver = 0
Trigger1 = Time = 0
Value = 186

;===========================================================================
;-| 勝利分岐1-1・微笑む |---------------------------------------------------
[Statedef 181]
Type = S
Anim = 181
VelSet = 0, 0
Ctrl = 0

[State 181]
Type = SelfState
Trigger1 = RoundState < 4
Value = 0;35002
Ignorehitpause = 1
Pausemovetime = 9999999
Supermovetime = 9999999

[State 600, 1];
Type = PlaySnd
Trigger1 = Animelem = 7
Value = 10180,1
Channel = 9

[State 181, ポーズ中]
Type = AssertSpecial
Trigger1 = !IsHelper
Trigger1 = Time < 385
Flag = RoundNotOver

;===========================================================================
;-| 勝利分岐1-1・微笑む |---------------------------------------------------
[Statedef 182]
Type = S
Anim = 182
VelSet = 0, 0
Ctrl = 0

[State 182]
Type = SelfState
Trigger1 = RoundState < 4
Value = 0;35002
Ignorehitpause = 1
Pausemovetime = 9999999
Supermovetime = 9999999

[State 182, 1];
Type = PlaySnd
Trigger1 = Animelem = 7
Value = 10180,2
Channel = 9

[State 182, ポーズ中]
Type = AssertSpecial
Trigger1 = !IsHelper
Trigger1 = Time < 180
Flag = RoundNotOver

;===========================================================================
;-| 勝利分岐1-2・セリフ |---------------------------------------------------
[Statedef 185]
Type = S
Anim = 185
VelSet = 0, 0
Ctrl = 0

[State 185]
Type = SelfState
Trigger1 = RoundState < 4
Value = 0;35002
Ignorehitpause = 1
Pausemovetime = 9999999
Supermovetime = 9999999

[State 185, 1];
Type = PlaySnd
Trigger1 = Animelem = 5
Value = 10180,0
Channel = 9

[State 185, ポーズ中]
Type = AssertSpecial
Trigger1 = !IsHelper
Trigger1 = Time < 300
Flag = RoundNotOver

;===========================================================================
;-| 勝利分岐1-2・ブラックホール |-------------------------------------------
[Statedef 186]
Type = S
VelSet = 0, 0
Ctrl = 0

[State 186, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 186
Value = 186

[State 186]
Type = SelfState
Trigger1 = RoundState < 4
Value = 0;35002
Ignorehitpause = 1
Pausemovetime = 9999999
Supermovetime = 9999999

[State 186, Explod]
Type = Explod
Trigger1 = NumExplod(15001) = 0
Trigger1 = AnimElemTime(6) = 0
Anim = 15001
ID = 15001
PosType = P1
Pos = 0,0
Facing = 1
Scale = 10,10
Bindtime = -1
Ownpal = 1
Sprpriority = -100

[State 186, Explod]          ;---effect
Type = Explod
Trigger1 = NumExplod(8553) = 0
Trigger1 = AnimElemTime(8) = 0
Anim = 8553
ID = 8553
PosType = P1
Pos = 0,0;-70
Facing = 1
Scale = 0.5,0.5;1,1
Bindtime = -1
Ownpal = 1
Sprpriority = 100

[State 186,AssertSpecial]
Type     = AssertSpecial
Trigger1 = AnimElemTime(11) > 0
Flag = Invisible
IgnoreHitPause = 1

[State 186, 1];
Type = PlaySnd
Trigger1 = Animelem = 5
Value = S2500,0

[State 186, ポーズ中]
Type = AssertSpecial
Trigger1 = !IsHelper
Trigger1 = Time < 170;300    ;---effect
Flag = RoundNotOver


;===============================================================================================
; - 試合開始前イントロ -
;===============================================================================================
;
;===========================================================================
;-| 開始前イントロ準備・分岐 |----------------------------------------------
;PreIntro	
[Statedef 190]
Type   = S
Ctrl   = 0
VelSet = 0,0

[State 190, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

[State 190, ChangeAnim]
Type = ChangeAnim
Trigger1 = SelfAnimExist(190)
Value = 190

[State 190, ChangeState];汎用イントロ
Type = ChangeState
Trigger1 = Time = 0
Value = 191 + Random%4

;===========================================================================
;-| 開始前分岐1・後ろ見てる |---------------------------------------------
[Statedef 191]
Type = S
Velset = 0,0
Ctrl= 0

[State 190, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 190
Value = 190

[State 191]
Type = SelfState
Trigger1 = RoundState > 1
Value = 0;35002
Ignorehitpause = 1
Pausemovetime = 9999999
Supermovetime = 9999999

[State 191, Explod]
Type = Explod
Trigger1 = NumExplod(15000) = 0
Trigger1 = Animelem = 1
Anim = 15000
ID = 15000
PosType = P1
Pos = 0,0
Facing = 1
Scale = 10,10
Bindtime = -1
RemoveTime = 252
Ownpal = 1
Sprpriority = -100

[State 191, 3];
Type = PlaySnd
Trigger1 = Animelem = 2
Value = 10190,2;+(Random%2)
Channel = 9

[State 230, 5]
Type = PlaySnd
Trigger1 = AnimElemTime(35) = 0
Value = 320, 0

[State 191, Trans]
Type = Trans
Trigger1 = Time < 125
Trans = Addalpha
Alpha = Time*2,250-Time*2
Time = 1

[State 191, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = Intro

[State 191, ChangeState];アニメーションが終われば「通常立ち」のステートに変更する
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0

;===========================================================================
;-| 開始前分岐1・後ろ見てる |---------------------------------------------
[Statedef 192]
Type = S
Velset = 0,0
Ctrl= 0

[State 192, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 192
Value = 192

[State 192]
Type = SelfState
Trigger1 = RoundState > 1
Value = 0;35002
Ignorehitpause = 1
Pausemovetime = 9999999
Supermovetime = 9999999

[State 192, Explod]
Type = Explod
Trigger1 = NumExplod(15000) = 0
Trigger1 = Animelem = 1
Anim = 15000
ID = 15000
PosType = P1
Pos = 0,0
Facing = 1
Scale = 10,10
Bindtime = -1
RemoveTime = 252
Ownpal = 1
Sprpriority = -100

[State 192, 3];
Type = PlaySnd
Trigger1 = Animelem = 2
Value = 10190,1;+(Random%2)
Channel = 9

[State 192, 5]
Type = PlaySnd
Trigger1 = AnimElemTime(41) = 0
Value = 320, 0

[State 192, Trans]
Type = Trans
Trigger1 = Time < 125
Trans = Addalpha
Alpha = Time*2,250-Time*2
Time = 1

[State 192, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = Intro

[State 192, ChangeState];アニメーションが終われば「通常立ち」のステートに変更する
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0

;===========================================================================
;-| 開始前分岐3・ブラックホールから |---------------------------------------
[Statedef 193]
Type = S
Velset = 0,0
Ctrl= 0


[State 193, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 193
Value = 193

[State 193]
Type = SelfState
Trigger1 = RoundState > 1
Value = 0;35002
Ignorehitpause = 1
Pausemovetime = 9999999
Supermovetime = 9999999

[State 193, Explod]
Type = Explod
Trigger1 = NumExplod(15001) = 0
Trigger1 = AnimElemTime(1) = 0
Anim = 15001
ID = 15001
PosType = P1
Pos = 0,0
Facing = 1
Scale = 10,10
Bindtime = -1
Ownpal = 1
Sprpriority = -100

[State 193, Explod]
Type = Explod
Trigger1 = NumExplod(8550) = 0
Trigger1 = AnimElemTime(1) = 0
Anim = 8552
ID = 8552
PosType = P1
Pos = 0,0;-70
Facing = 1
Scale = 0.5,0.5;1,1
Bindtime = -1
Ownpal = 1
Sprpriority = 100

[State 193, 5]
Type = PlaySnd
Trigger1 = AnimElemTime(1) = 0
Value = S2500, 0



[State 193,AssertSpecial]
Type     = AssertSpecial
Trigger1 = AnimElemTime(2) < 0
Flag = Invisible
IgnoreHitPause = 1

[State 193, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = Intro

[State 193, ChangeState];アニメーションが終われば「通常立ち」のステートに変更する
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0

;===========================================================================
;-| 開始前分岐4・空から |---------------------------------------------------
[Statedef 194]
Type = S
Velset = 0,0
Ctrl= 0


[State 194, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 194
Value = 194

[State 194]
Type = SelfState
Trigger1 = RoundState > 1
Value = 0;35002
Ignorehitpause = 1
Pausemovetime = 9999999
Supermovetime = 9999999

[State 194, Explod]
Type = Explod
Trigger1 = AnimElemTime(3) = 0
Anim = 6110
PosType = P1
Pos = 30,10
Facing = -1
BindTime = 1
Ownpal = 0
SprPriority = 2


[State 194, Explod]               ;---effect
Type = Explod
Trigger1 = AnimElemTime(3) = 0
Anim = 10051
PosType = P1
Scale = 0.5,0.5
Pos = 0,0
Facing = -1
BindTime = 1
Ownpal = 0
SprPriority = 2



[State 194, Explod]              ;---effect
Type = Explod
Trigger1 = AnimElemTime(3) = 0
Anim = 8800
PosType = P1
Scale = 0.5,0.5
Pos = 0,0
Facing = -1
BindTime = 1
Ownpal = 0
SprPriority = -2

[State 194, Explod]
Type = Explod
Trigger1 = AnimElemTime(2) = 0
Anim = 758
PosType = P1
Pos = -100,-100
Vel = 25,25
Scale = 0.5,0.5
BindTime = 1
Ownpal = 0
SprPriority = 2

[State 194, 5]
Type = PlaySnd
Trigger1 = AnimElemTime(2) = 0
Value = S105, 1

[State 194, 5]
Type = PlaySnd
Trigger1 = AnimElemTime(3) = 0
Value = S8000, 1

[State 100]
Type = PlaySnd
Trigger1 = AnimElemTime(3) = 0
Value = S40, 0


[State 194,AssertSpecial]
Type     = AssertSpecial
Trigger1 = AnimElemTime(2) < 0
Flag = Invisible
IgnoreHitPause = 1

[State 194, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = Intro

[State 194, ChangeState];アニメーションが終われば「通常立ち」のステートに変更する
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
;===============================================================================================
; - 挑発 -
;===============================================================================================
;===========================================================================
;-| 挑発・開始 |------------------------------------------------------------
[Statedef 195]
Type = U
MoveType = U
Physics = U
VelSet = 0, 0
Ctrl  = 0
SprPriority = 2

[State 196, ChangeState]
Type = ChangeState
Trigger1 = 1
Value = 0
Ctrl = 1

[State 195];アニメ確認
Type = ChangeAnim
Trigger1 = Anim != 195
Value = 195

[State 195, 3];
Type = PlaySnd
Trigger1 = Animelem = 2
Value = 9195,0
Channel = 9
;Voulme = 511
Lowpriority = 1

;-| ステート変更 |--------------------------------
[State 195, ChangeState]
Type = ChangeState
Triggerall = Time >= 35
Trigger1 = AnimTime = 0
Trigger2 = Command = "holdfwd"
Trigger3 = Command = "holdback"
Trigger4 = Command = "holdup"
Trigger5 = Command = "holddown"
Value = 0
Ctrl = 1

;===========================================================================
;-| 挑発・終了 |------------------------------------------------------------
[Statedef 196]
Type = U
MoveType = U
Physics = U
Ctrl = 0
SprPriority = 2

[State 196, ChangeState]
Type = ChangeState
Trigger1 = 1
Value = 0
Ctrl = 1

;-| ステート変更 |--------------------------------
[State 196, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1
