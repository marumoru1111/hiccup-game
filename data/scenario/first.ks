;一番最初に呼び出されるファイル
;（ゲーム起動 → このファイル → タイトル画面 の順に進みます）

[title name="100回目のヒックが鳴る前に"]

[stop_keyconfig]

;ティラノスクリプトが標準で用意しているマクロ群を読み込む
@call storage="tyrano.ks"

;メッセージボックスは非表示
@layopt layer="message" visible=false

;タイトル画面では右下のメニューボタンを隠す
[hidemenubutton]

;タイトル画面へ移動
@jump storage="title.ks"

[s]
