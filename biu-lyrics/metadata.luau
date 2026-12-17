--!strict
-- Biu reports the uploader as the artist. Only override both fields together
-- when the video title identifies a single recording.
local M = {}

local HI_RES = "【[Hh][Ii]%-[Rr][Ee][Ss]】"
local AMBIGUOUS = {
  "《.-《", "翻唱", "现场", "伴奏", "纯音乐",
  "%f[%a]live%f[%A]", "%f[%a]cover%f[%A]", "%f[%a]remix%f[%A]",
}

local function trim(s: string): string
  return (s:gsub("^%s+", ""):gsub("%s+$", ""))
end

function M.parse(identity: string?, title: string): (string?, string?)
  if not identity or identity:lower() ~= "biu" or #title > 1024 then
    return nil, nil
  end

  -- Leave compilations and alternate performances to the original matcher.
  local lower = title:lower()
  for _, marker in AMBIGUOUS do
    if lower:find(marker) then
      return nil, nil
    end
  end

  local s = trim((title:gsub("　", " ")))
  s = s:gsub("^【.-无损音质】%s*", ""):gsub("^" .. HI_RES .. "%s*", ""):gsub("^｜%s*", "")
  s = trim((s:gsub(HI_RES .. "$", "")))
  s = s:gsub("^在百万豪装录音棚大声听%s*", ""):gsub("百万豪装录音棚大声听$", "")
  s = trim(s)

  local artist, song = s:match("^(.+)《(.+)》$")
  if artist then
    artist = artist:gsub("^.-%f[%a][Oo][Ss][Tt]%s+", "")
  elseif s:find("《", 1, true) then
    song, artist = s:match("^《(.+)》%s*%-%s*(.+)$")
    if artist then
      artist = artist:gsub("%s+%-%s*‘.-’$", "")
    end
  else
    artist, song = s:match("^(.+)%s+%-%s+(.+)$")
  end
  if not artist or not song or artist:find("%s%-%s") then
    return nil, nil
  end
  artist, song = trim(artist), trim(song)
  if artist == "" or song == "" then
    return nil, nil
  end
  return song, artist
end

return M
