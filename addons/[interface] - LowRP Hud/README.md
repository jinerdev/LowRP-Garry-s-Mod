# Руководство по разработке Lua-скриптов и аддонов для Garry's Mod  

## ВВЕДЕНИЕ И СТРУКТУРА СРЕДЫ РАЗРАБОТКИ  

Garry's Mod использует модифицированную версию языка Lua 5.1 (на базе LuaJIT), дополненную специфичным для движка Source API. Главная особенность разработки под GMod — четкое разделение сред выполнения кода: Server (серверная часть), Client (клиентская часть) и Shared (общий код, исполняемый на обеих сторонах).  

### 1. СТРУКТУРА ФАЙЛОВ АДДОНА  

Кастомный аддон должен располагаться в директории `garrysmod/addons/название_аддона/`.  
**Стандартное дерево каталогов выглядит следующим образом:**  
- `lua/` — корневая папка для всех скриптов.  
  - `autorun/` — скрипты, запускаемые движком автоматически при старте сервера/карты.  
    - `server/` — скрипты, выполняемые исключительно сервером.  
    - `client/` — скрипты, загружаемые и выполняемые клиентом.  
  - `weapons/` — файлы создания кастомного оружия (SWEP).  
  - `entities/` — файлы создания кастомных энтити (SENT).  
  - `effects/` — визуальные эффекты.  

**Правила подключения файлов:**  
Если файл лежит в `autorun/`, он выполнится сам. Если код разбит по модулям, сервер должен принудительно отправлять клиентские файлы игроку с помощью функции `AddCSLuaFile("путь/к/файлу.lua")`, после чего подключать их через `include("путь/к/файлу.lua")`.  

## ЧАСТЬ 1: ОСНОВЫ ЯЗЫКА LUA В КОНТЕКСТЕ GARRY'S MOD  

### 1. ПЕРЕМЕННЫЕ И ОБЛАСТЬ ВИДИМОСТИ  

Использование глобальных переменных без строгой необходимости является грубейшей ошибкой оптимизации и ведет к конфликтам между аддонами.  
Всегда используйте ключевое слово `local`.  

**Пример правильного объявления:**  

local maxHealth = 100  
local welcomeMessage = "Добро пожаловать на сервер, "  

### 2. ТИПЫ ДАННЫХ И ТАБЛИЦЫ  

Таблицы в Lua — единственный универсальный тип структуры данных, объединяющий массивы и словари.  

local playerRoles = {  
["STEAM_0:1:12345678"] = "admin",  
["STEAM_0:0:87654321"] = "moderator"  
}  

local weaponList = { "weapon_crowbar", "weapon_pistol", "weapon_smg1" }  

**Встроенные типы Source API:**  
- Vector — представление трехмерных координат: Vector(x, y, z)  
- Angle — углы вращения (pitch, yaw, roll): Angle(p, y, r)  
- Color — структура цвета (RGBA): Color(r, g, b, a)  

### 3. УПРАВЛЯЮЩИЕ КОНСТРУКЦИИ  

**Условия:**  

if maxHealth > 50 then  
-- код  
elseif maxHealth <= 50 and maxHealth > 20 then  
-- код  
else  
-- код  
end  

**Циклы:**  

-- Итерация по числовому массиву  
for i = 1, #weaponList do  
print(weaponList[i])  
end  

-- Итерация по ассоциативной таблице (словарю)  
for steamID, role in pairs(playerRoles) do  
print("Игрок " .. steamID .. " имеет роль " .. role)  
end  

## ЧАСТЬ 2: АРХИТЕКТУРА И РАБОТА С ХУКАМИ (HOOKS)  

Хуки — это события, которые генерирует движок или другие скрипты при определенных условиях (например, смерть игрока, нажатие клавиши, инициализация карты). Для перехвата событий используется библиотека `hook`.  

**Синтаксис:**  

hook.Add("НазваниеСобытия", "УникальныйИдентификаторХука", function(аргументы)  
-- тело функции  
end)  
Уникальный идентификатор необходим для того, чтобы ваш хук не перезаписал хуки других разработчиков или другие системы вашего же аддона.  

**Важнейшие встроенные хуки:**  
1. `PlayerInitialSpawn` (Server) — вызывается, когда игрок впервые подключается к серверу и спавнится. Удобно для инициализации данных игрока.  
2. `PlayerSpawn` (Server) — вызывается каждый раз при спавне игрока (включая респавн после смерти).  
3. `PlayerDeath` (Server) — срабатывает в момент гибели игрока. Принимает аргументы: victim (жертва), inflictor (оружие/объект), attacker (убийца).  
4. `Think` (Shared) — вызывается каждый кадр (на клиенте) или каждый серверный тик. Опасен для производительности. Внутри Think запрещено создавать новые таблицы, векторы или выполнять тяжелые циклы.  
5. `HUDPaint` (Client) — вызывается при отрисовке интерфейса игрока. Здесь происходит рендеринг 2D-элементов.  

**Пример реализации хука ограничения здоровья при спавне:**  

hook.Add("PlayerSpawn", "MyCustomAddon_SetSpawnHealth", function(ply)  
if not IsValid(ply) then return end  
ply:SetMaxHealth(150)  
ply:SetHealth(150)  
ply:ChatPrint("Вам было установлено 150 единиц здоровья.")  
end)  

## ЧАСТЬ 3: СОЗДАНИЕ КАСТОМНОГО ОРУЖИЯ (SWEP)  

Кастомное оружие объявляется через глобальную таблицу `SWEP`. Файл должен находиться в `lua/weapons/название_оружия.lua`. Если это shared-файл, в начале прописывается инструкция для скачивания клиентом.  

**Пример полноценного SWEP (Базовый шаблон пистолета):**  

AddCSLuaFile()  

SWEP.PrintName          = "Custom Laser Pistol"  
SWEP.Author             = "Developer"  
SWEP.Instructions       = "ЛКМ для стрельбы лазером"  

SWEP.Spawnable          = true  
SWEP.AdminOnly          = false  

SWEP.Primary.ClipSize       = 30  
SWEP.Primary.DefaultClip    = 90  
SWEP.Primary.Automatic      = false  
SWEP.Primary.Ammo           = "Pistol"  
SWEP.Primary.Delay          = 0.2  

SWEP.Secondary.ClipSize     = -1  
SWEP.Secondary.DefaultClip  = -1  
SWEP.Secondary.Automatic    = false  
SWEP.Secondary.Ammo         = "None"  

SWEP.Weight             = 5  
SWEP.AutoSwitchTo       = false  
SWEP.AutoSwitchFrom     = false  

SWEP.Slot               = 1  
SWEP.SlotPos            = 2  

SWEP.ViewModel          = "models/weapons/c_pistol.mdl"  
SWEP.WorldModel         = "models/weapons/w_pistol.mdl"  
SWEP.UseHands           = true  

function SWEP:Initialize()  
self:SetHoldType("pistol")  
end  

function SWEP:PrimaryAttack()  
if not self:CanPrimaryAttack() then return end  

self:SetNextPrimaryFire(CurTime() + self.Primary.Delay)  
self:TakePrimaryAmmo(1)  

-- Эффект выстрела  
self:EmitSound("Weapon_Pistol.NPC_Single")  

local owner = self:GetOwner()  
if not IsValid(owner) then return end  

-- Настройка трассировки пули  
local bullet = {}  
bullet.Num    = 1  
bullet.Src    = owner:GetShootPos()  
bullet.Dir    = owner:GetAimVector()  
bullet.Spread = Vector(0.02, 0.02, 0)  
bullet.Tracer = 1  
bullet.Force  = 5  
bullet.Damage = 25  
bullet.AmmoType = self.Primary.Ammo  

owner:FireBullets(bullet)  
self:ShootEffects()  
end  

function SWEP:SecondaryAttack()  
-- Отключаем альтернативную атаку  
end  

## ЧАСТЬ 4: СОЗДАНИЕ КОМАНД ДЛЯ ЧАТА И КОНСОЛИ  

### 1. КОНСОЛЬНЫЕ КОМАНДЫ  

Создаются через `concommand.Add`. Выполняются как на стороне сервера, так и на стороне клиента.  

**Пример серверной команды для выдачи брони администраторам:**  

concommand.Add("my_givearmor", function(ply, cmd, args)  
-- Если команда запущена из консоли сервера, ply будет NULL энтити  
if IsValid(ply) and not ply:IsAdmin() then  
ply:ChatPrint("У вас нет прав на использование этой команды!")  
return  
end  

local target = ply  
if args[1] then  
-- Если передан аргумент, ищем игрока по части имени  
for _, v in pairs(player.GetAll()) do  
if string.find(string.lower(v:Nick()), string.lower(args[1])) then  
target = v  
break  
end  
end  
end  

if IsValid(target) then  
target:SetArmor(100)  
if IsValid(ply) then  
ply:ChatPrint("Броня выдана игроку " .. target:Nick())  
else  
print("Броня выдана игроку " .. target:Nick())  
end  
end  
end)  

### 2. ЧАТ-КОМАНДЫ  

В GMod нет прямой встроенной библиотеки `chatcommand.Add`. Разработчики перехватывают хук `PlayerSay`.  

**Пример реализации системы чат-команд:**  

hook.Add("PlayerSay", "MyCustomAddon_ChatCommands", function(ply, text, teamExit)  
local lowText = string.lower(text)  

if lowText == "!heal" then  
if not IsValid(ply) then return end  

-- Проверка кулдауна, чтобы избежать спама  
if ply.LastHealTime and (CurTime() - ply.LastHealTime) < 10 then  
ply:ChatPrint("Подождите " .. math.ceil(10 - (CurTime() - ply.LastHealTime)) .. " сек. перед повторным лечением.")  
return "" -- Возвращаем пустую строку, чтобы скрыть команду из чата  
end  

ply:SetHealth(ply:GetMaxHealth())  
ply.LastHealTime = CurTime()  
ply:ChatPrint("Ваше здоровье полностью восстановлено!")  

return "" -- Скрываем сообщение из общего чата  
end  
end)  

## ЧАСТЬ 5: СЕТЕВОЕ ВЗАИМОДЕЙСТВИЕ (NETWORKING) И ПЕРЕДАЧА ДАННЫХ  

Поскольку клиент не может напрямую изменять состояние мира на сервере (например, выдать себе оружие или деньги), а сервер должен передавать интерфейсу клиента специфические данные, используется библиотека `net`.  

**Принцип работы:**  
1. Сетевая строка должна быть обязательно зарегистрирована на СЕРВЕРЕ с помощью `util.AddNetworkString("ИмяСтроки")`.  
2. Отправитель открывает пакет: `net.Start("ИмяСтроки")`.  
3. Отправитель записывает данные (строки, числа, биты, векторы).  
4. Отправитель отсылает пакет: `net.SendToServer()` (с клиента) или `net.Send(ply)` / `net.Broadcast()` (с сервера).  
5. Получатель перехватывает пакет через `net.Receive("ИмяСтроки", function(len, ply) ... end)`.  

**Важные типы данных net-библиотеки:**  
- `net.WriteInt(value, bits)` / `net.ReadInt(bits)` — передача знаковых целых чисел. Количество бит определяет диапазон. Например, 8 бит = от -128 до 127.  
- `net.WriteUInt(value, bits)` / `net.ReadUInt(bits)` — беззнаковые целые числа (только положительные). Самый экономичный способ передачи ID и флагов.  
- `net.WriteString(value)` / `net.ReadString()` — передача текста. Самый тяжелый тип данных, используйте с осторожностью.  
- `net.WriteEntity(ent)` / `net.ReadEntity()` — передача ссылки на игровой объект.  

Пример: Запрос на покупку предмета (Клиент -> Сервер)  

-- Клиентская часть (lua/autorun/client/cl_shop.lua)  
function TriggerPurchase(itemId)  
net.Start("Shop_BuyItemRequest")  
net.WriteUInt(itemId, 16) -- Предполагаем до 65535 предметов  
net.SendToServer()  
end  

-- Серверная часть (lua/autorun/server/sv_shop.lua)  
util.AddNetworkString("Shop_BuyItemRequest")  

net.Receive("Shop_BuyItemRequest", function(len, ply)  
if not IsValid(ply) or not ply:Alive() then return end  

local itemId = net.ReadUInt(16)  

-- Пример условной логики проверки баланса игрока  
local itemCost = 500 -- Фиксированная цена для примера  
ply.Money = ply.Money or 1000 -- Инициализация валюты  

if ply.Money >= itemCost then  
ply.Money = ply.Money - itemCost  
ply:Give("weapon_smg1")  
ply:ChatPrint("Вы успешно купили SMG!")  
else  
ply:ChatPrint("Недостаточно средств!")  
end  
end)  

**Защита от эксплойтов:**  
Никогда не доверяйте данным от клиента. Если клиент присылает пакет "Я купил админку" или "Установи мне 9999 здоровья", сервер обязан проводить жесткую валидацию прав на своей стороне внутри `net.Receive`.  

## ЧАСТЬ 6: КЛИЕНТСКИЙ ИНТЕРФЕЙС И ОТРИСОВКА (DERMA GUI И HUD)  

### 1. СОЗДАНИЕ ДИАЛОГОВЫХ ОКОН ЧЕРЕЗ DERMA  

Derma — это фреймворк объектно-ориентированных оконных элементов GMod.  

**Пример создания меню правил сервера:**  

local function OpenRulesMenu()  
local frame = vgui.Create("DFrame")  
frame:SetSize(400, 300)  
frame:SetTitle("Правила нашего сервера")  
frame:Center()  
frame:MakePopup() -- Активирует курсор и фокус клавиатуры  

local textPanel = vgui.Create("DLabel", frame)  
textPanel:Dock(FILL)  
textPanel:SetText("1. Не нарушайте правила сервера.  
2. Уважайте других игроков.  
3. Не используйте сторонние чит-программы.")  
    textPanel:SetContentAlignment(5) -- Выравнивание по центру  
    textPanel:SetTextColor(Color(255, 255, 255))  

local closeButton = vgui.Create("DButton", frame)  
closeButton:Dock(BOTTOM)  
closeButton:SetText("Я согласен с правилами")  
closeButton:SetSize(0, 40)  
closeButton.DoClick = function()  
frame:Close()  
end  
end  

-- Привяжем открытие меню к консольной команде  
concommand.Add("open_rules", OpenRulesMenu)  

### 2. КАСТОМНЫЙ HUD И РАБОТА С HUDPAINT  

Для рисования плоских элементов на экране (индикаторы здоровья, патронов, радар) используется библиотека `surface` и `draw`.  

**Пример создания минималистичного индикатора здоровья:**  

local function DrawCustomHUD()  
local ply = LocalPlayer()  
if not IsValid(ply) or not ply:Alive() then return end  

local health = ply:Health()  
local maxHealth = ply:GetMaxHealth()  

-- Ограничиваем отображение здоровья в пределах от 0 до максимального  
health = math.Clamp(health, 0, maxHealth)  

-- Расчет ширины полоски здоровья динамически  
local barWidth = 200  
local currentBarWidth = (health / maxHealth) * barWidth  

-- Отрисовка заднего фона (черный полупрозрачный прямоугольник)  
surface.SetDrawColor(0, 0, 0, 180)  
surface.DrawRect(20, ScrH() - 60, barWidth + 10, 30)  

-- Отрисовка заполненной полосы здоровья (красная)  
surface.SetDrawColor(200, 50, 50, 255)  
surface.DrawRect(25, ScrH() - 55, currentBarWidth, 20)  

-- Текстовое отображение цифр здоровья  
draw.SimpleText("HP: " .. health, "DermaDefaultBold", 30, ScrH() - 53, Color(255, 255, 255), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)  
end  

-- Скрытие стандартного HUD Garry's Mod  
local hideElements = {  
["CHudHealth"] = true,  
["CHudBattery"] = true  
}  

hook.Add("HUDShouldDraw", "HideDefaultGModHUD", function(name)  
if hideElements[name] then return false end  
end)  

hook.Add("HUDPaint", "DrawMyCustomHUD", DrawCustomHUD)  

## ЧАСТЬ 7: ОПТИМИЗАЦИЯ КОДА И БЕЗОПАСНОСТЬ АДДОНОВ  

Оптимизация LuaJIT критически важна для серверов с высоким онлайном. Неоптимизированные скрипты вызывают падение серверного TPS (тиков в секунду) и лаги у клиентов.  

### 1. ЛОКАЛИЗАЦИЯ ГЛОБАЛЬНЫХ ФУНКЦИЙ И БИБЛИОТЕК  

Каждое обращение к глобальной таблице (например, `math.sin`, `string.find`, `Vector`) заставляет интерпретатор выполнять поиск по хэш-таблице `_G`. Если функция вызывается в хуках типа `Think` или `HUDPaint`, ее необходимо локализовать в начале файла.  

**Плохой код:**  

hook.Add("Think", "BadOptimization", function()  
local v = Vector(1, 2, 3)  
local s = math.sin(CurTime())  
end)  

**Хороший код:**  

local Vector = Vector  
local math_sin = math.sin  
local CurTime = CurTime  

hook.Add("Think", "GoodOptimization", function()  
-- Использование локализованных ссылок происходит значительно быстрее  
local s = math_sin(CurTime())  
end)  

### 2. МЕНЕДЖМЕНТ ПАМЯТИ: СБОРЩИК МУСОРА (GARBAGE COLLECTOR)  

Избегайте создания временных объектов внутри циклических хуков.  
Вызов `Vector(x,y,z)` или `Color(r,g,b)` создает новый объект в куче памяти. Если генерировать сотни векторов каждый кадр, сборщик мусора начнет экстренно очищать память, вызывая микрофризы игры.  
Для постоянных вычислений используйте предварительно созданные объекты или сохраняйте их в свойства энтити/игрока.  

### 3. ПРАВИЛЬНАЯ ПРОВЕРКА НА ВАЛИДНОСТЬ ОБЪЕКТОВ  

Всегда проверяйте существование игроков и энтити перед вызовом их методов. Забудьте про `if ply then`, используйте глобальную функцию `IsValid(obj)`. Она проверяет не только равенство переменной значению `nil`, но и внутреннее состояние объекта движка Source (удостоверяется, что объект не был удален или уничтожен на этом тике).  

## ЧАСТЬ 8: МЕТАТАБЛИЦЫ, ОБЪЕКТНО-ОРИЕНТИРОВАННОЕ ПРОГРАММИРОВАНИЕ И РАСШИРЕНИЕ ДВИЖКА  

Source API в GMod полностью полагается на метатаблицы для типов данных Player, Entity, Weapon, Vehicle. Вы можете расширять функционал встроенных классов, добавляя собственные методы прямо в их метатаблицы.  

**Пример добавления метода кастомной системы уровней игрока:**  

local plyMeta = FindMetaTable("Player")  

function plyMeta:GetXP()  
return self:GetNWInt("CustomXP", 0)  
end  

function plyMeta:SetXP(amount)  
self:SetNWInt("CustomXP", amount)  

-- Логика повышения уровня при достижении лимита  
local currentLevel = self:GetNWInt("CustomLevel", 1)  
local nextLevelXP = currentLevel * 1000  

if amount >= nextLevelXP then  
self:SetNWInt("CustomLevel", currentLevel + 1)  
self:ChatPrint("Поздравляем! Вы достигли " .. (currentLevel + 1) .. " уровня!")  
end  
end  
Использование Networked-переменных (`SetNWInt`, `GetNWInt`) — встроенный и простой метод синхронизации базовых типов данных между сервером и клиентом без ручного написания net-пакетов, однако для сложных систем рекомендуется использовать net-библиотеку ради контроля трафика.  

## ЗАКЛЮЧЕНИЕ  

Разработка аддонов для Garry's Mod требует глубокого понимания клиент-серверной архитектуры Source Engine. Разделяйте логику отображения интерфейса и критические расчеты игровых механик, всегда кэшируйте вызовы тяжелых функций и проводите строгую валидацию любых входящих сетевых пакетов на стороне сервера. Данное руководство содержит фундаментальные паттерны проектирования, применимые ко всем современным режимам игры от DarkRP до Sandbox и TTT.  

## ЧАСТЬ 9: ПОДРОБНЫЙ ПРАКТИЧЕСКИЙ РАЗБОР СИСТЕМЫ СОХРАНЕНИЯ ДАННЫХ (P DATA И SQL)  

Для персистентного хранения данных игроков (уровни, инвентарь, кастомные настройки) в Garry's Mod предусмотрено два встроенных механизма: PData (индивидуальные хранилища, привязанные к SteamID) и локальная база данных SQLite.  

1. ИСПОЛЬЗОВАНИЕ PData (Player Data)  
Методы `SetPData` и `GetPData` автоматически привязывают значения к уникальному аккаунту игрока и сохраняют их в общую базу данных сервера `sv.db`.  

**Пример сохранения последней позиции игрока при выходе:**  

hook.Add("PlayerDisconnected", "SavePlayerLocationOnDisconnect", function(ply)  
if not IsValid(ply) then return end  
local pos = ply:GetPos()  
local posString = string.format("%f,%f,%f", pos.x, pos.y, pos.z)  
ply:SetPData("LastSavedPosition", posString)  
end)  

hook.Add("PlayerSpawn", "RestorePlayerLocationOnSpawn", function(ply)  
if not IsValid(ply) then return end  

local savedPosStr = ply:GetPData("LastSavedPosition", "")  
if savedPosStr ~= "" then  
local coords = string.Explode(",", savedPosStr)  
if #coords == 3 then  
local targetVector = Vector(tonumber(coords[1]), tonumber(coords[2]), tonumber(coords[3]))  

-- Откладываем телепортацию на один тик, чтобы движок успел завершить спавн игрока  
timer.Simple(0.1, function()  
if IsValid(ply) and ply:Alive() then  
ply:SetPos(targetVector)  
ply:ChatPrint("Вы были возвращены на место вашего последнего выхода.")  
end  
end)  
end  
end  
end)  
2. ИСПОЛЬЗОВАНИЕ БИБЛИОТЕКИ sql ДЛЯ СЛОЖНЫХ СТРУКТУР  
Если вам требуется хранить сложные таблицы предметов или вести глобальные логи, стандартного PData недостаточно. Встроенная библиотека `sql` позволяет выполнять сырые SQL-запросы к локальной базе данных SQLite.  

**Пример создания таблицы репутации и работы с ней:**  

if SERVER then  
-- Инициализация таблицы при старте скрипта  
if not sql.TableExists("server_reputation_system") then  
local query = "CREATE TABLE server_reputation_system ( steamid TEXT PRIMARY KEY, points INTEGER )"  
local result = sql.Query(query)  
if result == false then  
print("[Reputation System] Ошибка при создании таблицы SQL: " .. sql.LastError())  
else  
print("[Reputation System] Таблица успешно инициализирована.")  
end  
end  
end  

-- Функция изменения репутации  
function ChangePlayerReputation(steamid, amount)  
local escapedSteamID = sql.SQLStr(steamid) -- Защита от SQL-инъекций  

-- Проверяем наличие записи  
local checkQuery = "SELECT points FROM server_reputation_system WHERE steamid = " .. escapedSteamID  
local data = sql.Query(checkQuery)  

if data then  
local currentPoints = tonumber(data[1].points)  
local newPoints = currentPoints + amount  
local updateQuery = "UPDATE server_reputation_system SET points = " .. newPoints .. " WHERE steamid = " .. escapedSteamID  
sql.Query(updateQuery)  
else  
local insertQuery = "INSERT INTO server_reputation_system (steamid, points) VALUES (" .. escapedSteamID .. ", " .. amount .. ")"  
sql.Query(insertQuery)  
end  
end  

-- Функция получения репутации  
function GetPlayerReputation(steamid)  
local escapedSteamID = sql.SQLStr(steamid)  
local query = "SELECT points FROM server_reputation_system WHERE steamid = " .. escapedSteamID  
local data = sql.Query(query)  

if data and data[1] then  
return tonumber(data[1].points)  
end  
return 0  
end  

## ЧАСТЬ 10: УГЛУБЛЕННАЯ РАБОТА С ТАЙМЕРАМИ И АСИНХРОННЫМИ СОБЫТИЯМИ  

Библиотека `timer` используется для выполнения отложенного кода или создания циклических событий. Неправильное использование таймеров может приводить к утечкам памяти, если вовремя не уничтожать запущенные циклы.  

**Синтаксис:**  

timer.Create("УникальноеИмяТаймера", задержка_в_секундах, количество_повторений, function()  
-- Код события  
end)  
Если количество повторений передано как 0, таймер будет выполняться бесконечно, пока его принудительно не остановят через `timer.Remove("УникальноеИмяТаймера")`.  

**Пример системы периодического начисления зарплаты (Server):**  

local function StartSalaryTimer()  
timer.Create("ServerSalaryDistributionTimer", 300, 0, function()  
for _, ply in pairs(player.GetAll()) do  
if IsValid(ply) and ply:Alive() then  
-- Предполагаем наличие кастомного свойства денег  
ply.Money = (ply.Money or 0) + 250  
ply:ChatPrint("Вам начислена регулярная зарплата в размере $250!")  
end  
end  
end)  
end  
hook.Add("Initialize", "StartSalarySystem", StartSalaryTimer)  

**Безопасность при работе с простыми таймерами:**  
Функция `timer.Simple(delay, callback)` создает одноразовый отложенный вызов. Она не имеет имени и не может быть отменена.  
Критически важно проверять валидность объектов внутри коллбэка `timer.Simple`.  

**Ужасный код (вызовет ошибку, если игрок выйдет из игры до истечения 5 секунд):**  

timer.Simple(5, function()  
ply:SetHealth(100)  
end)  

**Идеальный код повышенной надежности:**  

timer.Simple(5, function()  
if IsValid(ply) and ply:Alive() then  
ply:SetHealth(100)  
end  
end)  

## ЧАСТЬ 11: ПРОДВИНУТЫЙ РЕНДЕРИНГ 3D-ЭЛЕМЕНТОВ (3D 2D CAM)  

Отрисовка интерфейсов непосредственно в трехмерном игровом пространстве (например, экраны терминалов, парящие надписи над энтити, кастомные ценники) реализуется с помощью библиотеки `cam`. Данный код пишется строго на стороне КЛИЕНТА в хуках отрисовки трехмерных объектов, таких как `PostDrawOpaqueRenderables`.  

**Пример отрисовки парящего текста над кастомным объектом или точкой на карте:**  

local Vector = Vector  
local Angle = Angle  
local cam = cam  
local draw = draw  

local targetPosition = Vector(0, 0, 100) -- Задайте координаты на карте для теста  
local targetAngle = Angle(0, 0, 0)  

hook.Add("PostDrawOpaqueRenderables", "DrawFloatingServerSign", function()  
local ply = LocalPlayer()  
if not IsValid(ply) then return end  

-- Динамически разворачиваем плоскость текста к лицу игрока (Billboarding)  
local eyeAngles = ply:EyeAngles()  
local signAngle = Angle(0, eyeAngles.y - 90, 90)  

-- Открываем контекст трехмерной двухмерной камеры  
-- Четвертый аргумент — масштаб. 0.2 значительно уменьшает пиксели для высокой четкости текста  
cam.Start3D2D(targetPosition, signAngle, 0.2)  

-- Внутри cam.Start3D2D все координаты становятся локальными относительно заданной точки  
surface.SetDrawColor(0, 0, 0, 200)  
surface.DrawRect(-150, -30, 300, 60)  

draw.SimpleText("ЗЕНА АДМИНИСТРАЦИИ", "DermaDefaultBold", 0, -20, Color(255, 215, 0), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)  
draw.SimpleText("Соблюдайте порядок", "DermaDefault", 0, 5, Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)  

cam.End3D2D()  
end)  

## ЧАСТЬ 12: ПОЛНЫЙ ПЕРЕЧЕНЬ СТАНДАРТНЫХ РЕКОМЕНДАЦИЙ ДЛЯ ИЗБЕЖАНИЯ ОШИБОК КОМПИЛЯЦИИ  

При написании Lua-скриптов для Garry's Mod начинающие разработчики часто сталкиваются с типичными синтаксическими и архитектурными ловушками. Ниже приведен жесткий свод правил компиляции и кодинга без повторений:  

1. Скобки в условиях: В отличие от языков C++, C# или Java, в Lua круглые скобки вокруг условий оператора `if` не требуются, хотя и допустимы. Пишите `if health < 20 then` вместо `if (health < 20) {`.  
2. Логические операторы: Забудьте про операторы `&&`, `||` и `!`. В Lua используются исключительно ключевые слова `and`, `or` и `not`.  
3. Операторы конкатенации: Слияние строк производится с помощью двух точек `..`. Использование знака `+` для строк вызовет фатальную ошибку компиляции "attempt to perform arithmetic on a string value".  
4. Индексация таблиц: Индексы массивов в Lua по умолчанию начинаются с единицы (1), а не с нуля (0). Учитывайте это при написании математических алгоритмов и циклов обработки массивов данных.  
5. Неравенство: Оператор "не равно" пишется как `~=`. Использование знака `!=` не поддерживается стандартным синтаксисом Lua.
