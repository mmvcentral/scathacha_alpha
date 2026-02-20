[Statedef -2]
;===========================================================================
;-| 本体設定 |--------------------------------------------------------------
;ここから特定のカラーの性能を設定です
;--------------------------------------
;注意：説明ないの部分動かないでください
;--------------------------------------

[State -2, 1P];（1~3P）凶上位前後くらい
Type = Null
TriggerAll = (!IsHelper)
TriggerAll = FVar(39) = (1024*PalNo)
TriggerAll = PalNo = [1,3]
Trigger1=1||Var(40):=0    ;モード
Trigger1=1||Var(48):=0    ;無敵レベル0~3、高いに無敵多くになる　デフォ0
Trigger1=1||Fvar(3):=0.5  ;一撃、一撃ゲージ取得率　デフォ0.5
Trigger1=1||Fvar(10):=0.75;攻撃力，値=倍率　デフォ0.75
Trigger1=1||Fvar(11):=1   ;超必殺攻撃力，値=倍率　デフォ1
Trigger1=1||Fvar(13):=1   ;ゲージ回收率，値=倍率　デフォ1
Trigger1=1||Fvar(14):=0   ;ゲジマシ，設定の値=毎6F+のPOWER値　デフォ0
Trigger1=1||Fvar(16):=1   ;根性値レベル0~3、高いに硬いになる　デフォ1
Trigger1=1||Fvar(17):=1
IgnoreHitPause = 1

[State -2, 4P];（4~6P）台パン～狂下位くらい
Type = Null
TriggerAll = (!IsHelper)
TriggerAll = FVar(39) = (1024*PalNo)
TriggerAll = PalNo = [4,6]
Trigger1=1||Var(40):=1    ;モード
Trigger1=1||Var(48):=1    ;無敵レベル0~3、高いに無敵多くになる　デフォ1
Trigger1=1||Fvar(3):=0.5  ;一撃、一撃ゲージ取得率　デフォ0.5
Trigger1=1||Fvar(10):=1   ;攻撃力，値=倍率　デフォ1
Trigger1=1||Fvar(11):=1.2 ;超必殺攻撃力，値=倍率　デフォ1.2
Trigger1=1||Fvar(13):=1.2 ;ゲージ回收率，値=倍率　デフォ1.2
Trigger1=1||Fvar(14):=6   ;ゲジマシ，設定の値=毎6F+のPOWER値　デフォ6
Trigger1=1||Fvar(16):=2   ;根性値レベル0~3、高いに硬いになる　デフォ2
Trigger1=1||Fvar(17):=1   ;
IgnoreHitPause = 1

[State -2, 7P];（7~9P）狂中位入口前後
Type = Null
TriggerAll = (!IsHelper)
TriggerAll = FVar(39) = (1024*PalNo)
TriggerAll = PalNo = [7,9]
Trigger1=1||Var(40):=2    ;モード
Trigger1=1||Var(48):=1    ;無敵レベル0~3、高いに無敵多くになる　デフォ1
Trigger1=1||Fvar(3):=0.5  ;一撃、一撃ゲージ取得率　デフォ0.5
Trigger1=1||Fvar(10):=1.3 ;攻撃力，値=倍率　デフォ1.3
Trigger1=1||Fvar(11):=1.3 ;超必殺攻撃力，値=倍率　デフォ1.3
Trigger1=1||Fvar(13):=1.2 ;ゲージ回收率，値=倍率　デフォ1.2
Trigger1=1||Fvar(14):=12   ;ゲジマシ，設定の値=毎6F+のPOWER値　デフォ12
Trigger1=1||Fvar(16):=2   ;根性値レベル0~3、高いに硬いになる　デフォ2
Trigger1=1||Fvar(17):=1   ;
IgnoreHitPause = 1

[State -2, 10P];（10~11P）狂中位中後半
Type = Null
TriggerAll = (!IsHelper)
TriggerAll = FVar(39) = (1024*PalNo)
TriggerAll = PalNo = [10,11]
Trigger1=1||Var(40):=3    ;モード　4に設定すると一部の攻撃は強化します　デフォ3
Trigger1=1||Var(48):=1    ;無敵レベル0~3、高いに無敵多くになる　デフォ1
Trigger1=1||Fvar(3):=0.5  ;一撃、一撃ゲージ取得率　デフォ0.5
Trigger1=1||Fvar(10):=1.5 ;攻撃力，値=倍率　デフォ1.5
Trigger1=1||Fvar(11):=1.5 ;超必殺攻撃力，値=倍率　デフォ1.5
Trigger1=1||Fvar(13):=1.2 ;ゲージ回收率，値=倍率　デフォ1.2
Trigger1=1||Fvar(14):=18  ;ゲジマシ，設定の値=毎6F+のPOWER値　デフォ18
Trigger1=1||Fvar(16):=2   ;根性値レベル0~3、高いに硬いになる　デフォ2
Trigger1=1||Fvar(17):=1   ;
IgnoreHitPause = 1

[State -2, 12P];（12P）狂上位～狂最上位
Type = Null
TriggerAll = (!IsHelper)
TriggerAll = FVar(39) = (1024*PalNo)
TriggerAll = PalNo = 12
Trigger1=1||Var(40):=5    ;5は耐性アップ 6は条件回復持ってる　デフォ5
Trigger1=1||Var(48):=2    ;無敵レベル0~3、高いに無敵多くになる　デフォ0
Trigger1=1||Fvar(3):=0.5  ;一撃、一撃ゲージ取得率　デフォ0.5
Trigger1=1||Fvar(10):=1.5 ;攻撃力，値=倍率　デフォ1.5
Trigger1=1||Fvar(11):=1.5 ;超必殺攻撃力，値=倍率　デフォ1.5
Trigger1=1||Fvar(13):=1.2 ;ゲージ回收率，値=倍率　デフォ1.2
Trigger1=1||Fvar(14):=20  ;ゲジマシ，設定の値=毎6F+のPOWER値　デフォ20
Trigger1=1||Fvar(16):=2   ;根性値レベル0~3、高いに硬いになる　デフォ2
Trigger1=1||Fvar(17):=1   ;被ダメージ倍率　デフォ1
IgnoreHitPause = 1

;===========================================================================
; ここから動かないでほしい
;===========================================================================
[State -2, Null]
Type = Null
TriggerAll = (!IsHelper)
TriggerAll = (FVar(39)!=(1024*PalNo))||(PalNo=1&&FVar(39)!=1024)||(PalNo=2&&FVar(39)!=2048)||(PalNo=3&&FVar(39)!=3072)||(PalNo=4&&FVar(39)!=4096)||(PalNo=5&&FVar(39)!=5120)||(PalNo=6&&FVar(39)!=6144)
Trigger1=1||Var(40):=6    ;モード、カラーに參照、1~3Pのみ
Trigger1=1||Var(48):=3    ;無敵レベル0~3、高いに無敵多くになる　デフォ0
Trigger1=1||Fvar(3):=0.5  ;一撃、一撃ゲージ取得率　デフォ0.5
Trigger1=1||Fvar(10):=2   ;攻撃力，値=倍率　デフォ0.4
Trigger1=1||Fvar(11):=2   ;超必殺攻撃力，値=倍率　デフォ0.8
Trigger1=1||Fvar(13):=1.2 ;ゲージ回收率，値=倍率　デフォ1
Trigger1=1||Fvar(14):=30  ;ゲジマシ，設定の値=毎6F+のPOWER値　デフォ0
Trigger1=1||Fvar(16):=3   ;根性値
Trigger1=1||Fvar(17):=0.5 ;被ダメージ倍率
IgnoreHitPause = 1

[State -2, Null]
Type = Null
TriggerAll = (!IsHelper)
TriggerAll = (PalNo=7&&FVar(39)!=7168)||(PalNo=8&&FVar(39)!=8192)||(PalNo=9&&FVar(39)!=9216)||(PalNo=10&&FVar(39)!=10240)||(PalNo=11&&FVar(39)!=11264)||(PalNo=12&&FVar(39)!=12288)
Trigger1=1||Var(40):=6    ;モード、カラーに參照、1~3Pのみ
Trigger1=1||Var(48):=3    ;無敵レベル0~3、高いに無敵多くになる　デフォ0
Trigger1=1||Fvar(3):=0.5  ;一撃、一撃ゲージ取得率　デフォ0.5
Trigger1=1||Fvar(10):=2   ;攻撃力，値=倍率　デフォ0.4
Trigger1=1||Fvar(11):=2   ;超必殺攻撃力，値=倍率　デフォ0.8
Trigger1=1||Fvar(13):=1.2 ;ゲージ回收率，値=倍率　デフォ1
Trigger1=1||Fvar(14):=30  ;ゲジマシ，設定の値=毎6F+のPOWER値　デフォ0
Trigger1=1||Fvar(16):=3   ;根性値
Trigger1=1||Fvar(17):=0.5 ;被ダメージ倍率
IgnoreHitPause = 1

;===========================================================================
;-| 基本内部処理 |----------------------------------------------------------
;===========================================================================
[State -2, 常駐Helper]
Type = Helper
TriggerAll = (Alive) && (RoundState <= 2) && (!IsHelper)
Trigger1 = NumHelper(35000) = 0
HelperType = Player
OwnPal = 0
PosType = P1
Pos = 0, 0
ID = 35000
StateNo = 35000
PauseMoveTime = 2147483647
SuperMoveTime = 2147483647
Name = "Scathacha_Sys_01"

[State -2, Helper];受撃用アーマー
Type = Helper
TriggerAll = (Alive) && (RoundState <= 2) && (!IsHelper)
TriggerAll = Var(40) > 3
Trigger1 = NumHelper(35100) = 0
HelperType = Player
OwnPal = 0
PosType = P1
Pos = 0, 0
ID = 35100;21110
StateNo = 35100
PauseMoveTime = 2147483647
SuperMoveTime = 2147483647
Name = "Scathacha_Sys_02"

;=======================================================
;-------------------以下是 【空中2次跳跃】--------------
;=======================================================
;----------------------------------------------------------------------
;----------------------------------------------------------------------
; Air Jump / Air Dash                              airair

[State -2, VarSet];Air Jump flag initialize         空中双跳限制  归零
Type = VarSet
Trigger1 = StateType != A || StateNo = 5210
var(35) = 0

[State -2, VarSet];Air Dash flag initialize          空中冲刺限制  归零
Type = VarSet
Trigger1 = StateType != A || StateNo = 5210
var(36) = 0

[State -2, VarSet];Holdup detector                 空中双跳 方向键设置 累积
Type = VarAdd
Trigger1 = command = "holdup"
var(37) = 1

[State -2, VarSet];Holdup flag initialize           空中双跳 方向键设置 归零
Type = VarSet
Trigger1 = command != "holdup"
var(37) = 0

;=======================================================
;--------------以上是 空中2次跳跃 end-------------
;=======================================================

[state -2, a];右向き設定
Type = varset
Trigger1 = var(10) = 0
Trigger1 = Facing = 1
v = 10
Value = 1

[State -2, a];左向き設定
Type = varset
Trigger1 = var(10) = 0
Trigger1 = Facing = -1
v = 10
Value = 2

[State -2, 1]; 停止声音
Type = StopSnd
Trigger1 = (Stateno != 100) && (Stateno != 101)  ;&&  (Stateno != [20,21])   &&  (Stateno != [110,117])
Channel = 11

[State -2, 4];ハイジャンプ判定
Type = varadd
Trigger1 = 1
v = 15
Value = -1

[State -2];基本変数
Type = VarSet
TriggerAll = (!Ishelper) 
TriggerAll = (RoundState = [0,1])
Trigger1 = (RoundsExisted = 0)
Trigger1 = (StateNo != [0,155])
fvar(39) = (1024*PalNo)

[State -2, 4];出招時間計算
Type = VarSet
Trigger1 = Stateno != [3000,3999]
var(19) = 0

[State -2, VarSet];出招連段控制重置
Type       = VarSet
TriggerAll = (!IsHelper)
Trigger1   = EnemyNear,MoveType != H
var(8) = 0
IgnoreHitPause = 1

[State -2, VarSet];出招連段控制重置
Type       = VarSet
TriggerAll = (!IsHelper)
Trigger1   = (PrevStateNo = 230) && (StateNo = 105)
var(8) = 2
IgnoreHitPause = 1

[State -2, VarSet];出招控制
Type       = VarSet
TriggerAll = (!IsHelper)
Trigger1   = (PrevStateNo = 50) && (MoveType = H)
Trigger1   = (Var(4) >= 200)
var(8) = 3
IgnoreHitPause = 1

[State -2, VarSet];出招控制
Type       = VarSet
TriggerAll = (!IsHelper)
Trigger1   = (PrevStateNo = 806)
var(8) = 4
IgnoreHitPause = 1

[State -2, VarSet];出招控制
Type       = VarSet
TriggerAll = (!IsHelper)
Trigger1   = (StateNo = 790)
Trigger1   = EnemyNear,MoveType = H
var(8) = 5
IgnoreHitPause = 1

[State -2, VarSet];出招控制
Type       = VarSet
TriggerAll = (!IsHelper)
Trigger1   = (StateNo = 3400)
var(8) = 6
IgnoreHitPause = 1

[State -2, VarSet];出招連段控制重置
Type       = VarSet
TriggerAll = (!IsHelper)
Trigger1   = (Var(8) = 1)
Trigger1   = (MoveType = H || StateNo = 200)
Trigger2   = (Var(8) = 2) || (Var(8) = 4) || (Var(8) = 5)
Trigger2   = (MoveType = H || MoveType = A)
Trigger3   = (Var(8) = 3)
Trigger3   = (MoveType = A)
Trigger4   = (Var(8) = 6)
Trigger4   = (StateNo = 3401) || (P2MoveType = H)
var(8) = 0
IgnoreHitPause = 1


[State -2, VarSet];無法接近對手判定
Type       = VarAdd
TriggerAll = (!IsHelper)
Trigger1   = (FVar(4) >= 200)
Trigger1   = StateNo = [120,155]
var(7) = 1
IgnoreHitPause = 1

[State -2, VarSet];無法接近對手判定重置
Type       = VarSet
TriggerAll = (!IsHelper)
Trigger1   = (FVar(4) < 75) || (EnemyNear,MoveType = H)
var(7) = 0
IgnoreHitPause = 1

[State -2, VarSet];判定
Type       = VarSet
TriggerAll = (!IsHelper)
Trigger1   = (Var(8) = 6)
var(6) = P2StateNo
IgnoreHitPause = 1

[State -2, VarSet];判定
Type       = VarSet
TriggerAll = (!IsHelper)
Trigger1   = (Var(8) != 6)
var(6) = 0
IgnoreHitPause = 1

[State -2, NoKO]
Type = AssertSpecial
TriggerAll = (Alive)&&(!IsHelper)&&(RoundState>=2)&&(Var(40)>4)&&(Var(51) > 0)
TriggerAll = EnemyNear(0),Life > 0
TriggerAll = Enemy,Life > 0
Trigger1 = (StateNo != 0) && (StateNo != 200) && (StateNo != 210) && (StateNo != 230) && (StateNo != 260) && (StateNo != 270)
Trigger1 = (StateNo != 400) && (StateNo != 410) && (StateNo != 420)
Trigger1 = (StateNo != 600) && (StateNo != 610) && (StateNo != 620) && (StateNo != 630) && (StateNo != 650)
Trigger1 = (StateNo != 701) && (StateNo != 760) && (StateNo != 790) && (StateNo != 806)
Trigger1 = (StateNo != 1100) && (StateNo != 1110) && (StateNo != 1200) && (StateNo != 1210) && (StateNo != 1300)
Trigger1 = (StateNo != 3100) && (StateNo != [3200,3202]) && (StateNo != 3300) && (StateNo != [3400,3401]) && (StateNo != 3500)
Trigger1 = (StateNo != [4002,4004]) && (StateNo != 4101)
Flag = NoKO
IgnoreHitPause = 1

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;::::::::ブーメラン
;---------------------[キャッチに移行]


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; 图像的处理，消去某些特效
;//////////////////////////////////////////////////////////////////////////
[State 1]
Type = RemoveExplod
Trigger1 = Stateno != 101
ID = 102

;ダメージ時のサウンドの消去
[state a]
Type = stopsnd
Trigger1 = MoveType = H
Channel = 9

;ダメージ時の残像の消去
[state a];
Type = afterimageTime
Trigger1 = MoveType = H
Time = 0

;攻撃時のサウンドの消去
[state a]
Type = stopsnd
Trigger1 = MoveType = A
Channel = 8

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;
;//////////////////////////////////////////////////////////////////////////
;
;ゲーム中に常にいつでも開始したいステート、ここでは「着地音」に使用しています
;下の条件は「52か106のステートに移動して１フレーム目に」と言う事です。
;52と106はバックステップとジャンプの着地のステートです。

[State -2, Landing Sound]
Type = PlaySnd
TriggerAll = Time = 2  ;1
Trigger1 = Stateno = 52 
Trigger2 = Stateno = 3111
;Trigger2 = Stateno = 107
Value = 8000, 1
Channel = 6
Lowpriority = 1

[State -2, 2]; 普通起跳 音效
Type = PlaySnd
TriggerAll = Time = 1
Trigger1 = Stateno = [36,40]
Trigger1 = var(15) <= 0
Value = 40, 1

[State -2, 2]; 大跳起跳 音效
Type = PlaySnd
TriggerAll = Time = 1
Trigger1 = Stateno = [36,40]
Trigger1 = var(15) > 1
Value = 40, 2

[State -2, Landing Sound]      ; 后跳起跳 音效
Type = PlaySnd
TriggerAll = Time = 1
Trigger1 = Stateno = 105 
;Trigger2 = Stateno = 1105
Value = 105, 0
Channel = 5
Lowpriority = 1

;===========================================================
;----【;开幕无敌，防止对方偷跑】--------
;===========================================================
[State -2]
Type = Nothitby
TriggerAll = (!IsHelper)
Trigger1 = RoundState != 2
;Trigger2 = PalNo = 12;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;測試用，記得刪除
Value = SCA

;[State -2, NP];
;Type = VarSet
;Trigger1 = PalNo = [11,12]
;FV = 2
;Value = 1000
;IgnoreHitPause = 0

;=======================================
;------------【被击语音】-----------------  playsnds
;=======================================
[State -2];
Type = PlaySnd
TriggerAll = Roundstate = 2  && alive && (!isHelper)
TriggerAll = random < 555
TriggerAll = Time = 1
Trigger1 = Stateno= 5000
Trigger2 = Stateno= 5010                      ;挨打
Trigger3 = Stateno= 5020
Value = s5000,0+(Random % 4)
Channel = 8
voulme = 440
Lowpriority = 1
IgnoreHitPause = 1

[State -2];
Type = PlaySnd
TriggerAll = Roundstate = 2  && alive && (!isHelper)
TriggerAll = random < 555
TriggerAll = Time = 1
Trigger1 = Stateno= 5001                   ;挨打
Trigger2 = Stateno= 5011
Trigger3 = Stateno= 5021
Value = s5000,2+(Random % 4)
Channel = 8
voulme = 440
Lowpriority = 1
IgnoreHitPause = 1

[State -2];
Type = PlaySnd
TriggerAll = Roundstate = 2  && alive && (!isHelper)
TriggerAll = random < 555
TriggerAll = Time =1
Trigger1 = Stateno= 5002
Trigger2 = Stateno= 5012                   ;挨打
Trigger3 = Stateno= 5022
Trigger4 = Stateno= 5030
Value = s5000,4+(Random % 4)
Channel = 8
voulme = 440
Lowpriority = 1
IgnoreHitPause = 1

 ;---------
[State -2, Lose];Voice    敗北
Type = PlaySnd
Trigger1 = var(34) =0            ; 防止 死亡语音 重复
Trigger1 = !alive && (!isHelper)
Trigger1 = var(34) := 1    ||  1
Value = 15150,0 + (random % 2)
Channel = 8
;Lowpriority = 1
Ignorehitpause = 1


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; 【大跳】                                jump
[State -2, 5];【大跳】 判定
Type = varset
Trigger1 = Stateno = 10
Trigger1 = Time = 0
Trigger2 = Stateno = 100
v = 15
Value = 20

[State -2, 5]; 落地  归零
Type = varset
Trigger1 = Stateno = 52
Trigger1 = Time = 0
v = 15
Value = 0

; 【小跳】
[State -2, 5];【小跳】判定
Type = varset
Trigger1 = !var(59)
Trigger1 = Stateno = 40
Trigger1 = command != "holdup"
;Trigger2 = var(59) >= 1
v = 16
Value = 1

[State -2, 5];落地  归零
Type = varset
Trigger1 = !var(59)
Trigger1 = Stateno = 40
Trigger1 = command = "holdup"
;Trigger2 = var(59) >= 1
;Trigger2   = P2bodydist X = [100,256]
v = 16
Value = 0


;---------------------[[设定速度]]------------------------    datiao      jump

[State -2, 5]                    ;原地跳
Type = velset
Trigger1 = Stateno = 50
Trigger1 = Anim = 41
Trigger1 = Time = 1
Trigger1 = var(15) >= 1          ;大跳 用Var(15)控制
x = 0
y = -10.3 ;-9.5

[State -2, 5]
Type = velset                     ;前跳
Trigger1 = Stateno = 50
Trigger1 = Anim = 42
Trigger1 = Time = 1
Trigger1 = var(15) >= 1
x = 3.8
y = -10.3 ;-9.5

[State -2, 5]                    ;后跳
Type = velset
Trigger1 = Stateno = 50
Trigger1 = Anim = 43
Trigger1 = Time = 1
Trigger1 = var(15) >= 1          ;大跳 用Var(15)控制
x = -3.8
y = -10.3 ;-9.5

[State -2, 5];小ジャンプ        小跳  减少的高度
Type = veladd
Trigger1 = Stateno = 50
Trigger1 = Time = 1
Trigger1 = var(16) = 1           ;小跳 用Var(16)控制
y = 2.4;         2.1  -  2.5

[State -2, 5];小ジャンプ
Type = velmul
Trigger1 = Stateno = 50
Trigger1 = Time = 1
Trigger1 = var(16) = 1
x = 0.8;3

[State -2, 5]
Type = veladd                     ;饶后重力调节
Trigger1 = var(59)>0              ;ai
Trigger1 = fvar(4) > 0  &&  EnemyNear, Facing = Facing
Trigger1 = Stateno = 50  || Stateno = 110  ||Stateno = 600  ||Stateno = 610 ||Stateno = 620
Trigger1 = Time > 1
y = 0.2

[State -2, 5]
Type = AfterImage
Trigger1 = Stateno = 50
Trigger1 = Time = 1
Trigger1 = var(15) >= 1
Time = 10
trans = add1
Timegap = 1
framegap = 2
length = 8
palbright = 12,12,12
palcontrast = 225,225,225
palPostbright = 0,0,0
paladd = 0,0,0
palmul = 1,1,1

;===========================================================================
;-| 根性値 |----------------------------------------------------------------
[State -2, 傷害測定]
Type = VarAdd
TriggerAll = (!Ishelper)&&(Alive)&&(RoundState=2);&&(Var(40)<=4)
Trigger1 = (GetHitVar(Damage))
var(20) = (GetHitVar(Damage))
IgnoreHitPause = 0

[State -2, 傷害測定]
Type = VarAdd
TriggerAll = (!Ishelper)&&(Alive)&&(RoundState=2)&&(Var(40)>4)
Trigger1 = GetHitVar(Damage) = [1,350]
var(20) = (GetHitVar(Damage)*Fvar(17))
IgnoreHitPause = 0

[State -2, 傷害測定還原]
Type = VarSet
TriggerAll = (!Ishelper)&&(Alive)&&(RoundState=2)
Trigger1 = NumExplod(795)
var(20) = 0
IgnoreHitPause = 1

[State -2]
Type = Explod
TriggerAll = NumExplod(795) = 0
Trigger1 = Var(40) = [0,1]
Trigger1 = Var(20) > LifeMax*0.3
Trigger2 = Var(40) = [2,4]
Trigger2 = Var(20) > LifeMax*0.2
Trigger3 = Var(40) > 4
Trigger3 = Var(20) > LifeMax*0.5
Anim = 795
ID = 795
RemoveTime = 99999999
Sprpriority = 3
IgnorehitPause = 1

[State -2, HitReset]
Type = VarSet
TriggerAll = (!Ishelper)
Trigger1 = MoveType != H
fvar(18) = 0
Ignorehitpause = 1

[State -2, Hit]
Type = VarAdd
TriggerAll = (!Ishelper)
Trigger1 = GetHitVar(Damage) > 0
Trigger1 = MoveType = H
Trigger2 = GetHitVar(Damage) > 0
Trigger2 = StateNo = [150,155]
Trigger2 = Time = 1
fvar(18) = 1
Ignorehitpause = 1

[State -2, 基本根性値レベル 3]
Type = DefenceMulSet
Trigger1 = (Fvar(16) >= 3) 
Value = ((0.2*LifeMax+0.2*Life)/LifeMax) - IfElse((Fvar(18)=[0,100]),(Fvar(18)/500),0.2)
IgnoreHitPause = 1

[State -2, 基本根性値レベル 2]
Type = DefenceMulSet
Trigger1 = (Fvar(16) = 2) 
Value = ((0.3*LifeMax+0.3*Life)/LifeMax) - IfElse((Fvar(18)=[0,100]),(Fvar(18)/334),0.3)
IgnoreHitPause = 1

[State -2, 基本根性値レベル 1]
Type = DefenceMulSet
Trigger1 = (Fvar(16) = 1) 
Value = ((0.4*LifeMax+0.4*Life)/LifeMax) - IfElse((Fvar(18)=[0,100]),(Fvar(18)/250),0.4)
IgnoreHitPause = 1

[State -2, 基本根性値レベル 0]
Type = DefenceMulSet
Trigger1 = (Fvar(16) = 0) 
Value = ((0.5*LifeMax+0.5*Life)/LifeMax) - IfElse((Fvar(18)=[0,100]),(Fvar(18)/200),0.5)
IgnoreHitPause = 1

;===========================================================================
;-| 攻擊補正 |--------------------------------------------------------------
[State -2, Rateリセット]
Type = VarSet
TriggerAll = !Ishelper
Trigger1 = NumTarget = 0
;Trigger1 = EnemyNear,MoveType != H
Trigger2 = NumTarget
Trigger2 = Target,StateNo = 5150
Trigger3 = RoundState != 2
Trigger4 = Fvar(8) > 1
;Trigger4 = (Var(38) != (1024*PalNo)) || (Var(21) >= (Enemy(0),Const(Data.Life)*3))
fvar(8) = 1
IgnoreHitPause = 1

[State -2, Rateリセット]
Type = VarSet
TriggerAll = !Ishelper
Trigger1 = Fvar(8) < 0.25
fvar(8) = 0.25
IgnoreHitPause = 1

;===========================================================================
;-| Proj調整 |--------------------------------------------------------------
[State -2, Power]
Type = VarAdd
Trigger1 = Fvar(13) > 0 || Fvar(13) > 0
Trigger1 = ProjHit1390 = 1 || ProjGuarded1390 = 1
var(52) = 30 * (Fvar(13))
IgnoreHitPause = 0

[State -2, NP];
Type = VarAdd
Trigger1 = Fvar(3) > 0
Trigger1 = ProjHit1390 = 1 || ProjGuarded1390 = 1
FV = 2
Value = ((67*Fvar(8))*Fvar(10))*FVar(3)
IgnoreHitPause = 0

[State -2, Power]
Type = VarAdd
Trigger1 = Fvar(13) > 0
Trigger1 = ProjHit653 = 1 || ProjGuarded653 = 1
var(52) = 50 * (Fvar(13))
IgnoreHitPause = 0

[State -2, NP];
Type = VarAdd
Trigger1 = Fvar(3) > 0
Trigger1 = ProjHit653 = 1 || ProjGuarded653 = 1
FV = 2
Value = ((55*Fvar(8))*Fvar(10))*FVar(3)
IgnoreHitPause = 0

[State -2, Power]
Type = VarAdd
Trigger1 = Fvar(13) > 0
Trigger1 = ProjHit1305 = 1 || ProjGuarded1305 = 1
var(52) = 80 * (Fvar(13))
IgnoreHitPause = 0

[State -2, NP];
Type = VarAdd
Trigger1 = Fvar(3) > 0
Trigger1 = ProjHit1305 = 1 || ProjGuarded1305 = 1
FV = 2
Value = ((112*Fvar(8))*Fvar(10))*FVar(3)
IgnoreHitPause = 0

[State -2, Power]
Type = VarAdd
Trigger1 = Fvar(13) > 0
Trigger1 = ProjHit793 = 1 || ProjGuarded793 = 1
var(52) = 30 * (Fvar(13))
IgnoreHitPause = 0

[State -2, NP];
Type = VarAdd
Trigger1 = Fvar(3) > 0
Trigger1 = ProjHit793 = 1
FV = 2
Value = ((30*Fvar(8))*Fvar(10))*FVar(3)
IgnoreHitPause = 0

[State -2, NP];
Type = VarAdd
TriggerAll = Fvar(3) > 0
Trigger1 = ProjHit765 = 1
Trigger2 = ProjHit3310 = 1
FV = 2
Value = ((40*Fvar(8))*Fvar(10))*FVar(3)
IgnoreHitPause = 0

[State -2, NP];
Type = VarAdd
TriggerAll = Fvar(3) > 0
Trigger1 = ProjHit3515 = 1
FV = 2
Value = (77*Fvar(11))*FVar(3)
IgnoreHitPause = 0
;-| Proj補正 |--------------------------------------------------------------
[State -2, Rate計算]
Type = VarSet
Trigger1 = ProjHit653 = 1
Trigger2 = ProjHit793 = 1
Trigger3 = ProjHit1390 = 1
fvar(8) = fvar(8)*0.95

[State -2, Rate計算]
Type = VarSet
Trigger1 = ProjHit3310 = 1
fvar(8) = fvar(8)*0.9

[State -2, Rate計算]
Type = VarSet
Trigger1 = ProjHit1305 = 1
fvar(8) = fvar(8)*0.8

[State -2, Rate計算]
Type = VarSet
Trigger1 = ProjHit765 = 1
fvar(8) = fvar(8)*0.7

[State -2]
Type = TargetState
TriggerAll = NumTarget
TriggerAll = MoveType != H || (Stateno = [150,159])
Trigger1 = ProjHit653 = 1
Trigger1 = NumTarget(653)
ID = 653
Value = 4820
Ctrl = 0
;===========================================================================
;-| 判定狀態消去Explod |------------------------------------------------------
;===========================================================================
[State -2, RemoveExplod];22Y
Type = RemoveExplod
Trigger1 = StateNo = 790
ID = 795
Ignorehitpause = 1

[State -2, RemoveExplod];JB
Type = RemoveExplod
Trigger1 = StateNo != 3200
ID = 3205
Ignorehitpause = 1

[State -2, RemoveExplod];JB
Type = RemoveExplod
Trigger1 = StateType != A
ID = 6909
Ignorehitpause = 1

[State -2, RemoveExplod];JC
Type = RemoveExplod
Trigger1 = StateType != A
ID = 6908
Ignorehitpause = 1

[State -2, RemoveExplod];J2B
Type = RemoveExplod
Trigger1 = StateType != A
ID = 6907
Ignorehitpause = 1

[State -2, RemoveExplod];7500
Type = RemoveExplod
Trigger1 = Var(50) != [3201,3202]
ID = 7500
Ignorehitpause = 1

[State -2, RemoveExplod];3100
Type = RemoveExplod
Trigger1 = StateNo != 3100
ID = 8211
Ignorehitpause = 1

[State -2, RemoveExplod];14600
Type = RemoveExplod
Trigger1 = StateNo != 4001
ID = 14600
Ignorehitpause = 1

[State -2, RemoveExplod];14610
Type = RemoveExplod
Trigger1 = StateNo != 4001
ID = 14610
Ignorehitpause = 1

[State -2, RemoveExplod];16500
Type = RemoveExplod
Trigger1 = StateNo != [4001,4004]
ID = 16500
Ignorehitpause = 1

[State -2, RemoveExplod];16561
Type = RemoveExplod
Trigger1 = StateNo != [4001,4004]
ID = 16562
Ignorehitpause = 1

[State -2, RemoveExplod];16530
Type = RemoveExplod
Trigger1 = StateNo != 4002
ID = 26531
Ignorehitpause = 1

[State -2, RemoveExplod];16530
Type = RemoveExplod
Trigger1 = StateNo != 4003
ID = 16530
Ignorehitpause = 1

[State -2, RemoveExplod];16531
Type = RemoveExplod
Trigger1 = StateNo != 4003
ID = 16531
Ignorehitpause = 1

[State -2, RemoveExplod];16500
Type = RemoveExplod
Trigger1 = StateNo != [4001,4004]
ID = 18011
Ignorehitpause = 1

[State -2, RemoveExplod];4155
Type = RemoveExplod
Trigger1 = StateNo != 4101
ID = 4155
Ignorehitpause = 1

[State -2, RemoveExplod];11310
Type = RemoveExplod
Trigger1 = StateNo != 4101
ID = 11310
Ignorehitpause = 1

[State -2, RemoveExplod];18007
Type = RemoveExplod
Trigger1 = StateNo != 3401
ID = 18007
Ignorehitpause = 1

;===========================================================================
;-| 固め投げ等の防止 |------------------------------------------------------
[State -2, NotHitBy]
Type = NotHitBy
TriggerAll = (!IsHelper)
Trigger1 = Var(40) = [0,2]
Trigger1 = StateNo = [150, 159]
Value = , AT
Time = 8
IgnoreHitPause = 1

[State -2, NotHitBy]
Type = NotHitBy
TriggerAll = (!IsHelper)
Trigger1 = Var(40) > 1
Trigger1 = MoveType = A
Value2 = , AT
Time = 8
IgnoreHitPause = 1

[State -2, NotHitBy]
Type = NotHitBy
TriggerAll = (!IsHelper)
Trigger1 = Var(40) = [0,2]
Trigger1 = StateNo = [5000, 5030]
Trigger1 = StateType != A
Value = , NT
Time = 8
IgnoreHitPause = 1

[State -2, NotHitBy]
Type = NotHitBy
TriggerAll = (!IsHelper)
Trigger1 = StateNo = [5100, 5119]
Trigger2 = Var(40) > 0
Trigger2 = StateType = L
Value = SCA
Time = 6
IgnoreHitPause = 1

;===========================================================================
;-| Power管理 |-------------------------------------------------------------
[State -2, VarSet固定]; 固定変数
Type = VarSet
TriggerAll = (!Ishelper)&&(RoundState = 2)
Trigger1 = Var(52) > 5000
var(52) = 5000
IgnoreHitPause = 1

[State -2, VarSet固定]; 固定変数
Type = VarSet
TriggerAll = (!Ishelper)&&(RoundState = 2)
Trigger1 = Var(52) < 0
var(52) = 0
IgnoreHitPause = 1

[State -2, Poweradd]
Type = Poweradd
TriggerAll = (!IsHelper)&&(RoundState=[2,3])
Trigger1 = (GameTime%6=0)&&(Fvar(14)>0)
Value = Fvar(14)
IgnoreHitPause = 1

[State -2, Poweradd]
Type = VarAdd
TriggerAll = (!IsHelper)&&(RoundState=[2,3])&&(Var(52)<5000)
Trigger1 = (GameTime%6=0)&&(Fvar(14)>0)
var(52) = Fvar(14)
IgnoreHitPause = 1

;-| 特殊條件 |--------------------------------------------------------------
[State -2]
Type = Poweradd
TriggerAll = !IsHelper
Trigger1 = MoveType = H
Trigger1 = Time = 1
Value = 20
IgnoreHitPause = 0

[State -2, 変数ゲージ]
Type = VarAdd
TriggerAll = !IsHelper
Trigger1 = MoveType = H
Trigger1 = Time = 1
var(52) = 20
IgnoreHitPause = 0

;===========================================================================
;-| 寶具條處理 |------------------------------------------------------------
[State -3]
Type = VarSet
TriggerAll = (!Ishelper)
Trigger1 = (Fvar(2) > 1000)
Trigger2 = (Fvar(2) < 0)
fvar(2) = 1000
IgnoreHitPause = 1

;===========================================================================
;-| 毒無効 |----------------------------------------------------------------
[State -2]
Type = VarSet
TriggerAll = (!IsHelper)&&(Alive)
TriggerAll = (Var(40) = [1,4])
Trigger1 = (RoundState<2)
Trigger2 = var(51) < 0
var(51) = LifeMax
Ignorehitpause = 1

[State -2]
Type = VarSet
TriggerAll = (!IsHelper)&&(Alive)&&(RoundState>=2)
TriggerAll = (Var(40) = [1,4]) && (NumExplod(31000)) && (MoveType != H)
Trigger1 = Life > Var(51)
var(51) = Life
Ignorehitpause = 1

[State -2]
Type = LifeSet
TriggerAll = (!IsHelper)&&(Alive)&&(RoundState>=2)
TriggerAll = (Var(40) = [1,4])
Trigger1 = NumExplod(31000)
Trigger1 = Var(51) > Life
Value = var(51)
Ignorehitpause = 1

[State -2]
Type = VarSet
TriggerAll = (!IsHelper)&&(Alive)&&(RoundState=2)
TriggerAll = (Var(40) = [1,4])
Trigger1 = NumExplod(31000) = 0
var(51) = Life
Ignorehitpause = 1

[State -2]
Type = Explod
TriggerAll = (!IsHelper)&&(Alive)&&(RoundState>=2)&&(Var(40) = [1,4])
TriggerAll = NumExplod(31000) = 0
TriggerAll = (StateNo != [120,159])
Trigger1   = MoveType != H
Anim = 31000
ID = 31000
RemoveOnGethit = 1
Removetime = 999999999999999
Supermovetime = 999999999999999
Pausemovetime =  999999999999999
Ignorehitpause = 1

[State -2]
Type = RemoveExplod
TriggerAll = NumExplod(31000) > 0
TriggerAll = (Var(40) = [1,4])
Trigger1 = (StateNo = [120,159])
Trigger2 = MoveType = H
ID = 31000

;===========================================================================
;-| 12P傷害無效相關 |-------------------------------------------------------
[State -2,  NoDamageVarSet]
Type = VarSet
TriggerAll = (Alive)&&(!IsHelper)
Trigger1 = (RoundState < 2)
var(3) = 0
IgnoreHitPause = 1

[State -2,  NoDamageVarSet]
Type = VarSet
TriggerAll = (Alive)&&(!IsHelper)
Trigger1 = Var(3) != [0,45]
;Trigger2 = MoveReversed
var(3) = 45
IgnoreHitPause = 1

[State -2,  NoDamageVarAdd]
Type = VarAdd
TriggerAll = (Alive)&&(!IsHelper)
Trigger1 = Var(3) > 0
var(3) = -1
IgnoreHitPause = 0


;===========================================================================
;-| 回合結束後回復相關 |----------------------------------------------------
[State -2, Life3]
Type = LifeAdd
TriggerAll = (Alive)&&(!IsHelper)
Trigger1 = (Var(4) > 0)
Value = Var(4)
IgnoreHitPause = 1

[State -2,  Life1]
Type = VarSet
TriggerAll = (!IsHelper)
Trigger1 = (Var(4) > 0)
var(4) = 0
IgnoreHitPause = 1

;===========================================================================
;-| 生命管理 |------------------------------------------------------------
[State -2,  Life1]
Type = VarSet
TriggerAll = (Alive)&&(!IsHelper)
Trigger1 = (RoundState < 2)
Trigger2 = Var(51) > LifeMax
Trigger3 = Var(51) < -500
var(51) = LifeMax
IgnoreHitPause = 1

[State -2,  Life2]
Type = VarSet
TriggerAll = (Alive)&&(!IsHelper)&&(MoveType!=H)
Trigger1 = (Var(40) > 4)
Trigger1 = Var(51) < Life
var(51) = Life
IgnoreHitPause = 1

[State -2, Life]
Type = LifeSet
TriggerAll = !Ishelper&&Alive
TriggerAll = Roundstate > 2
TriggerAll = (Var(40) > 5)
Trigger1   = Enemy(0),Life >= Enemy(0),LifeMax
Trigger2   = Enemy(1),Life >= Enemy(1),LifeMax
Trigger2   = Enemy,TeamMode = Simul
Value = LifeMax
Ignorehitpause = 1

[State -2, Life3]
Type = LifeSet
TriggerAll = (Alive)&&(!IsHelper)
TriggerAll = (Var(40) > 4)
Trigger1   = Life < Var(51)
Value = Var(51)
IgnoreHitPause = 1

[State -2, Life4]
Type = LifeSet
TriggerAll = (Alive)&&(!IsHelper)&&(RoundState > 2)
TriggerAll = (Var(40) > 4)
Trigger1 = Var(51) <= 0
Value = LifeMax
IgnoreHitPause = 1

[State -2, Life5]
Type = LifeSet
TriggerAll = (Alive)&&(!IsHelper)&&(RoundState > 2)
TriggerAll = (Var(40) > 4)
Trigger1 = Helper(35000),Var(40) > Life
Value = Helper(35000),Var(40)
IgnoreHitPause = 1

[State -2, LifeAdd]
Type = LifeAdd
TriggerAll = (!IsHelper)&&(Alive)
TriggerAll = (Var(40) > 5) || (FVar(39)!=(1024*PalNo))
Trigger1 = GameTime%4 = 0
Trigger1 = Var(51) < LifeMax*0.3
Value = 1
Ignorehitpause = 1

[State -2, Damage]
Type = VarAdd
TriggerAll = (EnemyNear,Alive) && (EnemyNear,Life > 0) && (NumEnemy > 0) && (Enemynear,StateNo != 5150)
TriggerAll = (PrevStateNo != [100,119]) && (GetHitVar(Fall.Damage) < 500) && (SysVar(3)=0)
TriggerAll = (Alive)&&(!IsHelper)&&(RoundState=2)&&(StateNo!=[100,199])&&(Var(40)>4)&&(Var(51)>10)&&(Var(3)=0)
TriggerAll = StateNo = [5000,5030]
TriggerAll = Fvar(17) = [0.01,2]
Trigger1   = GetHitVar(Damage) = [1,350]
var(51) = -Floor(GetHitVar(Damage)*Fvar(17))
IgnoreHitPause = 0

[State -2, Damage]
Type = VarAdd
TriggerAll = (EnemyNear,Alive) && (EnemyNear,Life > 0) && (NumEnemy > 0) && (Enemynear,StateNo != 5150)
TriggerAll = (PrevStateNo != [100,119]) && (GetHitVar(Fall.Damage) < 500) && (SysVar(3)=0)
TriggerAll = (Alive)&&(!IsHelper)&&(RoundState=2)&&(StateNo!=[100,199])&&(Var(40)>4)&&(Var(51)<=10)&&(Var(3)=0)
TriggerAll = StateNo = [5000,5030]
TriggerAll = Fvar(17) = [0.01,2]
Trigger1   = GetHitVar(Damage) = [1,350]
var(51) = -Floor(GetHitVar(Damage))
IgnoreHitPause = 0

[State -2, Damage]
Type = LifeAdd
TriggerAll = (EnemyNear,Alive) && (EnemyNear,Life > 0) && (NumEnemy > 0) && (Enemynear,StateNo != 5150)
TriggerAll = (PrevStateNo != [100,119]) && (GetHitVar(Fall.Damage) < 500) && (SysVar(3)=0)
TriggerAll = (Alive)&&(!IsHelper)&&(RoundState=2)&&(StateNo!=[100,199])&&(Var(40)>4)&&(Var(51)>10)&&(Var(3)=0)
TriggerAll = StateNo = [5000,5030]
TriggerAll = Fvar(17) = [0.01,2]
Trigger1   = GetHitVar(Damage) = [1,350]
Value = -Floor(GetHitVar(Damage)*Fvar(17))
IgnoreHitPause = 0

[State -2, Damage]
Type = LifeAdd
TriggerAll = (EnemyNear,Alive) && (EnemyNear,Life > 0) && (NumEnemy > 0) && (Enemynear,StateNo != 5150)
TriggerAll = (PrevStateNo != [100,119]) && (GetHitVar(Fall.Damage) < 500) && (SysVar(3)=0)
TriggerAll = (Alive)&&(!IsHelper)&&(RoundState=2)&&(StateNo!=[100,199])&&(Var(40)>4)&&(Var(51)<=10)&&(Var(3)=0)
TriggerAll = StateNo = [5000,5030]
TriggerAll = Fvar(17) = [0.01,2]
Trigger1   = GetHitVar(Damage) = [1,350]
Value = -Floor(GetHitVar(Damage))
IgnoreHitPause = 0

;===========================================================================
;-| Damage |----------------------------------------------------------------
[State -2, NoDamageTime]
Type = VarAdd
TriggerAll = (!Ishelper)&&(Alive)&&(RoundState=2)&&(GetHitVar(Damage))&&(StateNo!=[120,155])
Trigger1 = (Var(40)>5)
sysvar(3) = 3
IgnoreHitPause = 1

[State -2, Time]
Type = VarAdd
TriggerAll = (!Ishelper)&&(Alive)&&(RoundState=2)&&(StateNo!=[120,155])
Trigger1   = Sysvar(3) > 0
sysvar(3) = -1
IgnoreHitPause = 0

[State -2, TimeMax]
Type = VarSet
TriggerAll = (!Ishelper)&&(Alive)&&(RoundState=2)&&(StateNo!=[120,155])&&(StateNo!=[5000,5110])
Trigger1   = SysVar(3) > 60
sysvar(3) = 60
IgnoreHitPause = 1

;===========================================================================
;-| 宣告耐性 |--------------------------------------------------------------
[State -2, NoKO]
Type = AssertSpecial
Trigger1 = RoundState != 2
Flag = NoKO
IgnoreHitPause = 1

[State -2, SelfState]
Type = SelfState
TriggerAll = (Alive)&&(!Ishelper)&&(RoundState>2)
Trigger1 = NumExplod(31120) > 0
Value = 120
SupermoveTime = 99999999
PausemoveTime = 99999999
IgnoreHitPause = 1

[State -2, SelfState]
Type = SelfState
TriggerAll = (Alive)&&(!Ishelper)&&(Var(51)>0)&&(RoundState>2)
TriggerAll = Var(40) > 4
Trigger1 = Fvar(30) != (GameTime*pi)+Var(0)
Trigger2 = Life < Var(51)
Trigger3 = Life = 0
Value = 120
SupermoveTime = 99999999
PausemoveTime = 99999999
IgnoreHitPause = 1

;===========================================================================
;-| 狀態列控制 |------------------------------------------------------------
[State -2, 防強制宣告解除時停]
Type = Pause
TriggerAll = !Ishelper
TriggerAll = Var(40) > 4
Trigger1 = (RoundState>2)
Time = 9999999999999
Movetime = 9999999999999
Ignorehitpause = 1

[State -2, 防強制宣告解除時停]
Type = Superpause
TriggerAll = !Ishelper
TriggerAll = Var(40) > 4
Trigger1 = (RoundState>2)
Anim = -1
Time = 9999999999999
Movetime = 9999999999999
Unhittable = 0
Darken = 0
P2defmul = 1
Ignorehitpause = 1

[State -2, 凍結解除]
Type = Selfstate
TriggerAll = (Var(40) > 4)
TriggerAll = (Alive) && !(IsHelper)
Trigger1   =  HitPauseTime > 15
Value = 514140
Ignorehitpause = 1
SuperMoveTime = 999999
PauseMoveTime = 999999

[State -2, 凍結解除]
Type = Selfstate
TriggerAll = (IsHelper)
Trigger1   =  HitPauseTime > 0
Value = 514141
Ignorehitpause = 1
SuperMoveTime = 999999
PauseMoveTime = 999999

[State -2, Selfstate]
Type = Selfstate
TriggerAll = (Alive) && (!IsHelper)
TriggerAll = (Var(40) > 2)
Trigger1 = MoveReversed
Value = 4815
Ignorehitpause = 1

[State -2]
Type = Selfstate
TriggerAll = !Ishelper
TriggerAll = (RoundState=2)
Trigger1 = Var(50) = 790
Trigger1 = StateNo != 790
Trigger2 = Var(50) = 3100
Trigger2 = (StateNo != [3100,3101]) || (MoveReversed)
Trigger3 = Var(50) = [3201,3203]
Trigger3 = StateNo != [3201,3203]
Trigger4 = Var(50) = [3300,3302]
Trigger4 = StateNo != [3300,3302]
Trigger5 = Var(50) = 3500
Trigger5 = StateNo != 3500
Trigger6 = Var(50) = [4000,4004]
Trigger6 = StateNo != [4000,4005]
Trigger7 = Var(50) = 4101
Trigger7 = StateNo != [4100,4102]
Value = Var(50)
Ignorehitpause = 1

[State -3, リセット]
Type = VarSet
TriggerAll = (!Ishelper)
Trigger1 = (RoundState=1)
var(50) = 0
IgnoreHitPause = 1

; 無双乱舞Bug防止
[State -1]
Type = Selfstate
Value = 3201
TriggerAll = (Alive) && (RoundState = 2) && (!IsHelper) && (NumTarget)
TriggerAll = (Enemynear(Var(55)),StateNo = 3230) && (Enemynear(Var(55)),MoveType = H)
Trigger1   = (Ctrl)
Trigger2   = (StateNo = [120,155]) || (StateNo = [5000,5020])
Trigger2   = Time = [0,1]
Trigger3   = PrevStateNo = 3200

;===========================================================================
;-| Helper保護 |------------------------------------------------------------
[State -2 ,Self]
Type = Selfstate
TriggerAll = IsHelper
TriggerAll = StateNo != 514141
Trigger1 = IsHelper(156)
Trigger1 = 1 || Var(59):=156
Trigger1 = StateNo != Var(59)

Trigger2 = IsHelper(275)
Trigger2 = 1 || Var(59):=275
Trigger2 = StateNo != Var(59)

Trigger3 = IsHelper(655) || IsHelper(656) || IsHelper(657) || IsHelper(658)
Trigger3 = 1 || Var(59):=655
Trigger3 = StateNo != Var(59)

Trigger4 = IsHelper(659) || IsHelper(660) || IsHelper(661) || IsHelper(662)
Trigger4 = 1 || Var(59):=659
Trigger4 = StateNo != Var(59)

Trigger5 = IsHelper(1205) || IsHelper(1206)
Trigger5 = 1 || Var(59):=1205
Trigger5 = StateNo != Var(59)

Trigger6 = IsHelper(1260) || IsHelper(1261) || IsHelper(1262) || IsHelper(1263) || IsHelper(1264)
Trigger6 = 1 || Var(59):=1260
Trigger6 = StateNo != Var(59)

Trigger7 = IsHelper(3240) || IsHelper(3241) || IsHelper(3242)
Trigger7 = 1 || Var(59):=3240
Trigger7 = StateNo != Var(59)

Trigger8 = IsHelper(3310)
Trigger8 = 1 || Var(59):=3310
Trigger8 = StateNo != Var(59)

Trigger9 = IsHelper(3510)
Trigger9 = 1 || Var(59):=3510
Trigger9 = StateNo != Var(59)

Trigger10 = IsHelper(4110)
Trigger10 = 1 || Var(59):=4110
Trigger10 = StateNo != Var(59)

Trigger11 = IsHelper(16100)
Trigger11 = 1 || Var(59):=16100
Trigger11 = StateNo != Var(59)

Trigger12 = IsHelper(35000)
Trigger12 = 1 || Var(59):=35000
Trigger12 = StateNo != Var(59)

Trigger13 = IsHelper(35100)
Trigger13 = 1 || Var(59):=35100
Trigger13 = StateNo != Var(59)

Value = Var(59)
Ignorehitpause = 1

;===========================================================================
;-| GameTime式ステ抜け |----------------------------------------------------
[State -2, GameTime式ステ抜け]
Type = Selfstate
TriggerAll = (Alive) && (!IsHelper) && (Var(40) > 4)
Trigger1 = Fvar(30) != (GameTime*pi)+Var(0)
Trigger1 = 1||(Fvar(30):=0) 
Trigger2 = Fvar(30):=0
Trigger3 = MoveReversed
Value = 4815
Ignorehitpause = 1
SuperMoveTime = 999999
PauseMoveTime = 999999

[State -2]
Type = SelfState
TriggerAll = (Alive) && (!IsHelper) && (Var(40)>4)
Trigger1 = GetHitVar(Damage) > 350
Trigger2 = GetHitVar(HitShakeTime) > 60
Trigger3 = (StateNo = 4830) && (GetHitVar(Damage))
Trigger4 = (StateNo = [5000,5050]) && Time > 300
Value = 115
Ignorehitpause = 1

[State -3]
Type = Hitoverride
TriggerAll = (RoundState = 2) && (!Ishelper)
Trigger1 = StateType = S
Trigger1 = (Var(40) > 4)
Attr = SCA,AA,AP,AT
Stateno = 5000
Time = -1
IgnoreHitPause = 1

[State -3]
Type = Hitoverride
TriggerAll = (RoundState = 2) && (!Ishelper)
Trigger1 = StateType = C
Trigger1 = (Var(40) > 4)
Attr = SCA,AA,AP,AT
Stateno = 5010
Time = -1
IgnoreHitPause = 1

[State -3]
Type = Hitoverride
TriggerAll = (RoundState = 2) && (!Ishelper)
Trigger1 = StateType = A
Trigger1 = (Var(40) > 4)
Attr = SCA,AA,AP,AT
Stateno = 5020
Time = -1
IgnoreHitPause = 1

;===========================================================================
;-| 敵人受身 |--------------------------------------------------------------
[State -2, 敵人受身SE]
Type = PlaySnd
Trigger1 = NumExplod(16911)= 0
Trigger1 = Enemynear,Stateno = 6911
Trigger1 = Enemynear,MoveType = H
Trigger1 = Enemynear,Time = 1
Value = s6911,0
Lowpriority = 1
Channel = 1                 ;弹地是8   这里是受身 用9


[State 0, Explod]
Type = Explod
Trigger1 = NumExplod(16911)= 0
Trigger1 = Enemynear,Stateno = 6911
Trigger1 = Enemynear,MoveType = H
Trigger1 =  Enemynear,Time = 1
;Trigger2 = Helper(1349),NumExplod(1347) > 0
Anim = 6911
ID =  16911
Pos = -5,-55
Scale = 0.75,0.75
PosType = P2
Facing = 1
VFacing = 1
BindTime = -1
SuperMoveTime = 99999
PauseMoveTime = 99999
Scale = 1.4,1.4
Sprpriority = 3
Ontop = 0
OwnPal = 1
Ignorehitpause = 1

;-| 对方弹墙 - 音效、效果 |-------------------------------------------------
[State -2, PlaySnd]
Type = PlaySnd
Trigger1 = NumExplod(14917)= 0
Trigger1 = Enemynear,Stateno = 4917
Trigger1 = Enemynear,MoveType = H
Trigger1 = Enemynear,Time = 1
Value = S850,2
Lowpriority = 1
Channel = 4

[State -2, Explod]
Type = Explod
Trigger1 = NumExplod(14917)= 0
Trigger1 = Enemynear,Stateno = 4917
Trigger1 = Enemynear,MoveType = H
Trigger1 = Enemynear,Time = 1
;Trigger2 = Helper(1349),NumExplod(1347) > 0
Anim = 13262
ID =  14917
Pos = -20,-65
PosType = P2
;RemoveTime = 18;-21
SuperMoveTime = 99999
PauseMoveTime = 99999
Scale = 0.2,0.8
Sprpriority = 3
OwnPal = 1
Ignorehitpause = 1

;-| 敵人彈地 - 旋轉 |-------------------------------------------------------
[State -2, PlaySnd]
Type = PlaySnd
Trigger1 = NumExplod(14917)= 0
Trigger1 = Enemynear,StateNo = 4917
;Trigger1 = Enemynear,PrevStateno = 4916
Trigger1 = Enemynear,MoveType = H
Trigger1 = Enemynear,Pos Y > -25
Trigger1 = Enemynear,Time = 1
Value = S850,2
Lowpriority = 1
Channel = 4

[State -2, Explod]
Type = Explod
Trigger1 = Numexplod(14917)= 0
Trigger1 = Enemynear,StateNo = 4917
;Trigger1 = Enemynear,PrevStateno = 4916
Trigger1 = Enemynear,MoveType = H
Trigger1 = Enemynear,Pos Y > -25
Trigger1 = Enemynear,Time = 1
Anim = 13262
ID =  14917
Pos = -15,5
PosType = P2
Supermovetime = 99999
Pausemovetime = 99999
Scale = 0.8,0.2
Sprpriority = 2
Ownpal = 1

;-| 敵人扔飛 |--------------------------------------------------------------
[State -2, PlaySnd]
Type = PlaySnd
Trigger1 = NumExplod(10810)= 0
Trigger1 = Enemynear,StateNo = 813
;Trigger1 = Enemynear,PrevStateno = 813
Trigger1 = Enemynear,MoveType = H
Trigger1 = Enemynear,Pos Y > -25
Trigger1 = Enemynear,Time = 1
Value = S850,2
Lowpriority = 1
Channel = 4

[State -2, Explod]
Type = Explod
Trigger1 = Numexplod(10810)= 0
Trigger1 = Enemynear,StateNo = 813
;Trigger1 = Enemynear,PrevStateno = 813
Trigger1 = Enemynear,MoveType = H
Trigger1 = Enemynear,Pos Y > -25
Trigger1 = Enemynear,Time = 1
Anim = 13262
ID =  10810
Pos = -15,5
PosType = P2
Supermovetime = 99999
Pausemovetime = 99999
Scale = 0.8,0.2
Sprpriority = 2
Ownpal = 1

;-| 敵人彈地 |--------------------------------------------------------------
[State -2]
Type = PlaySnd
Trigger1 = NumExplod(13262)= 0
Trigger1 = Enemynear,Stateno = 3262
Trigger1 = Enemynear,MoveType = H
Trigger1 = Enemynear,Time = 1
Value = s850,2
Lowpriority = 1
Channel = 4

[State 0, Explod]
Type = Explod
Trigger1 = NumExplod(13262)= 0
Trigger1 = Enemynear,Stateno = 3262
Trigger1 = Enemynear,MoveType = H
Trigger1 = Enemynear,Time = 1
Anim = 13262
ID =  13262
Pos = -15,-5
PosType = P2
BindTime = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
Scale = 0.8,0.2
Sprpriority = 2
OwnPal = 1
Ignorehitpause = 1


 ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;====================================== ;7-12P 幻影拖尾=====================   huanying
[State -2, AfterImage]                      ;7-12P 幻影拖尾
Type = AfterImage
TriggerAll = 0               ; off
Trigger1 = RoundState = 2
;Trigger1 = Animelem = 1
Trigger1 = Time = 1
Trigger1 = Stateno = 50 || Stateno = 100 || Stateno = 110  || Stateno = 115
Trigger1 = PalNo >= 7
Time = 60
trans = add
;framegap = 5
length = 12
palbright = 12,12,12
palcontrast = 50,50,50
palPostbright = 0,0,0
paladd = 40,10,60
palmul = 0.9,0.9,0.9
Ignorehitpause = 1

[State 720, AfterImage]
Type     = AfterImage
Trigger1 = (!IsHelper) && (Var(48) > 1) && (MoveType != H)
Trigger1 = (!Time) && (RoundState = 2)
Trigger1 = StateNo < 3000
Trigger1 = StateNo != 720
Time     = 30
Timegap  = 1
Framegap = 6
Length   = 12
Palbright= 0,0,0
Paladd   = 0,0,0
Palmul   = .9,.9,.9
Palcontrast = 160,160,160
Palpostbright = 0,0,0
Trans    = AddAlpha
Alpha = 0,80


 ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;====================================== ;取消对方染色   防止BUG    幻影拖尾=====================
[State -2, 1] ;Blink white
Type = PalFX
Trigger1 = RoundState = 2
Trigger1 = MoveType = A
Trigger1 = Time = 1
Trigger2 = RoundState != 2
Time = 1
add = 0,0,0 ;256,256,256
