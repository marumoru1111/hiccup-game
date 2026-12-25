;=====================================================
; 開志専門職大学 紹介ノベル
; 登場人物：あかね（在学生・案内役） / やまと（大学選び中の高校生）
; ※大学情報は2025年度時点の公開情報をもとにしています。
;   最新情報は公式サイトで確認してください。
;=====================================================

*start

[cm]
[clearfix]
[start_keyconfig]

;見学済みフラグの初期化
[eval exp="f.v_jigyo=false"]
[eval exp="f.v_joho=false"]
[eval exp="f.v_anime=false"]
[eval exp="f.v_point=false"]

[bg storage="room.jpg" time="1000"]

;メニューボタンの表示
@showmenubutton

;メッセージウィンドウの設定（scene1.ks と同じ配置）
[position layer="message0" left=160 top=500 width=1000 height=200 page=fore visible=true]
[position layer=message0 page=fore margint="45" marginl="50" marginr="70" marginb="60"]
@layopt layer=message0 visible=true

;名前表示欄
[ptext name="chara_name_area" layer="message0" color="white" size=28 bold=true x=180 y=510]
[chara_config ptext="chara_name_area"]

;キャラクター定義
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

@playbgm time="2000" storage="music.ogg" loop=true

;-----------------------------------------------------
; プロローグ
;-----------------------------------------------------
#
ここは新潟市。[p]
進路希望調査の締め切りが、もうすぐそこまで迫っている。[p]

[chara_show name="yamato" left=150]
#やまと
[chara_mod name="yamato" face="tohoho"]
はぁ……。大学、どこにしようかなあ。[p]
好きなことを仕事にしたいけど、大学と専門学校、どっちがいいのか決められないんだよな……。[p]

[font size="30"]
#?
その悩み、聞かせてもらったー！[p]
[resetfont]

[chara_mod name="yamato" face="default"]
#やまと
うわっ！？　だ、誰！？[p]

[chara_show name="akane" left=650]
[chara_mod name="akane" face="happy"]
#?
こんにちは！　私はあかね。[p]
#あかね
[font color="0xffcc33"]開志専門職大学（かいしせんもんしょくだいがく）[resetfont]に通っている学生だよ。[p]

#やまと
かいし……専門職大学？[p]
「大学」なの？「専門学校」なの？[p]

[chara_mod name="akane" face="default"]
#あかね
いい質問！　専門職大学は、[font color="0xffcc33"]大学と専門学校のいいとこ取り[resetfont]をした新しいタイプの大学なの。[p]
4年間で、理論と現場で使える実践力の両方を学んで、卒業すると[font color="0xffcc33"]「学士（専門職）」[resetfont]の学位がもらえるんだよ。[p]

[chara_mod name="yamato" face="happy"]
#やまと
大学の学位がとれて、実践的なスキルも身につくってこと？　それはおトクだね。[p]

#あかね
でしょ？[p]
;--- キャンパス写真を表示
;--- 写真を背景に切り替え（キャラは一時退場）
[chara_hide_all time=300]
[bg storage="kaishi/campus.jpg" time="1000" method="crossfade"]
これが紫竹山キャンパス！[p]
開志専門職大学は[font color="0xffcc33"]2020年[resetfont]に新潟市で開学した大学で、[p]
今は[font color="0xffcc33"]事業創造学部・情報学部・アニメ・マンガ学部[resetfont]の3つの学部があるんだ。[p]
3つの学部をもつ「総合専門職大学」っていうのも、珍しいポイントだよ。[p]

[chara_mod name="akane" face="happy"]
[bg storage="room.jpg" time="1000" method="crossfade"]
[chara_show name="yamato" left=150 time=300]
[chara_show name="akane" left=650 time=300]
せっかくだから、私が案内してあげる！[p]
どこから見てみたい？[p]

;-----------------------------------------------------
; 案内メニュー
;-----------------------------------------------------
*menu
[cm]
[chara_mod name="yamato" face="default" time=0]
[chara_mod name="akane"  face="default" time=0]

#あかね
気になるところを選んでね。[r]
（[font color="0x99ccff"]済[resetfont]がついているところは見学済みだよ）

[if exp="f.v_jigyo"]
[glink color="blue" size="26" x="390" width="500" y="70"  text="事業創造学部（済）" target="*jigyo"]
[else]
[glink color="blue" size="26" x="390" width="500" y="70"  text="事業創造学部" target="*jigyo"]
[endif]

[if exp="f.v_joho"]
[glink color="blue" size="26" x="390" width="500" y="150" text="情報学部（済）" target="*joho"]
[else]
[glink color="blue" size="26" x="390" width="500" y="150" text="情報学部" target="*joho"]
[endif]

[if exp="f.v_anime"]
[glink color="blue" size="26" x="390" width="500" y="230" text="アニメ・マンガ学部（済）" target="*anime"]
[else]
[glink color="blue" size="26" x="390" width="500" y="230" text="アニメ・マンガ学部" target="*anime"]
[endif]

[if exp="f.v_point"]
[glink color="blue" size="26" x="390" width="500" y="310" text="大学全体の特徴（済）" target="*point"]
[else]
[glink color="blue" size="26" x="390" width="500" y="310" text="大学全体の特徴" target="*point"]
[endif]

[glink color="red" size="26" x="390" width="500" y="390" text="案内を終わる" target="*ending"]
[s]

;-----------------------------------------------------
; 事業創造学部
;-----------------------------------------------------
*jigyo
[cm]
[eval exp="f.v_jigyo=true"]

;--- 写真を背景に切り替え（キャラは一時退場）
[chara_hide_all time=300]
[bg storage="kaishi/jigyo.jpg" time="1000" method="crossfade"]
#あかね
まずは[font color="0xffcc33"]事業創造学部 事業創造学科[resetfont]！　紫竹山（しちくやま）キャンパスで学んでいるよ。[p]
キャッチコピーは「理論×実習＋実践の学びで、未来のビジネスリーダーを目指す」！[p]
マーケティング、商品企画、経済学、経営学を学んで、[p]
起業家はもちろん、未来のビジネスリーダーとして活躍できる人を育てる学部なんだ。[p]

#やまと
起業って、なんだかハードルが高そう……。[p]

[chara_mod name="akane" face="happy"]
#あかね
大丈夫！　自分で会社を立ち上げる力だけじゃなくて、[p]
会社の中で[font color="0xffcc33"]新しい事業をつくる力[resetfont]や、会社の資源を使って[font color="0xffcc33"]イノベーションを起こす力[resetfont]も身につけられるの。[p]
経営・経済・商学・マーケティングに加えて、商品開発や、家業を継ぐための[font color="0xffcc33"]事業承継[resetfont]も学べるんだ。[p]
将来の進路に合わせて選べる2コース制になっているから、就職を目指す人にもぴったりだよ。[p]
[bg storage="rouka.jpg" time="1000" method="crossfade"]
[chara_show name="yamato" left=150 time=300]
[chara_show name="akane" left=650 time=300]

[chara_mod name="yamato" face="happy"]
#やまと
自分のアイデアを商品やサービスにできたら、楽しそうだな！[p]

[bg storage="room.jpg" time="1000" method="slide"]
@jump target="*menu"

;-----------------------------------------------------
; 情報学部
;-----------------------------------------------------
*joho
[cm]
[eval exp="f.v_joho=true"]

;--- 写真を背景に切り替え（キャラは一時退場）
[chara_hide_all time=300]
[bg storage="kaishi/joho.jpg" time="1000" method="crossfade"]
#あかね
次は[font color="0xffcc33"]情報学部 情報学科[resetfont]！　米山（こめやま）キャンパスにあるよ。[p]
テーマは「情報の力で未来の社会をデザインする」。[p]
AI、IoT、クラウド、データサイエンス、ロボティクス、サイバーセキュリティ、デジタル・ビジネス、そして[font color="0xffcc33"]ゲーム[resetfont]まで、幅広い分野を学べるんだ。[p]

[chara_mod name="yamato" face="happy"]
#やまと
ゲーム開発！？　まさに今、このゲームみたいなものも作れるようになるのかな。[p]

#あかね
もちろん！[p]
しかも[font color="0xffcc33"]文系からでも目指せる[resetfont]のが特徴なんだ。[p]
ICTの専門技術に加えて、社会や経営のことも一緒に学ぶから、[p]
DX（デジタルトランスフォーメーション）の時代に社会で役立つ人材になれるよ。[p]
[bg storage="rouka.jpg" time="1000" method="crossfade"]
[chara_show name="yamato" left=150 time=300]
[chara_show name="akane" left=650 time=300]

[chara_mod name="yamato" face="tohoho"]
#やまと
プログラミングはやったことないけど……文系でもいいなら安心だなぁ。[p]

[bg storage="room.jpg" time="1000" method="slide"]
@jump target="*menu"

;-----------------------------------------------------
; アニメ・マンガ学部
;-----------------------------------------------------
*anime
[cm]
[eval exp="f.v_anime=true"]

[chara_mod name="akane" face="doki"]
;--- 写真を背景に切り替え（キャラは一時退場）
[chara_hide_all time=300]
[bg storage="kaishi/anime.jpg" time="1000" method="crossfade"]
#あかね
そして[font color="0xffcc33"]アニメ・マンガ学部 アニメ・マンガ学科[resetfont]！　2021年にできた学部で、古町ルフルキャンパスにあるよ。[p]

[chara_mod name="akane" face="default"]
アニメ、マンガ、キャラクターデザイン、ゲーム、3DCGを基礎から応用まで学べるんだ。[p]
写真に並んでいるのは、学生たちの作品だよ。[p]
それだけじゃなくて、作品をビジネスにつなげる[font color="0xffcc33"]企画・プロデュース力[resetfont]も身につけるのが、ほかの学校との違いだね。[p]

#やまと
絵がうまいだけじゃなくて、作品を世の中に届ける力も学べるんだね。[p]

#あかね
そういうこと！[p]
海外の芸術系大学との交流や、イラスト・マンガ・動画のコンテストなど、[p]
自分の作品を発表するチャンスもたくさんあるよ。[p]
[bg storage="rouka.jpg" time="1000" method="crossfade"]
[chara_show name="yamato" left=150 time=300]
[chara_show name="akane" left=650 time=300]

[chara_mod name="yamato" face="happy"]
#やまと
「マンガ・アニメのまち」新潟で学べるのはいいなぁ。[p]

[bg storage="room.jpg" time="1000" method="slide"]
@jump target="*menu"

;-----------------------------------------------------
; 大学全体の特徴
;-----------------------------------------------------
*point
[cm]
[eval exp="f.v_point=true"]

#あかね
ここからは、開志専門職大学全体の特徴を紹介するね。[p]

;--- 全画面メッセージで要点を整理
[chara_hide name="akane"]
[chara_hide name="yamato"]
[position layer="message0" left=20 top=40 width=1240 height=640 page=fore visible=true]
#

[font size=36 color="0xffcc33"]開志専門職大学　4つのポイント[resetfont][l][r][r]

[font color="0xffcc33"]①　600時間以上の企業内実習[resetfont][r]
　在学中に約5か月、実際の企業で働きながら学びます。[l][r][r]

[font color="0xffcc33"]②　現場を知る実務家教員[resetfont][r]
　民間企業などで活躍してきた先生が多く在籍しています。[l][r][r]

[font color="0xffcc33"]③　少人数制の授業[resetfont][r]
　授業は原則40人以下。先生との距離が近い環境です。[l][r][r]

[font color="0xffcc33"]④　就職に強い[resetfont][r]
　2025年実就職率ランキング（卒業生100〜1,000人未満の大学）で全国第4位。[l]
[cm]

;--- アドベンチャー形式に戻す
[position layer="message0" left=160 top=500 width=1000 height=200 page=fore visible=true]
[position layer=message0 page=fore margint="45" marginl="50" marginr="70" marginb="60"]
[chara_show name="yamato" left=150]
[chara_show name="akane" left=650]

[chara_mod name="yamato" face="happy"]
#やまと
600時間も企業で実習するの！？　すごいね。[p]

[chara_mod name="akane" face="happy"]
#あかね
大学での学びと、企業の現場での経験をくり返すから、[p]
「なんのために勉強しているのか」がはっきりして、やる気も上がるんだ。[p]
2024年に卒業した1期生は、就職内定率[font color="0xffcc33"]100％[resetfont]だったんだって！[p]

#やまと
現場で通用する力がつくから、企業からも評価されているんだね。[p]

#あかね
それに、ほかの学部の分野も学べるから、[p]
たとえば「ITもわかるクリエイター」や「ビジネスもわかるエンジニア」を目指すこともできるよ。[p]

@jump target="*menu"

;-----------------------------------------------------
; エンディング
;-----------------------------------------------------
*ending
[cm]

[if exp="!f.v_jigyo || !f.v_joho || !f.v_anime || !f.v_point"]
[chara_mod name="akane" face="sad"]
#あかね
えっ、もう終わり？　まだ見ていないところがあるよ？[p]

[glink color="blue" size="26" x="390" width="500" y="150" text="やっぱり続きを見る" target="*menu"]
[glink color="red"  size="26" x="390" width="500" y="250" text="今日はここまでにする" target="*ending_main"]
[s]
[endif]

*ending_main
[cm]
[bg storage="title.jpg" time="2000" method="crossfade"]
[chara_mod name="akane" face="default"]
[chara_mod name="yamato" face="default"]

#あかね
どうだった？　開志専門職大学のこと、少しはわかったかな？[p]

[chara_mod name="yamato" face="happy"]
#やまと
うん！　「好き」をプロの仕事にするための大学って感じがした。[p]
大学の学位もとれて、現場の力もつくなら、進路の候補に入れてみようかな。[p]

[chara_mod name="akane" face="happy"]
#あかね
やったー！[p]
オープンキャンパスでは、実際の授業や設備も見られるから、ぜひ一度来てみてね。[p]
入試の情報や最新のイベントは、公式サイトで確認できるよ。[p]

#
こうして、やまとの進路選びに、新しい選択肢がひとつ加わった。[p]

[cm]
@layopt layer=message0 visible=false
@layopt layer=fix visible=false

[glink color="blue" size="24" x="390" width="500" y="200" text="公式サイトを開く" target="*official"]
[glink color="blue" size="24" x="390" width="500" y="290" text="最初から見る" target="*restart"]
[glink color="red"  size="24" x="390" width="500" y="380" text="タイトルへ戻る" storage="title.ks"]
[s]

*official
[iscript]
window.open("https://www.kaishi-pu.ac.jp/");
[endscript]
@jump target="*ending_buttons"

*ending_buttons
[cm]
[glink color="blue" size="24" x="390" width="500" y="200" text="公式サイトを開く" target="*official"]
[glink color="blue" size="24" x="390" width="500" y="290" text="最初から見る" target="*restart"]
[glink color="red"  size="24" x="390" width="500" y="380" text="タイトルへ戻る" storage="title.ks"]
[s]

*restart
[chara_hide_all time=0]
[free name="chara_name_area" layer="message0"]
[stopbgm]
@layopt layer=fix visible=true
@jump target="*start"
































































































