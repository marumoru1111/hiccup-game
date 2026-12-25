
[cm]

;-----------------------------------------------------
; タイトル画面に来たら、どこから戻ってきても画面を初期状態にする
;-----------------------------------------------------
;キャラクターを消す（表示中・裏ページの両方）
[chara_hide_all time=0 wait=false]
[freeimage layer=0 page=fore]
[freeimage layer=0 page=back]
[freeimage layer=1 page=fore]
[freeimage layer=1 page=back]
[freeimage layer=2 page=fore]
[freeimage layer=2 page=back]
;名前表示欄を消す
[free name="chara_name_area" layer="message0"]
;BGMを止める
[stopbgm]
;メッセージ枠とメニューボタンを隠す
@layopt layer="message0" visible=false
@layopt layer=fix visible=true
[hidemenubutton]

@clearstack
@bg storage ="title_hic.jpg" time=100
@wait time = 200

*start 

;スタートボタンだけを表示する（左側の中央）
[button x=130 y=310 graphic="title/button_start.png" enterimg="title/button_start2.png" target="gamestart" keyfocus="1"]

[s]

*gamestart
;一番最初のシナリオファイルへジャンプする
@jump storage="scene1.ks"



