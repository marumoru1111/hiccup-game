;=====================================================
; 100回目のヒックが鳴る前に
; 放課後サスペンス × 青春ラブコメ
;
; 登場人物：やまと（主人公・しゃっくりが止まらない）
;           あかね（クラスメイト・幼なじみ）
;
; ゲームの仕組み
;   f.hic   … しゃっくりの回数（85から始まり、100で END3）
;   f.pace  … しゃっくりのペース（slow=安定 / normal=普通 / fast=加速）
;   f.weird … 変な選択肢を選んだ回数（2回以上で SECRET END の選択肢が出る）
;
;   [hic n=回数] … しゃっくりが出る（音・画面の揺れ・カウント更新・100回チェック）
;   [tick]       … 時間経過。ペースに応じてしゃっくりが進む
;=====================================================

*start
[cm]
[clearfix]
[start_keyconfig]

;---------- 変数の初期化 ----------
[eval exp="f.hic = 85"]
[eval exp="f.pace = 'normal'"]
[eval exp="f.weird = 0"]
[eval exp="f.swallowed = false"]

;---------- マクロ定義 ----------
;しゃっくりが出る
[macro name="hic"]
[eval exp="f.hic = Math.min(100, f.hic + Number(mp.n || 1))"]
[playse storage="hic.ogg" buf=1]
[quake count=3 time=300 hmax=12]
[call storage="scene1.ks" target="*sub_counter"]
[if exp="f.hic >= 100"]
[jump storage="scene1.ks" target="*bad_end"]
[endif]
[endmacro]

;時間経過（ペースが安定していれば進まない）
[macro name="tick"]
[if exp="f.pace == 'fast'"]
[hic n=2]
[elsif exp="f.pace == 'normal'"]
[hic n=1]
[endif]
[endmacro]

;ペースを変える
[macro name="pace"]
[eval exp="f.pace = mp.v"]
[call storage="scene1.ks" target="*sub_counter"]
[endmacro]

;---------- 画面の準備 ----------
@showmenubutton

[position layer="message0" left=160 top=500 width=1000 height=200 page=fore visible=true]
[position layer=message0 page=fore margint="45" marginl="50" marginr="70" marginb="60"]
@layopt layer=message0 visible=true

[ptext name="chara_name_area" layer="message0" color="white" size=28 bold=true x=180 y=510]
[chara_config ptext="chara_name_area"]

[chara_new  name="akane" storage="chara/akane/normal.png" jname="あかね"]
[chara_face name="akane" face="angry" storage="chara/akane/angry.png"]
[chara_face name="akane" face="doki"  storage="chara/akane/doki.png"]
[chara_face name="akane" face="happy" storage="chara/akane/happy.png"]
[chara_face name="akane" face="sad"   storage="chara/akane/sad.png"]

[chara_new  name="yamato" storage="chara/yamato/normal.png" jname="やまと"]
[chara_face name="yamato" face="angry"  storage="chara/yamato/angry.png"]
[chara_face name="yamato" face="happy"  storage="chara/yamato/happy.png"]
[chara_face name="yamato" face="tohoho" storage="chara/yamato/tohoho.png"]
[chara_face name="yamato" face="sad"    storage="chara/yamato/sad.png"]

;=====================================================
; プロローグ（暗転）
;=====================================================
[bg storage="black.jpg" time="10"]
#
[font color="0xff8a8a"]百次横隔膜痙攣症（ひゃくじおうかくまくけいれんしょう）[resetfont]。[p]
しゃっくりが100回に達すると、心臓が止まる。[p]
この世界では、小学生でも知っている奇病だ。[p]
……そして今日。[p]
ぼくのしゃっくりは、昼休みから一度も止まっていない。[p]

;=====================================================
; 導入：放課後の教室
;=====================================================
[bg storage="kyoshitsu_yugata.jpg" time="1500"]

;カウンター表示
[layopt layer=2 visible=true]
[image layer=2 folder="image" storage="counter_frame.png" left=962 top=10 name="cframe"]
[call target="*sub_counter"]

[chara_show name="yamato" left=110]
[chara_mod name="yamato" face="tohoho"]
#やまと
（85回。[r]あと15回で、ぼくは死ぬ）[p]
（焦るとペースが上がるって、保健の授業で習った。落ち着け、落ち着け……）[p]
（……っ）[hic]ヒックッ！[p]
（落ち着けるかぁっ！）[p]

#?
やまとー？　まだ残ってたの？[p]

[chara_show name="akane" left=730]
#あかね
もう、日直の日誌まだ出してないでしょ。先生がさが――[p]
#やまと
[hic]ヒックッ！[p]

[chara_mod name="akane" face="doki"]
#あかね
……今の、しゃっくり？[p]
#やまと
き、気のせい[hic]ヒックッ！[p]

[chara_mod name="akane" face="angry"]
#あかね
気のせいなわけないでしょ！　何回目！？[p]
#やまと
……[emb exp="f.hic"]回。[p]

[chara_mod name="akane" face="sad"]
#あかね
はちじゅう……！？[p]
な、なんで黙ってたの！？　あと[emb exp="100 - f.hic"]回しかないじゃない！[p]
#やまと
いや、言ったら騒ぐかなって……。[p]

[chara_mod name="akane" face="angry"]
#あかね
騒ぐよ！！　騒ぐに決まってるでしょ！！[p]
[chara_mod name="akane" face="default"]
……わかった。今から作戦会議。[p]
[font size=34]絶対に、死なせないから。[resetfont][p]

;-----------------------------------------------------
; 最初の選択
;-----------------------------------------------------
*first_choice
[cm]
#あかね
さあ、どうする？[r]
しゃっくりの止め方なら、ネットで100個くらい調べてあるんだから！

[glink color="blue" size="26" x="340" width="600" y="60"  text="とりあえず水を飲みに行こう" target="*route_a"]
[glink color="blue" size="26" x="340" width="600" y="140" text="いっそ思い切り驚かせてくれ" target="*route_b"]
[glink color="blue" size="26" x="340" width="600" y="220" text="保健室で安静にする" target="*route_c"]
[if exp="!f.swallowed"]
[glink color="gray" size="26" x="340" width="600" y="300" text="しゃっくりを飲み込む" target="*weird_swallow"]
[endif]
[s]

*weird_swallow
[cm]
[eval exp="f.swallowed = true"]
[eval exp="f.weird = f.weird + 1"]
[chara_mod name="yamato" face="default"]
#やまと
……ゴクン。[p]
今、しゃっくりを飲み込んだ。[p]
[chara_mod name="akane" face="doki"]
#あかね
……は？[p]
#やまと
次のしゃっくりが来る前に、先回りして飲み込んだんだ。たぶん、効いてる。[p]
[chara_mod name="akane" face="angry"]
#あかね
「たぶん」で命をかけないで！　ちゃんとした方法にするよ！[p]
@jump target="*first_choice"

;=====================================================
; 分岐A：水道場
;=====================================================
*route_a
[cm]
[chara_mod name="yamato" face="default"]
#あかね
水ね！　定番中の定番！　行こ！[p]
[chara_hide_all time=300]
[bg storage="rouka_yugata.jpg" time="800" method="slide"]
#
廊下を早足で歩く。[p]
[tick]
[bg storage="suidou.jpg" time="1000" method="crossfade"]
[chara_show name="yamato" left=110]
[chara_show name="akane" left=730]

[chara_mod name="akane" face="happy"]
#あかね
はい、コップ！　理科室から借りてきた！[p]
#やまと
いつの間に……。[p]
#あかね
コップの[font color="0xffcc33"]反対側のふち[resetfont]から、前かがみになって飲むの。[p]
それから、[font color="0xffcc33"]息を止めたまま飲み込む[resetfont]。これで横隔膜がびっくりして止まるんだって！[p]
#やまと
横隔膜をびっくりさせる方法、多すぎない？[p]

*choice_a
[cm]
#
（どうやって飲もう……）

[glink color="blue" size="26" x="340" width="600" y="80"  text="ゆっくり、慎重に飲む" target="*a_slow"]
[glink color="blue" size="26" x="340" width="600" y="160" text="焦って一気に飲み干す" target="*a_fast"]
[glink color="gray" size="26" x="340" width="600" y="240" text="水面に映る自分と見つめ合い、無の境地に至る" target="*a_weird"]
[s]

*a_slow
[cm]
[chara_mod name="yamato" face="default"]
#
こくり、こくり。[r]
前かがみのまま、ひと口ずつ、息を止めて飲み込む。[p]
[hic]ヒック。[p]
……一回だけ。でも、さっきより弱い。[p]
[pace v="slow"]
[chara_mod name="akane" face="happy"]
#あかね
あ、間隔があいてきた！　効いてる効いてる！[p]
[chara_mod name="yamato" face="happy"]
#やまと
ほんとだ……。呼吸がちょっと楽かも。[p]
@jump target="*a_end"

*a_fast
[cm]
[chara_mod name="yamato" face="angry"]
#やまと
一気にいけば、早く止まるはず……！[p]
#
ゴクゴクゴク――[p]
[chara_mod name="yamato" face="tohoho"]
#やまと
[font size=36]ゲホッ、ゲホゲホッ！！[resetfont][p]
[chara_mod name="akane" face="doki"]
#あかね
ちょっ、気管に入った！？[p]
#やまと
[hic n=3]ヒック！　[hic n=3]ヒックヒックヒック！！[p]
[pace v="fast"]
[chara_mod name="akane" face="sad"]
#あかね
増えてる！！　めちゃくちゃ増えてる！！[p]
@jump target="*a_end"

*a_weird
[cm]
[eval exp="f.weird = f.weird + 1"]
[chara_mod name="yamato" face="default"]
#
コップの水面に、ぼくの顔が映っている。[p]
……ぼくは、水。[r]水は、ぼく。[p]
[chara_mod name="akane" face="doki"]
#あかね
やまと？　やまとー？　飲まないの？[p]
#やまと
今、しゃっくりと対話してる。[p]
[chara_mod name="akane" face="angry"]
#あかね
対話してないで飲んで！！[p]
@jump target="*a_end"

*a_end
[chara_mod name="akane" face="default"]
#あかね
……よし、次は屋上に行こう。[p]
風に当たると落ち着くって、ネットに書いてあった！[p]
@jump target="*to_rooftop"

;=====================================================
; 分岐B：廊下・ショック療法
;=====================================================
*route_b
[cm]
[chara_mod name="akane" face="doki"]
#あかね
お、驚かせる！？　わ、わかった……やってみる。[p]
でも、驚かせるって言われたら驚けなくない？[p]
#やまと
……確かに。[p]
[chara_mod name="akane" face="default"]
#あかね
じゃあ、普通に歩いてて。いつ来るかわからないようにするから。[p]

[chara_hide_all time=300]
[bg storage="rouka_yugata.jpg" time="1000" method="crossfade"]
#
夕日の差しこむ廊下を、ひとりで歩く。[p]
あかねの姿は、いつの間にか消えていた。[p]
[tick]
しん、と静まりかえった廊下。[p]
足音だけが響く。[p]

[chara_show name="akane" left=730 time=100]
[chara_mod name="akane" face="angry" time=0]
#あかね
[font size=44]わっっっ！！！[resetfont][p]

*choice_b
[cm]
#
（来た……！）

[glink color="blue" size="26" x="340" width="600" y="80"  text="素直に驚く" target="*b_normal"]
[glink color="blue" size="26" x="340" width="600" y="160" text="「わざとらしい」とツッコむ" target="*b_fast"]
[glink color="gray" size="26" x="340" width="600" y="240" text="驚きを先回りして飲み込む" target="*b_weird"]
[s]

*b_normal
[cm]
[chara_show name="yamato" left=110 time=100]
[chara_mod name="yamato" face="tohoho" time=0]
#やまと
うわぁっ！？[p]
#
心臓がドクンと跳ねる。[r]……しゃっくりが、止まった？[p]
[chara_mod name="akane" face="happy"]
#あかね
止まった！？　ねえ、止まった！？[p]
#やまと
……[hic]ヒック。[hic]ヒック。[p]
[chara_mod name="akane" face="sad"]
#あかね
すぐ戻ったぁ……。[p]
@jump target="*b_end"

*b_fast
[cm]
[chara_show name="yamato" left=110 time=100]
[chara_mod name="yamato" face="default" time=0]
#やまと
……いや、「わっ」って。[p]
今どき「わっ」て。しかも隠れてたの、消火器の後ろでしょ。スカートはみ出てたよ。[p]
[chara_mod name="akane" face="angry"]
#あかね
う、うるさいなぁ！　一生懸命やったんだから！[p]
[chara_mod name="yamato" face="happy"]
#やまと
ぷっ……くく……あはははは！[p]
#
しまった。笑うと、横隔膜が――[p]
#やまと
あはは[hic n=2]ヒック！　はは[hic n=3]ヒックヒック！！[p]
[pace v="fast"]
[chara_mod name="akane" face="sad"]
#あかね
笑いすぎ！！　カウント進んでる！！[p]
@jump target="*b_end"

*b_weird
[cm]
[eval exp="f.weird = f.weird + 1"]
[chara_show name="yamato" left=110 time=100]
[chara_mod name="yamato" face="default" time=0]
#やまと
……ゴクン。[p]
#
驚きが脳に届く前に、それを喉で受け止めて、飲み込んだ。[p]
[chara_mod name="akane" face="doki"]
#あかね
……え、ノーリアクション？　今の結構がんばったんだけど。[p]
#やまと
驚きは、もう胃の中だよ。[p]
[chara_mod name="akane" face="angry"]
#あかね
意味わかんない！！[p]
@jump target="*b_end"

*b_end
[chara_mod name="akane" face="default"]
#あかね
……もういい、作戦変更！　屋上で深呼吸しよ！[p]
@jump target="*to_rooftop"

;=====================================================
; 分岐C：保健室
;=====================================================
*route_c
[cm]
#あかね
保健室ね。先生に相談しよ！[p]
[chara_hide_all time=300]
[bg storage="rouka_yugata.jpg" time="800" method="slide"]
[tick]
[bg storage="hokenshitsu.jpg" time="1000" method="crossfade"]
[chara_show name="yamato" left=110]
[chara_show name="akane" left=730]

[chara_mod name="akane" face="sad"]
#あかね
……先生、いない。「出張中」だって。[p]
[chara_mod name="yamato" face="tohoho"]
#やまと
こういうときに限って……。[p]
[chara_mod name="akane" face="default"]
#あかね
しょうがない、私がやる。ほら、ベッドに横になって。[p]
両耳に指を入れて、30秒。それと、手のひらのツボ……ここ、「横隔膜のツボ」なんだって。[p]
#
ベッドに横たわると、あかねが身を乗り出してくる。[p]
[chara_mod name="akane" face="doki"]
……近い。[r]顔が、すごく近い。[p]

*choice_c
[cm]
#
（どうしよう……）

[glink color="blue" size="26" x="340" width="600" y="80"  text="距離が近すぎて緊張する" target="*c_fast"]
[glink color="blue" size="26" x="340" width="600" y="160" text="深呼吸して、あかねに身を任せる" target="*c_slow"]
[glink color="gray" size="26" x="340" width="600" y="240" text="ツボを押されながら宇宙の広さを想う" target="*c_weird"]
[s]

*c_fast
[cm]
[playse storage="heartbeat.ogg"]
[chara_mod name="yamato" face="tohoho"]
#
ドクン、ドクン、ドクン。[p]
心臓の音が、あかねに聞こえそうだ。[p]
#やまと
（ま、まずい、意識したら……）[hic n=2]ヒック！[p]
[hic n=2]ヒックッ！[p]
[pace v="fast"]
[chara_mod name="akane" face="doki"]
#あかね
ちょっと、顔真っ赤だよ！？　熱あるんじゃない！？[p]
#
あかねがおでこに手を当ててくる。[r]逆効果だ。[p]
@jump target="*c_end"

*c_slow
[cm]
[chara_mod name="yamato" face="default"]
#
目を閉じて、ゆっくり息を吸う。[p]
4秒吸って、7秒止めて、8秒で吐く。[p]
耳の奥で、自分の心臓の音がだんだん静かになっていく。[p]
……次のしゃっくりが、来ない。[p]
[pace v="slow"]
[chara_mod name="akane" face="happy"]
#あかね
……ねえ、さっきから出てないよ。[p]
[chara_mod name="yamato" face="happy"]
#やまと
うん。あかねの手、あったかいからかな。[p]
[chara_mod name="akane" face="doki"]
#あかね
なっ……！　へ、変なこと言わないで！[p]
@jump target="*c_end"

*c_weird
[cm]
[eval exp="f.weird = f.weird + 1"]
[chara_mod name="yamato" face="default"]
#
天井のしみを見つめる。[p]
宇宙は138億年前に生まれた。[r]それに比べれば、ぼくのしゃっくりなんて、ちっぽけなものだ。[p]
[chara_mod name="akane" face="doki"]
#あかね
……なんで遠い目してるの？[p]
#やまと
今、銀河の向こうにいる。[p]
[chara_mod name="akane" face="angry"]
#あかね
戻ってきて！！　ツボ押してるの、こっちだから！！[p]
@jump target="*c_end"

*c_end
[chara_mod name="akane" face="default"]
#あかね
……ここにいてもしょうがないね。屋上で外の空気を吸おう！[p]
@jump target="*to_rooftop"

;=====================================================
; 屋上への階段
;=====================================================
*to_rooftop
[cm]
[chara_hide_all time=300]
[bg storage="rouka_yugata.jpg" time="1000" method="crossfade"]
#
屋上へ続く階段の前。[r]夕日が、廊下を赤く染めている。[p]
[tick]

*choice_stairs
[cm]
#
（屋上まで、あと4階分……）

[glink color="blue" size="26" x="340" width="600" y="100" text="あかねの手を引いて、全力で駆け上がる" target="*stairs_run"]
[glink color="blue" size="26" x="340" width="600" y="180" text="一段ずつ、呼吸を数えながら上る" target="*stairs_walk"]
[s]

*stairs_run
[cm]
[if exp="f.pace == 'fast'"]
#
階段を二段飛ばしで駆け上がる。[r]息が上がる。心臓が暴れる。[p]
[hic n=2]ヒック！[p]
[hic n=2]ヒックッ！　[hic n=2]ヒック！！[p]
@jump target="*stairs_loop"
[else]
#
あかねの手を引いて、一気に駆け上がる。[p]
[hic n=2]ヒック！[p]
息が苦しい。横隔膜がまた跳ねはじめた。[p]
[pace v="fast"]
@jump target="*arrive"
[endif]

;加速状態で走ると、もう止まらない
*stairs_loop
[hic]
[jump target="*stairs_loop"]

*stairs_walk
[cm]
#
いち、に、さん。[r]吸って、吐いて。[p]
[if exp="f.pace == 'fast'"]
[pace v="normal"]
乱れていた呼吸が、少しだけ落ち着いてきた。[p]
[else]
あかねが、ぼくのペースに合わせて隣を歩いてくれる。[p]
[endif]
@jump target="*arrive"

;=====================================================
; クライマックス：夕暮れの屋上
;=====================================================
*arrive
[cm]
;どのルートでも、屋上に着くころには95〜98回になる
[if exp="f.pace == 'slow'"]
[eval exp="tf.target = 95"]
[elsif exp="f.pace == 'normal'"]
[eval exp="tf.target = 97"]
[else]
[eval exp="tf.target = 98"]
[endif]

#
最後の踊り場で、しゃっくりが立て続けに襲ってくる。[p]

*arrive_loop
[if exp="f.hic < tf.target"]
[hic]
[jump target="*arrive_loop"]
[endif]

[bg storage="okujo.jpg" time="2000" method="crossfade"]
#
重たい鉄の扉を開けると、空が燃えていた。[p]
[playse storage="heartbeat.ogg"]
[chara_show name="yamato" left=110]
[chara_show name="akane" left=730]

[chara_mod name="akane" face="sad"]
#あかね
……あと、何回？[p]
[chara_mod name="yamato" face="sad"]
#やまと
……[emb exp="100 - f.hic"]回。[p]
#あかね
やだよ。[p]
こんな、しゃっくりなんかで……やまとがいなくなるなんて、やだよ。[p]
#
フェンスの向こうで、カラスが鳴いた。[p]
次のしゃっくりが、喉の奥まで来ているのがわかる。[p]
（これが、最後の選択かもしれない）[p]

*final_choice
[cm]
#
（ぼくは――）

[glink color="red"  size="24" x="290" width="700" y="40"  text="あかねの目を見て、正直な気持ちを伝える" target="*final_honest"]
[glink color="blue" size="24" x="290" width="700" y="120" text="何も言わず、夕日を見ながら深呼吸する" target="*final_breathe"]
[glink color="blue" size="24" x="290" width="700" y="200" text="「最後に、もう一度だけ驚かせてくれ」" target="*final_surprise"]
[if exp="f.weird >= 2"]
[glink color="gray" size="24" x="290" width="700" y="280" text="しゃっくりを、喉の奥で静止させる" target="*final_weird"]
[endif]
[s]

;---------- 正直な気持ちを伝える ----------
*final_honest
[cm]
[chara_mod name="yamato" face="default"]
#やまと
あかね。[p]
最後になるかもしれないから、言っておきたいことが――[p]
[if exp="f.pace == 'slow'"]
@jump target="*true_end"
[endif]
[chara_mod name="akane" face="doki"]
#
言いかけた瞬間、自分の言葉に心臓が暴れだした。[p]
[playse storage="heartbeat.ogg"]
（だめだ、緊張で、息が――）[p]
*honest_loop
[hic]
[jump target="*honest_loop"]

;---------- 深呼吸する ----------
*final_breathe
[cm]
[chara_mod name="yamato" face="default"]
#
何も言わずに、夕日を見る。[p]
ゆっくり吸って、ゆっくり吐く。[r]あかねも、隣で同じように息をしている。[p]
*breathe_loop
[if exp="f.hic < 99"]
[hic]
……まだ、来る。[p]
[jump target="*breathe_loop"]
[endif]
@jump target="*normal_end"

;---------- もう一度驚かせてもらう ----------
*final_surprise
[cm]
[chara_mod name="akane" face="doki"]
#あかね
こ、この状況で！？[p]
[chara_mod name="akane" face="angry"]
……わかった。最後の最後、全力でいくからね！[p]
#あかね
[font size=48]わあああああっ！！！[resetfont][p]
[chara_mod name="yamato" face="tohoho"]
#
驚いた。驚きすぎた。[r]心臓が跳ねて、横隔膜が跳ねて――[p]
*surprise_loop
[hic]
[jump target="*surprise_loop"]

;---------- 喉の奥で静止させる ----------
*final_weird
[cm]
@jump target="*secret_end"

;=====================================================
; END 1（TRUE）：心臓が跳ねるほどのショック療法
;=====================================================
*true_end
[cm]
[chara_mod name="akane" face="angry"]
#あかね
待って！！[p]
#やまと
え？[p]
[chara_mod name="akane" face="doki"]
#あかね
「最後かもしれない」とか言わないで。[r]……それに、言うなら、私が先。[p]
#
あかねが一歩、近づいてくる。[p]
#あかね
[font size=34]……やまとのことが、ずっと好きだった。[resetfont][p]

[playse storage="heartbeat.ogg"]
[bg storage="white.jpg" time="150"]
[bg storage="okujo.jpg" time="600"]
#
ドクン、と。[r]心臓が、今日いちばん大きく跳ねた。[p]
次のしゃっくりが――来ない。[p]
いつまで待っても、来ない。[p]

[eval exp="tf.cnt_text = '現在：' + f.hic + ' / 100回　停止'"]
[ptext layer=2 name="hic_count" x=984 y=26 size=30 color="0x7fffb0" bold=true edge="0x000000" text="&tf.cnt_text" overwrite=true]

[chara_mod name="yamato" face="happy"]
#やまと
……止まった。[p]
[chara_mod name="akane" face="happy"]
#あかね
止まった……！　ほんとに止まったぁ……！[p]
#やまと
あかね、今のって、ショック療法……？[p]
[chara_mod name="akane" face="doki"]
#あかね
……半分は、そう。[p]
#やまと
もう半分は？[p]
[chara_mod name="akane" face="angry"]
#あかね
……っ、それ聞く！？　しゃっくり、また出しちゃうよ！？[p]
#
夕焼けの屋上に、ふたりの笑い声が響いた。[r]ぼくの横隔膜は、もう、静かだった。[p]

[eval exp="sf.end1 = true"]
[eval exp="tf.end_title = 'END 1　心臓が跳ねるほどのショック療法'"]
@jump target="*end_screen"

;=====================================================
; END 2（NORMAL）：99回目の生還
;=====================================================
*normal_end
[cm]
#
99回目。[p]
喉の奥で、次のしゃっくりが……来る、来る――[p]
……来ない。[p]
[playse storage="heartbeat.ogg"]
ドクン、ドクンと、心臓だけが普通のリズムで鳴っている。[p]

[eval exp="tf.cnt_text = '現在：99 / 100回　停止'"]
[ptext layer=2 name="hic_count" x=984 y=26 size=30 color="0x7fffb0" bold=true edge="0x000000" text="&tf.cnt_text" overwrite=true]

[chara_mod name="yamato" face="tohoho"]
#やまと
……と、止まった……？[p]
[chara_mod name="akane" face="sad"]
#あかね
……っ、ほんとに？　ほんとに止まった？[p]
#やまと
あと1回で死ぬところだった……。[p]
#
ふたりして、屋上の床にへなへなと座りこむ。[p]
[chara_mod name="akane" face="happy"]
[chara_mod name="yamato" face="happy"]
#あかね
ふふ……あはは、なにそれ、99回って。ギリギリすぎ。[p]
#やまと
ほんとだよ……もう二度としゃっくりしたくない。[p]

[chara_hide_all time=500]
[bg storage="rouka_yugata.jpg" time="2000" method="crossfade"]
#
帰り道。[p]
あかねはずっと「明日、念のため病院行くこと！」と言い続けていた。[p]
いつもと同じ、なんでもない帰り道。[r]それが、今日はやけにまぶしかった。[p]

[eval exp="sf.end2 = true"]
[eval exp="tf.end_title = 'END 2　99回目の生還'"]
@jump target="*end_screen"

;=====================================================
; END 3（BAD）：100回目の静寂
;   [hic] で100回に達すると、どこからでもここへ来る
;=====================================================
*bad_end
[clearstack]
[cm]
[stopbgm]
#
99……、[p]
100――[p]
[playse storage="flatline.ogg"]
[bg storage="white.jpg" time="2500"]
[chara_hide_all time=1500]
[freeimage layer=2]
#
[wait time=2500]
[bg storage="black.jpg" time="3000"]
……。[p]
遠くで、あかねがぼくの名前を呼んでいる。[p]
それが、聞こえた最後の音だった。[p]
[stopse]

[eval exp="sf.end3 = true"]
[eval exp="tf.end_title = 'END 3　100回目の静寂'"]
@jump target="*end_screen"

;=====================================================
; END 4（SECRET）：シュレディンガーのしゃっくり
;=====================================================
*secret_end
[cm]
[chara_mod name="yamato" face="default"]
#やまと
……あかね。[p]
今日、ぼくはしゃっくりを飲み込み、水と、驚きと、宇宙と対話してきた。[p]
今なら、できる気がする。[p]
[chara_mod name="akane" face="doki"]
#あかね
な、なにが……？[p]
#
喉の奥で、しゃっくりが生まれようとしている。[r]ぼくはそれを、生まれる直前で――止めた。[p]
[quake count=8 time=1200 hmax=4]
#
……ヒッ……[p]
…………[p]
………………[p]

[eval exp="tf.cnt_text = '現在：99.5 / 100回'"]
[ptext layer=2 name="hic_count" x=984 y=26 size=30 color="0xd0a0ff" bold=true edge="0x000000" text="&tf.cnt_text" overwrite=true]

[chara_mod name="akane" face="sad"]
#あかね
……止まった？　ねえ、止まったの？[p]
#やまと
いや。出ようとしたまま、喉の奥で止まってる。[p]
[chara_mod name="akane" face="angry"]
#あかね
どういう状態！？[p]
#やまと
出てもいないし、出てなくもない。[r]……シュレディンガーのしゃっくりだ。[p]

[chara_hide_all time=500]
[bg storage="kyoshitsu_yugata.jpg" time="2000" method="crossfade"]
#
その後、ぼくは「99.5回目で静止した世界初の症例」として医学雑誌に載った。[p]
死にもしないが、治りもしない。[r]くしゃみをするたびに、あかねが本気で心配してくる。[p]
そうして、ぼくは卒業まで「しゃっくり寸前」のまま過ごした。[p]
……まあ、悪くない高校生活だった。[r]たぶん。[p]

[eval exp="sf.end4 = true"]
[eval exp="tf.end_title = 'END 4　シュレディンガーのしゃっくり'"]
@jump target="*end_screen"

;=====================================================
; エンディング画面
;=====================================================
*end_screen
[cm]
[chara_hide_all time=500]
[freeimage layer=2]
@layopt layer=message0 visible=false
@hidemenubutton

[eval exp="tf.got = (sf.end1?1:0) + (sf.end2?1:0) + (sf.end3?1:0) + (sf.end4?1:0)"]
[eval exp="tf.got_text = '回収したエンディング：' + tf.got + ' / 4'"]

[ptext layer=1 name="end_t" x=0 y=170 width=1280 align="center" size=48 color="white" bold=true edge="0x000000" text="&tf.end_title"]
[ptext layer=1 name="end_g" x=0 y=260 width=1280 align="center" size=26 color="0xffe08a" edge="0x000000" text="&tf.got_text"]
[layopt layer=1 visible=true]

[glink color="blue" size="26" x="390" width="500" y="380" text="もう一度最初から" target="*restart"]
[glink color="red"  size="26" x="390" width="500" y="470" text="タイトルへ戻る" target="*go_title"]
[s]

*restart
[cm]
[freeimage layer=1]
[chara_hide_all time=0]
[free name="chara_name_area" layer="message0"]
[stopbgm]
@jump target="*start"

*go_title
[cm]
[freeimage layer=1]
[chara_hide_all time=0]
[free name="chara_name_area" layer="message0"]
[stopbgm]
@jump storage="title.ks"
[s]

;=====================================================
; サブルーチン：カウンター表示の更新
;=====================================================
*sub_counter
[eval exp="tf.cnt_text = '現在：' + f.hic + ' / 100回'"]
[if exp="f.pace == 'slow'"]
[eval exp="tf.pace_text = 'ペース：安定'"]
[eval exp="tf.pace_color = '0x7fd4ff'"]
[elsif exp="f.pace == 'fast'"]
[eval exp="tf.pace_text = 'ペース：加速！'"]
[eval exp="tf.pace_color = '0xff5a6a'"]
[else]
[eval exp="tf.pace_text = 'ペース：普通'"]
[eval exp="tf.pace_color = '0xffffff'"]
[endif]
[if exp="f.hic >= 95"]
[ptext layer=2 name="hic_count" x=984 y=22 size=32 color="0xff5a6a" bold=true edge="0x000000" text="&tf.cnt_text" overwrite=true]
[else]
[ptext layer=2 name="hic_count" x=984 y=22 size=32 color="white" bold=true edge="0x000000" text="&tf.cnt_text" overwrite=true]
[endif]
[ptext layer=2 name="hic_pace" x=1000 y=56 size=18 color="&tf.pace_color" edge="0x000000" text="&tf.pace_text" overwrite=true]
[return]
