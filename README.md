# shimaMatz Portfolio

https://shimamatz.github.io/

Node.js 24 で `npm ci` を実行し、`npm run dev` でローカル表示します。

公開時は `npm run build` を実行し、ソースと生成された `docs/` を一緒に main に反映します。GitHub Pages が `docs/` を配信します。

## 旅と食事の写真

公開用の写真は位置情報を削除し、src/journal/travel/ または src/journal/food/ に置きます。
Travel は src/components/Journal.astro の visits に追加し、names に拡張子を除いたファイル名を指定します。

住所がある場合は市区町村を確認し、市区町村役場などの代表点を location に登録します。
例として location: { name: "千葉県千葉市", lat: 35.608, lon: 140.106 } の形式です。
番地や撮影地点の座標は保存しません。場所が不明なら location を省略します。

地図は [Natural Earth Admin 1](https://www.naturalearthdata.com/downloads/10m-cultural-vectors/10m-admin-1-states-provinces/) の日本の47都道府県を抽出し、輪郭を簡略化したものです。
