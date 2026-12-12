local _, Lodestone = ...
Lodestone.DynamicSky = Lodestone.DynamicSky or {}
local DynamicSky = Lodestone.DynamicSky

--[[
  Consolidated data from UiMap, UiMapAssignment, ZoneLight, Light, Light Params, LightSkybox data tables
]]

DynamicSky.MAP_DATA_18 = {
  [1] = {
    [1411] = { --------------- Durotar
      lightParamId = 7620,
      skyboxFileDataID = nil,
      normalizedName = 'durotar',
    },
    [1412] = { --------------- Mulgore
      lightParamId = 7567,
      skyboxFileDataID = nil,
      normalizedName = 'mulgore',
    },
    [1413] = { --------------- The Barrens
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'thebarrens',
    },
    [1414] = { --------------- Kalimdor
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'kalimdor',
    },
    [1438] = { --------------- Teldrassil
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'teldrassil',
    },
    [1439] = { --------------- Darkshore
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'darkshore',
    },
    [1440] = { --------------- Ashenvale
      lightParamId = 7464,
      skyboxFileDataID = nil,
      normalizedName = 'ashenvale',
    },
    [1441] = { --------------- Thousand Needles
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'thousandneedles',
    },
    [1442] = { --------------- Stonetalon Mountains
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'stonetalonmountains',
    },
    [1443] = { --------------- Desolace
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'desolace',
    },
    [1444] = { --------------- Feralas
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'feralas',
    },
    [1445] = { --------------- Dustwallow Marsh
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'dustwallowmarsh',
    },
    [1446] = { --------------- Tanaris
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'tanaris',
    },
    [1447] = { --------------- Azshara
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'azshara',
    },
    [1448] = { --------------- Felwood
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'felwood',
    },
    [1449] = { --------------- Un'Goro Crater
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'ungorocrater',
    },
    [1450] = { --------------- Moonglade
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'moonglade',
    },
    [1451] = { --------------- Silithus
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'silithus',
    },
    [1452] = { --------------- Winterspring
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'winterspring',
    },
    [1454] = { --------------- Orgrimmar
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'orgrimmar',
    },
    [1456] = { --------------- Thunder Bluff
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'thunderbluff',
    },
    [1457] = { --------------- Darnassus
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'darnassus',
    },
    [1464] = { --------------- Kalimdor
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'kalimdor',
    },
    [947] = { ---------------- Azeroth
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'azeroth',
    },
    [2482] = { --------------- Mount Hyjal
      lightParamId = 7787,
      skyboxFileDataID = nil,
      normalizedName = 'mounthyjal',
    },
    [2652] = { --------------- Shen'dralas
      lightParamId = 7650,
      skyboxFileDataID = nil,
      normalizedName = 'shendralas',
    },
  },
  [0] = {
    [1415] = { --------------- Eastern Kingdoms
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'easternkingdoms',
    },
    [1416] = { --------------- Alterac Mountains
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'alteracmountains',
    },
    [1417] = { --------------- Arathi Highlands
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'arathihighlands',
    },
    [1418] = { --------------- Badlands
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'badlands',
    },
    [1419] = { --------------- Blasted Lands
      lightParamId = 7236,
      skyboxFileDataID = nil,
      normalizedName = 'blastedlands',
    },
    [1420] = { --------------- Tirisfal Glades
      lightParamId = 7859,
      skyboxFileDataID = nil,
      normalizedName = 'tirisfalglades',
    },
    [1421] = { --------------- Silverpine Forest
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'silverpineforest',
    },
    [1422] = { --------------- Western Plaguelands
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'westernplaguelands',
    },
    [1423] = { --------------- Eastern Plaguelands
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'easternplaguelands',
    },
    [1424] = { --------------- Hillsbrad Foothills
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'hillsbradfoothills',
    },
    [1425] = { --------------- The Hinterlands
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'thehinterlands',
    },
    [1426] = { --------------- Dun Morogh
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'dunmorogh',
    },
    [1427] = { --------------- Searing Gorge
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'searinggorge',
    },
    [1428] = { --------------- Burning Steppes
      lightParamId = 7222,
      skyboxFileDataID = nil,
      normalizedName = 'burningsteppes',
    },
    [1429] = { --------------- Elwynn Forest
      lightParamId = 7747,
      skyboxFileDataID = nil,
      normalizedName = 'elwynnforest',
    },
    [1430] = { --------------- Deadwind Pass
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'deadwindpass',
    },
    [1431] = { --------------- Duskwood
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'duskwood',
    },
    [1432] = { --------------- Loch Modan
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'lochmodan',
    },
    [1433] = { --------------- Redridge Mountains
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'redridgemountains',
    },
    [1434] = { --------------- Stranglethorn Vale
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'stranglethornvale',
    },
    [1435] = { --------------- Swamp of Sorrows
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'swampofsorrows',
    },
    [1436] = { --------------- Westfall
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'westfall',
    },
    [1437] = { --------------- Wetlands
      lightParamId = 7780,
      skyboxFileDataID = nil,
      normalizedName = 'wetlands',
    },
    [1453] = { --------------- Stormwind City
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'stormwindcity',
    },
    [1455] = { --------------- Ironforge
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'ironforge',
    },
    [1458] = { --------------- Undercity
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'undercity',
    },
    [1463] = { --------------- Eastern Kingdoms
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'easternkingdoms',
    },
    [947] = { ---------------- Azeroth
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'azeroth',
    },
    [2548] = { --------------- Riverglades
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'riverglades',
    },
  },
  [30] = {
    [1459] = { --------------- Alterac Valley
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'alteracvalley',
    },
  },
  [489] = {
    [1460] = { --------------- Warsong Gulch
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'warsonggulch',
    },
  },
  [529] = {
    [1461] = { --------------- Arathi Basin
      lightParamId = nil,
      skyboxFileDataID = nil,
      normalizedName = 'arathibasin',
    },
  },
  [2991] = {
    [2521] = { --------------- Zephras Isle
      lightParamId = nil,
      skyboxFileDataID = 7345733, -- Retrieval method: fuzzy name match -> zephras isle  | Zephras Isle Skybox
      normalizedName = 'zephrasisle',
    },
    [2665] = { --------------- Zephras Isle
      lightParamId = nil,
      skyboxFileDataID = 7345733, -- Retrieval method: fuzzy name match -> zephras isle  | Zephras Isle Skybox
      normalizedName = 'zephrasisle',
    },
  },
  [2997] = {
    [2524] = { --------------- Darkspear Islands
      lightParamId = 7610,
      skyboxFileDataID = nil,
      normalizedName = 'darkspearislands',
    },
  },
}
