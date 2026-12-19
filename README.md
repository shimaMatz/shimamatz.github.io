# shimaMatz Portfolio

https://shimamatz.github.io/

Node.js 24 で `npm ci` を実行し、`npm run dev` でローカル表示します。

公開時は `npm run build` を実行し、ソースと生成された `docs/` を一緒に main に反映します。GitHub Pages が `docs/` を配信します。

## 旅と食事の写真

公開用の写真は位置情報を削除し、src/journal/travel/ または src/journal/food/ に置きます。
Travel & Food は src/journal/places.ts の places に訪問先を追加します。
pref は都道府県名、city は市区町村名、lat と lon は市区町村の代表点、title は一覧の絞り込み名です。
photos には拡張子を除いたファイル名を入れます。ファイル名は両フォルダで重複しないようにします。
番地や撮影地点の座標は保存しません。県別の一覧と地図の色は登録内容から生成されます。

地図は [Natural Earth Admin 1](https://www.naturalearthdata.com/downloads/10m-cultural-vectors/10m-admin-1-states-provinces/) の日本の47都道府県を抽出し、輪郭を簡略化したものです。
