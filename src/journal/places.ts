export const prefectures = '北海道 青森県 岩手県 宮城県 秋田県 山形県 福島県 茨城県 栃木県 群馬県 埼玉県 千葉県 東京都 神奈川県 新潟県 富山県 石川県 福井県 山梨県 長野県 岐阜県 静岡県 愛知県 三重県 滋賀県 京都府 大阪府 兵庫県 奈良県 和歌山県 鳥取県 島根県 岡山県 広島県 山口県 徳島県 香川県 愛媛県 高知県 福岡県 佐賀県 長崎県 熊本県 大分県 宮崎県 鹿児島県 沖縄県'.split(' ');

export const places = [
  { pref:'千葉県', city:'市原市', lat:35.50, lon:140.12, title:'市原みつばち牧場',
    photos:['ひまわり畑の夏','丘いっぱいのひまわり','花畑を歩く','ひまわりの波','山あいの花畑','夏空とひまわり'] },
  { pref:'千葉県', city:'千葉市中央区', lat:35.61, lon:140.12, title:'ぶどうのクレープ', photos:['ぶどうとクリームのクレープ'] },
  { pref:'千葉県', city:'千葉市中央区', lat:35.61, lon:140.12, title:'東京油組', photos:['油そば'] },
  { pref:'東京都', city:'中央区日本橋', lat:35.69, lon:139.78, title:'いずもや 日本橋三越店', photos:['うな重'] },
];
export const albums = [...new Set(places.map(p => p.pref))].map(pref => {
  const stops = places.filter(p => p.pref === pref);
  return { pref, stops, count:stops.reduce((n,p) => n+p.photos.length,0) };
});
