local metadata = require("../biu-lyrics/metadata")

local examples = {
  { "Sweety《樱花草》百万豪装录音棚大声听", "樱花草", "Sweety" },
  { "在百万豪装录音棚大声听 仙剑奇侠传ost 阿桑《一直很安静》【Hi-res】", "一直很安静", "阿桑" },
  { "在百万豪装录音棚大声听 爱情公寓3OST 陈韵若&陈每文《爱的回归线》【Hi-Res】", "爱的回归线", "陈韵若&陈每文" },
  { "在百万豪装录音棚大声听  华晨宇《好想爱这个世界啊》【Hi-res】", "好想爱这个世界啊", "华晨宇" },
  { "梁静茹《情歌》百万豪装录音棚大声听【Hi-res】", "情歌", "梁静茹" },
  { "【𝐇𝐢-𝐑𝐞𝐬无损音质】｜《于是》- 郑润泽 -‘示例’", "于是", "郑润泽" },
  { "在百万豪装录音棚大声听 林俊杰《Always Online》【Hi-res】", "Always Online", "林俊杰" },
  { "周杰伦 - 晴天", "晴天", "周杰伦" },
  { "Post Malone《Circles》", "Circles", "Post Malone" },
  { "Pearl Jam《Alive》", "Alive", "Pearl Jam" },
}

for _, case in examples do
  local title, artist = metadata.parse("Biu", case[1])
  assert(title == case[2] and artist == case[3], `{case[1]} -> {artist} / {title}`)
  assert(metadata.parse("Chromium", case[1]) == nil)
end

local unchanged = {
  "", "《樱花草》", "阿桑《  》", "林俊杰《江南", "歌手《甲》《乙》", "甲 - 乙 - 丙",
  "歌手《歌曲》Live", "翻唱《樱花草》", "现场版《情歌》", "歌手 - 歌曲 (Remix)", "歌手《歌曲 (Cover)》",
  "歌手《歌曲 (Live)》", "普通视频标题", "《歌曲》 - ", "未识别的歌手《情歌》其他说明",
}
for _, raw in unchanged do
  local title, artist = metadata.parse("Biu", raw)
  assert(title == nil and artist == nil, `unexpected override for {raw}`)
end
print(`Passed {#examples} Biu examples, {#examples} other-player checks and {#unchanged} fallback checks`)
