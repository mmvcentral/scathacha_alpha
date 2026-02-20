# Translation Table

This file contains original Japanese and Chinese text from character files with English translations. Content is organized by source file.

---

## scathacha_alpha.def

| Original | Translation |
|----------|-------------|
| キャラクター定義 | Character definition |
| 基本情報 | Basic information |
| 各種ファイル | File references |
| カラーパレット | Color palette |
| ストーリーボード設定 | Storyboard settings |

---

## St/Scathacha.cns

| Original | Translation |
|----------|-------------|
| コンスタンツ（定数） | Constants |
| 基本情報 | Basic information |
| ライフ（体力ゲージ）最大値 | Life (HP gauge) max value |
| パワーゲージ最大値 | Power gauge max value |
| 攻撃力 | Attack power |
| 防御力 | Defense |
| 横に倒れている時に一時的に加える防御力 | Defense added when lying down |
| 横に倒れている時間 | Lying down time (frames) |
| ジャグルポイント限界値 | Juggle point limit |
| デフォルトのヒットスパーク | Default hit spark |
| デフォルトのガードスパーク | Default guard spark |
| ＫＯ時の音声 | KO sound |
| キャラの標準の音量 | Character default volume |
| 変数のラウンド持ち越し | Variable round carryover |
| キャラサイズ | Character size |
| キャラの横の大きさ | Character width |
| キャラの縦の大きさ | Character height |
| 地上にいる時の「後方の物理的な幅」 | Ground back hitbox width |
| 地上にいる時の「前方の物理的な幅」 | Ground front hitbox width |
| 空中にいる時の「後方の物理的な幅」 | Air back hitbox width |
| 空中にいる時の「前方の物理的な幅」 | Air front hitbox width |
| キャラの物理的な高さ | Character physical height |
| 相手がガード態勢に入る最低の距離 | Minimum distance for opponent guard |
| 自分の「Projectile」に対して相手がガード態勢に入る最低の距離 | Min distance for opponent guard vs projectiles |
| キャラの標準の頭の座標 | Character head position |
| キャラの標準の体中心の座標 | Character center position |
| 影のＹ軸方向の位置座標 | Shadow Y offset |
| キャラの表示座標 | Character draw offset |
| 移動速度 | Movement speed |
| 前進速度 | Walk forward speed |
| 後退速度 | Walk back speed |
| 運動・重力 | Movement / gravity |
| 空中ジャンプが出来る回数 | Air jump count |
| 空中ジャンプが出来る最低の高度 | Min height for air jump |
| Ｙ軸加速度 | Y acceleration (gravity) |
| 立っている時の摩擦係数 | Standing friction |
| しゃがんでいる時の摩擦係数 | Crouch friction |

---

## St/Scathacha.cmd

| Original | Translation |
|----------|-------------|
| AI起動コマンド | AI activation commands |
| 超必殺技 | Super special moves |
| 必殺技 | Special moves |
| ボタン設定（いじらない） | Button settings (do not modify) |
| 押しっぱなし設定（いじらない） | Hold settings (do not modify) |
| 受身 | Recovery |
| 双击 前前 后后 | Double-tap FF/BB |
| 陆地 前冲 | Ground dash forward |
| 陆地 后退 | Ground dash back |
| 槍投射 | Spear projection |
| 上踢 | Rising kick |
| 連續突刺 | Continuous thrust |
| 雙槍突刺+甩開 | Double spear thrust + sweep |
| 大劈落 | Big slash |
| 搓地 | Ground scrape |
| 投槍較上方 | Spear throw (high) |
| 投槍較下方（直投） | Spear throw (low/direct) |
| 橫踢 | Side kick |
| 迴旋槍 | Spinning spear |
| 強力刺擊 | Strong thrust |
| 站立A | Standing A |
| 橫棍 | Horizontal sweep |
| 蹲下 横斩 | Crouch sweep |
| 下脚 | Low kick |
| 空中 2c | Air 2C |
| 空中 2B | Air 2B |
| 空中 A | Air A |
| 空中 B | Air B |
| 空中 C | Air C |
| 受擊脫離 | Hit escape |
| 防御脫離 | Guard escape |
| 未定,當身？ | Undecided, parry? |
| 投技 | Throw |
| 取消跳 | Jump cancel |
| 双跳可否？ | Double jump allowed? |
| 向前 空中 冲刺 | Forward air dash |
| 禁用 | Disabled |

---

## St/Scathacha_Common.st

| Original | Translation |
|----------|-------------|
| 消除帮助物体 | Remove helper objects |
| 开幕无敌，防止对方偷跑 | Opening invincibility, prevent opponent rush |
| 防止 站在空中 | Prevent standing in air |
| 头发落下动画 | Hair fall animation |
| 転向 | Turn |
| AI時 一歩向前 | AI: one step forward |
| 双跳次数增加 | Double jump count increase |
| 脱出技 | Escape technique |

---

## St/Scathacha_-2.st

| Original | Translation |
|----------|-------------|
| 本体設定 | Main body settings |
| ここから特定のカラーの性能を設定です | Palette-specific performance settings |
| 注意：説明ないの部分動かないでください | Note: Do not modify unexplained parts |
| モード | Mode |
| 無敵レベル0~3、高いに無敵多くになる | Invincibility level 0–3 |
| 一撃、一撃ゲージ取得率 | One-hit gauge acquisition rate |
| 攻撃力，値=倍率 | Attack power multiplier |
| 超必殺攻撃力，値=倍率 | Super move attack multiplier |
| ゲージ回收率，値=倍率 | Gauge recovery rate |
| ゲジマシ，設定の値=毎6F+のPOWER値 | Gauge machine (power per 6F) |
| 根性値レベル0~3、高いに硬いになる | Tenacity 0–3 |
| 被ダメージ倍率 | Damage received multiplier |
| 停止演出 | Stop effect |
| 簡化某些演出去掉某些效果 | Simplify effects |
| 原点回 | Return to origin |
| 前進 | Advance |
| 小跳高度 / 小跳 Var(16)判定 | Small jump height / Var(16) check |
| GameTime式起動 | GameTime activation |
| 取得對方染色 防止BUG 避免影問題 | Get opponent palette, prevent BUG, avoid shadow issues |

---

## St/Scathacha_2.st

| Original | Translation |
|----------|-------------|
| 流星殞落 - 起動 | Meteor Fall - startup |
| 流星殞落 - 突進 | Meteor Fall - rush |
| 流星殞落 - 終了 | Meteor Fall - end |
| 抓取成功 - 對手B | Grab success - opponent B |
| 站立 - 大迴旋 | Standing - Great Spin |
| Helper佔據對手 | Helper occupies opponent |
| 站立 - 大迴旋2 | Standing - Great Spin 2 |

---

## St/Scathacha_No.st

| Original | Translation |
|----------|-------------|
| 基本攻擊狀態列 | Basic attack state list |
| 站立 - 輕拳 | Standing - light punch |
| 動作確認 | Motion check |
| 某些射程很近的技能 AttackDist 修正 | AttackDist adjustment for short-range moves |

---

## St/Scathacha_AI.st, St/human/Scathacha_AI.st

| Original | Translation |
|----------|-------------|
| 貫心 | Gae Bolg (貫心) |
| 投槍較下方（直投） | Spear throw low (direct) |
| 站立A | Standing A |
| 小跳劈取消 | Small jump slash cancel |
| 迴旋槍 | Spinning spear |
| 通用投技 | Universal throw |
| 投槍較上方 | Spear throw high |

---

## St/Scathacha_Enemy.st

| Original | Translation |
|----------|-------------|
| 轉為 敵方時 | When switching to enemy |

---

## St/Scathacha_IN.st

| Original | Translation |
|----------|-------------|
| 演出関係ステート | Effect-related states |
| イントロや演出関係など技以外のステート | Intro and effect states (non-technique) |
| 敗北イントロ | Defeat intro |
| 試合前、画面がフェードインしている状態 | Pre-match, screen fading in |
| 登場モーション中 | Intro motion |
| バトル中 | During battle |
| 決着がついた瞬間 | Moment of decision |
| 勝利モーション中 | Victory motion |
| タイムオーバー・敗北 | Time over - defeat |
| タイムオーバー・引き分け | Time over - draw |
| 勝利イントロ・分岐 | Victory intro branch |
| 次ラウンドへ | To next round |

---

## St/変数.txt (Variables)

| Original | Translation |
|----------|-------------|
| 変数 | Variables |
| Var | Var |
| FVar | FVar |
| SysVar | SysVar |
| SysFVar | SysFVar |

*(File uses Shift-JIS/CP932 encoding; full decoding may require manual review.)*

---

## Readme_CH.txt (Chinese Readme - Key Terms)

| Original | Translation |
|----------|-------------|
| 作者的话 | Author's message |
| 斯哈卡 | Scathacha |
| 共通禁止事项 | Common prohibitions |
| 禁止转载、商业用途、改变 | No redistribution, commercial use, or modification |
| 角色的强度 | Character strength |
| 感谢名单 | Credits |
| 出招列表 | Move list |
| 当身攻击 | Parry attack |
| 脱离技 | Escape technique |
| 防御脱离 | Guard escape |
| 防御反射 | Guard reflect |
| 移动技 | Movement technique |
| 必杀技 | Special moves |
| 超必杀技 | Super special moves |
| 死星技 | One-hit / instant death |

---

## Readme_JP.txt (Japanese Readme - Key Terms)

| Original | Translation |
|----------|-------------|
| 作者のお話し | Author's message |
| こんにちは、レッドスカートです | Hello, this is Red Skirt |
| ダウンロードありがとうございます | Thank you for downloading |
| 共通禁止事項 | Common prohibitions |
| 無断改変、無断転載は禁止 | No unauthorized modification or redistribution |
| ランク参考 | Rank reference |
| 感謝リスト | Credits |
| コマンド | Commands |
| ジャンプ | Jump |
| ダッシュ | Dash |
| ガード | Guard |
| 当身 | Parry |
| 喰らい中なら抜け技 | Escape when hit |
| ガード抜け | Guard escape |
| ガード反射 | Guard reflect |
| 一撃技 | One-hit technique |
