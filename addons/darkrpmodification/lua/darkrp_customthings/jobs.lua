

TEAM_GRAZHDANSKIY = DarkRP.createJob("Гражданин", {
    color = Color(255, 255, 255, 255),
    category = "Граждане",
    model = "models/player/combine_soldier.mdl",
    description = [[Вы можете получить здоровье и оружие в рамках своей профессии.]],
    weapons = {},
    command = "grashdanskiy",
    max = 0,
    salary = 25,
    admin = 0,
    vote = false,
    hasLicense = false,
})


TEAM_HITMAN = DarkRP.createJob("Начальник полиции", {
    color = Color(20, 20, 255, 255),
    category = "Правохранительные Органы",
    model = "models/player/combine_soldier_prisonguard.mdl",
    description = [[Рули ментами и устраивай комендантский час.]],
    weapons = {"arrest_stick", "unarrest_stick", "weapon_deagle2", "stunstick", "door_ram", "weapon_checker"},
    command = "chief",
    max = 1,
    salary = 75,
    admin = 0,
    vote = false,
    hasLicense = true,
})


GAMEMODE.DefaultTeam = TEAM_GRAZHDANSKIY


