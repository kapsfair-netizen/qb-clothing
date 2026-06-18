# تحديث qb-clothing لأول نزول في المطار

لو استخدمت آخر نسخة من `elite-multicharacter`، غالبًا مش محتاج تعدل `qb-clothing` لأن السكربت بقى يراقب قفل منيو الملابس وينزلك في المطار تلقائيًا.

لكن لو لسه اللاعب يفضل عالق في دولاب الملابس، طبق التعديل اليدوي في ملف:

`qb-clothing/client.lua`

## 1) أول الملف

بعد:
```lua
local creatingCharacter = false
```
ضيف:
```lua
local firstCharacterCreation = false
```

## 2) داخل CreateFirstCharacter

بعد:
```lua
RegisterNetEvent('qb-clothes:client:CreateFirstCharacter', function()
```
ضيف:
```lua
firstCharacterCreation = true
```

## 3) قبل -- Callbacks

ضيف الدالة دي:
```lua
local function SendFirstCharacterToAirport()
    firstCharacterCreation = false
    creatingCharacter = false

    SetNuiFocus(false, false)
    SendNUIMessage({ action = 'close' })

    disableCam()
    FreezeEntityPosition(PlayerPedId(), false)
    TriggerEvent('qb-clothing:client:onMenuClose')

    CreateThread(function()
        DoScreenFadeOut(500)
        Wait(1000)

        local ped = PlayerPedId()
        local coords = vector4(-1037.76, -2737.75, 20.17, 327.75)

        SetEntityCoords(ped, coords.x, coords.y, coords.z, false, false, false, false)
        SetEntityHeading(ped, coords.w)

        FreezeEntityPosition(ped, false)
        SetEntityVisible(ped, true, false)
        SetEntityInvincible(ped, false)

        TriggerServerEvent('QBCore:Server:OnPlayerLoaded')
        TriggerEvent('QBCore:Client:OnPlayerLoaded')

        Wait(500)
        DoScreenFadeIn(700)
        QBCore.Functions.Notify('مرحباً بك في المدينة', 'success')
    end)
end
```

## 4) استبدل saveClothing

استبدل:
```lua
RegisterNUICallback('saveClothing', function(_, cb)
    SaveSkin()
    cb('ok')
end)
```

بـ:
```lua
RegisterNUICallback('saveClothing', function(_, cb)
    SaveSkin()

    if firstCharacterCreation then
        cb('ok')
        SendFirstCharacterToAirport()
        return
    end

    cb('ok')
end)
```

## 5) استبدل close

استبدل callback close بالكامل وخليه:
```lua
RegisterNUICallback('close', function(_, cb)
    if firstCharacterCreation then
        cb('ok')
        SendFirstCharacterToAirport()
        return
    end

    SetNuiFocus(false, false)
    creatingCharacter = false
    disableCam()
    FreezeEntityPosition(PlayerPedId(), false)
    TriggerEvent('qb-clothing:client:onMenuClose')
    cb('ok')
end)
```
