// gameOS theme
// Copyright (C) 2018-2020 Seth Powell 
//
// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU General Public License as published by
// the Free Software Foundation, either version 3 of the License, or
// (at your option) any later version.
//
// This program is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
// GNU General Public License for more details.
//
// You should have received a copy of the GNU General Public License
// along with this program. If not, see <http://www.gnu.org/licenses/>.

// This file contains some helper scripts for formatting data


// For multiplayer games, show the player count as '1-N'
function formatPlayers(playerCount) {
  if (playerCount === 1)
    return playerCount

  return "1-" + playerCount;
}


// Show dates in Y-M-D format
function formatDate(date) {
  return Qt.formatDate(date, "yyyy-MM-dd");
}


// Show last played time as text. Based on the code of the default Pegasus theme.
// Note to self: I should probably move this into the API.
function formatLastPlayed(lastPlayed) {
  if (isNaN(lastPlayed))
    return "never";

  var now = new Date();

  var elapsedHours = (now.getTime() - lastPlayed.getTime()) / 1000 / 60 / 60;
  if (elapsedHours < 24 && now.getDate() === lastPlayed.getDate())
    return "today";

  var elapsedDays = Math.round(elapsedHours / 24);
  if (elapsedDays <= 1)
    return "yesterday";

  return elapsedDays + " days ago"
}


// Display the play time (provided in seconds) with text.
// Based on the code of the default Pegasus theme.
// Note to self: I should probably move this into the API.
function formatPlayTime(playTime) {
  var minutes = Math.ceil(playTime / 60)
  if (minutes <= 90)
    return Math.round(minutes) + " minutes";

  return parseFloat((minutes / 60).toFixed(1)) + " hours"
}

// Process the platform name to make it friendly for the logo
// Unfortunately necessary for LaunchBox
function processPlatformName(platform) {
  switch (platform) {
    case "panasonic 3do":
      return "3do";
      break;
    case "3do interactive multiplayer":
      return "3do";
      break;
    case "amstrad cpc":
      return "amstradcpc";
      break;
    case "apple ii":
      return "apple2";
      break;
    case "atari 800":
      return "atari800";
      break;
    case "atari 2600":
      return "atari2600";
      break;
    case "atari 5200":
      return "atari5200";
      break;
    case "atari 7800":
      return "atari7800";
      break;
    case "atari jaguar":
      return "atarijaguar";
      break;
    case "atari jaguar cd":
      return "atarijaguarcd";
      break;
    case "atari lynx":
      return "atarilynx";
      break;
    case "atari st":
      return "atarist";
      break;
    case "commodore 64":
      return "c64";
      break;
    case "tandy trs-80":
      return "coco";
      break;
    case "commodore amiga":
      return "amiga";
      break;
    case "sega dreamcast":
      return "dreamcast";
      break;
    case "final burn alpha":
      return "fba";
      break;
    case "sega game gear":
      return "gamegear";
      break;
    case "nintendo game boy":
      return "gb";
      break;
    case "nintendo game boy advance":
      return "gba";
      break;
    case "nintendo game boy color":
      return "gbc";
      break;
    case "nintendo gamecube":
      return "gc";
      break;
    case "sega genesis":
      return "genesis";
      break;
    case "mattel intellivision":
      return "intellivision";
      break;
    case "sammy atomiswave":
      return "atomiswave";
      break;
    case "sega master system":
      return "mastersystem";
      break;
    case "sega mega drive":
      return "megadrive";
      break;
    case "sega genesis":
      return "genesis";
      break;
    case "microsoft msx":
      return "msx";
      break;
    case "nintendo 64":
      return "n64";
      break;
    case "nintendo ds":
      return "nds";
      break;
    case "snk neo geo aes":
      return "neogeo";
      break;
    case "snk neo geo mvs":
      return "neogeo";
      break;
    case "snk neo geo cd":
      return "neogeocd";
      break;
    case "nintendo 64":
      return "segacd";
      break;
    case "nintendo entertainment system":
      return "nes";
      break;
    case "snk neo geo pocket":
      return "ngp";
      break;
    case "snk neo geo pocket color":
      return "ngpc";
      break;
    case "sega cd":
      return "segacd";
      break;
    case "nec turbografx-16":
      return "turbografx16";
      break;
    case "sony psp":
      return "psp";
      break;
    case "sony playstation":
      return "psx";
      break;
    case "sony playstation 2":
      return "ps2";
      break;
    case "sony playstation 3":
      return "ps3";
      break;
    case "sony playstation vita":
      return "vita";
      break;
    case "sega saturn":
      return "saturn";
      break;
    case "sega 32x":
      return "sega32x";
      break;
    case "super nintendo entertainment system":
      return "snes";
      break;
    case "sega cd":
      return "segacd";
      break;
    case "nintendo wii":
      return "wii";
      break;
    case "nintendo wii u":
      return "wiiu";
      break;
    case "nintendo 3ds":
      return "3ds";
      break;
    case "microsoft xbox":
      return "xbox";
      break;
    case "microsoft xbox 360":
      return "xbox360";
      break;
    case "nintendo switch":
      return "switch";
      break;
    default:
      return platform;
  }
}

function processButtonArt(button) {
  var buttonModel;
  switch (button) {
    case "accept":
      buttonModel = api.keys.accept;
      break;
    case "cancel":
      buttonModel = api.keys.cancel;
      break;
    case "filters":
      buttonModel = api.keys.filters;
      break;
    case "details":
      buttonModel = api.keys.details;
      break;
    case "nextPage":
      buttonModel = api.keys.nextPage;
      break;
    case "prevPage":
      buttonModel = api.keys.prevPage;
      break;
    case "pageUp":
      buttonModel = api.keys.pageUp;
      break;
    case "pageDown":
      buttonModel = api.keys.pageDown;
      break;
    default:
      buttonModel = api.keys.accept;
  }

  var i;
  for (i = 0; buttonModel.length; i++) {
    if (buttonModel[i].name().includes("Gamepad")) {
      var buttonValue = buttonModel[i].key.toString(16)
      return buttonValue.substring(buttonValue.length - 1, buttonValue.length);
    }
  }
}

function steamAppID(gameData) {
  var str = gameData.assets.boxFront.split("header");
  return str[0];
}

function steamBoxArt(gameData) {
  return steamAppID(gameData) + '/library_600x900_2x.jpg';
}

function steamLogo(gameData) {
  return steamAppID(gameData) + "/logo.png"
}

function steamHero(gameData) {
  return steamAppID(gameData) + "/library_hero.jpg"
}

// Just use boxFront?
function steamHeader(gameData) {
  return steamAppID(gameData) + "/header.jpg"
}

function boxArt(data) {
  if (data != null) {
    if (data.assets.boxFront.includes("/header.jpg"))
      return steamBoxArt(data);
    else {
      if (data.assets.boxFront != "")
        return data.assets.boxFront;
      else if (data.assets.poster != "")
        return data.assets.poster;
      else if (data.assets.banner != "")
        return data.assets.banner;
      else if (data.assets.tile != "")
        return data.assets.tile;
      else if (data.assets.cartridge != "")
        return data.assets.cartridge;
      else if (data.assets.logo != "")
        return data.assets.logo;
    }
  }
  return "";
}

function logo(data) {
  if (data != null) {
    if (data.assets.boxFront.includes("/header.jpg"))
      return steamLogo(data);
    else {
      if (data.assets.logo != "")
        return data.assets.logo;
    }
  }
  return "";
}

function fanArt(data) {
  if (data != null) {
    if (data.assets.boxFront.includes("/header.jpg"))
      return steamHero(data);
    else {
      if (data.assets.background != "")
        return data.assets.background;
      else if (data.assets.screenshots[0])
        return data.assets.screenshots[0];
    }
  }
  return "";
}

// Place Steam collections at the beginning of the list
function reorderCollection(model) {
  for (var i = 0; i < model.count; i++) {
    if (model.get(i).name == "Steam") {
      model.move(i, 0);
      return model;
    }
  }
  //model.insert(0,{ "name":"All Games","sortBy":"All Games","shortName":"allgames","summary":"","description":"","games":null,"assets":null })
  return model;
}


// Shuffle function
function shuffle(model) {
  var currentIndex = model.count, temporaryValue, randomIndex;

  // While there remain elements to shuffle...
  while (0 !== currentIndex) {
    // Pick a remaining element...
    randomIndex = Math.floor(Math.random() * currentIndex)
    currentIndex -= 1
    // And swap it with the current element.
    // the dictionaries maintain their reference so a copy should be made
    // https://stackoverflow.com/a/36645492/6622587
    temporaryValue = JSON.parse(JSON.stringify(model.get(currentIndex)))
    model.set(currentIndex, model.get(randomIndex))
    model.set(randomIndex, temporaryValue);
  }

  return model;
}

function uniqueGameValues(fieldName) {
  const set = new Set();
  api.allGames.toVarArray().forEach(game => {
    game[fieldName].forEach(v => set.add(v));
  });
  return [...set.values()].sort();
}

function uniqueValuesArray(fieldName) {
  let arr = [];
  var allGames = api.allGames.toVarArray();
  for (var i = 0; i < allGames.length; i++) {
    arr.push(allGames[i][fieldName]);
  }
  return arr;
}

function shuffleArray(array) {
  var currentIndex = array.length, temporaryValue, randomIndex;

  // While there remain elements to shuffle...
  while (0 !== currentIndex) {

    // Pick a remaining element...
    randomIndex = Math.floor(Math.random() * currentIndex);
    currentIndex -= 1;

    // And swap it with the current element.
    temporaryValue = array[currentIndex];
    array[currentIndex] = array[randomIndex];
    array[randomIndex] = temporaryValue;
  }

  return array;
}

function returnRandom(array) {
  return array[Math.floor(Math.random() * array.length)];
}

// Loading RA data
function loadRAData() {
  var username = api.memory.get("RA_Username");
  var apiKey = api.memory.get("RetroAchievements API Key");

  if (!username || !apiKey)
    return;

  // User summary
  var xhrUser = new XMLHttpRequest();
  xhrUser.onreadystatechange = function () {
    if (xhrUser.readyState === XMLHttpRequest.DONE && xhrUser.status === 200) {
      try {
        var data = JSON.parse(xhrUser.responseText);
        raPointsText.text = (data.TotalPoints || "0") + " pts";
        raRankText.text = "Rank " + (data.Rank || "—");
        raRatioText.text = "Ratio " + (data.TotalTruePoints && data.TotalPoints ? (data.TotalTruePoints / Math.max(data.TotalPoints, 1)).toFixed(2) : "—");
        if (data.RecentlyPlayed && data.RecentlyPlayed.length > 0)
          raLastGameText.text = "Last played: " + data.RecentlyPlayed[0].Title;
      } catch (e) { }
    }
  };
  xhrUser.open("GET", "https://retroachievements.org/API/API_GetUserSummary.php?z=" + username + "&y=" + apiKey + "&u=" + username + "&g=1&a=5");
  xhrUser.send();

  raFriendsModel.clear();
  var xhrGames = new XMLHttpRequest();
  xhrGames.onreadystatechange = function () {
    if (xhrGames.readyState === XMLHttpRequest.DONE && xhrGames.status === 200) {
      try {
        var games = JSON.parse(xhrGames.responseText);
        for (var i = 0; i < games.length; i++) {
          var g = games[i];
          var total = g.AchievementsTotal || g.NumPossibleAchievements || 0;
          var earned = g.NumAchievedHardcore || g.NumAchieved || 0;
          raFriendsModel.append({
            title: g.Title || "",
            imageUrl: "https://retroachievements.org" + (g.ImageIcon || ""),
            earned: earned,
            total: total,
            percent: total > 0 ? Math.round(earned / total * 100) : 0,
            lastPlayed: g.LastPlayed ? Qt.formatDate(new Date(g.LastPlayed), "dd MMM yyyy") : "",
            gameId: g.GameID || 0
          });
          if (g.Title)
            api.memory.set("RA_GameID::" + g.Title, String(g.GameID || 0));
        }
      } catch (e) { }
    }
  };
  xhrGames.open("GET", "https://retroachievements.org/API/API_GetUserRecentlyPlayedGames.php?z=" + username + "&y=" + apiKey + "&u=" + username + "&c=10");
  xhrGames.send();
}

function loadGameAchievements(gameId, targetModel, onDone) {
  var username = api.memory.get("RA_Username");
  var apiKey = api.memory.get("RetroAchievements API Key");
  targetModel.clear();

  var xhr = new XMLHttpRequest();
  xhr.onreadystatechange = function () {
    if (xhr.readyState !== XMLHttpRequest.DONE) return;
    if (xhr.status === 200) {
      try {
        var data = JSON.parse(xhr.responseText);
        var achievements = data.Achievements;
        if (!achievements) {
          if (onDone) onDone(false);
          return;
        }
        for (var key in achievements) {
          var a = achievements[key];
          targetModel.append({
            title: a.Title || "",
            description: a.Description || "",
            points: a.Points || 0,
            badgeUrl: "https://media.retroachievements.org/Badge/" + (a.DateEarned ? a.BadgeName : a.BadgeName + "_lock") + ".png",
            earned: a.DateEarned ? true : false,
            dateEarned: a.DateEarned ? Qt.formatDate(new Date(a.DateEarned), "dd MMM yyyy") : ""
          });
        }
        if (onDone) onDone(true);
      } catch (e) {
        console.log("Achievement parse error:", e);
        if (onDone) onDone(false);
      }
    } else {
      if (onDone) onDone(false);
    }
  };
  xhr.open("GET", "https://retroachievements.org/API/API_GetGameInfoAndUserProgress.php?g=" + gameId + "&u=" + username + "&y=" + apiKey);
  xhr.send();
}

function fetchRaProgress(gameId, callback) {
  var username = api.memory.get("RA_Username");
  var apiKey = api.memory.get("RetroAchievements API Key");

  if (!username || !apiKey || !gameId) { callback(0); return; }

  var xhr = new XMLHttpRequest();
  xhr.onreadystatechange = function () {
    if (xhr.readyState !== XMLHttpRequest.DONE) return;
    if (xhr.status !== 200) { callback(0); return; }
    try {
      var data = JSON.parse(xhr.responseText);
      var achievements = data.Achievements;
      if (!achievements) { callback(0); return; }

      var total = 0, earned = 0;
      for (var key in achievements) {
        total++;
        if (achievements[key].DateEarned)
          earned++;
      }

      if (total === 0) { callback(0); return; }
      callback(Math.round((earned / total) * 100));
    } catch (e) {
      console.log("RA progress parse error:", e);
      callback(0);
    }
  };
  xhr.open("GET", "https://retroachievements.org/API/API_GetGameInfoAndUserProgress.php?g=" + gameId + "&u=" + username + "&y=" + apiKey);
  xhr.send();
}

// === SteamGridDB scraping (background) ===
var SGDB_BASE = "https://www.steamgriddb.com/api/v2";

function sgdbSearchGame(title, callback) {
  var key = api.memory.get("SteamGridDB API Key");
  if (!key) { callback(null); return; }

  var xhr = new XMLHttpRequest();
  xhr.onreadystatechange = function () {
    if (xhr.readyState !== XMLHttpRequest.DONE) return;
    if (xhr.status !== 200) { callback(null); return; }
    try {
      var data = JSON.parse(xhr.responseText);
      if (data.success && data.data && data.data.length > 0)
        callback(data.data[0].id);
      else
        callback(null);
    } catch (e) { callback(null); }
  };
  xhr.open("GET", SGDB_BASE + "/search/autocomplete/" + encodeURIComponent(title));
  xhr.setRequestHeader("Authorization", "Bearer " + key);
  xhr.send();
}

function sgdbGetHero(gameId, callback) {
  var key = api.memory.get("SteamGridDB API Key");
  if (!key) { callback(null); return; }

  var xhr = new XMLHttpRequest();
  xhr.onreadystatechange = function () {
    if (xhr.readyState !== XMLHttpRequest.DONE) return;
    if (xhr.status !== 200) { callback(null); return; }
    try {
      var data = JSON.parse(xhr.responseText);
      if (data.success && data.data && data.data.length > 0)
        callback(data.data[0].url);
      else
        callback(null);
    } catch (e) { callback(null); }
  };
  xhr.open("GET", SGDB_BASE + "/heroes/game/" + gameId);
  xhr.setRequestHeader("Authorization", "Bearer " + key);
  xhr.send();
}

// Recupera TUTTE le hero image disponibili per un gameId (non solo la prima)
function sgdbGetHeroes(gameId, callback) {
  var key = api.memory.get("SteamGridDB API Key");
  if (!key) { callback([]); return; }

  var xhr = new XMLHttpRequest();
  xhr.onreadystatechange = function () {
    if (xhr.readyState !== XMLHttpRequest.DONE) return;
    if (xhr.status !== 200) { callback([]); return; }
    try {
      var data = JSON.parse(xhr.responseText);
      if (data.success && data.data && data.data.length > 0) {
        var urls = [];
        for (var i = 0; i < data.data.length; i++)
          urls.push(data.data[i].url);
        callback(urls);
      } else {
        callback([]);
      }
    } catch (e) { callback([]); }
  };
  xhr.open("GET", SGDB_BASE + "/heroes/game/" + gameId);
  xhr.setRequestHeader("Authorization", "Bearer " + key);
  xhr.send();
}

function fetchScrapedBackgroundList(title, callback) {
  if (!title) { callback([]); return; }
  if (!api.memory.get("SteamGridDB API Key")) { callback(""); return; }
  sgdbSearchGame(title, function (gameId) {
    if (!gameId) { callback([]); return; }
    sgdbGetHeroes(gameId, function (urls) {
      callback(urls);
    });
  });
}

function fetchScrapedBackground(title, callback) {
  if (!title) { callback(""); return; }

  var useCache = api.memory.get("Cache Scraped Backgrounds") === "Yes";
  var cacheKey = "SGDB_BG::" + title;
  if (useCache && api.memory.has(cacheKey)) {
    callback(api.memory.get(cacheKey));
    return;
  }

  sgdbSearchGame(title, function (gameId) {
    if (!gameId) {
      if (useCache)
        api.memory.set(cacheKey, "");
      callback("");
      return;
    }
    sgdbGetHero(gameId, function (url) {
      var result = url || "";
      if (useCache)
        api.memory.set(cacheKey, result);
      callback(result);
    });
  });
}

var ITALIAN_MONTHS = ["Gennaio", "Febbraio", "Marzo", "Aprile", "Maggio", "Giugno",
  "Luglio", "Agosto", "Settembre", "Ottobre", "Novembre", "Dicembre"];

function formatDateItalian(dateInput) {
  var d = (dateInput instanceof Date) ? dateInput : new Date(dateInput);
  if (isNaN(d.getTime()))
    return "";
  return d.getDate() + " " + ITALIAN_MONTHS[d.getMonth()] + " " + d.getFullYear();
}

function raLookupGameId(title) {
  if (!title)
    return 0;
  var key = "RA_GameID::" + title;
  return api.memory.has(key) ? parseInt(api.memory.get(key)) : 0;
}

//For RAWG

var _rawgCache = { title: null, data: null, pending: false, callbacks: [] };

function _rawgCleanTitle(title) {
  return title.replace(/\s*[\(\[][^\)\]]*[\)\]]/g, "").trim();
}

function formatCompactNumber(n) {
  if (n >= 1000000) return (n / 1000000).toFixed(1) + "M";
  if (n >= 1000) return (n / 1000).toFixed(1) + "K";
  return String(n);
}

function fetchRawgData(title, callback) {
  if (!title) { callback(null); return; }

  // Cache/dedupe in-memoria per la sessione corrente (nessuna scrittura su disco)
  if (_rawgCache.title === title) {
    if (_rawgCache.pending) {
      _rawgCache.callbacks.push(callback);
      return;
    }
    callback(_rawgCache.data);
    return;
  }

  var apiKey = api.memory.get("RAWG API Key");
  if (!apiKey) {
    console.log("RAWG: 'RAWG API Key' non impostata in api.memory");
    callback(null);
    return;
  }

  _rawgCache.title = title;
  _rawgCache.pending = true;
  _rawgCache.callbacks = [callback];

  function resolveAll(result) {
    _rawgCache.pending = false;
    _rawgCache.data = result;
    var cbs = _rawgCache.callbacks;
    _rawgCache.callbacks = [];
    for (var i = 0; i < cbs.length; i++)
      cbs[i](result);
  }

  var cleanTitle = _rawgCleanTitle(title);

  var searchXhr = new XMLHttpRequest();
  searchXhr.onreadystatechange = function () {
    if (searchXhr.readyState !== XMLHttpRequest.DONE) return;
    if (searchXhr.status !== 200) {
      console.log("RAWG search HTTP error:", searchXhr.status);
      resolveAll(null);
      return;
    }
    try {
      var searchData = JSON.parse(searchXhr.responseText);
      if (!searchData.results || searchData.results.length === 0) {
        resolveAll(null);
        return;
      }

      var gameId = searchData.results[0].id;

      var detailXhr = new XMLHttpRequest();
      detailXhr.onreadystatechange = function () {
        if (detailXhr.readyState !== XMLHttpRequest.DONE) return;
        if (detailXhr.status !== 200) {
          console.log("RAWG detail HTTP error:", detailXhr.status);
          resolveAll(null);
          return;
        }
        try {
          var g = JSON.parse(detailXhr.responseText);

          var tags = (g.tags || []).map(function (t) { return t.name; });

          resolveAll({
            title: g.name || title,
            playtime: g.playtime > 0 ? g.playtime : 0,
            added: g.added > 0 ? g.added : 0,
            achievementsCount: g.achievements_count > 0 ? g.achievements_count : 0,
            developers: (g.developers || []).map(function (d) { return d.name; }),
            genres: (g.genres || []).map(function (gn) { return gn.name; }),
            released: g.released || "",
            tags: tags
            // Euristica opzionale per "players" (NON un dato reale RAWG, disattivata):
            // playersGuess: tags.indexOf("Multiplayer") !== -1 ? 2 : (tags.indexOf("Singleplayer") !== -1 ? 1 : 0)
          });
        } catch (e) {
          console.log("RAWG detail parse error:", e);
          resolveAll(null);
        }
      };
      detailXhr.open("GET", "https://api.rawg.io/api/games/" + gameId + "?key=" + apiKey);
      detailXhr.send();
    } catch (e) {
      console.log("RAWG search parse error:", e);
      resolveAll(null);
    }
  };
  searchXhr.open("GET", "https://api.rawg.io/api/games?search=" + encodeURIComponent(cleanTitle) + "&key=" + apiKey);
  searchXhr.send();
}

// Estrae i colori dominanti da un ImageData (Canvas.getImageData)
function extractDominantColors(imageData, count) {
  var data = imageData.data;
  var buckets = {};

  for (var i = 0; i < data.length; i += 4) {
    var r = data[i], g = data[i + 1], b = data[i + 2], a = data[i + 3];
    if (a < 200) continue;

    var lum = (0.299 * r + 0.587 * g + 0.114 * b) / 255;
    if (lum < 0.12 || lum > 0.92) continue; // scarta pixel troppo scuri/chiari

    var key = (r >> 4) + "_" + (g >> 4) + "_" + (b >> 4); // quantizza a 4 bit/canale
    if (!buckets[key])
      buckets[key] = { count: 0, r: 0, g: 0, b: 0 };
    buckets[key].count++;
    buckets[key].r += r;
    buckets[key].g += g;
    buckets[key].b += b;
  }

  var sorted = Object.keys(buckets).map(function (key) {
    var b = buckets[key];
    return {
      count: b.count,
      r: Math.round(b.r / b.count),
      g: Math.round(b.g / b.count),
      b: Math.round(b.b / b.count)
    };
  }).sort(function (a, b) { return b.count - a.count; });

  var result = [];
  var minDistance = 60;

  for (var j = 0; j < sorted.length && result.length < count; j++) {
    var candidate = sorted[j];
    var tooClose = false;
    for (var k = 0; k < result.length; k++) {
      var dr = candidate.r - result[k].r;
      var dg = candidate.g - result[k].g;
      var db = candidate.b - result[k].b;
      if (Math.sqrt(dr * dr + dg * dg + db * db) < minDistance) {
        tooClose = true;
        break;
      }
    }
    if (!tooClose)
      result.push(candidate);
  }

  while (result.length < count && sorted.length > 0)
    result.push(sorted[result.length % sorted.length]);

  return result.map(function (c) {
    return "#" + [c.r, c.g, c.b].map(function (v) {
      var h = v.toString(16);
      return h.length === 1 ? "0" + h : h;
    }).join("");
  });
}

function colorWithAlpha(hex, alphaByte) {
  return "#" + alphaByte + hex.substring(1);
}

//For Exophase

var _exophaseGamesCache = null;
var _exophaseGamesPending = false;
var _exophaseGamesCallbacks = [];

function _exophaseCleanTitle(title) {
  return title.replace(/\s*[\(\[][^\)\]]*[\)\]]/g, "").trim().toLowerCase();
}

function fetchExophaseGamesList(playerId, callback) {
  if (!playerId) { callback(null); return; }

  if (_exophaseGamesCache !== null) {
    callback(_exophaseGamesCache);
    return;
  }
  if (_exophaseGamesPending) {
    _exophaseGamesCallbacks.push(callback);
    return;
  }

  _exophaseGamesPending = true;
  _exophaseGamesCallbacks = [callback];

  function resolveAll(result) {
    _exophaseGamesPending = false;
    _exophaseGamesCache = result;
    var cbs = _exophaseGamesCallbacks;
    _exophaseGamesCallbacks = [];
    for (var i = 0; i < cbs.length; i++)
      cbs[i](result);
  }

  var xhr = new XMLHttpRequest();
    xhr.onreadystatechange = function () {
    if (xhr.readyState !== XMLHttpRequest.DONE)
      return;

    console.log("Exophase HTTP:", xhr.status, "CF-Mitigated:", xhr.getResponseHeader("cf-mitigated"), "Content-Type:", xhr.getResponseHeader("content-type"));

    if (xhr.status !== 200) {
      resolveAll(null);
      return;
    }

    var data = null;
    try {
      data = JSON.parse(xhr.responseText);
    } catch (e) {
      console.log("Exophase games parse error:", e);
    }
    resolveAll(data);
  };

  xhr.onerror = function () { resolveAll(null); };
  xhr.open("GET", "https://api.exophase.com/public/player/" + playerId + "/games?page=1");
  xhr.setRequestHeader("Accept", "application/json");
  xhr.send();
}

function fetchExophaseGames(playerId, callback) {
  if (!playerId) { callback(null); return; }

  var xhr = new XMLHttpRequest();
  xhr.onreadystatechange = function () {
    if (xhr.readyState !== XMLHttpRequest.DONE) return;
    if (xhr.status !== 200) {
      console.log("Exophase games HTTP error:", xhr.status);
      callback(null);
      return;
    }
    try {
      var data = JSON.parse(xhr.responseText);
      console.log("=== EXOPHASE GAMES (player " + playerId + ") ===");
      console.log(JSON.stringify(data, null, 2));
      callback(data);
    } catch (e) {
      console.log("Exophase games parse error:", e);
      callback(null);
    }
  };
  xhr.onerror = function () { console.log("Exophase games network error"); callback(null); };
  xhr.open("GET", "https://api.exophase.com/public/player/" + playerId + "/games?page=1");
  xhr.send();
}

function fetchExophaseEarned(playerId, gameId, callback) {
  if (!playerId || !gameId) { callback(null); return; }

  var xhr = new XMLHttpRequest();
  xhr.onreadystatechange = function () {
    if (xhr.readyState !== XMLHttpRequest.DONE) return;
    if (xhr.status !== 200) {
      console.log("Exophase earned HTTP error:", xhr.status);
      callback(null);
      return;
    }
    try {
      var data = JSON.parse(xhr.responseText);
      console.log("=== EXOPHASE EARNED (player " + playerId + ", game " + gameId + ") ===");
      console.log(JSON.stringify(data, null, 2));
      callback(data);
    } catch (e) {
      console.log("Exophase earned parse error:", e);
      callback(null);
    }
  };
  xhr.onerror = function () { console.log("Exophase earned network error"); callback(null); };
  xhr.open("GET", "https://api.exophase.com/public/player/" + playerId + "/game/" + gameId + "/earned");
  xhr.send();
}

function fetchExophaseAchievements(title, playerId, callback) {
  if (!title || !playerId) { callback(null); return; }

  var cleanTitle = _exophaseCleanTitle(title);

  fetchExophaseGamesList(playerId, function (gamesData) {
    if (!gamesData || !gamesData.success || !gamesData.games) {
      callback(null);
      return;
    }

    var matches = gamesData.games.filter(function (g) {
      return g.meta && _exophaseCleanTitle(g.meta.title || "") === cleanTitle;
    });

    if (matches.length === 0) {
      console.log("Exophase: nessun match per '" + cleanTitle + "'");
      callback(null);
      return;
    }

    if (matches.length > 1) {
      console.log("Exophase: " + matches.length + " match per '" + cleanTitle + "' su piattaforme diverse:",
        matches.map(function (m) { return m.meta.environment_slug + " (master_id " + m.master_id + ")"; }).join(", "));
    }

    var match = matches[0];
    console.log("Exophase: uso master_id=" + match.master_id + " master_playerid=" + match.master_playerid + " (" + match.meta.environment_slug + ")");

    // Test: proviamo con master_playerid (id specifico per quella piattaforma/gioco).
    // Se risponde 404/vuoto, il prossimo tentativo sarà con il playerId "ombrello" originale.
    var earnedXhr = new XMLHttpRequest();
    earnedXhr.onreadystatechange = function () {
      if (earnedXhr.readyState !== XMLHttpRequest.DONE) return;
      if (earnedXhr.status !== 200) {
        console.log("Exophase earned HTTP error:", earnedXhr.status, "(provato con master_playerid=" + match.master_playerid + ")");
        callback(null);
        return;
      }
      try {
        var earnedData = JSON.parse(earnedXhr.responseText);
        console.log("=== EXOPHASE EARNED (master_playerid " + match.master_playerid + ", game " + match.master_id + ") ===");
        console.log(JSON.stringify(earnedData, null, 2));
        callback(earnedData); // per ora restituiamo il raw, il mapping verso il modello lo facciamo dopo aver visto la struttura
      } catch (e) {
        console.log("Exophase earned parse error:", e);
        callback(null);
      }
    };
    earnedXhr.onerror = function () { callback(null); };
    earnedXhr.open("GET", "https://api.exophase.com/public/player/" + match.master_playerid + "/game/" + match.master_id + "/earned");
    earnedXhr.send();
  });
}

var _igdbToken = { value: "", expires: 0 };
var _igdbCache = {};

function _hoursFromSeconds(seconds) {
  return seconds > 0 ? Math.round(seconds / 360) / 10 : 0;
}

function _igdbAuth(callback) {
  if (_igdbToken.value && Date.now() < _igdbToken.expires) {
    callback(_igdbToken.value);
    return;
  }

  var clientId = api.memory.get("IGDB Client ID");
  var clientSecret = api.memory.get("IGDB Client Secret");
  if (!clientId || !clientSecret) {
    console.log("IGDB: Client ID / Client Secret non impostati");
    callback(null);
    return;
  }

  var xhr = new XMLHttpRequest();
  xhr.onreadystatechange = function () {
    if (xhr.readyState !== XMLHttpRequest.DONE)
      return;
    console.log("IGDB auth:", xhr.status);
    var token = null;
    if (xhr.status === 200) {
      try {
        var d = JSON.parse(xhr.responseText);
        token = d.access_token || null;
        if (token)
          _igdbToken = { value: token, expires: Date.now() + Math.max(0, d.expires_in - 3600) * 1000 };
      } catch (e) {
        console.log("IGDB auth parse error:", e);
      }
    }
    callback(token);
  };
  xhr.onerror = function () {
    console.log("IGDB auth network error");
    callback(null);
  };
  xhr.open("POST", "https://id.twitch.tv/oauth2/token?client_id=" + encodeURIComponent(clientId) + "&client_secret=" + encodeURIComponent(clientSecret) + "&grant_type=client_credentials");
  xhr.send();
}

function _igdbQuery(endpoint, token, body, callback) {
  var xhr = new XMLHttpRequest();
  xhr.onreadystatechange = function () {
    if (xhr.readyState !== XMLHttpRequest.DONE)
      return;
    console.log("IGDB " + endpoint + ":", xhr.status);
    if (xhr.status === 401)
      _igdbToken = { value: "", expires: 0 };
    if (xhr.status !== 200) {
      console.log("IGDB body:", xhr.responseText.substring(0, 200));
      callback(null);
      return;
    }
    try {
      callback(JSON.parse(xhr.responseText));
    } catch (e) {
      console.log("IGDB parse error:", e);
      callback(null);
    }
  };
  xhr.onerror = function () {
    console.log("IGDB network error");
    callback(null);
  };
  xhr.open("POST", "https://api.igdb.com/v4/" + endpoint);
  xhr.setRequestHeader("Client-ID", api.memory.get("IGDB Client ID"));
  xhr.setRequestHeader("Authorization", "Bearer " + token);
  xhr.setRequestHeader("Accept", "application/json");
  xhr.setRequestHeader("Content-Type", "text/plain");
  xhr.send(body);
}

function fetchTimeToBeat(title, callback) {
  if (!title) { callback(null); return; }

  var cleanTitle = _rawgCleanTitle(title);
  var key = cleanTitle.toLowerCase();
  if (_igdbCache[key] !== undefined) {
    callback(_igdbCache[key]);
    return;
  }

  _igdbAuth(function (token) {
    if (!token) {
      callback(null);
      return;
    }

    var escaped = cleanTitle.replace(/\\/g, "").replace(/"/g, "");
    _igdbQuery("games", token, 'search "' + escaped + '"; fields name; limit 10;', function (games) {
      if (!games || games.length === 0) {
        callback(null);
        return;
      }

      var best = games[0];
      for (var i = 0; i < games.length; i++) {
        if (_rawgCleanTitle(games[i].name || "").toLowerCase() === key) {
          best = games[i];
          break;
        }
      }

      _igdbQuery("game_time_to_beats", token, "fields hastily,normally,completely,count; where game_id = " + best.id + ";", function (times) {
        if (times === null) {
          callback(null);
          return;
        }
        var t = times.length > 0 ? times[0] : {};
        var result = {
          name: best.name,
          fast: _hoursFromSeconds(t.hastily),
          normal: _hoursFromSeconds(t.normally),
          complete: _hoursFromSeconds(t.completely),
          count: t.count || 0
        };
        _igdbCache[key] = result;
        callback(result);
      });
    });
  });
}